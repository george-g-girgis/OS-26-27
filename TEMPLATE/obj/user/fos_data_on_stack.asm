
obj/user/fos_data_on_stack:     file format elf32-i386


Disassembly of section .text:

00800020 <_start>:
// starts us running when we are initially loaded into a new environment.
.text
.globl _start
_start:
	// See if we were started with arguments on the stack
	mov $0, %eax
  800020:	b8 00 00 00 00       	mov    $0x0,%eax
	cmpl $USTACKTOP, %esp
  800025:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
	jne args_exist
  80002b:	75 04                	jne    800031 <args_exist>

	// If not, push dummy argc/argv arguments.
	// This happens when we are loaded by the kernel,
	// because the kernel does not know about passing arguments.
	pushl $0
  80002d:	6a 00                	push   $0x0
	pushl $0
  80002f:	6a 00                	push   $0x0

00800031 <args_exist>:

args_exist:
	call libmain
  800031:	e8 1e 00 00 00       	call   800054 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>


void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 48 27 00 00    	sub    $0x2748,%esp
	/// Adding array of 512 integer on user stack
	int arr[2512];

	atomic_cprintf("user stack contains 512 integer\n");
  800041:	83 ec 0c             	sub    $0xc,%esp
  800044:	68 60 1c 80 00       	push   $0x801c60
  800049:	e8 d4 03 00 00       	call   800422 <atomic_cprintf>
  80004e:	83 c4 10             	add    $0x10,%esp

	return;	
  800051:	90                   	nop
}
  800052:	c9                   	leave  
  800053:	c3                   	ret    

00800054 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800054:	55                   	push   %ebp
  800055:	89 e5                	mov    %esp,%ebp
  800057:	57                   	push   %edi
  800058:	56                   	push   %esi
  800059:	53                   	push   %ebx
  80005a:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800060:	e8 17 15 00 00       	call   80157c <sys_getenvindex>
  800065:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800068:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80006b:	89 d0                	mov    %edx,%eax
  80006d:	c1 e0 03             	shl    $0x3,%eax
  800070:	01 d0                	add    %edx,%eax
  800072:	c1 e0 05             	shl    $0x5,%eax
  800075:	01 d0                	add    %edx,%eax
  800077:	c1 e0 04             	shl    $0x4,%eax
  80007a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80007f:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800084:	a1 20 30 80 00       	mov    0x803020,%eax
  800089:	8a 40 10             	mov    0x10(%eax),%al
  80008c:	84 c0                	test   %al,%al
  80008e:	74 0d                	je     80009d <libmain+0x49>
		binaryname = myEnv->prog_name;
  800090:	a1 20 30 80 00       	mov    0x803020,%eax
  800095:	83 c0 10             	add    $0x10,%eax
  800098:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80009d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000a1:	7e 0a                	jle    8000ad <libmain+0x59>
		binaryname = argv[0];
  8000a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000a6:	8b 00                	mov    (%eax),%eax
  8000a8:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000ad:	83 ec 08             	sub    $0x8,%esp
  8000b0:	ff 75 0c             	pushl  0xc(%ebp)
  8000b3:	ff 75 08             	pushl  0x8(%ebp)
  8000b6:	e8 7d ff ff ff       	call   800038 <_main>
  8000bb:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000be:	a1 00 30 80 00       	mov    0x803000,%eax
  8000c3:	85 c0                	test   %eax,%eax
  8000c5:	0f 84 d3 01 00 00    	je     80029e <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000cb:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000d1:	bb ff 1d 80 00       	mov    $0x801dff,%ebx
  8000d6:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000db:	89 c7                	mov    %eax,%edi
  8000dd:	89 de                	mov    %ebx,%esi
  8000df:	89 d1                	mov    %edx,%ecx
  8000e1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e3:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8000e9:	b9 56 00 00 00       	mov    $0x56,%ecx
  8000ee:	b0 00                	mov    $0x0,%al
  8000f0:	89 d7                	mov    %edx,%edi
  8000f2:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8000f4:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8000fb:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8000fe:	83 ec 08             	sub    $0x8,%esp
  800101:	50                   	push   %eax
  800102:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800108:	50                   	push   %eax
  800109:	e8 6e 16 00 00       	call   80177c <sys_utilities>
  80010e:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800111:	e8 ee 11 00 00       	call   801304 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800116:	83 ec 0c             	sub    $0xc,%esp
  800119:	68 9c 1c 80 00       	push   $0x801c9c
  80011e:	e8 8d 02 00 00       	call   8003b0 <cprintf>
  800123:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800126:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800129:	85 c0                	test   %eax,%eax
  80012b:	74 58                	je     800185 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80012d:	e8 68 16 00 00       	call   80179a <sys_get_optimal_num_faults>
  800132:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800135:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80013b:	bb 63 1e 80 00       	mov    $0x801e63,%ebx
  800140:	ba 11 00 00 00       	mov    $0x11,%edx
  800145:	89 c7                	mov    %eax,%edi
  800147:	89 de                	mov    %ebx,%esi
  800149:	89 d1                	mov    %edx,%ecx
  80014b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80014d:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800150:	b9 53 00 00 00       	mov    $0x53,%ecx
  800155:	b0 00                	mov    $0x0,%al
  800157:	89 d7                	mov    %edx,%edi
  800159:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80015b:	83 ec 08             	sub    $0x8,%esp
  80015e:	ff 75 dc             	pushl  -0x24(%ebp)
  800161:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800167:	50                   	push   %eax
  800168:	e8 0f 16 00 00       	call   80177c <sys_utilities>
  80016d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800170:	83 ec 08             	sub    $0x8,%esp
  800173:	ff 75 dc             	pushl  -0x24(%ebp)
  800176:	68 c4 1c 80 00       	push   $0x801cc4
  80017b:	e8 30 02 00 00       	call   8003b0 <cprintf>
  800180:	83 c4 10             	add    $0x10,%esp
  800183:	eb 59                	jmp    8001de <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800185:	a1 20 30 80 00       	mov    0x803020,%eax
  80018a:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800190:	a1 20 30 80 00       	mov    0x803020,%eax
  800195:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80019b:	83 ec 04             	sub    $0x4,%esp
  80019e:	52                   	push   %edx
  80019f:	50                   	push   %eax
  8001a0:	68 e8 1c 80 00       	push   $0x801ce8
  8001a5:	e8 06 02 00 00       	call   8003b0 <cprintf>
  8001aa:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001ad:	a1 20 30 80 00       	mov    0x803020,%eax
  8001b2:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8001b8:	a1 20 30 80 00       	mov    0x803020,%eax
  8001bd:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8001c3:	a1 20 30 80 00       	mov    0x803020,%eax
  8001c8:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8001ce:	51                   	push   %ecx
  8001cf:	52                   	push   %edx
  8001d0:	50                   	push   %eax
  8001d1:	68 14 1d 80 00       	push   $0x801d14
  8001d6:	e8 d5 01 00 00       	call   8003b0 <cprintf>
  8001db:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8001de:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e3:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8001e9:	83 ec 08             	sub    $0x8,%esp
  8001ec:	50                   	push   %eax
  8001ed:	68 71 1d 80 00       	push   $0x801d71
  8001f2:	e8 b9 01 00 00       	call   8003b0 <cprintf>
  8001f7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8001fa:	83 ec 0c             	sub    $0xc,%esp
  8001fd:	68 8a 1d 80 00       	push   $0x801d8a
  800202:	e8 a9 01 00 00       	call   8003b0 <cprintf>
  800207:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80020a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800211:	eb 28                	jmp    80023b <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800213:	a1 20 30 80 00       	mov    0x803020,%eax
  800218:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80021b:	81 c2 74 04 00 00    	add    $0x474,%edx
  800221:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800224:	83 ec 04             	sub    $0x4,%esp
  800227:	50                   	push   %eax
  800228:	ff 75 e4             	pushl  -0x1c(%ebp)
  80022b:	68 a6 1d 80 00       	push   $0x801da6
  800230:	e8 7b 01 00 00       	call   8003b0 <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800238:	ff 45 e4             	incl   -0x1c(%ebp)
  80023b:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80023f:	7e d2                	jle    800213 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800241:	83 ec 0c             	sub    $0xc,%esp
  800244:	68 b5 1d 80 00       	push   $0x801db5
  800249:	e8 62 01 00 00       	call   8003b0 <cprintf>
  80024e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800251:	a1 20 30 80 00       	mov    0x803020,%eax
  800256:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80025c:	83 ec 08             	sub    $0x8,%esp
  80025f:	50                   	push   %eax
  800260:	68 bc 1d 80 00       	push   $0x801dbc
  800265:	e8 46 01 00 00       	call   8003b0 <cprintf>
  80026a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80026d:	a1 20 30 80 00       	mov    0x803020,%eax
  800272:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800278:	83 ec 08             	sub    $0x8,%esp
  80027b:	50                   	push   %eax
  80027c:	68 dc 1d 80 00       	push   $0x801ddc
  800281:	e8 2a 01 00 00       	call   8003b0 <cprintf>
  800286:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	68 9c 1c 80 00       	push   $0x801c9c
  800291:	e8 1a 01 00 00       	call   8003b0 <cprintf>
  800296:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800299:	e8 80 10 00 00       	call   80131e <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80029e:	e8 1f 00 00 00       	call   8002c2 <exit>
}
  8002a3:	90                   	nop
  8002a4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002a7:	5b                   	pop    %ebx
  8002a8:	5e                   	pop    %esi
  8002a9:	5f                   	pop    %edi
  8002aa:	5d                   	pop    %ebp
  8002ab:	c3                   	ret    

008002ac <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002ac:	55                   	push   %ebp
  8002ad:	89 e5                	mov    %esp,%ebp
  8002af:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002b2:	83 ec 0c             	sub    $0xc,%esp
  8002b5:	6a 00                	push   $0x0
  8002b7:	e8 8c 12 00 00       	call   801548 <sys_destroy_env>
  8002bc:	83 c4 10             	add    $0x10,%esp
}
  8002bf:	90                   	nop
  8002c0:	c9                   	leave  
  8002c1:	c3                   	ret    

008002c2 <exit>:

void
exit(void)
{
  8002c2:	55                   	push   %ebp
  8002c3:	89 e5                	mov    %esp,%ebp
  8002c5:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002c8:	e8 e1 12 00 00       	call   8015ae <sys_exit_env>
}
  8002cd:	90                   	nop
  8002ce:	c9                   	leave  
  8002cf:	c3                   	ret    

008002d0 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002d0:	55                   	push   %ebp
  8002d1:	89 e5                	mov    %esp,%ebp
  8002d3:	53                   	push   %ebx
  8002d4:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8002d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002da:	8b 00                	mov    (%eax),%eax
  8002dc:	8d 48 01             	lea    0x1(%eax),%ecx
  8002df:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002e2:	89 0a                	mov    %ecx,(%edx)
  8002e4:	8b 55 08             	mov    0x8(%ebp),%edx
  8002e7:	88 d1                	mov    %dl,%cl
  8002e9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002ec:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8002f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f3:	8b 00                	mov    (%eax),%eax
  8002f5:	3d ff 00 00 00       	cmp    $0xff,%eax
  8002fa:	75 30                	jne    80032c <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8002fc:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800302:	a0 40 30 80 00       	mov    0x803040,%al
  800307:	0f b6 c0             	movzbl %al,%eax
  80030a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80030d:	8b 09                	mov    (%ecx),%ecx
  80030f:	89 cb                	mov    %ecx,%ebx
  800311:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800314:	83 c1 08             	add    $0x8,%ecx
  800317:	52                   	push   %edx
  800318:	50                   	push   %eax
  800319:	53                   	push   %ebx
  80031a:	51                   	push   %ecx
  80031b:	e8 a0 0f 00 00       	call   8012c0 <sys_cputs>
  800320:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800323:	8b 45 0c             	mov    0xc(%ebp),%eax
  800326:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80032c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80032f:	8b 40 04             	mov    0x4(%eax),%eax
  800332:	8d 50 01             	lea    0x1(%eax),%edx
  800335:	8b 45 0c             	mov    0xc(%ebp),%eax
  800338:	89 50 04             	mov    %edx,0x4(%eax)
}
  80033b:	90                   	nop
  80033c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80033f:	c9                   	leave  
  800340:	c3                   	ret    

00800341 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800341:	55                   	push   %ebp
  800342:	89 e5                	mov    %esp,%ebp
  800344:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80034a:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800351:	00 00 00 
	b.cnt = 0;
  800354:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80035b:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80035e:	ff 75 0c             	pushl  0xc(%ebp)
  800361:	ff 75 08             	pushl  0x8(%ebp)
  800364:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80036a:	50                   	push   %eax
  80036b:	68 d0 02 80 00       	push   $0x8002d0
  800370:	e8 5a 02 00 00       	call   8005cf <vprintfmt>
  800375:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800378:	8b 15 28 31 80 00    	mov    0x803128,%edx
  80037e:	a0 40 30 80 00       	mov    0x803040,%al
  800383:	0f b6 c0             	movzbl %al,%eax
  800386:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80038c:	52                   	push   %edx
  80038d:	50                   	push   %eax
  80038e:	51                   	push   %ecx
  80038f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800395:	83 c0 08             	add    $0x8,%eax
  800398:	50                   	push   %eax
  800399:	e8 22 0f 00 00       	call   8012c0 <sys_cputs>
  80039e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003a1:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8003a8:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8003ae:	c9                   	leave  
  8003af:	c3                   	ret    

008003b0 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8003b0:	55                   	push   %ebp
  8003b1:	89 e5                	mov    %esp,%ebp
  8003b3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003b6:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8003bd:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003c0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8003c6:	83 ec 08             	sub    $0x8,%esp
  8003c9:	ff 75 f4             	pushl  -0xc(%ebp)
  8003cc:	50                   	push   %eax
  8003cd:	e8 6f ff ff ff       	call   800341 <vcprintf>
  8003d2:	83 c4 10             	add    $0x10,%esp
  8003d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8003d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8003db:	c9                   	leave  
  8003dc:	c3                   	ret    

008003dd <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8003dd:	55                   	push   %ebp
  8003de:	89 e5                	mov    %esp,%ebp
  8003e0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003e3:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8003ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ed:	c1 e0 08             	shl    $0x8,%eax
  8003f0:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  8003f5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003f8:	83 c0 04             	add    $0x4,%eax
  8003fb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800401:	83 ec 08             	sub    $0x8,%esp
  800404:	ff 75 f4             	pushl  -0xc(%ebp)
  800407:	50                   	push   %eax
  800408:	e8 34 ff ff ff       	call   800341 <vcprintf>
  80040d:	83 c4 10             	add    $0x10,%esp
  800410:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800413:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  80041a:	07 00 00 

	return cnt;
  80041d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800420:	c9                   	leave  
  800421:	c3                   	ret    

00800422 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800422:	55                   	push   %ebp
  800423:	89 e5                	mov    %esp,%ebp
  800425:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800428:	e8 d7 0e 00 00       	call   801304 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80042d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800430:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800433:	8b 45 08             	mov    0x8(%ebp),%eax
  800436:	83 ec 08             	sub    $0x8,%esp
  800439:	ff 75 f4             	pushl  -0xc(%ebp)
  80043c:	50                   	push   %eax
  80043d:	e8 ff fe ff ff       	call   800341 <vcprintf>
  800442:	83 c4 10             	add    $0x10,%esp
  800445:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800448:	e8 d1 0e 00 00       	call   80131e <sys_unlock_cons>
	return cnt;
  80044d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800450:	c9                   	leave  
  800451:	c3                   	ret    

00800452 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800452:	55                   	push   %ebp
  800453:	89 e5                	mov    %esp,%ebp
  800455:	53                   	push   %ebx
  800456:	83 ec 14             	sub    $0x14,%esp
  800459:	8b 45 10             	mov    0x10(%ebp),%eax
  80045c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80045f:	8b 45 14             	mov    0x14(%ebp),%eax
  800462:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800465:	8b 45 18             	mov    0x18(%ebp),%eax
  800468:	ba 00 00 00 00       	mov    $0x0,%edx
  80046d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800470:	77 55                	ja     8004c7 <printnum+0x75>
  800472:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800475:	72 05                	jb     80047c <printnum+0x2a>
  800477:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80047a:	77 4b                	ja     8004c7 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80047c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80047f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800482:	8b 45 18             	mov    0x18(%ebp),%eax
  800485:	ba 00 00 00 00       	mov    $0x0,%edx
  80048a:	52                   	push   %edx
  80048b:	50                   	push   %eax
  80048c:	ff 75 f4             	pushl  -0xc(%ebp)
  80048f:	ff 75 f0             	pushl  -0x10(%ebp)
  800492:	e8 61 15 00 00       	call   8019f8 <__udivdi3>
  800497:	83 c4 10             	add    $0x10,%esp
  80049a:	83 ec 04             	sub    $0x4,%esp
  80049d:	ff 75 20             	pushl  0x20(%ebp)
  8004a0:	53                   	push   %ebx
  8004a1:	ff 75 18             	pushl  0x18(%ebp)
  8004a4:	52                   	push   %edx
  8004a5:	50                   	push   %eax
  8004a6:	ff 75 0c             	pushl  0xc(%ebp)
  8004a9:	ff 75 08             	pushl  0x8(%ebp)
  8004ac:	e8 a1 ff ff ff       	call   800452 <printnum>
  8004b1:	83 c4 20             	add    $0x20,%esp
  8004b4:	eb 1a                	jmp    8004d0 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004b6:	83 ec 08             	sub    $0x8,%esp
  8004b9:	ff 75 0c             	pushl  0xc(%ebp)
  8004bc:	ff 75 20             	pushl  0x20(%ebp)
  8004bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8004c2:	ff d0                	call   *%eax
  8004c4:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004c7:	ff 4d 1c             	decl   0x1c(%ebp)
  8004ca:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004ce:	7f e6                	jg     8004b6 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004d0:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004d3:	bb 00 00 00 00       	mov    $0x0,%ebx
  8004d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004db:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8004de:	53                   	push   %ebx
  8004df:	51                   	push   %ecx
  8004e0:	52                   	push   %edx
  8004e1:	50                   	push   %eax
  8004e2:	e8 21 16 00 00       	call   801b08 <__umoddi3>
  8004e7:	83 c4 10             	add    $0x10,%esp
  8004ea:	05 f4 20 80 00       	add    $0x8020f4,%eax
  8004ef:	8a 00                	mov    (%eax),%al
  8004f1:	0f be c0             	movsbl %al,%eax
  8004f4:	83 ec 08             	sub    $0x8,%esp
  8004f7:	ff 75 0c             	pushl  0xc(%ebp)
  8004fa:	50                   	push   %eax
  8004fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8004fe:	ff d0                	call   *%eax
  800500:	83 c4 10             	add    $0x10,%esp
}
  800503:	90                   	nop
  800504:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800507:	c9                   	leave  
  800508:	c3                   	ret    

00800509 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800509:	55                   	push   %ebp
  80050a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80050c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800510:	7e 1c                	jle    80052e <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800512:	8b 45 08             	mov    0x8(%ebp),%eax
  800515:	8b 00                	mov    (%eax),%eax
  800517:	8d 50 08             	lea    0x8(%eax),%edx
  80051a:	8b 45 08             	mov    0x8(%ebp),%eax
  80051d:	89 10                	mov    %edx,(%eax)
  80051f:	8b 45 08             	mov    0x8(%ebp),%eax
  800522:	8b 00                	mov    (%eax),%eax
  800524:	83 e8 08             	sub    $0x8,%eax
  800527:	8b 50 04             	mov    0x4(%eax),%edx
  80052a:	8b 00                	mov    (%eax),%eax
  80052c:	eb 40                	jmp    80056e <getuint+0x65>
	else if (lflag)
  80052e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800532:	74 1e                	je     800552 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800534:	8b 45 08             	mov    0x8(%ebp),%eax
  800537:	8b 00                	mov    (%eax),%eax
  800539:	8d 50 04             	lea    0x4(%eax),%edx
  80053c:	8b 45 08             	mov    0x8(%ebp),%eax
  80053f:	89 10                	mov    %edx,(%eax)
  800541:	8b 45 08             	mov    0x8(%ebp),%eax
  800544:	8b 00                	mov    (%eax),%eax
  800546:	83 e8 04             	sub    $0x4,%eax
  800549:	8b 00                	mov    (%eax),%eax
  80054b:	ba 00 00 00 00       	mov    $0x0,%edx
  800550:	eb 1c                	jmp    80056e <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800552:	8b 45 08             	mov    0x8(%ebp),%eax
  800555:	8b 00                	mov    (%eax),%eax
  800557:	8d 50 04             	lea    0x4(%eax),%edx
  80055a:	8b 45 08             	mov    0x8(%ebp),%eax
  80055d:	89 10                	mov    %edx,(%eax)
  80055f:	8b 45 08             	mov    0x8(%ebp),%eax
  800562:	8b 00                	mov    (%eax),%eax
  800564:	83 e8 04             	sub    $0x4,%eax
  800567:	8b 00                	mov    (%eax),%eax
  800569:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80056e:	5d                   	pop    %ebp
  80056f:	c3                   	ret    

00800570 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800570:	55                   	push   %ebp
  800571:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800573:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800577:	7e 1c                	jle    800595 <getint+0x25>
		return va_arg(*ap, long long);
  800579:	8b 45 08             	mov    0x8(%ebp),%eax
  80057c:	8b 00                	mov    (%eax),%eax
  80057e:	8d 50 08             	lea    0x8(%eax),%edx
  800581:	8b 45 08             	mov    0x8(%ebp),%eax
  800584:	89 10                	mov    %edx,(%eax)
  800586:	8b 45 08             	mov    0x8(%ebp),%eax
  800589:	8b 00                	mov    (%eax),%eax
  80058b:	83 e8 08             	sub    $0x8,%eax
  80058e:	8b 50 04             	mov    0x4(%eax),%edx
  800591:	8b 00                	mov    (%eax),%eax
  800593:	eb 38                	jmp    8005cd <getint+0x5d>
	else if (lflag)
  800595:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800599:	74 1a                	je     8005b5 <getint+0x45>
		return va_arg(*ap, long);
  80059b:	8b 45 08             	mov    0x8(%ebp),%eax
  80059e:	8b 00                	mov    (%eax),%eax
  8005a0:	8d 50 04             	lea    0x4(%eax),%edx
  8005a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a6:	89 10                	mov    %edx,(%eax)
  8005a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ab:	8b 00                	mov    (%eax),%eax
  8005ad:	83 e8 04             	sub    $0x4,%eax
  8005b0:	8b 00                	mov    (%eax),%eax
  8005b2:	99                   	cltd   
  8005b3:	eb 18                	jmp    8005cd <getint+0x5d>
	else
		return va_arg(*ap, int);
  8005b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b8:	8b 00                	mov    (%eax),%eax
  8005ba:	8d 50 04             	lea    0x4(%eax),%edx
  8005bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c0:	89 10                	mov    %edx,(%eax)
  8005c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c5:	8b 00                	mov    (%eax),%eax
  8005c7:	83 e8 04             	sub    $0x4,%eax
  8005ca:	8b 00                	mov    (%eax),%eax
  8005cc:	99                   	cltd   
}
  8005cd:	5d                   	pop    %ebp
  8005ce:	c3                   	ret    

008005cf <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005cf:	55                   	push   %ebp
  8005d0:	89 e5                	mov    %esp,%ebp
  8005d2:	56                   	push   %esi
  8005d3:	53                   	push   %ebx
  8005d4:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005d7:	eb 17                	jmp    8005f0 <vprintfmt+0x21>
			if (ch == '\0')
  8005d9:	85 db                	test   %ebx,%ebx
  8005db:	0f 84 c1 03 00 00    	je     8009a2 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8005e1:	83 ec 08             	sub    $0x8,%esp
  8005e4:	ff 75 0c             	pushl  0xc(%ebp)
  8005e7:	53                   	push   %ebx
  8005e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005eb:	ff d0                	call   *%eax
  8005ed:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8005f3:	8d 50 01             	lea    0x1(%eax),%edx
  8005f6:	89 55 10             	mov    %edx,0x10(%ebp)
  8005f9:	8a 00                	mov    (%eax),%al
  8005fb:	0f b6 d8             	movzbl %al,%ebx
  8005fe:	83 fb 25             	cmp    $0x25,%ebx
  800601:	75 d6                	jne    8005d9 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800603:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800607:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80060e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800615:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80061c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800623:	8b 45 10             	mov    0x10(%ebp),%eax
  800626:	8d 50 01             	lea    0x1(%eax),%edx
  800629:	89 55 10             	mov    %edx,0x10(%ebp)
  80062c:	8a 00                	mov    (%eax),%al
  80062e:	0f b6 d8             	movzbl %al,%ebx
  800631:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800634:	83 f8 5b             	cmp    $0x5b,%eax
  800637:	0f 87 3d 03 00 00    	ja     80097a <vprintfmt+0x3ab>
  80063d:	8b 04 85 18 21 80 00 	mov    0x802118(,%eax,4),%eax
  800644:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800646:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80064a:	eb d7                	jmp    800623 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80064c:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800650:	eb d1                	jmp    800623 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800652:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800659:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80065c:	89 d0                	mov    %edx,%eax
  80065e:	c1 e0 02             	shl    $0x2,%eax
  800661:	01 d0                	add    %edx,%eax
  800663:	01 c0                	add    %eax,%eax
  800665:	01 d8                	add    %ebx,%eax
  800667:	83 e8 30             	sub    $0x30,%eax
  80066a:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80066d:	8b 45 10             	mov    0x10(%ebp),%eax
  800670:	8a 00                	mov    (%eax),%al
  800672:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800675:	83 fb 2f             	cmp    $0x2f,%ebx
  800678:	7e 3e                	jle    8006b8 <vprintfmt+0xe9>
  80067a:	83 fb 39             	cmp    $0x39,%ebx
  80067d:	7f 39                	jg     8006b8 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80067f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800682:	eb d5                	jmp    800659 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800684:	8b 45 14             	mov    0x14(%ebp),%eax
  800687:	83 c0 04             	add    $0x4,%eax
  80068a:	89 45 14             	mov    %eax,0x14(%ebp)
  80068d:	8b 45 14             	mov    0x14(%ebp),%eax
  800690:	83 e8 04             	sub    $0x4,%eax
  800693:	8b 00                	mov    (%eax),%eax
  800695:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800698:	eb 1f                	jmp    8006b9 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80069a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80069e:	79 83                	jns    800623 <vprintfmt+0x54>
				width = 0;
  8006a0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006a7:	e9 77 ff ff ff       	jmp    800623 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8006ac:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8006b3:	e9 6b ff ff ff       	jmp    800623 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8006b8:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8006b9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006bd:	0f 89 60 ff ff ff    	jns    800623 <vprintfmt+0x54>
				width = precision, precision = -1;
  8006c3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006c6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006c9:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006d0:	e9 4e ff ff ff       	jmp    800623 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8006d5:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8006d8:	e9 46 ff ff ff       	jmp    800623 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8006dd:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e0:	83 c0 04             	add    $0x4,%eax
  8006e3:	89 45 14             	mov    %eax,0x14(%ebp)
  8006e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e9:	83 e8 04             	sub    $0x4,%eax
  8006ec:	8b 00                	mov    (%eax),%eax
  8006ee:	83 ec 08             	sub    $0x8,%esp
  8006f1:	ff 75 0c             	pushl  0xc(%ebp)
  8006f4:	50                   	push   %eax
  8006f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f8:	ff d0                	call   *%eax
  8006fa:	83 c4 10             	add    $0x10,%esp
			break;
  8006fd:	e9 9b 02 00 00       	jmp    80099d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800702:	8b 45 14             	mov    0x14(%ebp),%eax
  800705:	83 c0 04             	add    $0x4,%eax
  800708:	89 45 14             	mov    %eax,0x14(%ebp)
  80070b:	8b 45 14             	mov    0x14(%ebp),%eax
  80070e:	83 e8 04             	sub    $0x4,%eax
  800711:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800713:	85 db                	test   %ebx,%ebx
  800715:	79 02                	jns    800719 <vprintfmt+0x14a>
				err = -err;
  800717:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800719:	83 fb 64             	cmp    $0x64,%ebx
  80071c:	7f 0b                	jg     800729 <vprintfmt+0x15a>
  80071e:	8b 34 9d 60 1f 80 00 	mov    0x801f60(,%ebx,4),%esi
  800725:	85 f6                	test   %esi,%esi
  800727:	75 19                	jne    800742 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800729:	53                   	push   %ebx
  80072a:	68 05 21 80 00       	push   $0x802105
  80072f:	ff 75 0c             	pushl  0xc(%ebp)
  800732:	ff 75 08             	pushl  0x8(%ebp)
  800735:	e8 70 02 00 00       	call   8009aa <printfmt>
  80073a:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80073d:	e9 5b 02 00 00       	jmp    80099d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800742:	56                   	push   %esi
  800743:	68 0e 21 80 00       	push   $0x80210e
  800748:	ff 75 0c             	pushl  0xc(%ebp)
  80074b:	ff 75 08             	pushl  0x8(%ebp)
  80074e:	e8 57 02 00 00       	call   8009aa <printfmt>
  800753:	83 c4 10             	add    $0x10,%esp
			break;
  800756:	e9 42 02 00 00       	jmp    80099d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80075b:	8b 45 14             	mov    0x14(%ebp),%eax
  80075e:	83 c0 04             	add    $0x4,%eax
  800761:	89 45 14             	mov    %eax,0x14(%ebp)
  800764:	8b 45 14             	mov    0x14(%ebp),%eax
  800767:	83 e8 04             	sub    $0x4,%eax
  80076a:	8b 30                	mov    (%eax),%esi
  80076c:	85 f6                	test   %esi,%esi
  80076e:	75 05                	jne    800775 <vprintfmt+0x1a6>
				p = "(null)";
  800770:	be 11 21 80 00       	mov    $0x802111,%esi
			if (width > 0 && padc != '-')
  800775:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800779:	7e 6d                	jle    8007e8 <vprintfmt+0x219>
  80077b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80077f:	74 67                	je     8007e8 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800781:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800784:	83 ec 08             	sub    $0x8,%esp
  800787:	50                   	push   %eax
  800788:	56                   	push   %esi
  800789:	e8 1e 03 00 00       	call   800aac <strnlen>
  80078e:	83 c4 10             	add    $0x10,%esp
  800791:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800794:	eb 16                	jmp    8007ac <vprintfmt+0x1dd>
					putch(padc, putdat);
  800796:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80079a:	83 ec 08             	sub    $0x8,%esp
  80079d:	ff 75 0c             	pushl  0xc(%ebp)
  8007a0:	50                   	push   %eax
  8007a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a4:	ff d0                	call   *%eax
  8007a6:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007a9:	ff 4d e4             	decl   -0x1c(%ebp)
  8007ac:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007b0:	7f e4                	jg     800796 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007b2:	eb 34                	jmp    8007e8 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8007b4:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8007b8:	74 1c                	je     8007d6 <vprintfmt+0x207>
  8007ba:	83 fb 1f             	cmp    $0x1f,%ebx
  8007bd:	7e 05                	jle    8007c4 <vprintfmt+0x1f5>
  8007bf:	83 fb 7e             	cmp    $0x7e,%ebx
  8007c2:	7e 12                	jle    8007d6 <vprintfmt+0x207>
					putch('?', putdat);
  8007c4:	83 ec 08             	sub    $0x8,%esp
  8007c7:	ff 75 0c             	pushl  0xc(%ebp)
  8007ca:	6a 3f                	push   $0x3f
  8007cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cf:	ff d0                	call   *%eax
  8007d1:	83 c4 10             	add    $0x10,%esp
  8007d4:	eb 0f                	jmp    8007e5 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8007d6:	83 ec 08             	sub    $0x8,%esp
  8007d9:	ff 75 0c             	pushl  0xc(%ebp)
  8007dc:	53                   	push   %ebx
  8007dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e0:	ff d0                	call   *%eax
  8007e2:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007e5:	ff 4d e4             	decl   -0x1c(%ebp)
  8007e8:	89 f0                	mov    %esi,%eax
  8007ea:	8d 70 01             	lea    0x1(%eax),%esi
  8007ed:	8a 00                	mov    (%eax),%al
  8007ef:	0f be d8             	movsbl %al,%ebx
  8007f2:	85 db                	test   %ebx,%ebx
  8007f4:	74 24                	je     80081a <vprintfmt+0x24b>
  8007f6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007fa:	78 b8                	js     8007b4 <vprintfmt+0x1e5>
  8007fc:	ff 4d e0             	decl   -0x20(%ebp)
  8007ff:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800803:	79 af                	jns    8007b4 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800805:	eb 13                	jmp    80081a <vprintfmt+0x24b>
				putch(' ', putdat);
  800807:	83 ec 08             	sub    $0x8,%esp
  80080a:	ff 75 0c             	pushl  0xc(%ebp)
  80080d:	6a 20                	push   $0x20
  80080f:	8b 45 08             	mov    0x8(%ebp),%eax
  800812:	ff d0                	call   *%eax
  800814:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800817:	ff 4d e4             	decl   -0x1c(%ebp)
  80081a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80081e:	7f e7                	jg     800807 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800820:	e9 78 01 00 00       	jmp    80099d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800825:	83 ec 08             	sub    $0x8,%esp
  800828:	ff 75 e8             	pushl  -0x18(%ebp)
  80082b:	8d 45 14             	lea    0x14(%ebp),%eax
  80082e:	50                   	push   %eax
  80082f:	e8 3c fd ff ff       	call   800570 <getint>
  800834:	83 c4 10             	add    $0x10,%esp
  800837:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80083a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80083d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800840:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800843:	85 d2                	test   %edx,%edx
  800845:	79 23                	jns    80086a <vprintfmt+0x29b>
				putch('-', putdat);
  800847:	83 ec 08             	sub    $0x8,%esp
  80084a:	ff 75 0c             	pushl  0xc(%ebp)
  80084d:	6a 2d                	push   $0x2d
  80084f:	8b 45 08             	mov    0x8(%ebp),%eax
  800852:	ff d0                	call   *%eax
  800854:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800857:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80085a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80085d:	f7 d8                	neg    %eax
  80085f:	83 d2 00             	adc    $0x0,%edx
  800862:	f7 da                	neg    %edx
  800864:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800867:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80086a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800871:	e9 bc 00 00 00       	jmp    800932 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800876:	83 ec 08             	sub    $0x8,%esp
  800879:	ff 75 e8             	pushl  -0x18(%ebp)
  80087c:	8d 45 14             	lea    0x14(%ebp),%eax
  80087f:	50                   	push   %eax
  800880:	e8 84 fc ff ff       	call   800509 <getuint>
  800885:	83 c4 10             	add    $0x10,%esp
  800888:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80088b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80088e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800895:	e9 98 00 00 00       	jmp    800932 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80089a:	83 ec 08             	sub    $0x8,%esp
  80089d:	ff 75 0c             	pushl  0xc(%ebp)
  8008a0:	6a 58                	push   $0x58
  8008a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a5:	ff d0                	call   *%eax
  8008a7:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008aa:	83 ec 08             	sub    $0x8,%esp
  8008ad:	ff 75 0c             	pushl  0xc(%ebp)
  8008b0:	6a 58                	push   $0x58
  8008b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b5:	ff d0                	call   *%eax
  8008b7:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008ba:	83 ec 08             	sub    $0x8,%esp
  8008bd:	ff 75 0c             	pushl  0xc(%ebp)
  8008c0:	6a 58                	push   $0x58
  8008c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c5:	ff d0                	call   *%eax
  8008c7:	83 c4 10             	add    $0x10,%esp
			break;
  8008ca:	e9 ce 00 00 00       	jmp    80099d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008cf:	83 ec 08             	sub    $0x8,%esp
  8008d2:	ff 75 0c             	pushl  0xc(%ebp)
  8008d5:	6a 30                	push   $0x30
  8008d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008da:	ff d0                	call   *%eax
  8008dc:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8008df:	83 ec 08             	sub    $0x8,%esp
  8008e2:	ff 75 0c             	pushl  0xc(%ebp)
  8008e5:	6a 78                	push   $0x78
  8008e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ea:	ff d0                	call   *%eax
  8008ec:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8008ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f2:	83 c0 04             	add    $0x4,%eax
  8008f5:	89 45 14             	mov    %eax,0x14(%ebp)
  8008f8:	8b 45 14             	mov    0x14(%ebp),%eax
  8008fb:	83 e8 04             	sub    $0x4,%eax
  8008fe:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800900:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800903:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80090a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800911:	eb 1f                	jmp    800932 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800913:	83 ec 08             	sub    $0x8,%esp
  800916:	ff 75 e8             	pushl  -0x18(%ebp)
  800919:	8d 45 14             	lea    0x14(%ebp),%eax
  80091c:	50                   	push   %eax
  80091d:	e8 e7 fb ff ff       	call   800509 <getuint>
  800922:	83 c4 10             	add    $0x10,%esp
  800925:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800928:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80092b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800932:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800936:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800939:	83 ec 04             	sub    $0x4,%esp
  80093c:	52                   	push   %edx
  80093d:	ff 75 e4             	pushl  -0x1c(%ebp)
  800940:	50                   	push   %eax
  800941:	ff 75 f4             	pushl  -0xc(%ebp)
  800944:	ff 75 f0             	pushl  -0x10(%ebp)
  800947:	ff 75 0c             	pushl  0xc(%ebp)
  80094a:	ff 75 08             	pushl  0x8(%ebp)
  80094d:	e8 00 fb ff ff       	call   800452 <printnum>
  800952:	83 c4 20             	add    $0x20,%esp
			break;
  800955:	eb 46                	jmp    80099d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800957:	83 ec 08             	sub    $0x8,%esp
  80095a:	ff 75 0c             	pushl  0xc(%ebp)
  80095d:	53                   	push   %ebx
  80095e:	8b 45 08             	mov    0x8(%ebp),%eax
  800961:	ff d0                	call   *%eax
  800963:	83 c4 10             	add    $0x10,%esp
			break;
  800966:	eb 35                	jmp    80099d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800968:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  80096f:	eb 2c                	jmp    80099d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800971:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800978:	eb 23                	jmp    80099d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80097a:	83 ec 08             	sub    $0x8,%esp
  80097d:	ff 75 0c             	pushl  0xc(%ebp)
  800980:	6a 25                	push   $0x25
  800982:	8b 45 08             	mov    0x8(%ebp),%eax
  800985:	ff d0                	call   *%eax
  800987:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80098a:	ff 4d 10             	decl   0x10(%ebp)
  80098d:	eb 03                	jmp    800992 <vprintfmt+0x3c3>
  80098f:	ff 4d 10             	decl   0x10(%ebp)
  800992:	8b 45 10             	mov    0x10(%ebp),%eax
  800995:	48                   	dec    %eax
  800996:	8a 00                	mov    (%eax),%al
  800998:	3c 25                	cmp    $0x25,%al
  80099a:	75 f3                	jne    80098f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80099c:	90                   	nop
		}
	}
  80099d:	e9 35 fc ff ff       	jmp    8005d7 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009a2:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009a3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009a6:	5b                   	pop    %ebx
  8009a7:	5e                   	pop    %esi
  8009a8:	5d                   	pop    %ebp
  8009a9:	c3                   	ret    

008009aa <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8009aa:	55                   	push   %ebp
  8009ab:	89 e5                	mov    %esp,%ebp
  8009ad:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8009b0:	8d 45 10             	lea    0x10(%ebp),%eax
  8009b3:	83 c0 04             	add    $0x4,%eax
  8009b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8009b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8009bc:	ff 75 f4             	pushl  -0xc(%ebp)
  8009bf:	50                   	push   %eax
  8009c0:	ff 75 0c             	pushl  0xc(%ebp)
  8009c3:	ff 75 08             	pushl  0x8(%ebp)
  8009c6:	e8 04 fc ff ff       	call   8005cf <vprintfmt>
  8009cb:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009ce:	90                   	nop
  8009cf:	c9                   	leave  
  8009d0:	c3                   	ret    

008009d1 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009d1:	55                   	push   %ebp
  8009d2:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8009d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009d7:	8b 40 08             	mov    0x8(%eax),%eax
  8009da:	8d 50 01             	lea    0x1(%eax),%edx
  8009dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009e0:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8009e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009e6:	8b 10                	mov    (%eax),%edx
  8009e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009eb:	8b 40 04             	mov    0x4(%eax),%eax
  8009ee:	39 c2                	cmp    %eax,%edx
  8009f0:	73 12                	jae    800a04 <sprintputch+0x33>
		*b->buf++ = ch;
  8009f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009f5:	8b 00                	mov    (%eax),%eax
  8009f7:	8d 48 01             	lea    0x1(%eax),%ecx
  8009fa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009fd:	89 0a                	mov    %ecx,(%edx)
  8009ff:	8b 55 08             	mov    0x8(%ebp),%edx
  800a02:	88 10                	mov    %dl,(%eax)
}
  800a04:	90                   	nop
  800a05:	5d                   	pop    %ebp
  800a06:	c3                   	ret    

00800a07 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a07:	55                   	push   %ebp
  800a08:	89 e5                	mov    %esp,%ebp
  800a0a:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a10:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a13:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a16:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a19:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1c:	01 d0                	add    %edx,%eax
  800a1e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a21:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a28:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a2c:	74 06                	je     800a34 <vsnprintf+0x2d>
  800a2e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a32:	7f 07                	jg     800a3b <vsnprintf+0x34>
		return -E_INVAL;
  800a34:	b8 03 00 00 00       	mov    $0x3,%eax
  800a39:	eb 20                	jmp    800a5b <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a3b:	ff 75 14             	pushl  0x14(%ebp)
  800a3e:	ff 75 10             	pushl  0x10(%ebp)
  800a41:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a44:	50                   	push   %eax
  800a45:	68 d1 09 80 00       	push   $0x8009d1
  800a4a:	e8 80 fb ff ff       	call   8005cf <vprintfmt>
  800a4f:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a52:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a55:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a58:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a5b:	c9                   	leave  
  800a5c:	c3                   	ret    

00800a5d <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a5d:	55                   	push   %ebp
  800a5e:	89 e5                	mov    %esp,%ebp
  800a60:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a63:	8d 45 10             	lea    0x10(%ebp),%eax
  800a66:	83 c0 04             	add    $0x4,%eax
  800a69:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a6c:	8b 45 10             	mov    0x10(%ebp),%eax
  800a6f:	ff 75 f4             	pushl  -0xc(%ebp)
  800a72:	50                   	push   %eax
  800a73:	ff 75 0c             	pushl  0xc(%ebp)
  800a76:	ff 75 08             	pushl  0x8(%ebp)
  800a79:	e8 89 ff ff ff       	call   800a07 <vsnprintf>
  800a7e:	83 c4 10             	add    $0x10,%esp
  800a81:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800a84:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800a87:	c9                   	leave  
  800a88:	c3                   	ret    

00800a89 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800a89:	55                   	push   %ebp
  800a8a:	89 e5                	mov    %esp,%ebp
  800a8c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800a8f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800a96:	eb 06                	jmp    800a9e <strlen+0x15>
		n++;
  800a98:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800a9b:	ff 45 08             	incl   0x8(%ebp)
  800a9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa1:	8a 00                	mov    (%eax),%al
  800aa3:	84 c0                	test   %al,%al
  800aa5:	75 f1                	jne    800a98 <strlen+0xf>
		n++;
	return n;
  800aa7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800aaa:	c9                   	leave  
  800aab:	c3                   	ret    

00800aac <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800aac:	55                   	push   %ebp
  800aad:	89 e5                	mov    %esp,%ebp
  800aaf:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ab2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ab9:	eb 09                	jmp    800ac4 <strnlen+0x18>
		n++;
  800abb:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800abe:	ff 45 08             	incl   0x8(%ebp)
  800ac1:	ff 4d 0c             	decl   0xc(%ebp)
  800ac4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ac8:	74 09                	je     800ad3 <strnlen+0x27>
  800aca:	8b 45 08             	mov    0x8(%ebp),%eax
  800acd:	8a 00                	mov    (%eax),%al
  800acf:	84 c0                	test   %al,%al
  800ad1:	75 e8                	jne    800abb <strnlen+0xf>
		n++;
	return n;
  800ad3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ad6:	c9                   	leave  
  800ad7:	c3                   	ret    

00800ad8 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ad8:	55                   	push   %ebp
  800ad9:	89 e5                	mov    %esp,%ebp
  800adb:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ade:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ae4:	90                   	nop
  800ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae8:	8d 50 01             	lea    0x1(%eax),%edx
  800aeb:	89 55 08             	mov    %edx,0x8(%ebp)
  800aee:	8b 55 0c             	mov    0xc(%ebp),%edx
  800af1:	8d 4a 01             	lea    0x1(%edx),%ecx
  800af4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800af7:	8a 12                	mov    (%edx),%dl
  800af9:	88 10                	mov    %dl,(%eax)
  800afb:	8a 00                	mov    (%eax),%al
  800afd:	84 c0                	test   %al,%al
  800aff:	75 e4                	jne    800ae5 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b01:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b04:	c9                   	leave  
  800b05:	c3                   	ret    

00800b06 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b06:	55                   	push   %ebp
  800b07:	89 e5                	mov    %esp,%ebp
  800b09:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b12:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b19:	eb 1f                	jmp    800b3a <strncpy+0x34>
		*dst++ = *src;
  800b1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1e:	8d 50 01             	lea    0x1(%eax),%edx
  800b21:	89 55 08             	mov    %edx,0x8(%ebp)
  800b24:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b27:	8a 12                	mov    (%edx),%dl
  800b29:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b2e:	8a 00                	mov    (%eax),%al
  800b30:	84 c0                	test   %al,%al
  800b32:	74 03                	je     800b37 <strncpy+0x31>
			src++;
  800b34:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b37:	ff 45 fc             	incl   -0x4(%ebp)
  800b3a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b3d:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b40:	72 d9                	jb     800b1b <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b42:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b45:	c9                   	leave  
  800b46:	c3                   	ret    

00800b47 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b47:	55                   	push   %ebp
  800b48:	89 e5                	mov    %esp,%ebp
  800b4a:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b50:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b53:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b57:	74 30                	je     800b89 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b59:	eb 16                	jmp    800b71 <strlcpy+0x2a>
			*dst++ = *src++;
  800b5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5e:	8d 50 01             	lea    0x1(%eax),%edx
  800b61:	89 55 08             	mov    %edx,0x8(%ebp)
  800b64:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b67:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b6a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b6d:	8a 12                	mov    (%edx),%dl
  800b6f:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b71:	ff 4d 10             	decl   0x10(%ebp)
  800b74:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b78:	74 09                	je     800b83 <strlcpy+0x3c>
  800b7a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b7d:	8a 00                	mov    (%eax),%al
  800b7f:	84 c0                	test   %al,%al
  800b81:	75 d8                	jne    800b5b <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800b83:	8b 45 08             	mov    0x8(%ebp),%eax
  800b86:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800b89:	8b 55 08             	mov    0x8(%ebp),%edx
  800b8c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b8f:	29 c2                	sub    %eax,%edx
  800b91:	89 d0                	mov    %edx,%eax
}
  800b93:	c9                   	leave  
  800b94:	c3                   	ret    

00800b95 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800b95:	55                   	push   %ebp
  800b96:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800b98:	eb 06                	jmp    800ba0 <strcmp+0xb>
		p++, q++;
  800b9a:	ff 45 08             	incl   0x8(%ebp)
  800b9d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ba0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba3:	8a 00                	mov    (%eax),%al
  800ba5:	84 c0                	test   %al,%al
  800ba7:	74 0e                	je     800bb7 <strcmp+0x22>
  800ba9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bac:	8a 10                	mov    (%eax),%dl
  800bae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb1:	8a 00                	mov    (%eax),%al
  800bb3:	38 c2                	cmp    %al,%dl
  800bb5:	74 e3                	je     800b9a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800bb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bba:	8a 00                	mov    (%eax),%al
  800bbc:	0f b6 d0             	movzbl %al,%edx
  800bbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc2:	8a 00                	mov    (%eax),%al
  800bc4:	0f b6 c0             	movzbl %al,%eax
  800bc7:	29 c2                	sub    %eax,%edx
  800bc9:	89 d0                	mov    %edx,%eax
}
  800bcb:	5d                   	pop    %ebp
  800bcc:	c3                   	ret    

00800bcd <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800bcd:	55                   	push   %ebp
  800bce:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800bd0:	eb 09                	jmp    800bdb <strncmp+0xe>
		n--, p++, q++;
  800bd2:	ff 4d 10             	decl   0x10(%ebp)
  800bd5:	ff 45 08             	incl   0x8(%ebp)
  800bd8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800bdb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bdf:	74 17                	je     800bf8 <strncmp+0x2b>
  800be1:	8b 45 08             	mov    0x8(%ebp),%eax
  800be4:	8a 00                	mov    (%eax),%al
  800be6:	84 c0                	test   %al,%al
  800be8:	74 0e                	je     800bf8 <strncmp+0x2b>
  800bea:	8b 45 08             	mov    0x8(%ebp),%eax
  800bed:	8a 10                	mov    (%eax),%dl
  800bef:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf2:	8a 00                	mov    (%eax),%al
  800bf4:	38 c2                	cmp    %al,%dl
  800bf6:	74 da                	je     800bd2 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800bf8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bfc:	75 07                	jne    800c05 <strncmp+0x38>
		return 0;
  800bfe:	b8 00 00 00 00       	mov    $0x0,%eax
  800c03:	eb 14                	jmp    800c19 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c05:	8b 45 08             	mov    0x8(%ebp),%eax
  800c08:	8a 00                	mov    (%eax),%al
  800c0a:	0f b6 d0             	movzbl %al,%edx
  800c0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c10:	8a 00                	mov    (%eax),%al
  800c12:	0f b6 c0             	movzbl %al,%eax
  800c15:	29 c2                	sub    %eax,%edx
  800c17:	89 d0                	mov    %edx,%eax
}
  800c19:	5d                   	pop    %ebp
  800c1a:	c3                   	ret    

00800c1b <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c1b:	55                   	push   %ebp
  800c1c:	89 e5                	mov    %esp,%ebp
  800c1e:	83 ec 04             	sub    $0x4,%esp
  800c21:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c24:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c27:	eb 12                	jmp    800c3b <strchr+0x20>
		if (*s == c)
  800c29:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2c:	8a 00                	mov    (%eax),%al
  800c2e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c31:	75 05                	jne    800c38 <strchr+0x1d>
			return (char *) s;
  800c33:	8b 45 08             	mov    0x8(%ebp),%eax
  800c36:	eb 11                	jmp    800c49 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c38:	ff 45 08             	incl   0x8(%ebp)
  800c3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3e:	8a 00                	mov    (%eax),%al
  800c40:	84 c0                	test   %al,%al
  800c42:	75 e5                	jne    800c29 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c44:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c49:	c9                   	leave  
  800c4a:	c3                   	ret    

00800c4b <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c4b:	55                   	push   %ebp
  800c4c:	89 e5                	mov    %esp,%ebp
  800c4e:	83 ec 04             	sub    $0x4,%esp
  800c51:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c54:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c57:	eb 0d                	jmp    800c66 <strfind+0x1b>
		if (*s == c)
  800c59:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5c:	8a 00                	mov    (%eax),%al
  800c5e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c61:	74 0e                	je     800c71 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c63:	ff 45 08             	incl   0x8(%ebp)
  800c66:	8b 45 08             	mov    0x8(%ebp),%eax
  800c69:	8a 00                	mov    (%eax),%al
  800c6b:	84 c0                	test   %al,%al
  800c6d:	75 ea                	jne    800c59 <strfind+0xe>
  800c6f:	eb 01                	jmp    800c72 <strfind+0x27>
		if (*s == c)
			break;
  800c71:	90                   	nop
	return (char *) s;
  800c72:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c75:	c9                   	leave  
  800c76:	c3                   	ret    

00800c77 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800c77:	55                   	push   %ebp
  800c78:	89 e5                	mov    %esp,%ebp
  800c7a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800c7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c80:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800c83:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800c87:	76 63                	jbe    800cec <memset+0x75>
		uint64 data_block = c;
  800c89:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8c:	99                   	cltd   
  800c8d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c90:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800c93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c96:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c99:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800c9d:	c1 e0 08             	shl    $0x8,%eax
  800ca0:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ca3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ca6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ca9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cac:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800cb0:	c1 e0 10             	shl    $0x10,%eax
  800cb3:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cb6:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800cb9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cbc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cbf:	89 c2                	mov    %eax,%edx
  800cc1:	b8 00 00 00 00       	mov    $0x0,%eax
  800cc6:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cc9:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800ccc:	eb 18                	jmp    800ce6 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800cce:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800cd1:	8d 41 08             	lea    0x8(%ecx),%eax
  800cd4:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800cd7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cda:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cdd:	89 01                	mov    %eax,(%ecx)
  800cdf:	89 51 04             	mov    %edx,0x4(%ecx)
  800ce2:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ce6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800cea:	77 e2                	ja     800cce <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800cec:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cf0:	74 23                	je     800d15 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800cf2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800cf5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800cf8:	eb 0e                	jmp    800d08 <memset+0x91>
			*p8++ = (uint8)c;
  800cfa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800cfd:	8d 50 01             	lea    0x1(%eax),%edx
  800d00:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d03:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d06:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d08:	8b 45 10             	mov    0x10(%ebp),%eax
  800d0b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d0e:	89 55 10             	mov    %edx,0x10(%ebp)
  800d11:	85 c0                	test   %eax,%eax
  800d13:	75 e5                	jne    800cfa <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d15:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d18:	c9                   	leave  
  800d19:	c3                   	ret    

00800d1a <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d1a:	55                   	push   %ebp
  800d1b:	89 e5                	mov    %esp,%ebp
  800d1d:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d20:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d23:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d26:	8b 45 08             	mov    0x8(%ebp),%eax
  800d29:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d2c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d30:	76 24                	jbe    800d56 <memcpy+0x3c>
		while(n >= 8){
  800d32:	eb 1c                	jmp    800d50 <memcpy+0x36>
			*d64 = *s64;
  800d34:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d37:	8b 50 04             	mov    0x4(%eax),%edx
  800d3a:	8b 00                	mov    (%eax),%eax
  800d3c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d3f:	89 01                	mov    %eax,(%ecx)
  800d41:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d44:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d48:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d4c:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d50:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d54:	77 de                	ja     800d34 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d56:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d5a:	74 31                	je     800d8d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d5c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d5f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d62:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d65:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d68:	eb 16                	jmp    800d80 <memcpy+0x66>
			*d8++ = *s8++;
  800d6a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d6d:	8d 50 01             	lea    0x1(%eax),%edx
  800d70:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d73:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d76:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d79:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800d7c:	8a 12                	mov    (%edx),%dl
  800d7e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800d80:	8b 45 10             	mov    0x10(%ebp),%eax
  800d83:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d86:	89 55 10             	mov    %edx,0x10(%ebp)
  800d89:	85 c0                	test   %eax,%eax
  800d8b:	75 dd                	jne    800d6a <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800d8d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d90:	c9                   	leave  
  800d91:	c3                   	ret    

00800d92 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800d92:	55                   	push   %ebp
  800d93:	89 e5                	mov    %esp,%ebp
  800d95:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800d98:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800d9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800da1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800da4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800da7:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800daa:	73 50                	jae    800dfc <memmove+0x6a>
  800dac:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800daf:	8b 45 10             	mov    0x10(%ebp),%eax
  800db2:	01 d0                	add    %edx,%eax
  800db4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800db7:	76 43                	jbe    800dfc <memmove+0x6a>
		s += n;
  800db9:	8b 45 10             	mov    0x10(%ebp),%eax
  800dbc:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800dbf:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc2:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800dc5:	eb 10                	jmp    800dd7 <memmove+0x45>
			*--d = *--s;
  800dc7:	ff 4d f8             	decl   -0x8(%ebp)
  800dca:	ff 4d fc             	decl   -0x4(%ebp)
  800dcd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd0:	8a 10                	mov    (%eax),%dl
  800dd2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dd5:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800dd7:	8b 45 10             	mov    0x10(%ebp),%eax
  800dda:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ddd:	89 55 10             	mov    %edx,0x10(%ebp)
  800de0:	85 c0                	test   %eax,%eax
  800de2:	75 e3                	jne    800dc7 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800de4:	eb 23                	jmp    800e09 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800de6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800de9:	8d 50 01             	lea    0x1(%eax),%edx
  800dec:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800def:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800df2:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df5:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800df8:	8a 12                	mov    (%edx),%dl
  800dfa:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800dfc:	8b 45 10             	mov    0x10(%ebp),%eax
  800dff:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e02:	89 55 10             	mov    %edx,0x10(%ebp)
  800e05:	85 c0                	test   %eax,%eax
  800e07:	75 dd                	jne    800de6 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e09:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e0c:	c9                   	leave  
  800e0d:	c3                   	ret    

00800e0e <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e0e:	55                   	push   %ebp
  800e0f:	89 e5                	mov    %esp,%ebp
  800e11:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e14:	8b 45 08             	mov    0x8(%ebp),%eax
  800e17:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1d:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e20:	eb 2a                	jmp    800e4c <memcmp+0x3e>
		if (*s1 != *s2)
  800e22:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e25:	8a 10                	mov    (%eax),%dl
  800e27:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e2a:	8a 00                	mov    (%eax),%al
  800e2c:	38 c2                	cmp    %al,%dl
  800e2e:	74 16                	je     800e46 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e30:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e33:	8a 00                	mov    (%eax),%al
  800e35:	0f b6 d0             	movzbl %al,%edx
  800e38:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e3b:	8a 00                	mov    (%eax),%al
  800e3d:	0f b6 c0             	movzbl %al,%eax
  800e40:	29 c2                	sub    %eax,%edx
  800e42:	89 d0                	mov    %edx,%eax
  800e44:	eb 18                	jmp    800e5e <memcmp+0x50>
		s1++, s2++;
  800e46:	ff 45 fc             	incl   -0x4(%ebp)
  800e49:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e4c:	8b 45 10             	mov    0x10(%ebp),%eax
  800e4f:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e52:	89 55 10             	mov    %edx,0x10(%ebp)
  800e55:	85 c0                	test   %eax,%eax
  800e57:	75 c9                	jne    800e22 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e59:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e5e:	c9                   	leave  
  800e5f:	c3                   	ret    

00800e60 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e60:	55                   	push   %ebp
  800e61:	89 e5                	mov    %esp,%ebp
  800e63:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e66:	8b 55 08             	mov    0x8(%ebp),%edx
  800e69:	8b 45 10             	mov    0x10(%ebp),%eax
  800e6c:	01 d0                	add    %edx,%eax
  800e6e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e71:	eb 15                	jmp    800e88 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e73:	8b 45 08             	mov    0x8(%ebp),%eax
  800e76:	8a 00                	mov    (%eax),%al
  800e78:	0f b6 d0             	movzbl %al,%edx
  800e7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7e:	0f b6 c0             	movzbl %al,%eax
  800e81:	39 c2                	cmp    %eax,%edx
  800e83:	74 0d                	je     800e92 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800e85:	ff 45 08             	incl   0x8(%ebp)
  800e88:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800e8e:	72 e3                	jb     800e73 <memfind+0x13>
  800e90:	eb 01                	jmp    800e93 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800e92:	90                   	nop
	return (void *) s;
  800e93:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e96:	c9                   	leave  
  800e97:	c3                   	ret    

00800e98 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800e98:	55                   	push   %ebp
  800e99:	89 e5                	mov    %esp,%ebp
  800e9b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800e9e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800ea5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eac:	eb 03                	jmp    800eb1 <strtol+0x19>
		s++;
  800eae:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb4:	8a 00                	mov    (%eax),%al
  800eb6:	3c 20                	cmp    $0x20,%al
  800eb8:	74 f4                	je     800eae <strtol+0x16>
  800eba:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebd:	8a 00                	mov    (%eax),%al
  800ebf:	3c 09                	cmp    $0x9,%al
  800ec1:	74 eb                	je     800eae <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800ec3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec6:	8a 00                	mov    (%eax),%al
  800ec8:	3c 2b                	cmp    $0x2b,%al
  800eca:	75 05                	jne    800ed1 <strtol+0x39>
		s++;
  800ecc:	ff 45 08             	incl   0x8(%ebp)
  800ecf:	eb 13                	jmp    800ee4 <strtol+0x4c>
	else if (*s == '-')
  800ed1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed4:	8a 00                	mov    (%eax),%al
  800ed6:	3c 2d                	cmp    $0x2d,%al
  800ed8:	75 0a                	jne    800ee4 <strtol+0x4c>
		s++, neg = 1;
  800eda:	ff 45 08             	incl   0x8(%ebp)
  800edd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800ee4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee8:	74 06                	je     800ef0 <strtol+0x58>
  800eea:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800eee:	75 20                	jne    800f10 <strtol+0x78>
  800ef0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef3:	8a 00                	mov    (%eax),%al
  800ef5:	3c 30                	cmp    $0x30,%al
  800ef7:	75 17                	jne    800f10 <strtol+0x78>
  800ef9:	8b 45 08             	mov    0x8(%ebp),%eax
  800efc:	40                   	inc    %eax
  800efd:	8a 00                	mov    (%eax),%al
  800eff:	3c 78                	cmp    $0x78,%al
  800f01:	75 0d                	jne    800f10 <strtol+0x78>
		s += 2, base = 16;
  800f03:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f07:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f0e:	eb 28                	jmp    800f38 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f10:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f14:	75 15                	jne    800f2b <strtol+0x93>
  800f16:	8b 45 08             	mov    0x8(%ebp),%eax
  800f19:	8a 00                	mov    (%eax),%al
  800f1b:	3c 30                	cmp    $0x30,%al
  800f1d:	75 0c                	jne    800f2b <strtol+0x93>
		s++, base = 8;
  800f1f:	ff 45 08             	incl   0x8(%ebp)
  800f22:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f29:	eb 0d                	jmp    800f38 <strtol+0xa0>
	else if (base == 0)
  800f2b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f2f:	75 07                	jne    800f38 <strtol+0xa0>
		base = 10;
  800f31:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f38:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3b:	8a 00                	mov    (%eax),%al
  800f3d:	3c 2f                	cmp    $0x2f,%al
  800f3f:	7e 19                	jle    800f5a <strtol+0xc2>
  800f41:	8b 45 08             	mov    0x8(%ebp),%eax
  800f44:	8a 00                	mov    (%eax),%al
  800f46:	3c 39                	cmp    $0x39,%al
  800f48:	7f 10                	jg     800f5a <strtol+0xc2>
			dig = *s - '0';
  800f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4d:	8a 00                	mov    (%eax),%al
  800f4f:	0f be c0             	movsbl %al,%eax
  800f52:	83 e8 30             	sub    $0x30,%eax
  800f55:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f58:	eb 42                	jmp    800f9c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5d:	8a 00                	mov    (%eax),%al
  800f5f:	3c 60                	cmp    $0x60,%al
  800f61:	7e 19                	jle    800f7c <strtol+0xe4>
  800f63:	8b 45 08             	mov    0x8(%ebp),%eax
  800f66:	8a 00                	mov    (%eax),%al
  800f68:	3c 7a                	cmp    $0x7a,%al
  800f6a:	7f 10                	jg     800f7c <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6f:	8a 00                	mov    (%eax),%al
  800f71:	0f be c0             	movsbl %al,%eax
  800f74:	83 e8 57             	sub    $0x57,%eax
  800f77:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f7a:	eb 20                	jmp    800f9c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7f:	8a 00                	mov    (%eax),%al
  800f81:	3c 40                	cmp    $0x40,%al
  800f83:	7e 39                	jle    800fbe <strtol+0x126>
  800f85:	8b 45 08             	mov    0x8(%ebp),%eax
  800f88:	8a 00                	mov    (%eax),%al
  800f8a:	3c 5a                	cmp    $0x5a,%al
  800f8c:	7f 30                	jg     800fbe <strtol+0x126>
			dig = *s - 'A' + 10;
  800f8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f91:	8a 00                	mov    (%eax),%al
  800f93:	0f be c0             	movsbl %al,%eax
  800f96:	83 e8 37             	sub    $0x37,%eax
  800f99:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800f9c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800f9f:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fa2:	7d 19                	jge    800fbd <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800fa4:	ff 45 08             	incl   0x8(%ebp)
  800fa7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800faa:	0f af 45 10          	imul   0x10(%ebp),%eax
  800fae:	89 c2                	mov    %eax,%edx
  800fb0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fb3:	01 d0                	add    %edx,%eax
  800fb5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800fb8:	e9 7b ff ff ff       	jmp    800f38 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800fbd:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fbe:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fc2:	74 08                	je     800fcc <strtol+0x134>
		*endptr = (char *) s;
  800fc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc7:	8b 55 08             	mov    0x8(%ebp),%edx
  800fca:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800fcc:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800fd0:	74 07                	je     800fd9 <strtol+0x141>
  800fd2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd5:	f7 d8                	neg    %eax
  800fd7:	eb 03                	jmp    800fdc <strtol+0x144>
  800fd9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fdc:	c9                   	leave  
  800fdd:	c3                   	ret    

00800fde <ltostr>:

void
ltostr(long value, char *str)
{
  800fde:	55                   	push   %ebp
  800fdf:	89 e5                	mov    %esp,%ebp
  800fe1:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800fe4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  800feb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  800ff2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ff6:	79 13                	jns    80100b <ltostr+0x2d>
	{
		neg = 1;
  800ff8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  800fff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801002:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801005:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801008:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80100b:	8b 45 08             	mov    0x8(%ebp),%eax
  80100e:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801013:	99                   	cltd   
  801014:	f7 f9                	idiv   %ecx
  801016:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801019:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101c:	8d 50 01             	lea    0x1(%eax),%edx
  80101f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801022:	89 c2                	mov    %eax,%edx
  801024:	8b 45 0c             	mov    0xc(%ebp),%eax
  801027:	01 d0                	add    %edx,%eax
  801029:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80102c:	83 c2 30             	add    $0x30,%edx
  80102f:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801031:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801034:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801039:	f7 e9                	imul   %ecx
  80103b:	c1 fa 02             	sar    $0x2,%edx
  80103e:	89 c8                	mov    %ecx,%eax
  801040:	c1 f8 1f             	sar    $0x1f,%eax
  801043:	29 c2                	sub    %eax,%edx
  801045:	89 d0                	mov    %edx,%eax
  801047:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80104a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80104e:	75 bb                	jne    80100b <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801050:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801057:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105a:	48                   	dec    %eax
  80105b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80105e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801062:	74 3d                	je     8010a1 <ltostr+0xc3>
		start = 1 ;
  801064:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80106b:	eb 34                	jmp    8010a1 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80106d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801070:	8b 45 0c             	mov    0xc(%ebp),%eax
  801073:	01 d0                	add    %edx,%eax
  801075:	8a 00                	mov    (%eax),%al
  801077:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80107a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801080:	01 c2                	add    %eax,%edx
  801082:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801085:	8b 45 0c             	mov    0xc(%ebp),%eax
  801088:	01 c8                	add    %ecx,%eax
  80108a:	8a 00                	mov    (%eax),%al
  80108c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80108e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801091:	8b 45 0c             	mov    0xc(%ebp),%eax
  801094:	01 c2                	add    %eax,%edx
  801096:	8a 45 eb             	mov    -0x15(%ebp),%al
  801099:	88 02                	mov    %al,(%edx)
		start++ ;
  80109b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80109e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010a4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010a7:	7c c4                	jl     80106d <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010a9:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8010ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010af:	01 d0                	add    %edx,%eax
  8010b1:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8010b4:	90                   	nop
  8010b5:	c9                   	leave  
  8010b6:	c3                   	ret    

008010b7 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010b7:	55                   	push   %ebp
  8010b8:	89 e5                	mov    %esp,%ebp
  8010ba:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010bd:	ff 75 08             	pushl  0x8(%ebp)
  8010c0:	e8 c4 f9 ff ff       	call   800a89 <strlen>
  8010c5:	83 c4 04             	add    $0x4,%esp
  8010c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010cb:	ff 75 0c             	pushl  0xc(%ebp)
  8010ce:	e8 b6 f9 ff ff       	call   800a89 <strlen>
  8010d3:	83 c4 04             	add    $0x4,%esp
  8010d6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8010d9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8010e0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8010e7:	eb 17                	jmp    801100 <strcconcat+0x49>
		final[s] = str1[s] ;
  8010e9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ef:	01 c2                	add    %eax,%edx
  8010f1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f7:	01 c8                	add    %ecx,%eax
  8010f9:	8a 00                	mov    (%eax),%al
  8010fb:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8010fd:	ff 45 fc             	incl   -0x4(%ebp)
  801100:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801103:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801106:	7c e1                	jl     8010e9 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801108:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80110f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801116:	eb 1f                	jmp    801137 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801118:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80111b:	8d 50 01             	lea    0x1(%eax),%edx
  80111e:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801121:	89 c2                	mov    %eax,%edx
  801123:	8b 45 10             	mov    0x10(%ebp),%eax
  801126:	01 c2                	add    %eax,%edx
  801128:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80112b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80112e:	01 c8                	add    %ecx,%eax
  801130:	8a 00                	mov    (%eax),%al
  801132:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801134:	ff 45 f8             	incl   -0x8(%ebp)
  801137:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80113d:	7c d9                	jl     801118 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80113f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801142:	8b 45 10             	mov    0x10(%ebp),%eax
  801145:	01 d0                	add    %edx,%eax
  801147:	c6 00 00             	movb   $0x0,(%eax)
}
  80114a:	90                   	nop
  80114b:	c9                   	leave  
  80114c:	c3                   	ret    

0080114d <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80114d:	55                   	push   %ebp
  80114e:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801150:	8b 45 14             	mov    0x14(%ebp),%eax
  801153:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801159:	8b 45 14             	mov    0x14(%ebp),%eax
  80115c:	8b 00                	mov    (%eax),%eax
  80115e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801165:	8b 45 10             	mov    0x10(%ebp),%eax
  801168:	01 d0                	add    %edx,%eax
  80116a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801170:	eb 0c                	jmp    80117e <strsplit+0x31>
			*string++ = 0;
  801172:	8b 45 08             	mov    0x8(%ebp),%eax
  801175:	8d 50 01             	lea    0x1(%eax),%edx
  801178:	89 55 08             	mov    %edx,0x8(%ebp)
  80117b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80117e:	8b 45 08             	mov    0x8(%ebp),%eax
  801181:	8a 00                	mov    (%eax),%al
  801183:	84 c0                	test   %al,%al
  801185:	74 18                	je     80119f <strsplit+0x52>
  801187:	8b 45 08             	mov    0x8(%ebp),%eax
  80118a:	8a 00                	mov    (%eax),%al
  80118c:	0f be c0             	movsbl %al,%eax
  80118f:	50                   	push   %eax
  801190:	ff 75 0c             	pushl  0xc(%ebp)
  801193:	e8 83 fa ff ff       	call   800c1b <strchr>
  801198:	83 c4 08             	add    $0x8,%esp
  80119b:	85 c0                	test   %eax,%eax
  80119d:	75 d3                	jne    801172 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80119f:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a2:	8a 00                	mov    (%eax),%al
  8011a4:	84 c0                	test   %al,%al
  8011a6:	74 5a                	je     801202 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ab:	8b 00                	mov    (%eax),%eax
  8011ad:	83 f8 0f             	cmp    $0xf,%eax
  8011b0:	75 07                	jne    8011b9 <strsplit+0x6c>
		{
			return 0;
  8011b2:	b8 00 00 00 00       	mov    $0x0,%eax
  8011b7:	eb 66                	jmp    80121f <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8011b9:	8b 45 14             	mov    0x14(%ebp),%eax
  8011bc:	8b 00                	mov    (%eax),%eax
  8011be:	8d 48 01             	lea    0x1(%eax),%ecx
  8011c1:	8b 55 14             	mov    0x14(%ebp),%edx
  8011c4:	89 0a                	mov    %ecx,(%edx)
  8011c6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d0:	01 c2                	add    %eax,%edx
  8011d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d5:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011d7:	eb 03                	jmp    8011dc <strsplit+0x8f>
			string++;
  8011d9:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	8a 00                	mov    (%eax),%al
  8011e1:	84 c0                	test   %al,%al
  8011e3:	74 8b                	je     801170 <strsplit+0x23>
  8011e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e8:	8a 00                	mov    (%eax),%al
  8011ea:	0f be c0             	movsbl %al,%eax
  8011ed:	50                   	push   %eax
  8011ee:	ff 75 0c             	pushl  0xc(%ebp)
  8011f1:	e8 25 fa ff ff       	call   800c1b <strchr>
  8011f6:	83 c4 08             	add    $0x8,%esp
  8011f9:	85 c0                	test   %eax,%eax
  8011fb:	74 dc                	je     8011d9 <strsplit+0x8c>
			string++;
	}
  8011fd:	e9 6e ff ff ff       	jmp    801170 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801202:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801203:	8b 45 14             	mov    0x14(%ebp),%eax
  801206:	8b 00                	mov    (%eax),%eax
  801208:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80120f:	8b 45 10             	mov    0x10(%ebp),%eax
  801212:	01 d0                	add    %edx,%eax
  801214:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80121a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80121f:	c9                   	leave  
  801220:	c3                   	ret    

00801221 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801221:	55                   	push   %ebp
  801222:	89 e5                	mov    %esp,%ebp
  801224:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801227:	8b 45 08             	mov    0x8(%ebp),%eax
  80122a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80122d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801234:	eb 4a                	jmp    801280 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801236:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801239:	8b 45 08             	mov    0x8(%ebp),%eax
  80123c:	01 c2                	add    %eax,%edx
  80123e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801241:	8b 45 0c             	mov    0xc(%ebp),%eax
  801244:	01 c8                	add    %ecx,%eax
  801246:	8a 00                	mov    (%eax),%al
  801248:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80124a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80124d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801250:	01 d0                	add    %edx,%eax
  801252:	8a 00                	mov    (%eax),%al
  801254:	3c 40                	cmp    $0x40,%al
  801256:	7e 25                	jle    80127d <str2lower+0x5c>
  801258:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80125b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80125e:	01 d0                	add    %edx,%eax
  801260:	8a 00                	mov    (%eax),%al
  801262:	3c 5a                	cmp    $0x5a,%al
  801264:	7f 17                	jg     80127d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801266:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801269:	8b 45 08             	mov    0x8(%ebp),%eax
  80126c:	01 d0                	add    %edx,%eax
  80126e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801271:	8b 55 08             	mov    0x8(%ebp),%edx
  801274:	01 ca                	add    %ecx,%edx
  801276:	8a 12                	mov    (%edx),%dl
  801278:	83 c2 20             	add    $0x20,%edx
  80127b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80127d:	ff 45 fc             	incl   -0x4(%ebp)
  801280:	ff 75 0c             	pushl  0xc(%ebp)
  801283:	e8 01 f8 ff ff       	call   800a89 <strlen>
  801288:	83 c4 04             	add    $0x4,%esp
  80128b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80128e:	7f a6                	jg     801236 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801290:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801293:	c9                   	leave  
  801294:	c3                   	ret    

00801295 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801295:	55                   	push   %ebp
  801296:	89 e5                	mov    %esp,%ebp
  801298:	57                   	push   %edi
  801299:	56                   	push   %esi
  80129a:	53                   	push   %ebx
  80129b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80129e:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012a7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8012aa:	8b 7d 18             	mov    0x18(%ebp),%edi
  8012ad:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8012b0:	cd 30                	int    $0x30
  8012b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8012b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012b8:	83 c4 10             	add    $0x10,%esp
  8012bb:	5b                   	pop    %ebx
  8012bc:	5e                   	pop    %esi
  8012bd:	5f                   	pop    %edi
  8012be:	5d                   	pop    %ebp
  8012bf:	c3                   	ret    

008012c0 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012c0:	55                   	push   %ebp
  8012c1:	89 e5                	mov    %esp,%ebp
  8012c3:	83 ec 04             	sub    $0x4,%esp
  8012c6:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012cc:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012cf:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d6:	6a 00                	push   $0x0
  8012d8:	51                   	push   %ecx
  8012d9:	52                   	push   %edx
  8012da:	ff 75 0c             	pushl  0xc(%ebp)
  8012dd:	50                   	push   %eax
  8012de:	6a 00                	push   $0x0
  8012e0:	e8 b0 ff ff ff       	call   801295 <syscall>
  8012e5:	83 c4 18             	add    $0x18,%esp
}
  8012e8:	90                   	nop
  8012e9:	c9                   	leave  
  8012ea:	c3                   	ret    

008012eb <sys_cgetc>:

int
sys_cgetc(void)
{
  8012eb:	55                   	push   %ebp
  8012ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8012ee:	6a 00                	push   $0x0
  8012f0:	6a 00                	push   $0x0
  8012f2:	6a 00                	push   $0x0
  8012f4:	6a 00                	push   $0x0
  8012f6:	6a 00                	push   $0x0
  8012f8:	6a 02                	push   $0x2
  8012fa:	e8 96 ff ff ff       	call   801295 <syscall>
  8012ff:	83 c4 18             	add    $0x18,%esp
}
  801302:	c9                   	leave  
  801303:	c3                   	ret    

00801304 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801304:	55                   	push   %ebp
  801305:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801307:	6a 00                	push   $0x0
  801309:	6a 00                	push   $0x0
  80130b:	6a 00                	push   $0x0
  80130d:	6a 00                	push   $0x0
  80130f:	6a 00                	push   $0x0
  801311:	6a 03                	push   $0x3
  801313:	e8 7d ff ff ff       	call   801295 <syscall>
  801318:	83 c4 18             	add    $0x18,%esp
}
  80131b:	90                   	nop
  80131c:	c9                   	leave  
  80131d:	c3                   	ret    

0080131e <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80131e:	55                   	push   %ebp
  80131f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801321:	6a 00                	push   $0x0
  801323:	6a 00                	push   $0x0
  801325:	6a 00                	push   $0x0
  801327:	6a 00                	push   $0x0
  801329:	6a 00                	push   $0x0
  80132b:	6a 04                	push   $0x4
  80132d:	e8 63 ff ff ff       	call   801295 <syscall>
  801332:	83 c4 18             	add    $0x18,%esp
}
  801335:	90                   	nop
  801336:	c9                   	leave  
  801337:	c3                   	ret    

00801338 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801338:	55                   	push   %ebp
  801339:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80133b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80133e:	8b 45 08             	mov    0x8(%ebp),%eax
  801341:	6a 00                	push   $0x0
  801343:	6a 00                	push   $0x0
  801345:	6a 00                	push   $0x0
  801347:	52                   	push   %edx
  801348:	50                   	push   %eax
  801349:	6a 08                	push   $0x8
  80134b:	e8 45 ff ff ff       	call   801295 <syscall>
  801350:	83 c4 18             	add    $0x18,%esp
}
  801353:	c9                   	leave  
  801354:	c3                   	ret    

00801355 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801355:	55                   	push   %ebp
  801356:	89 e5                	mov    %esp,%ebp
  801358:	56                   	push   %esi
  801359:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80135a:	8b 75 18             	mov    0x18(%ebp),%esi
  80135d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801360:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801363:	8b 55 0c             	mov    0xc(%ebp),%edx
  801366:	8b 45 08             	mov    0x8(%ebp),%eax
  801369:	56                   	push   %esi
  80136a:	53                   	push   %ebx
  80136b:	51                   	push   %ecx
  80136c:	52                   	push   %edx
  80136d:	50                   	push   %eax
  80136e:	6a 09                	push   $0x9
  801370:	e8 20 ff ff ff       	call   801295 <syscall>
  801375:	83 c4 18             	add    $0x18,%esp
}
  801378:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80137b:	5b                   	pop    %ebx
  80137c:	5e                   	pop    %esi
  80137d:	5d                   	pop    %ebp
  80137e:	c3                   	ret    

0080137f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80137f:	55                   	push   %ebp
  801380:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801382:	6a 00                	push   $0x0
  801384:	6a 00                	push   $0x0
  801386:	6a 00                	push   $0x0
  801388:	6a 00                	push   $0x0
  80138a:	ff 75 08             	pushl  0x8(%ebp)
  80138d:	6a 0a                	push   $0xa
  80138f:	e8 01 ff ff ff       	call   801295 <syscall>
  801394:	83 c4 18             	add    $0x18,%esp
}
  801397:	c9                   	leave  
  801398:	c3                   	ret    

00801399 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801399:	55                   	push   %ebp
  80139a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80139c:	6a 00                	push   $0x0
  80139e:	6a 00                	push   $0x0
  8013a0:	6a 00                	push   $0x0
  8013a2:	ff 75 0c             	pushl  0xc(%ebp)
  8013a5:	ff 75 08             	pushl  0x8(%ebp)
  8013a8:	6a 0b                	push   $0xb
  8013aa:	e8 e6 fe ff ff       	call   801295 <syscall>
  8013af:	83 c4 18             	add    $0x18,%esp
}
  8013b2:	c9                   	leave  
  8013b3:	c3                   	ret    

008013b4 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8013b4:	55                   	push   %ebp
  8013b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013b7:	6a 00                	push   $0x0
  8013b9:	6a 00                	push   $0x0
  8013bb:	6a 00                	push   $0x0
  8013bd:	6a 00                	push   $0x0
  8013bf:	6a 00                	push   $0x0
  8013c1:	6a 0c                	push   $0xc
  8013c3:	e8 cd fe ff ff       	call   801295 <syscall>
  8013c8:	83 c4 18             	add    $0x18,%esp
}
  8013cb:	c9                   	leave  
  8013cc:	c3                   	ret    

008013cd <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013cd:	55                   	push   %ebp
  8013ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013d0:	6a 00                	push   $0x0
  8013d2:	6a 00                	push   $0x0
  8013d4:	6a 00                	push   $0x0
  8013d6:	6a 00                	push   $0x0
  8013d8:	6a 00                	push   $0x0
  8013da:	6a 0d                	push   $0xd
  8013dc:	e8 b4 fe ff ff       	call   801295 <syscall>
  8013e1:	83 c4 18             	add    $0x18,%esp
}
  8013e4:	c9                   	leave  
  8013e5:	c3                   	ret    

008013e6 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8013e6:	55                   	push   %ebp
  8013e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8013e9:	6a 00                	push   $0x0
  8013eb:	6a 00                	push   $0x0
  8013ed:	6a 00                	push   $0x0
  8013ef:	6a 00                	push   $0x0
  8013f1:	6a 00                	push   $0x0
  8013f3:	6a 0e                	push   $0xe
  8013f5:	e8 9b fe ff ff       	call   801295 <syscall>
  8013fa:	83 c4 18             	add    $0x18,%esp
}
  8013fd:	c9                   	leave  
  8013fe:	c3                   	ret    

008013ff <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8013ff:	55                   	push   %ebp
  801400:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801402:	6a 00                	push   $0x0
  801404:	6a 00                	push   $0x0
  801406:	6a 00                	push   $0x0
  801408:	6a 00                	push   $0x0
  80140a:	6a 00                	push   $0x0
  80140c:	6a 0f                	push   $0xf
  80140e:	e8 82 fe ff ff       	call   801295 <syscall>
  801413:	83 c4 18             	add    $0x18,%esp
}
  801416:	c9                   	leave  
  801417:	c3                   	ret    

00801418 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801418:	55                   	push   %ebp
  801419:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80141b:	6a 00                	push   $0x0
  80141d:	6a 00                	push   $0x0
  80141f:	6a 00                	push   $0x0
  801421:	6a 00                	push   $0x0
  801423:	ff 75 08             	pushl  0x8(%ebp)
  801426:	6a 10                	push   $0x10
  801428:	e8 68 fe ff ff       	call   801295 <syscall>
  80142d:	83 c4 18             	add    $0x18,%esp
}
  801430:	c9                   	leave  
  801431:	c3                   	ret    

00801432 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801432:	55                   	push   %ebp
  801433:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801435:	6a 00                	push   $0x0
  801437:	6a 00                	push   $0x0
  801439:	6a 00                	push   $0x0
  80143b:	6a 00                	push   $0x0
  80143d:	6a 00                	push   $0x0
  80143f:	6a 11                	push   $0x11
  801441:	e8 4f fe ff ff       	call   801295 <syscall>
  801446:	83 c4 18             	add    $0x18,%esp
}
  801449:	90                   	nop
  80144a:	c9                   	leave  
  80144b:	c3                   	ret    

0080144c <sys_cputc>:

void
sys_cputc(const char c)
{
  80144c:	55                   	push   %ebp
  80144d:	89 e5                	mov    %esp,%ebp
  80144f:	83 ec 04             	sub    $0x4,%esp
  801452:	8b 45 08             	mov    0x8(%ebp),%eax
  801455:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801458:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80145c:	6a 00                	push   $0x0
  80145e:	6a 00                	push   $0x0
  801460:	6a 00                	push   $0x0
  801462:	6a 00                	push   $0x0
  801464:	50                   	push   %eax
  801465:	6a 01                	push   $0x1
  801467:	e8 29 fe ff ff       	call   801295 <syscall>
  80146c:	83 c4 18             	add    $0x18,%esp
}
  80146f:	90                   	nop
  801470:	c9                   	leave  
  801471:	c3                   	ret    

00801472 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801472:	55                   	push   %ebp
  801473:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801475:	6a 00                	push   $0x0
  801477:	6a 00                	push   $0x0
  801479:	6a 00                	push   $0x0
  80147b:	6a 00                	push   $0x0
  80147d:	6a 00                	push   $0x0
  80147f:	6a 14                	push   $0x14
  801481:	e8 0f fe ff ff       	call   801295 <syscall>
  801486:	83 c4 18             	add    $0x18,%esp
}
  801489:	90                   	nop
  80148a:	c9                   	leave  
  80148b:	c3                   	ret    

0080148c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80148c:	55                   	push   %ebp
  80148d:	89 e5                	mov    %esp,%ebp
  80148f:	83 ec 04             	sub    $0x4,%esp
  801492:	8b 45 10             	mov    0x10(%ebp),%eax
  801495:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801498:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80149b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80149f:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a2:	6a 00                	push   $0x0
  8014a4:	51                   	push   %ecx
  8014a5:	52                   	push   %edx
  8014a6:	ff 75 0c             	pushl  0xc(%ebp)
  8014a9:	50                   	push   %eax
  8014aa:	6a 15                	push   $0x15
  8014ac:	e8 e4 fd ff ff       	call   801295 <syscall>
  8014b1:	83 c4 18             	add    $0x18,%esp
}
  8014b4:	c9                   	leave  
  8014b5:	c3                   	ret    

008014b6 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014b6:	55                   	push   %ebp
  8014b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8014b9:	8b 55 10             	mov    0x10(%ebp),%edx
  8014bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bf:	6a 00                	push   $0x0
  8014c1:	6a 00                	push   $0x0
  8014c3:	52                   	push   %edx
  8014c4:	50                   	push   %eax
  8014c5:	ff 75 08             	pushl  0x8(%ebp)
  8014c8:	6a 16                	push   $0x16
  8014ca:	e8 c6 fd ff ff       	call   801295 <syscall>
  8014cf:	83 c4 18             	add    $0x18,%esp
}
  8014d2:	c9                   	leave  
  8014d3:	c3                   	ret    

008014d4 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8014d4:	55                   	push   %ebp
  8014d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014da:	8b 45 08             	mov    0x8(%ebp),%eax
  8014dd:	6a 00                	push   $0x0
  8014df:	6a 00                	push   $0x0
  8014e1:	6a 00                	push   $0x0
  8014e3:	52                   	push   %edx
  8014e4:	50                   	push   %eax
  8014e5:	6a 17                	push   $0x17
  8014e7:	e8 a9 fd ff ff       	call   801295 <syscall>
  8014ec:	83 c4 18             	add    $0x18,%esp
}
  8014ef:	c9                   	leave  
  8014f0:	c3                   	ret    

008014f1 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8014f1:	55                   	push   %ebp
  8014f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fa:	6a 00                	push   $0x0
  8014fc:	6a 00                	push   $0x0
  8014fe:	6a 00                	push   $0x0
  801500:	52                   	push   %edx
  801501:	50                   	push   %eax
  801502:	6a 18                	push   $0x18
  801504:	e8 8c fd ff ff       	call   801295 <syscall>
  801509:	83 c4 18             	add    $0x18,%esp
}
  80150c:	c9                   	leave  
  80150d:	c3                   	ret    

0080150e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80150e:	55                   	push   %ebp
  80150f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801511:	8b 45 08             	mov    0x8(%ebp),%eax
  801514:	6a 00                	push   $0x0
  801516:	ff 75 14             	pushl  0x14(%ebp)
  801519:	ff 75 10             	pushl  0x10(%ebp)
  80151c:	ff 75 0c             	pushl  0xc(%ebp)
  80151f:	50                   	push   %eax
  801520:	6a 19                	push   $0x19
  801522:	e8 6e fd ff ff       	call   801295 <syscall>
  801527:	83 c4 18             	add    $0x18,%esp
}
  80152a:	c9                   	leave  
  80152b:	c3                   	ret    

0080152c <sys_run_env>:

void sys_run_env(int32 envId)
{
  80152c:	55                   	push   %ebp
  80152d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80152f:	8b 45 08             	mov    0x8(%ebp),%eax
  801532:	6a 00                	push   $0x0
  801534:	6a 00                	push   $0x0
  801536:	6a 00                	push   $0x0
  801538:	6a 00                	push   $0x0
  80153a:	50                   	push   %eax
  80153b:	6a 1a                	push   $0x1a
  80153d:	e8 53 fd ff ff       	call   801295 <syscall>
  801542:	83 c4 18             	add    $0x18,%esp
}
  801545:	90                   	nop
  801546:	c9                   	leave  
  801547:	c3                   	ret    

00801548 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801548:	55                   	push   %ebp
  801549:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80154b:	8b 45 08             	mov    0x8(%ebp),%eax
  80154e:	6a 00                	push   $0x0
  801550:	6a 00                	push   $0x0
  801552:	6a 00                	push   $0x0
  801554:	6a 00                	push   $0x0
  801556:	50                   	push   %eax
  801557:	6a 1b                	push   $0x1b
  801559:	e8 37 fd ff ff       	call   801295 <syscall>
  80155e:	83 c4 18             	add    $0x18,%esp
}
  801561:	c9                   	leave  
  801562:	c3                   	ret    

00801563 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801563:	55                   	push   %ebp
  801564:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801566:	6a 00                	push   $0x0
  801568:	6a 00                	push   $0x0
  80156a:	6a 00                	push   $0x0
  80156c:	6a 00                	push   $0x0
  80156e:	6a 00                	push   $0x0
  801570:	6a 05                	push   $0x5
  801572:	e8 1e fd ff ff       	call   801295 <syscall>
  801577:	83 c4 18             	add    $0x18,%esp
}
  80157a:	c9                   	leave  
  80157b:	c3                   	ret    

0080157c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80157c:	55                   	push   %ebp
  80157d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80157f:	6a 00                	push   $0x0
  801581:	6a 00                	push   $0x0
  801583:	6a 00                	push   $0x0
  801585:	6a 00                	push   $0x0
  801587:	6a 00                	push   $0x0
  801589:	6a 06                	push   $0x6
  80158b:	e8 05 fd ff ff       	call   801295 <syscall>
  801590:	83 c4 18             	add    $0x18,%esp
}
  801593:	c9                   	leave  
  801594:	c3                   	ret    

00801595 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801595:	55                   	push   %ebp
  801596:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801598:	6a 00                	push   $0x0
  80159a:	6a 00                	push   $0x0
  80159c:	6a 00                	push   $0x0
  80159e:	6a 00                	push   $0x0
  8015a0:	6a 00                	push   $0x0
  8015a2:	6a 07                	push   $0x7
  8015a4:	e8 ec fc ff ff       	call   801295 <syscall>
  8015a9:	83 c4 18             	add    $0x18,%esp
}
  8015ac:	c9                   	leave  
  8015ad:	c3                   	ret    

008015ae <sys_exit_env>:


void sys_exit_env(void)
{
  8015ae:	55                   	push   %ebp
  8015af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8015b1:	6a 00                	push   $0x0
  8015b3:	6a 00                	push   $0x0
  8015b5:	6a 00                	push   $0x0
  8015b7:	6a 00                	push   $0x0
  8015b9:	6a 00                	push   $0x0
  8015bb:	6a 1c                	push   $0x1c
  8015bd:	e8 d3 fc ff ff       	call   801295 <syscall>
  8015c2:	83 c4 18             	add    $0x18,%esp
}
  8015c5:	90                   	nop
  8015c6:	c9                   	leave  
  8015c7:	c3                   	ret    

008015c8 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015c8:	55                   	push   %ebp
  8015c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015cb:	6a 00                	push   $0x0
  8015cd:	6a 00                	push   $0x0
  8015cf:	ff 75 10             	pushl  0x10(%ebp)
  8015d2:	ff 75 0c             	pushl  0xc(%ebp)
  8015d5:	ff 75 08             	pushl  0x8(%ebp)
  8015d8:	6a 13                	push   $0x13
  8015da:	e8 b6 fc ff ff       	call   801295 <syscall>
  8015df:	83 c4 18             	add    $0x18,%esp
	return ;
  8015e2:	90                   	nop
}
  8015e3:	c9                   	leave  
  8015e4:	c3                   	ret    

008015e5 <sys_rcr2>:
uint32 sys_rcr2()
{
  8015e5:	55                   	push   %ebp
  8015e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8015e8:	6a 00                	push   $0x0
  8015ea:	6a 00                	push   $0x0
  8015ec:	6a 00                	push   $0x0
  8015ee:	6a 00                	push   $0x0
  8015f0:	6a 00                	push   $0x0
  8015f2:	6a 1e                	push   $0x1e
  8015f4:	e8 9c fc ff ff       	call   801295 <syscall>
  8015f9:	83 c4 18             	add    $0x18,%esp
}
  8015fc:	c9                   	leave  
  8015fd:	c3                   	ret    

008015fe <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8015fe:	55                   	push   %ebp
  8015ff:	89 e5                	mov    %esp,%ebp
  801601:	83 ec 04             	sub    $0x4,%esp
  801604:	8b 45 08             	mov    0x8(%ebp),%eax
  801607:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80160a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80160e:	6a 00                	push   $0x0
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	50                   	push   %eax
  801617:	6a 1f                	push   $0x1f
  801619:	e8 77 fc ff ff       	call   801295 <syscall>
  80161e:	83 c4 18             	add    $0x18,%esp
	return ;
  801621:	90                   	nop
}
  801622:	c9                   	leave  
  801623:	c3                   	ret    

00801624 <rsttst>:
void rsttst()
{
  801624:	55                   	push   %ebp
  801625:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801627:	6a 00                	push   $0x0
  801629:	6a 00                	push   $0x0
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	6a 00                	push   $0x0
  801631:	6a 21                	push   $0x21
  801633:	e8 5d fc ff ff       	call   801295 <syscall>
  801638:	83 c4 18             	add    $0x18,%esp
	return ;
  80163b:	90                   	nop
}
  80163c:	c9                   	leave  
  80163d:	c3                   	ret    

0080163e <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80163e:	55                   	push   %ebp
  80163f:	89 e5                	mov    %esp,%ebp
  801641:	83 ec 04             	sub    $0x4,%esp
  801644:	8b 45 14             	mov    0x14(%ebp),%eax
  801647:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80164a:	8b 55 18             	mov    0x18(%ebp),%edx
  80164d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801651:	52                   	push   %edx
  801652:	50                   	push   %eax
  801653:	ff 75 10             	pushl  0x10(%ebp)
  801656:	ff 75 0c             	pushl  0xc(%ebp)
  801659:	ff 75 08             	pushl  0x8(%ebp)
  80165c:	6a 20                	push   $0x20
  80165e:	e8 32 fc ff ff       	call   801295 <syscall>
  801663:	83 c4 18             	add    $0x18,%esp
	return ;
  801666:	90                   	nop
}
  801667:	c9                   	leave  
  801668:	c3                   	ret    

00801669 <chktst>:
void chktst(uint32 n)
{
  801669:	55                   	push   %ebp
  80166a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80166c:	6a 00                	push   $0x0
  80166e:	6a 00                	push   $0x0
  801670:	6a 00                	push   $0x0
  801672:	6a 00                	push   $0x0
  801674:	ff 75 08             	pushl  0x8(%ebp)
  801677:	6a 22                	push   $0x22
  801679:	e8 17 fc ff ff       	call   801295 <syscall>
  80167e:	83 c4 18             	add    $0x18,%esp
	return ;
  801681:	90                   	nop
}
  801682:	c9                   	leave  
  801683:	c3                   	ret    

00801684 <inctst>:

void inctst()
{
  801684:	55                   	push   %ebp
  801685:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801687:	6a 00                	push   $0x0
  801689:	6a 00                	push   $0x0
  80168b:	6a 00                	push   $0x0
  80168d:	6a 00                	push   $0x0
  80168f:	6a 00                	push   $0x0
  801691:	6a 23                	push   $0x23
  801693:	e8 fd fb ff ff       	call   801295 <syscall>
  801698:	83 c4 18             	add    $0x18,%esp
	return ;
  80169b:	90                   	nop
}
  80169c:	c9                   	leave  
  80169d:	c3                   	ret    

0080169e <gettst>:
uint32 gettst()
{
  80169e:	55                   	push   %ebp
  80169f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 24                	push   $0x24
  8016ad:	e8 e3 fb ff ff       	call   801295 <syscall>
  8016b2:	83 c4 18             	add    $0x18,%esp
}
  8016b5:	c9                   	leave  
  8016b6:	c3                   	ret    

008016b7 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016b7:	55                   	push   %ebp
  8016b8:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8016ba:	6a 00                	push   $0x0
  8016bc:	6a 00                	push   $0x0
  8016be:	6a 00                	push   $0x0
  8016c0:	6a 00                	push   $0x0
  8016c2:	6a 00                	push   $0x0
  8016c4:	6a 25                	push   $0x25
  8016c6:	e8 ca fb ff ff       	call   801295 <syscall>
  8016cb:	83 c4 18             	add    $0x18,%esp
  8016ce:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  8016d3:	a1 48 30 80 00       	mov    0x803048,%eax
}
  8016d8:	c9                   	leave  
  8016d9:	c3                   	ret    

008016da <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8016da:	55                   	push   %ebp
  8016db:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8016dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e0:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8016e5:	6a 00                	push   $0x0
  8016e7:	6a 00                	push   $0x0
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	ff 75 08             	pushl  0x8(%ebp)
  8016f0:	6a 26                	push   $0x26
  8016f2:	e8 9e fb ff ff       	call   801295 <syscall>
  8016f7:	83 c4 18             	add    $0x18,%esp
	return ;
  8016fa:	90                   	nop
}
  8016fb:	c9                   	leave  
  8016fc:	c3                   	ret    

008016fd <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8016fd:	55                   	push   %ebp
  8016fe:	89 e5                	mov    %esp,%ebp
  801700:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801701:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801704:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801707:	8b 55 0c             	mov    0xc(%ebp),%edx
  80170a:	8b 45 08             	mov    0x8(%ebp),%eax
  80170d:	6a 00                	push   $0x0
  80170f:	53                   	push   %ebx
  801710:	51                   	push   %ecx
  801711:	52                   	push   %edx
  801712:	50                   	push   %eax
  801713:	6a 27                	push   $0x27
  801715:	e8 7b fb ff ff       	call   801295 <syscall>
  80171a:	83 c4 18             	add    $0x18,%esp
}
  80171d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801720:	c9                   	leave  
  801721:	c3                   	ret    

00801722 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801722:	55                   	push   %ebp
  801723:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801725:	8b 55 0c             	mov    0xc(%ebp),%edx
  801728:	8b 45 08             	mov    0x8(%ebp),%eax
  80172b:	6a 00                	push   $0x0
  80172d:	6a 00                	push   $0x0
  80172f:	6a 00                	push   $0x0
  801731:	52                   	push   %edx
  801732:	50                   	push   %eax
  801733:	6a 28                	push   $0x28
  801735:	e8 5b fb ff ff       	call   801295 <syscall>
  80173a:	83 c4 18             	add    $0x18,%esp
}
  80173d:	c9                   	leave  
  80173e:	c3                   	ret    

0080173f <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80173f:	55                   	push   %ebp
  801740:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801742:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801745:	8b 55 0c             	mov    0xc(%ebp),%edx
  801748:	8b 45 08             	mov    0x8(%ebp),%eax
  80174b:	6a 00                	push   $0x0
  80174d:	51                   	push   %ecx
  80174e:	ff 75 10             	pushl  0x10(%ebp)
  801751:	52                   	push   %edx
  801752:	50                   	push   %eax
  801753:	6a 29                	push   $0x29
  801755:	e8 3b fb ff ff       	call   801295 <syscall>
  80175a:	83 c4 18             	add    $0x18,%esp
}
  80175d:	c9                   	leave  
  80175e:	c3                   	ret    

0080175f <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80175f:	55                   	push   %ebp
  801760:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801762:	6a 00                	push   $0x0
  801764:	6a 00                	push   $0x0
  801766:	ff 75 10             	pushl  0x10(%ebp)
  801769:	ff 75 0c             	pushl  0xc(%ebp)
  80176c:	ff 75 08             	pushl  0x8(%ebp)
  80176f:	6a 12                	push   $0x12
  801771:	e8 1f fb ff ff       	call   801295 <syscall>
  801776:	83 c4 18             	add    $0x18,%esp
	return ;
  801779:	90                   	nop
}
  80177a:	c9                   	leave  
  80177b:	c3                   	ret    

0080177c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80177c:	55                   	push   %ebp
  80177d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80177f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801782:	8b 45 08             	mov    0x8(%ebp),%eax
  801785:	6a 00                	push   $0x0
  801787:	6a 00                	push   $0x0
  801789:	6a 00                	push   $0x0
  80178b:	52                   	push   %edx
  80178c:	50                   	push   %eax
  80178d:	6a 2a                	push   $0x2a
  80178f:	e8 01 fb ff ff       	call   801295 <syscall>
  801794:	83 c4 18             	add    $0x18,%esp
	return;
  801797:	90                   	nop
}
  801798:	c9                   	leave  
  801799:	c3                   	ret    

0080179a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80179a:	55                   	push   %ebp
  80179b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80179d:	6a 00                	push   $0x0
  80179f:	6a 00                	push   $0x0
  8017a1:	6a 00                	push   $0x0
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 2b                	push   $0x2b
  8017a9:	e8 e7 fa ff ff       	call   801295 <syscall>
  8017ae:	83 c4 18             	add    $0x18,%esp
}
  8017b1:	c9                   	leave  
  8017b2:	c3                   	ret    

008017b3 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8017b3:	55                   	push   %ebp
  8017b4:	89 e5                	mov    %esp,%ebp
  8017b6:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8017b9:	83 ec 04             	sub    $0x4,%esp
  8017bc:	68 88 22 80 00       	push   $0x802288
  8017c1:	68 0a 01 00 00       	push   $0x10a
  8017c6:	68 98 22 80 00       	push   $0x802298
  8017cb:	e8 38 00 00 00       	call   801808 <_panic>

008017d0 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017d0:	55                   	push   %ebp
  8017d1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017d3:	6a 00                	push   $0x0
  8017d5:	6a 00                	push   $0x0
  8017d7:	6a 00                	push   $0x0
  8017d9:	ff 75 0c             	pushl  0xc(%ebp)
  8017dc:	ff 75 08             	pushl  0x8(%ebp)
  8017df:	6a 33                	push   $0x33
  8017e1:	e8 af fa ff ff       	call   801295 <syscall>
  8017e6:	83 c4 18             	add    $0x18,%esp
	return;
  8017e9:	90                   	nop
}
  8017ea:	c9                   	leave  
  8017eb:	c3                   	ret    

008017ec <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8017ec:	55                   	push   %ebp
  8017ed:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8017ef:	6a 00                	push   $0x0
  8017f1:	6a 00                	push   $0x0
  8017f3:	6a 00                	push   $0x0
  8017f5:	ff 75 0c             	pushl  0xc(%ebp)
  8017f8:	ff 75 08             	pushl  0x8(%ebp)
  8017fb:	6a 34                	push   $0x34
  8017fd:	e8 93 fa ff ff       	call   801295 <syscall>
  801802:	83 c4 18             	add    $0x18,%esp
	return ;
  801805:	90                   	nop
}
  801806:	c9                   	leave  
  801807:	c3                   	ret    

00801808 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801808:	55                   	push   %ebp
  801809:	89 e5                	mov    %esp,%ebp
  80180b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80180e:	8d 45 10             	lea    0x10(%ebp),%eax
  801811:	83 c0 04             	add    $0x4,%eax
  801814:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801817:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80181c:	85 c0                	test   %eax,%eax
  80181e:	74 16                	je     801836 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801820:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801825:	83 ec 08             	sub    $0x8,%esp
  801828:	50                   	push   %eax
  801829:	68 a8 22 80 00       	push   $0x8022a8
  80182e:	e8 7d eb ff ff       	call   8003b0 <cprintf>
  801833:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801836:	a1 04 30 80 00       	mov    0x803004,%eax
  80183b:	83 ec 0c             	sub    $0xc,%esp
  80183e:	ff 75 0c             	pushl  0xc(%ebp)
  801841:	ff 75 08             	pushl  0x8(%ebp)
  801844:	50                   	push   %eax
  801845:	68 b0 22 80 00       	push   $0x8022b0
  80184a:	6a 74                	push   $0x74
  80184c:	e8 8c eb ff ff       	call   8003dd <cprintf_colored>
  801851:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801854:	8b 45 10             	mov    0x10(%ebp),%eax
  801857:	83 ec 08             	sub    $0x8,%esp
  80185a:	ff 75 f4             	pushl  -0xc(%ebp)
  80185d:	50                   	push   %eax
  80185e:	e8 de ea ff ff       	call   800341 <vcprintf>
  801863:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801866:	83 ec 08             	sub    $0x8,%esp
  801869:	6a 00                	push   $0x0
  80186b:	68 d8 22 80 00       	push   $0x8022d8
  801870:	e8 cc ea ff ff       	call   800341 <vcprintf>
  801875:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801878:	e8 45 ea ff ff       	call   8002c2 <exit>

	// should not return here
	while (1) ;
  80187d:	eb fe                	jmp    80187d <_panic+0x75>

0080187f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80187f:	55                   	push   %ebp
  801880:	89 e5                	mov    %esp,%ebp
  801882:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801885:	a1 20 30 80 00       	mov    0x803020,%eax
  80188a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801890:	8b 45 0c             	mov    0xc(%ebp),%eax
  801893:	39 c2                	cmp    %eax,%edx
  801895:	74 14                	je     8018ab <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801897:	83 ec 04             	sub    $0x4,%esp
  80189a:	68 dc 22 80 00       	push   $0x8022dc
  80189f:	6a 26                	push   $0x26
  8018a1:	68 28 23 80 00       	push   $0x802328
  8018a6:	e8 5d ff ff ff       	call   801808 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8018ab:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8018b2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018b9:	e9 c5 00 00 00       	jmp    801983 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018c1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cb:	01 d0                	add    %edx,%eax
  8018cd:	8b 00                	mov    (%eax),%eax
  8018cf:	85 c0                	test   %eax,%eax
  8018d1:	75 08                	jne    8018db <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018d3:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8018d6:	e9 a5 00 00 00       	jmp    801980 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8018db:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018e2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8018e9:	eb 69                	jmp    801954 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8018eb:	a1 20 30 80 00       	mov    0x803020,%eax
  8018f0:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8018f6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8018f9:	89 d0                	mov    %edx,%eax
  8018fb:	01 c0                	add    %eax,%eax
  8018fd:	01 d0                	add    %edx,%eax
  8018ff:	c1 e0 03             	shl    $0x3,%eax
  801902:	01 c8                	add    %ecx,%eax
  801904:	8a 40 04             	mov    0x4(%eax),%al
  801907:	84 c0                	test   %al,%al
  801909:	75 46                	jne    801951 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80190b:	a1 20 30 80 00       	mov    0x803020,%eax
  801910:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801916:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801919:	89 d0                	mov    %edx,%eax
  80191b:	01 c0                	add    %eax,%eax
  80191d:	01 d0                	add    %edx,%eax
  80191f:	c1 e0 03             	shl    $0x3,%eax
  801922:	01 c8                	add    %ecx,%eax
  801924:	8b 00                	mov    (%eax),%eax
  801926:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801929:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80192c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801931:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801933:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801936:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80193d:	8b 45 08             	mov    0x8(%ebp),%eax
  801940:	01 c8                	add    %ecx,%eax
  801942:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801944:	39 c2                	cmp    %eax,%edx
  801946:	75 09                	jne    801951 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801948:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80194f:	eb 15                	jmp    801966 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801951:	ff 45 e8             	incl   -0x18(%ebp)
  801954:	a1 20 30 80 00       	mov    0x803020,%eax
  801959:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80195f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801962:	39 c2                	cmp    %eax,%edx
  801964:	77 85                	ja     8018eb <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801966:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80196a:	75 14                	jne    801980 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80196c:	83 ec 04             	sub    $0x4,%esp
  80196f:	68 34 23 80 00       	push   $0x802334
  801974:	6a 3a                	push   $0x3a
  801976:	68 28 23 80 00       	push   $0x802328
  80197b:	e8 88 fe ff ff       	call   801808 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801980:	ff 45 f0             	incl   -0x10(%ebp)
  801983:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801986:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801989:	0f 8c 2f ff ff ff    	jl     8018be <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80198f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801996:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80199d:	eb 26                	jmp    8019c5 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80199f:	a1 20 30 80 00       	mov    0x803020,%eax
  8019a4:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8019aa:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019ad:	89 d0                	mov    %edx,%eax
  8019af:	01 c0                	add    %eax,%eax
  8019b1:	01 d0                	add    %edx,%eax
  8019b3:	c1 e0 03             	shl    $0x3,%eax
  8019b6:	01 c8                	add    %ecx,%eax
  8019b8:	8a 40 04             	mov    0x4(%eax),%al
  8019bb:	3c 01                	cmp    $0x1,%al
  8019bd:	75 03                	jne    8019c2 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019bf:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019c2:	ff 45 e0             	incl   -0x20(%ebp)
  8019c5:	a1 20 30 80 00       	mov    0x803020,%eax
  8019ca:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8019d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019d3:	39 c2                	cmp    %eax,%edx
  8019d5:	77 c8                	ja     80199f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8019d7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019da:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8019dd:	74 14                	je     8019f3 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8019df:	83 ec 04             	sub    $0x4,%esp
  8019e2:	68 88 23 80 00       	push   $0x802388
  8019e7:	6a 44                	push   $0x44
  8019e9:	68 28 23 80 00       	push   $0x802328
  8019ee:	e8 15 fe ff ff       	call   801808 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8019f3:	90                   	nop
  8019f4:	c9                   	leave  
  8019f5:	c3                   	ret    
  8019f6:	66 90                	xchg   %ax,%ax

008019f8 <__udivdi3>:
  8019f8:	55                   	push   %ebp
  8019f9:	57                   	push   %edi
  8019fa:	56                   	push   %esi
  8019fb:	53                   	push   %ebx
  8019fc:	83 ec 1c             	sub    $0x1c,%esp
  8019ff:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a03:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a07:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a0b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a0f:	89 ca                	mov    %ecx,%edx
  801a11:	89 f8                	mov    %edi,%eax
  801a13:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a17:	85 f6                	test   %esi,%esi
  801a19:	75 2d                	jne    801a48 <__udivdi3+0x50>
  801a1b:	39 cf                	cmp    %ecx,%edi
  801a1d:	77 65                	ja     801a84 <__udivdi3+0x8c>
  801a1f:	89 fd                	mov    %edi,%ebp
  801a21:	85 ff                	test   %edi,%edi
  801a23:	75 0b                	jne    801a30 <__udivdi3+0x38>
  801a25:	b8 01 00 00 00       	mov    $0x1,%eax
  801a2a:	31 d2                	xor    %edx,%edx
  801a2c:	f7 f7                	div    %edi
  801a2e:	89 c5                	mov    %eax,%ebp
  801a30:	31 d2                	xor    %edx,%edx
  801a32:	89 c8                	mov    %ecx,%eax
  801a34:	f7 f5                	div    %ebp
  801a36:	89 c1                	mov    %eax,%ecx
  801a38:	89 d8                	mov    %ebx,%eax
  801a3a:	f7 f5                	div    %ebp
  801a3c:	89 cf                	mov    %ecx,%edi
  801a3e:	89 fa                	mov    %edi,%edx
  801a40:	83 c4 1c             	add    $0x1c,%esp
  801a43:	5b                   	pop    %ebx
  801a44:	5e                   	pop    %esi
  801a45:	5f                   	pop    %edi
  801a46:	5d                   	pop    %ebp
  801a47:	c3                   	ret    
  801a48:	39 ce                	cmp    %ecx,%esi
  801a4a:	77 28                	ja     801a74 <__udivdi3+0x7c>
  801a4c:	0f bd fe             	bsr    %esi,%edi
  801a4f:	83 f7 1f             	xor    $0x1f,%edi
  801a52:	75 40                	jne    801a94 <__udivdi3+0x9c>
  801a54:	39 ce                	cmp    %ecx,%esi
  801a56:	72 0a                	jb     801a62 <__udivdi3+0x6a>
  801a58:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a5c:	0f 87 9e 00 00 00    	ja     801b00 <__udivdi3+0x108>
  801a62:	b8 01 00 00 00       	mov    $0x1,%eax
  801a67:	89 fa                	mov    %edi,%edx
  801a69:	83 c4 1c             	add    $0x1c,%esp
  801a6c:	5b                   	pop    %ebx
  801a6d:	5e                   	pop    %esi
  801a6e:	5f                   	pop    %edi
  801a6f:	5d                   	pop    %ebp
  801a70:	c3                   	ret    
  801a71:	8d 76 00             	lea    0x0(%esi),%esi
  801a74:	31 ff                	xor    %edi,%edi
  801a76:	31 c0                	xor    %eax,%eax
  801a78:	89 fa                	mov    %edi,%edx
  801a7a:	83 c4 1c             	add    $0x1c,%esp
  801a7d:	5b                   	pop    %ebx
  801a7e:	5e                   	pop    %esi
  801a7f:	5f                   	pop    %edi
  801a80:	5d                   	pop    %ebp
  801a81:	c3                   	ret    
  801a82:	66 90                	xchg   %ax,%ax
  801a84:	89 d8                	mov    %ebx,%eax
  801a86:	f7 f7                	div    %edi
  801a88:	31 ff                	xor    %edi,%edi
  801a8a:	89 fa                	mov    %edi,%edx
  801a8c:	83 c4 1c             	add    $0x1c,%esp
  801a8f:	5b                   	pop    %ebx
  801a90:	5e                   	pop    %esi
  801a91:	5f                   	pop    %edi
  801a92:	5d                   	pop    %ebp
  801a93:	c3                   	ret    
  801a94:	bd 20 00 00 00       	mov    $0x20,%ebp
  801a99:	89 eb                	mov    %ebp,%ebx
  801a9b:	29 fb                	sub    %edi,%ebx
  801a9d:	89 f9                	mov    %edi,%ecx
  801a9f:	d3 e6                	shl    %cl,%esi
  801aa1:	89 c5                	mov    %eax,%ebp
  801aa3:	88 d9                	mov    %bl,%cl
  801aa5:	d3 ed                	shr    %cl,%ebp
  801aa7:	89 e9                	mov    %ebp,%ecx
  801aa9:	09 f1                	or     %esi,%ecx
  801aab:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801aaf:	89 f9                	mov    %edi,%ecx
  801ab1:	d3 e0                	shl    %cl,%eax
  801ab3:	89 c5                	mov    %eax,%ebp
  801ab5:	89 d6                	mov    %edx,%esi
  801ab7:	88 d9                	mov    %bl,%cl
  801ab9:	d3 ee                	shr    %cl,%esi
  801abb:	89 f9                	mov    %edi,%ecx
  801abd:	d3 e2                	shl    %cl,%edx
  801abf:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ac3:	88 d9                	mov    %bl,%cl
  801ac5:	d3 e8                	shr    %cl,%eax
  801ac7:	09 c2                	or     %eax,%edx
  801ac9:	89 d0                	mov    %edx,%eax
  801acb:	89 f2                	mov    %esi,%edx
  801acd:	f7 74 24 0c          	divl   0xc(%esp)
  801ad1:	89 d6                	mov    %edx,%esi
  801ad3:	89 c3                	mov    %eax,%ebx
  801ad5:	f7 e5                	mul    %ebp
  801ad7:	39 d6                	cmp    %edx,%esi
  801ad9:	72 19                	jb     801af4 <__udivdi3+0xfc>
  801adb:	74 0b                	je     801ae8 <__udivdi3+0xf0>
  801add:	89 d8                	mov    %ebx,%eax
  801adf:	31 ff                	xor    %edi,%edi
  801ae1:	e9 58 ff ff ff       	jmp    801a3e <__udivdi3+0x46>
  801ae6:	66 90                	xchg   %ax,%ax
  801ae8:	8b 54 24 08          	mov    0x8(%esp),%edx
  801aec:	89 f9                	mov    %edi,%ecx
  801aee:	d3 e2                	shl    %cl,%edx
  801af0:	39 c2                	cmp    %eax,%edx
  801af2:	73 e9                	jae    801add <__udivdi3+0xe5>
  801af4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801af7:	31 ff                	xor    %edi,%edi
  801af9:	e9 40 ff ff ff       	jmp    801a3e <__udivdi3+0x46>
  801afe:	66 90                	xchg   %ax,%ax
  801b00:	31 c0                	xor    %eax,%eax
  801b02:	e9 37 ff ff ff       	jmp    801a3e <__udivdi3+0x46>
  801b07:	90                   	nop

00801b08 <__umoddi3>:
  801b08:	55                   	push   %ebp
  801b09:	57                   	push   %edi
  801b0a:	56                   	push   %esi
  801b0b:	53                   	push   %ebx
  801b0c:	83 ec 1c             	sub    $0x1c,%esp
  801b0f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b13:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b17:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b1b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b1f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b23:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b27:	89 f3                	mov    %esi,%ebx
  801b29:	89 fa                	mov    %edi,%edx
  801b2b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b2f:	89 34 24             	mov    %esi,(%esp)
  801b32:	85 c0                	test   %eax,%eax
  801b34:	75 1a                	jne    801b50 <__umoddi3+0x48>
  801b36:	39 f7                	cmp    %esi,%edi
  801b38:	0f 86 a2 00 00 00    	jbe    801be0 <__umoddi3+0xd8>
  801b3e:	89 c8                	mov    %ecx,%eax
  801b40:	89 f2                	mov    %esi,%edx
  801b42:	f7 f7                	div    %edi
  801b44:	89 d0                	mov    %edx,%eax
  801b46:	31 d2                	xor    %edx,%edx
  801b48:	83 c4 1c             	add    $0x1c,%esp
  801b4b:	5b                   	pop    %ebx
  801b4c:	5e                   	pop    %esi
  801b4d:	5f                   	pop    %edi
  801b4e:	5d                   	pop    %ebp
  801b4f:	c3                   	ret    
  801b50:	39 f0                	cmp    %esi,%eax
  801b52:	0f 87 ac 00 00 00    	ja     801c04 <__umoddi3+0xfc>
  801b58:	0f bd e8             	bsr    %eax,%ebp
  801b5b:	83 f5 1f             	xor    $0x1f,%ebp
  801b5e:	0f 84 ac 00 00 00    	je     801c10 <__umoddi3+0x108>
  801b64:	bf 20 00 00 00       	mov    $0x20,%edi
  801b69:	29 ef                	sub    %ebp,%edi
  801b6b:	89 fe                	mov    %edi,%esi
  801b6d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b71:	89 e9                	mov    %ebp,%ecx
  801b73:	d3 e0                	shl    %cl,%eax
  801b75:	89 d7                	mov    %edx,%edi
  801b77:	89 f1                	mov    %esi,%ecx
  801b79:	d3 ef                	shr    %cl,%edi
  801b7b:	09 c7                	or     %eax,%edi
  801b7d:	89 e9                	mov    %ebp,%ecx
  801b7f:	d3 e2                	shl    %cl,%edx
  801b81:	89 14 24             	mov    %edx,(%esp)
  801b84:	89 d8                	mov    %ebx,%eax
  801b86:	d3 e0                	shl    %cl,%eax
  801b88:	89 c2                	mov    %eax,%edx
  801b8a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b8e:	d3 e0                	shl    %cl,%eax
  801b90:	89 44 24 04          	mov    %eax,0x4(%esp)
  801b94:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b98:	89 f1                	mov    %esi,%ecx
  801b9a:	d3 e8                	shr    %cl,%eax
  801b9c:	09 d0                	or     %edx,%eax
  801b9e:	d3 eb                	shr    %cl,%ebx
  801ba0:	89 da                	mov    %ebx,%edx
  801ba2:	f7 f7                	div    %edi
  801ba4:	89 d3                	mov    %edx,%ebx
  801ba6:	f7 24 24             	mull   (%esp)
  801ba9:	89 c6                	mov    %eax,%esi
  801bab:	89 d1                	mov    %edx,%ecx
  801bad:	39 d3                	cmp    %edx,%ebx
  801baf:	0f 82 87 00 00 00    	jb     801c3c <__umoddi3+0x134>
  801bb5:	0f 84 91 00 00 00    	je     801c4c <__umoddi3+0x144>
  801bbb:	8b 54 24 04          	mov    0x4(%esp),%edx
  801bbf:	29 f2                	sub    %esi,%edx
  801bc1:	19 cb                	sbb    %ecx,%ebx
  801bc3:	89 d8                	mov    %ebx,%eax
  801bc5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801bc9:	d3 e0                	shl    %cl,%eax
  801bcb:	89 e9                	mov    %ebp,%ecx
  801bcd:	d3 ea                	shr    %cl,%edx
  801bcf:	09 d0                	or     %edx,%eax
  801bd1:	89 e9                	mov    %ebp,%ecx
  801bd3:	d3 eb                	shr    %cl,%ebx
  801bd5:	89 da                	mov    %ebx,%edx
  801bd7:	83 c4 1c             	add    $0x1c,%esp
  801bda:	5b                   	pop    %ebx
  801bdb:	5e                   	pop    %esi
  801bdc:	5f                   	pop    %edi
  801bdd:	5d                   	pop    %ebp
  801bde:	c3                   	ret    
  801bdf:	90                   	nop
  801be0:	89 fd                	mov    %edi,%ebp
  801be2:	85 ff                	test   %edi,%edi
  801be4:	75 0b                	jne    801bf1 <__umoddi3+0xe9>
  801be6:	b8 01 00 00 00       	mov    $0x1,%eax
  801beb:	31 d2                	xor    %edx,%edx
  801bed:	f7 f7                	div    %edi
  801bef:	89 c5                	mov    %eax,%ebp
  801bf1:	89 f0                	mov    %esi,%eax
  801bf3:	31 d2                	xor    %edx,%edx
  801bf5:	f7 f5                	div    %ebp
  801bf7:	89 c8                	mov    %ecx,%eax
  801bf9:	f7 f5                	div    %ebp
  801bfb:	89 d0                	mov    %edx,%eax
  801bfd:	e9 44 ff ff ff       	jmp    801b46 <__umoddi3+0x3e>
  801c02:	66 90                	xchg   %ax,%ax
  801c04:	89 c8                	mov    %ecx,%eax
  801c06:	89 f2                	mov    %esi,%edx
  801c08:	83 c4 1c             	add    $0x1c,%esp
  801c0b:	5b                   	pop    %ebx
  801c0c:	5e                   	pop    %esi
  801c0d:	5f                   	pop    %edi
  801c0e:	5d                   	pop    %ebp
  801c0f:	c3                   	ret    
  801c10:	3b 04 24             	cmp    (%esp),%eax
  801c13:	72 06                	jb     801c1b <__umoddi3+0x113>
  801c15:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c19:	77 0f                	ja     801c2a <__umoddi3+0x122>
  801c1b:	89 f2                	mov    %esi,%edx
  801c1d:	29 f9                	sub    %edi,%ecx
  801c1f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c23:	89 14 24             	mov    %edx,(%esp)
  801c26:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c2a:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c2e:	8b 14 24             	mov    (%esp),%edx
  801c31:	83 c4 1c             	add    $0x1c,%esp
  801c34:	5b                   	pop    %ebx
  801c35:	5e                   	pop    %esi
  801c36:	5f                   	pop    %edi
  801c37:	5d                   	pop    %ebp
  801c38:	c3                   	ret    
  801c39:	8d 76 00             	lea    0x0(%esi),%esi
  801c3c:	2b 04 24             	sub    (%esp),%eax
  801c3f:	19 fa                	sbb    %edi,%edx
  801c41:	89 d1                	mov    %edx,%ecx
  801c43:	89 c6                	mov    %eax,%esi
  801c45:	e9 71 ff ff ff       	jmp    801bbb <__umoddi3+0xb3>
  801c4a:	66 90                	xchg   %ax,%ax
  801c4c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c50:	72 ea                	jb     801c3c <__umoddi3+0x134>
  801c52:	89 d9                	mov    %ebx,%ecx
  801c54:	e9 62 ff ff ff       	jmp    801bbb <__umoddi3+0xb3>
