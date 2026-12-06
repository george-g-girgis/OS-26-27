
obj/user/fos_static_data_section:     file format elf32-i386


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
  800031:	e8 1b 00 00 00       	call   800051 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

/// Adding array of 20000 integer on user data section
int arr[20000];

void _main(void)
{	
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 08             	sub    $0x8,%esp
	atomic_cprintf("user data section contains 20,000 integer\n");
  80003e:	83 ec 0c             	sub    $0xc,%esp
  800041:	68 60 1c 80 00       	push   $0x801c60
  800046:	e8 d4 03 00 00       	call   80041f <atomic_cprintf>
  80004b:	83 c4 10             	add    $0x10,%esp
	
	return;	
  80004e:	90                   	nop
}
  80004f:	c9                   	leave  
  800050:	c3                   	ret    

00800051 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800051:	55                   	push   %ebp
  800052:	89 e5                	mov    %esp,%ebp
  800054:	57                   	push   %edi
  800055:	56                   	push   %esi
  800056:	53                   	push   %ebx
  800057:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80005d:	e8 17 15 00 00       	call   801579 <sys_getenvindex>
  800062:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800065:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800068:	89 d0                	mov    %edx,%eax
  80006a:	c1 e0 03             	shl    $0x3,%eax
  80006d:	01 d0                	add    %edx,%eax
  80006f:	c1 e0 05             	shl    $0x5,%eax
  800072:	01 d0                	add    %edx,%eax
  800074:	c1 e0 04             	shl    $0x4,%eax
  800077:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80007c:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800081:	a1 20 30 80 00       	mov    0x803020,%eax
  800086:	8a 40 10             	mov    0x10(%eax),%al
  800089:	84 c0                	test   %al,%al
  80008b:	74 0d                	je     80009a <libmain+0x49>
		binaryname = myEnv->prog_name;
  80008d:	a1 20 30 80 00       	mov    0x803020,%eax
  800092:	83 c0 10             	add    $0x10,%eax
  800095:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80009a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80009e:	7e 0a                	jle    8000aa <libmain+0x59>
		binaryname = argv[0];
  8000a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000a3:	8b 00                	mov    (%eax),%eax
  8000a5:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000aa:	83 ec 08             	sub    $0x8,%esp
  8000ad:	ff 75 0c             	pushl  0xc(%ebp)
  8000b0:	ff 75 08             	pushl  0x8(%ebp)
  8000b3:	e8 80 ff ff ff       	call   800038 <_main>
  8000b8:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000bb:	a1 00 30 80 00       	mov    0x803000,%eax
  8000c0:	85 c0                	test   %eax,%eax
  8000c2:	0f 84 d3 01 00 00    	je     80029b <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000c8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000ce:	bb 07 1e 80 00       	mov    $0x801e07,%ebx
  8000d3:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000d8:	89 c7                	mov    %eax,%edi
  8000da:	89 de                	mov    %ebx,%esi
  8000dc:	89 d1                	mov    %edx,%ecx
  8000de:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e0:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8000e6:	b9 56 00 00 00       	mov    $0x56,%ecx
  8000eb:	b0 00                	mov    $0x0,%al
  8000ed:	89 d7                	mov    %edx,%edi
  8000ef:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8000f1:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8000f8:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8000fb:	83 ec 08             	sub    $0x8,%esp
  8000fe:	50                   	push   %eax
  8000ff:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800105:	50                   	push   %eax
  800106:	e8 6e 16 00 00       	call   801779 <sys_utilities>
  80010b:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80010e:	e8 ee 11 00 00       	call   801301 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800113:	83 ec 0c             	sub    $0xc,%esp
  800116:	68 a4 1c 80 00       	push   $0x801ca4
  80011b:	e8 8d 02 00 00       	call   8003ad <cprintf>
  800120:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800123:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800126:	85 c0                	test   %eax,%eax
  800128:	74 58                	je     800182 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80012a:	e8 68 16 00 00       	call   801797 <sys_get_optimal_num_faults>
  80012f:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800132:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800138:	bb 6b 1e 80 00       	mov    $0x801e6b,%ebx
  80013d:	ba 11 00 00 00       	mov    $0x11,%edx
  800142:	89 c7                	mov    %eax,%edi
  800144:	89 de                	mov    %ebx,%esi
  800146:	89 d1                	mov    %edx,%ecx
  800148:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80014a:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80014d:	b9 53 00 00 00       	mov    $0x53,%ecx
  800152:	b0 00                	mov    $0x0,%al
  800154:	89 d7                	mov    %edx,%edi
  800156:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800158:	83 ec 08             	sub    $0x8,%esp
  80015b:	ff 75 dc             	pushl  -0x24(%ebp)
  80015e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800164:	50                   	push   %eax
  800165:	e8 0f 16 00 00       	call   801779 <sys_utilities>
  80016a:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80016d:	83 ec 08             	sub    $0x8,%esp
  800170:	ff 75 dc             	pushl  -0x24(%ebp)
  800173:	68 cc 1c 80 00       	push   $0x801ccc
  800178:	e8 30 02 00 00       	call   8003ad <cprintf>
  80017d:	83 c4 10             	add    $0x10,%esp
  800180:	eb 59                	jmp    8001db <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800182:	a1 20 30 80 00       	mov    0x803020,%eax
  800187:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80018d:	a1 20 30 80 00       	mov    0x803020,%eax
  800192:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800198:	83 ec 04             	sub    $0x4,%esp
  80019b:	52                   	push   %edx
  80019c:	50                   	push   %eax
  80019d:	68 f0 1c 80 00       	push   $0x801cf0
  8001a2:	e8 06 02 00 00       	call   8003ad <cprintf>
  8001a7:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001aa:	a1 20 30 80 00       	mov    0x803020,%eax
  8001af:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8001b5:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ba:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8001c0:	a1 20 30 80 00       	mov    0x803020,%eax
  8001c5:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8001cb:	51                   	push   %ecx
  8001cc:	52                   	push   %edx
  8001cd:	50                   	push   %eax
  8001ce:	68 1c 1d 80 00       	push   $0x801d1c
  8001d3:	e8 d5 01 00 00       	call   8003ad <cprintf>
  8001d8:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8001db:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e0:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8001e6:	83 ec 08             	sub    $0x8,%esp
  8001e9:	50                   	push   %eax
  8001ea:	68 79 1d 80 00       	push   $0x801d79
  8001ef:	e8 b9 01 00 00       	call   8003ad <cprintf>
  8001f4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8001f7:	83 ec 0c             	sub    $0xc,%esp
  8001fa:	68 92 1d 80 00       	push   $0x801d92
  8001ff:	e8 a9 01 00 00       	call   8003ad <cprintf>
  800204:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800207:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80020e:	eb 28                	jmp    800238 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800210:	a1 20 30 80 00       	mov    0x803020,%eax
  800215:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800218:	81 c2 74 04 00 00    	add    $0x474,%edx
  80021e:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800221:	83 ec 04             	sub    $0x4,%esp
  800224:	50                   	push   %eax
  800225:	ff 75 e4             	pushl  -0x1c(%ebp)
  800228:	68 ae 1d 80 00       	push   $0x801dae
  80022d:	e8 7b 01 00 00       	call   8003ad <cprintf>
  800232:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800235:	ff 45 e4             	incl   -0x1c(%ebp)
  800238:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80023c:	7e d2                	jle    800210 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80023e:	83 ec 0c             	sub    $0xc,%esp
  800241:	68 bd 1d 80 00       	push   $0x801dbd
  800246:	e8 62 01 00 00       	call   8003ad <cprintf>
  80024b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80024e:	a1 20 30 80 00       	mov    0x803020,%eax
  800253:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800259:	83 ec 08             	sub    $0x8,%esp
  80025c:	50                   	push   %eax
  80025d:	68 c4 1d 80 00       	push   $0x801dc4
  800262:	e8 46 01 00 00       	call   8003ad <cprintf>
  800267:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80026a:	a1 20 30 80 00       	mov    0x803020,%eax
  80026f:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800275:	83 ec 08             	sub    $0x8,%esp
  800278:	50                   	push   %eax
  800279:	68 e4 1d 80 00       	push   $0x801de4
  80027e:	e8 2a 01 00 00       	call   8003ad <cprintf>
  800283:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800286:	83 ec 0c             	sub    $0xc,%esp
  800289:	68 a4 1c 80 00       	push   $0x801ca4
  80028e:	e8 1a 01 00 00       	call   8003ad <cprintf>
  800293:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800296:	e8 80 10 00 00       	call   80131b <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80029b:	e8 1f 00 00 00       	call   8002bf <exit>
}
  8002a0:	90                   	nop
  8002a1:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002a4:	5b                   	pop    %ebx
  8002a5:	5e                   	pop    %esi
  8002a6:	5f                   	pop    %edi
  8002a7:	5d                   	pop    %ebp
  8002a8:	c3                   	ret    

008002a9 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002a9:	55                   	push   %ebp
  8002aa:	89 e5                	mov    %esp,%ebp
  8002ac:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002af:	83 ec 0c             	sub    $0xc,%esp
  8002b2:	6a 00                	push   $0x0
  8002b4:	e8 8c 12 00 00       	call   801545 <sys_destroy_env>
  8002b9:	83 c4 10             	add    $0x10,%esp
}
  8002bc:	90                   	nop
  8002bd:	c9                   	leave  
  8002be:	c3                   	ret    

008002bf <exit>:

void
exit(void)
{
  8002bf:	55                   	push   %ebp
  8002c0:	89 e5                	mov    %esp,%ebp
  8002c2:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002c5:	e8 e1 12 00 00       	call   8015ab <sys_exit_env>
}
  8002ca:	90                   	nop
  8002cb:	c9                   	leave  
  8002cc:	c3                   	ret    

008002cd <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002cd:	55                   	push   %ebp
  8002ce:	89 e5                	mov    %esp,%ebp
  8002d0:	53                   	push   %ebx
  8002d1:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8002d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002d7:	8b 00                	mov    (%eax),%eax
  8002d9:	8d 48 01             	lea    0x1(%eax),%ecx
  8002dc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002df:	89 0a                	mov    %ecx,(%edx)
  8002e1:	8b 55 08             	mov    0x8(%ebp),%edx
  8002e4:	88 d1                	mov    %dl,%cl
  8002e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002e9:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8002ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f0:	8b 00                	mov    (%eax),%eax
  8002f2:	3d ff 00 00 00       	cmp    $0xff,%eax
  8002f7:	75 30                	jne    800329 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8002f9:	8b 15 a8 69 81 00    	mov    0x8169a8,%edx
  8002ff:	a0 c0 68 81 00       	mov    0x8168c0,%al
  800304:	0f b6 c0             	movzbl %al,%eax
  800307:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80030a:	8b 09                	mov    (%ecx),%ecx
  80030c:	89 cb                	mov    %ecx,%ebx
  80030e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800311:	83 c1 08             	add    $0x8,%ecx
  800314:	52                   	push   %edx
  800315:	50                   	push   %eax
  800316:	53                   	push   %ebx
  800317:	51                   	push   %ecx
  800318:	e8 a0 0f 00 00       	call   8012bd <sys_cputs>
  80031d:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800320:	8b 45 0c             	mov    0xc(%ebp),%eax
  800323:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800329:	8b 45 0c             	mov    0xc(%ebp),%eax
  80032c:	8b 40 04             	mov    0x4(%eax),%eax
  80032f:	8d 50 01             	lea    0x1(%eax),%edx
  800332:	8b 45 0c             	mov    0xc(%ebp),%eax
  800335:	89 50 04             	mov    %edx,0x4(%eax)
}
  800338:	90                   	nop
  800339:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80033c:	c9                   	leave  
  80033d:	c3                   	ret    

0080033e <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80033e:	55                   	push   %ebp
  80033f:	89 e5                	mov    %esp,%ebp
  800341:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800347:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80034e:	00 00 00 
	b.cnt = 0;
  800351:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800358:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80035b:	ff 75 0c             	pushl  0xc(%ebp)
  80035e:	ff 75 08             	pushl  0x8(%ebp)
  800361:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800367:	50                   	push   %eax
  800368:	68 cd 02 80 00       	push   $0x8002cd
  80036d:	e8 5a 02 00 00       	call   8005cc <vprintfmt>
  800372:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800375:	8b 15 a8 69 81 00    	mov    0x8169a8,%edx
  80037b:	a0 c0 68 81 00       	mov    0x8168c0,%al
  800380:	0f b6 c0             	movzbl %al,%eax
  800383:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800389:	52                   	push   %edx
  80038a:	50                   	push   %eax
  80038b:	51                   	push   %ecx
  80038c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800392:	83 c0 08             	add    $0x8,%eax
  800395:	50                   	push   %eax
  800396:	e8 22 0f 00 00       	call   8012bd <sys_cputs>
  80039b:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80039e:	c6 05 c0 68 81 00 00 	movb   $0x0,0x8168c0
	return b.cnt;
  8003a5:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8003ab:	c9                   	leave  
  8003ac:	c3                   	ret    

008003ad <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8003ad:	55                   	push   %ebp
  8003ae:	89 e5                	mov    %esp,%ebp
  8003b0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003b3:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
	va_start(ap, fmt);
  8003ba:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003bd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8003c3:	83 ec 08             	sub    $0x8,%esp
  8003c6:	ff 75 f4             	pushl  -0xc(%ebp)
  8003c9:	50                   	push   %eax
  8003ca:	e8 6f ff ff ff       	call   80033e <vcprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
  8003d2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8003d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8003d8:	c9                   	leave  
  8003d9:	c3                   	ret    

008003da <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8003da:	55                   	push   %ebp
  8003db:	89 e5                	mov    %esp,%ebp
  8003dd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003e0:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
	curTextClr = (textClr << 8) ; //set text color by the given value
  8003e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ea:	c1 e0 08             	shl    $0x8,%eax
  8003ed:	a3 a8 69 81 00       	mov    %eax,0x8169a8
	va_start(ap, fmt);
  8003f2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003f5:	83 c0 04             	add    $0x4,%eax
  8003f8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003fe:	83 ec 08             	sub    $0x8,%esp
  800401:	ff 75 f4             	pushl  -0xc(%ebp)
  800404:	50                   	push   %eax
  800405:	e8 34 ff ff ff       	call   80033e <vcprintf>
  80040a:	83 c4 10             	add    $0x10,%esp
  80040d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800410:	c7 05 a8 69 81 00 00 	movl   $0x700,0x8169a8
  800417:	07 00 00 

	return cnt;
  80041a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80041d:	c9                   	leave  
  80041e:	c3                   	ret    

0080041f <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80041f:	55                   	push   %ebp
  800420:	89 e5                	mov    %esp,%ebp
  800422:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800425:	e8 d7 0e 00 00       	call   801301 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80042a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80042d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800430:	8b 45 08             	mov    0x8(%ebp),%eax
  800433:	83 ec 08             	sub    $0x8,%esp
  800436:	ff 75 f4             	pushl  -0xc(%ebp)
  800439:	50                   	push   %eax
  80043a:	e8 ff fe ff ff       	call   80033e <vcprintf>
  80043f:	83 c4 10             	add    $0x10,%esp
  800442:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800445:	e8 d1 0e 00 00       	call   80131b <sys_unlock_cons>
	return cnt;
  80044a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80044d:	c9                   	leave  
  80044e:	c3                   	ret    

0080044f <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80044f:	55                   	push   %ebp
  800450:	89 e5                	mov    %esp,%ebp
  800452:	53                   	push   %ebx
  800453:	83 ec 14             	sub    $0x14,%esp
  800456:	8b 45 10             	mov    0x10(%ebp),%eax
  800459:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80045c:	8b 45 14             	mov    0x14(%ebp),%eax
  80045f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800462:	8b 45 18             	mov    0x18(%ebp),%eax
  800465:	ba 00 00 00 00       	mov    $0x0,%edx
  80046a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80046d:	77 55                	ja     8004c4 <printnum+0x75>
  80046f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800472:	72 05                	jb     800479 <printnum+0x2a>
  800474:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800477:	77 4b                	ja     8004c4 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800479:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80047c:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80047f:	8b 45 18             	mov    0x18(%ebp),%eax
  800482:	ba 00 00 00 00       	mov    $0x0,%edx
  800487:	52                   	push   %edx
  800488:	50                   	push   %eax
  800489:	ff 75 f4             	pushl  -0xc(%ebp)
  80048c:	ff 75 f0             	pushl  -0x10(%ebp)
  80048f:	e8 60 15 00 00       	call   8019f4 <__udivdi3>
  800494:	83 c4 10             	add    $0x10,%esp
  800497:	83 ec 04             	sub    $0x4,%esp
  80049a:	ff 75 20             	pushl  0x20(%ebp)
  80049d:	53                   	push   %ebx
  80049e:	ff 75 18             	pushl  0x18(%ebp)
  8004a1:	52                   	push   %edx
  8004a2:	50                   	push   %eax
  8004a3:	ff 75 0c             	pushl  0xc(%ebp)
  8004a6:	ff 75 08             	pushl  0x8(%ebp)
  8004a9:	e8 a1 ff ff ff       	call   80044f <printnum>
  8004ae:	83 c4 20             	add    $0x20,%esp
  8004b1:	eb 1a                	jmp    8004cd <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004b3:	83 ec 08             	sub    $0x8,%esp
  8004b6:	ff 75 0c             	pushl  0xc(%ebp)
  8004b9:	ff 75 20             	pushl  0x20(%ebp)
  8004bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8004bf:	ff d0                	call   *%eax
  8004c1:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004c4:	ff 4d 1c             	decl   0x1c(%ebp)
  8004c7:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004cb:	7f e6                	jg     8004b3 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004cd:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004d0:	bb 00 00 00 00       	mov    $0x0,%ebx
  8004d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8004db:	53                   	push   %ebx
  8004dc:	51                   	push   %ecx
  8004dd:	52                   	push   %edx
  8004de:	50                   	push   %eax
  8004df:	e8 20 16 00 00       	call   801b04 <__umoddi3>
  8004e4:	83 c4 10             	add    $0x10,%esp
  8004e7:	05 f4 20 80 00       	add    $0x8020f4,%eax
  8004ec:	8a 00                	mov    (%eax),%al
  8004ee:	0f be c0             	movsbl %al,%eax
  8004f1:	83 ec 08             	sub    $0x8,%esp
  8004f4:	ff 75 0c             	pushl  0xc(%ebp)
  8004f7:	50                   	push   %eax
  8004f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8004fb:	ff d0                	call   *%eax
  8004fd:	83 c4 10             	add    $0x10,%esp
}
  800500:	90                   	nop
  800501:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800504:	c9                   	leave  
  800505:	c3                   	ret    

00800506 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800506:	55                   	push   %ebp
  800507:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800509:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80050d:	7e 1c                	jle    80052b <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80050f:	8b 45 08             	mov    0x8(%ebp),%eax
  800512:	8b 00                	mov    (%eax),%eax
  800514:	8d 50 08             	lea    0x8(%eax),%edx
  800517:	8b 45 08             	mov    0x8(%ebp),%eax
  80051a:	89 10                	mov    %edx,(%eax)
  80051c:	8b 45 08             	mov    0x8(%ebp),%eax
  80051f:	8b 00                	mov    (%eax),%eax
  800521:	83 e8 08             	sub    $0x8,%eax
  800524:	8b 50 04             	mov    0x4(%eax),%edx
  800527:	8b 00                	mov    (%eax),%eax
  800529:	eb 40                	jmp    80056b <getuint+0x65>
	else if (lflag)
  80052b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80052f:	74 1e                	je     80054f <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800531:	8b 45 08             	mov    0x8(%ebp),%eax
  800534:	8b 00                	mov    (%eax),%eax
  800536:	8d 50 04             	lea    0x4(%eax),%edx
  800539:	8b 45 08             	mov    0x8(%ebp),%eax
  80053c:	89 10                	mov    %edx,(%eax)
  80053e:	8b 45 08             	mov    0x8(%ebp),%eax
  800541:	8b 00                	mov    (%eax),%eax
  800543:	83 e8 04             	sub    $0x4,%eax
  800546:	8b 00                	mov    (%eax),%eax
  800548:	ba 00 00 00 00       	mov    $0x0,%edx
  80054d:	eb 1c                	jmp    80056b <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80054f:	8b 45 08             	mov    0x8(%ebp),%eax
  800552:	8b 00                	mov    (%eax),%eax
  800554:	8d 50 04             	lea    0x4(%eax),%edx
  800557:	8b 45 08             	mov    0x8(%ebp),%eax
  80055a:	89 10                	mov    %edx,(%eax)
  80055c:	8b 45 08             	mov    0x8(%ebp),%eax
  80055f:	8b 00                	mov    (%eax),%eax
  800561:	83 e8 04             	sub    $0x4,%eax
  800564:	8b 00                	mov    (%eax),%eax
  800566:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80056b:	5d                   	pop    %ebp
  80056c:	c3                   	ret    

0080056d <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80056d:	55                   	push   %ebp
  80056e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800570:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800574:	7e 1c                	jle    800592 <getint+0x25>
		return va_arg(*ap, long long);
  800576:	8b 45 08             	mov    0x8(%ebp),%eax
  800579:	8b 00                	mov    (%eax),%eax
  80057b:	8d 50 08             	lea    0x8(%eax),%edx
  80057e:	8b 45 08             	mov    0x8(%ebp),%eax
  800581:	89 10                	mov    %edx,(%eax)
  800583:	8b 45 08             	mov    0x8(%ebp),%eax
  800586:	8b 00                	mov    (%eax),%eax
  800588:	83 e8 08             	sub    $0x8,%eax
  80058b:	8b 50 04             	mov    0x4(%eax),%edx
  80058e:	8b 00                	mov    (%eax),%eax
  800590:	eb 38                	jmp    8005ca <getint+0x5d>
	else if (lflag)
  800592:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800596:	74 1a                	je     8005b2 <getint+0x45>
		return va_arg(*ap, long);
  800598:	8b 45 08             	mov    0x8(%ebp),%eax
  80059b:	8b 00                	mov    (%eax),%eax
  80059d:	8d 50 04             	lea    0x4(%eax),%edx
  8005a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a3:	89 10                	mov    %edx,(%eax)
  8005a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a8:	8b 00                	mov    (%eax),%eax
  8005aa:	83 e8 04             	sub    $0x4,%eax
  8005ad:	8b 00                	mov    (%eax),%eax
  8005af:	99                   	cltd   
  8005b0:	eb 18                	jmp    8005ca <getint+0x5d>
	else
		return va_arg(*ap, int);
  8005b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b5:	8b 00                	mov    (%eax),%eax
  8005b7:	8d 50 04             	lea    0x4(%eax),%edx
  8005ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bd:	89 10                	mov    %edx,(%eax)
  8005bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c2:	8b 00                	mov    (%eax),%eax
  8005c4:	83 e8 04             	sub    $0x4,%eax
  8005c7:	8b 00                	mov    (%eax),%eax
  8005c9:	99                   	cltd   
}
  8005ca:	5d                   	pop    %ebp
  8005cb:	c3                   	ret    

008005cc <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005cc:	55                   	push   %ebp
  8005cd:	89 e5                	mov    %esp,%ebp
  8005cf:	56                   	push   %esi
  8005d0:	53                   	push   %ebx
  8005d1:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005d4:	eb 17                	jmp    8005ed <vprintfmt+0x21>
			if (ch == '\0')
  8005d6:	85 db                	test   %ebx,%ebx
  8005d8:	0f 84 c1 03 00 00    	je     80099f <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8005de:	83 ec 08             	sub    $0x8,%esp
  8005e1:	ff 75 0c             	pushl  0xc(%ebp)
  8005e4:	53                   	push   %ebx
  8005e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e8:	ff d0                	call   *%eax
  8005ea:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005ed:	8b 45 10             	mov    0x10(%ebp),%eax
  8005f0:	8d 50 01             	lea    0x1(%eax),%edx
  8005f3:	89 55 10             	mov    %edx,0x10(%ebp)
  8005f6:	8a 00                	mov    (%eax),%al
  8005f8:	0f b6 d8             	movzbl %al,%ebx
  8005fb:	83 fb 25             	cmp    $0x25,%ebx
  8005fe:	75 d6                	jne    8005d6 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800600:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800604:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80060b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800612:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800619:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800620:	8b 45 10             	mov    0x10(%ebp),%eax
  800623:	8d 50 01             	lea    0x1(%eax),%edx
  800626:	89 55 10             	mov    %edx,0x10(%ebp)
  800629:	8a 00                	mov    (%eax),%al
  80062b:	0f b6 d8             	movzbl %al,%ebx
  80062e:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800631:	83 f8 5b             	cmp    $0x5b,%eax
  800634:	0f 87 3d 03 00 00    	ja     800977 <vprintfmt+0x3ab>
  80063a:	8b 04 85 18 21 80 00 	mov    0x802118(,%eax,4),%eax
  800641:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800643:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800647:	eb d7                	jmp    800620 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800649:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80064d:	eb d1                	jmp    800620 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80064f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800656:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800659:	89 d0                	mov    %edx,%eax
  80065b:	c1 e0 02             	shl    $0x2,%eax
  80065e:	01 d0                	add    %edx,%eax
  800660:	01 c0                	add    %eax,%eax
  800662:	01 d8                	add    %ebx,%eax
  800664:	83 e8 30             	sub    $0x30,%eax
  800667:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80066a:	8b 45 10             	mov    0x10(%ebp),%eax
  80066d:	8a 00                	mov    (%eax),%al
  80066f:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800672:	83 fb 2f             	cmp    $0x2f,%ebx
  800675:	7e 3e                	jle    8006b5 <vprintfmt+0xe9>
  800677:	83 fb 39             	cmp    $0x39,%ebx
  80067a:	7f 39                	jg     8006b5 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80067c:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80067f:	eb d5                	jmp    800656 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800681:	8b 45 14             	mov    0x14(%ebp),%eax
  800684:	83 c0 04             	add    $0x4,%eax
  800687:	89 45 14             	mov    %eax,0x14(%ebp)
  80068a:	8b 45 14             	mov    0x14(%ebp),%eax
  80068d:	83 e8 04             	sub    $0x4,%eax
  800690:	8b 00                	mov    (%eax),%eax
  800692:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800695:	eb 1f                	jmp    8006b6 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800697:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80069b:	79 83                	jns    800620 <vprintfmt+0x54>
				width = 0;
  80069d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006a4:	e9 77 ff ff ff       	jmp    800620 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8006a9:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8006b0:	e9 6b ff ff ff       	jmp    800620 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8006b5:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8006b6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006ba:	0f 89 60 ff ff ff    	jns    800620 <vprintfmt+0x54>
				width = precision, precision = -1;
  8006c0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006c3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006c6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006cd:	e9 4e ff ff ff       	jmp    800620 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8006d2:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8006d5:	e9 46 ff ff ff       	jmp    800620 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8006da:	8b 45 14             	mov    0x14(%ebp),%eax
  8006dd:	83 c0 04             	add    $0x4,%eax
  8006e0:	89 45 14             	mov    %eax,0x14(%ebp)
  8006e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e6:	83 e8 04             	sub    $0x4,%eax
  8006e9:	8b 00                	mov    (%eax),%eax
  8006eb:	83 ec 08             	sub    $0x8,%esp
  8006ee:	ff 75 0c             	pushl  0xc(%ebp)
  8006f1:	50                   	push   %eax
  8006f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f5:	ff d0                	call   *%eax
  8006f7:	83 c4 10             	add    $0x10,%esp
			break;
  8006fa:	e9 9b 02 00 00       	jmp    80099a <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8006ff:	8b 45 14             	mov    0x14(%ebp),%eax
  800702:	83 c0 04             	add    $0x4,%eax
  800705:	89 45 14             	mov    %eax,0x14(%ebp)
  800708:	8b 45 14             	mov    0x14(%ebp),%eax
  80070b:	83 e8 04             	sub    $0x4,%eax
  80070e:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800710:	85 db                	test   %ebx,%ebx
  800712:	79 02                	jns    800716 <vprintfmt+0x14a>
				err = -err;
  800714:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800716:	83 fb 64             	cmp    $0x64,%ebx
  800719:	7f 0b                	jg     800726 <vprintfmt+0x15a>
  80071b:	8b 34 9d 60 1f 80 00 	mov    0x801f60(,%ebx,4),%esi
  800722:	85 f6                	test   %esi,%esi
  800724:	75 19                	jne    80073f <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800726:	53                   	push   %ebx
  800727:	68 05 21 80 00       	push   $0x802105
  80072c:	ff 75 0c             	pushl  0xc(%ebp)
  80072f:	ff 75 08             	pushl  0x8(%ebp)
  800732:	e8 70 02 00 00       	call   8009a7 <printfmt>
  800737:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80073a:	e9 5b 02 00 00       	jmp    80099a <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80073f:	56                   	push   %esi
  800740:	68 0e 21 80 00       	push   $0x80210e
  800745:	ff 75 0c             	pushl  0xc(%ebp)
  800748:	ff 75 08             	pushl  0x8(%ebp)
  80074b:	e8 57 02 00 00       	call   8009a7 <printfmt>
  800750:	83 c4 10             	add    $0x10,%esp
			break;
  800753:	e9 42 02 00 00       	jmp    80099a <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800758:	8b 45 14             	mov    0x14(%ebp),%eax
  80075b:	83 c0 04             	add    $0x4,%eax
  80075e:	89 45 14             	mov    %eax,0x14(%ebp)
  800761:	8b 45 14             	mov    0x14(%ebp),%eax
  800764:	83 e8 04             	sub    $0x4,%eax
  800767:	8b 30                	mov    (%eax),%esi
  800769:	85 f6                	test   %esi,%esi
  80076b:	75 05                	jne    800772 <vprintfmt+0x1a6>
				p = "(null)";
  80076d:	be 11 21 80 00       	mov    $0x802111,%esi
			if (width > 0 && padc != '-')
  800772:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800776:	7e 6d                	jle    8007e5 <vprintfmt+0x219>
  800778:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80077c:	74 67                	je     8007e5 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80077e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800781:	83 ec 08             	sub    $0x8,%esp
  800784:	50                   	push   %eax
  800785:	56                   	push   %esi
  800786:	e8 1e 03 00 00       	call   800aa9 <strnlen>
  80078b:	83 c4 10             	add    $0x10,%esp
  80078e:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800791:	eb 16                	jmp    8007a9 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800793:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800797:	83 ec 08             	sub    $0x8,%esp
  80079a:	ff 75 0c             	pushl  0xc(%ebp)
  80079d:	50                   	push   %eax
  80079e:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a1:	ff d0                	call   *%eax
  8007a3:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007a6:	ff 4d e4             	decl   -0x1c(%ebp)
  8007a9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007ad:	7f e4                	jg     800793 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007af:	eb 34                	jmp    8007e5 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8007b1:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8007b5:	74 1c                	je     8007d3 <vprintfmt+0x207>
  8007b7:	83 fb 1f             	cmp    $0x1f,%ebx
  8007ba:	7e 05                	jle    8007c1 <vprintfmt+0x1f5>
  8007bc:	83 fb 7e             	cmp    $0x7e,%ebx
  8007bf:	7e 12                	jle    8007d3 <vprintfmt+0x207>
					putch('?', putdat);
  8007c1:	83 ec 08             	sub    $0x8,%esp
  8007c4:	ff 75 0c             	pushl  0xc(%ebp)
  8007c7:	6a 3f                	push   $0x3f
  8007c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cc:	ff d0                	call   *%eax
  8007ce:	83 c4 10             	add    $0x10,%esp
  8007d1:	eb 0f                	jmp    8007e2 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8007d3:	83 ec 08             	sub    $0x8,%esp
  8007d6:	ff 75 0c             	pushl  0xc(%ebp)
  8007d9:	53                   	push   %ebx
  8007da:	8b 45 08             	mov    0x8(%ebp),%eax
  8007dd:	ff d0                	call   *%eax
  8007df:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007e2:	ff 4d e4             	decl   -0x1c(%ebp)
  8007e5:	89 f0                	mov    %esi,%eax
  8007e7:	8d 70 01             	lea    0x1(%eax),%esi
  8007ea:	8a 00                	mov    (%eax),%al
  8007ec:	0f be d8             	movsbl %al,%ebx
  8007ef:	85 db                	test   %ebx,%ebx
  8007f1:	74 24                	je     800817 <vprintfmt+0x24b>
  8007f3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007f7:	78 b8                	js     8007b1 <vprintfmt+0x1e5>
  8007f9:	ff 4d e0             	decl   -0x20(%ebp)
  8007fc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800800:	79 af                	jns    8007b1 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800802:	eb 13                	jmp    800817 <vprintfmt+0x24b>
				putch(' ', putdat);
  800804:	83 ec 08             	sub    $0x8,%esp
  800807:	ff 75 0c             	pushl  0xc(%ebp)
  80080a:	6a 20                	push   $0x20
  80080c:	8b 45 08             	mov    0x8(%ebp),%eax
  80080f:	ff d0                	call   *%eax
  800811:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800814:	ff 4d e4             	decl   -0x1c(%ebp)
  800817:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80081b:	7f e7                	jg     800804 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80081d:	e9 78 01 00 00       	jmp    80099a <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800822:	83 ec 08             	sub    $0x8,%esp
  800825:	ff 75 e8             	pushl  -0x18(%ebp)
  800828:	8d 45 14             	lea    0x14(%ebp),%eax
  80082b:	50                   	push   %eax
  80082c:	e8 3c fd ff ff       	call   80056d <getint>
  800831:	83 c4 10             	add    $0x10,%esp
  800834:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800837:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80083a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80083d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800840:	85 d2                	test   %edx,%edx
  800842:	79 23                	jns    800867 <vprintfmt+0x29b>
				putch('-', putdat);
  800844:	83 ec 08             	sub    $0x8,%esp
  800847:	ff 75 0c             	pushl  0xc(%ebp)
  80084a:	6a 2d                	push   $0x2d
  80084c:	8b 45 08             	mov    0x8(%ebp),%eax
  80084f:	ff d0                	call   *%eax
  800851:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800854:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800857:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80085a:	f7 d8                	neg    %eax
  80085c:	83 d2 00             	adc    $0x0,%edx
  80085f:	f7 da                	neg    %edx
  800861:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800864:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800867:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80086e:	e9 bc 00 00 00       	jmp    80092f <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800873:	83 ec 08             	sub    $0x8,%esp
  800876:	ff 75 e8             	pushl  -0x18(%ebp)
  800879:	8d 45 14             	lea    0x14(%ebp),%eax
  80087c:	50                   	push   %eax
  80087d:	e8 84 fc ff ff       	call   800506 <getuint>
  800882:	83 c4 10             	add    $0x10,%esp
  800885:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800888:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80088b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800892:	e9 98 00 00 00       	jmp    80092f <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800897:	83 ec 08             	sub    $0x8,%esp
  80089a:	ff 75 0c             	pushl  0xc(%ebp)
  80089d:	6a 58                	push   $0x58
  80089f:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a2:	ff d0                	call   *%eax
  8008a4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008a7:	83 ec 08             	sub    $0x8,%esp
  8008aa:	ff 75 0c             	pushl  0xc(%ebp)
  8008ad:	6a 58                	push   $0x58
  8008af:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b2:	ff d0                	call   *%eax
  8008b4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008b7:	83 ec 08             	sub    $0x8,%esp
  8008ba:	ff 75 0c             	pushl  0xc(%ebp)
  8008bd:	6a 58                	push   $0x58
  8008bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c2:	ff d0                	call   *%eax
  8008c4:	83 c4 10             	add    $0x10,%esp
			break;
  8008c7:	e9 ce 00 00 00       	jmp    80099a <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008cc:	83 ec 08             	sub    $0x8,%esp
  8008cf:	ff 75 0c             	pushl  0xc(%ebp)
  8008d2:	6a 30                	push   $0x30
  8008d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d7:	ff d0                	call   *%eax
  8008d9:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8008dc:	83 ec 08             	sub    $0x8,%esp
  8008df:	ff 75 0c             	pushl  0xc(%ebp)
  8008e2:	6a 78                	push   $0x78
  8008e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e7:	ff d0                	call   *%eax
  8008e9:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8008ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8008ef:	83 c0 04             	add    $0x4,%eax
  8008f2:	89 45 14             	mov    %eax,0x14(%ebp)
  8008f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f8:	83 e8 04             	sub    $0x4,%eax
  8008fb:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8008fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800900:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800907:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80090e:	eb 1f                	jmp    80092f <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800910:	83 ec 08             	sub    $0x8,%esp
  800913:	ff 75 e8             	pushl  -0x18(%ebp)
  800916:	8d 45 14             	lea    0x14(%ebp),%eax
  800919:	50                   	push   %eax
  80091a:	e8 e7 fb ff ff       	call   800506 <getuint>
  80091f:	83 c4 10             	add    $0x10,%esp
  800922:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800925:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800928:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80092f:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800933:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800936:	83 ec 04             	sub    $0x4,%esp
  800939:	52                   	push   %edx
  80093a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80093d:	50                   	push   %eax
  80093e:	ff 75 f4             	pushl  -0xc(%ebp)
  800941:	ff 75 f0             	pushl  -0x10(%ebp)
  800944:	ff 75 0c             	pushl  0xc(%ebp)
  800947:	ff 75 08             	pushl  0x8(%ebp)
  80094a:	e8 00 fb ff ff       	call   80044f <printnum>
  80094f:	83 c4 20             	add    $0x20,%esp
			break;
  800952:	eb 46                	jmp    80099a <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800954:	83 ec 08             	sub    $0x8,%esp
  800957:	ff 75 0c             	pushl  0xc(%ebp)
  80095a:	53                   	push   %ebx
  80095b:	8b 45 08             	mov    0x8(%ebp),%eax
  80095e:	ff d0                	call   *%eax
  800960:	83 c4 10             	add    $0x10,%esp
			break;
  800963:	eb 35                	jmp    80099a <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800965:	c6 05 c0 68 81 00 00 	movb   $0x0,0x8168c0
			break;
  80096c:	eb 2c                	jmp    80099a <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80096e:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
			break;
  800975:	eb 23                	jmp    80099a <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800977:	83 ec 08             	sub    $0x8,%esp
  80097a:	ff 75 0c             	pushl  0xc(%ebp)
  80097d:	6a 25                	push   $0x25
  80097f:	8b 45 08             	mov    0x8(%ebp),%eax
  800982:	ff d0                	call   *%eax
  800984:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800987:	ff 4d 10             	decl   0x10(%ebp)
  80098a:	eb 03                	jmp    80098f <vprintfmt+0x3c3>
  80098c:	ff 4d 10             	decl   0x10(%ebp)
  80098f:	8b 45 10             	mov    0x10(%ebp),%eax
  800992:	48                   	dec    %eax
  800993:	8a 00                	mov    (%eax),%al
  800995:	3c 25                	cmp    $0x25,%al
  800997:	75 f3                	jne    80098c <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800999:	90                   	nop
		}
	}
  80099a:	e9 35 fc ff ff       	jmp    8005d4 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80099f:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009a0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009a3:	5b                   	pop    %ebx
  8009a4:	5e                   	pop    %esi
  8009a5:	5d                   	pop    %ebp
  8009a6:	c3                   	ret    

008009a7 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8009a7:	55                   	push   %ebp
  8009a8:	89 e5                	mov    %esp,%ebp
  8009aa:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8009ad:	8d 45 10             	lea    0x10(%ebp),%eax
  8009b0:	83 c0 04             	add    $0x4,%eax
  8009b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8009b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8009b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8009bc:	50                   	push   %eax
  8009bd:	ff 75 0c             	pushl  0xc(%ebp)
  8009c0:	ff 75 08             	pushl  0x8(%ebp)
  8009c3:	e8 04 fc ff ff       	call   8005cc <vprintfmt>
  8009c8:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009cb:	90                   	nop
  8009cc:	c9                   	leave  
  8009cd:	c3                   	ret    

008009ce <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009ce:	55                   	push   %ebp
  8009cf:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8009d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009d4:	8b 40 08             	mov    0x8(%eax),%eax
  8009d7:	8d 50 01             	lea    0x1(%eax),%edx
  8009da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009dd:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8009e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009e3:	8b 10                	mov    (%eax),%edx
  8009e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009e8:	8b 40 04             	mov    0x4(%eax),%eax
  8009eb:	39 c2                	cmp    %eax,%edx
  8009ed:	73 12                	jae    800a01 <sprintputch+0x33>
		*b->buf++ = ch;
  8009ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009f2:	8b 00                	mov    (%eax),%eax
  8009f4:	8d 48 01             	lea    0x1(%eax),%ecx
  8009f7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009fa:	89 0a                	mov    %ecx,(%edx)
  8009fc:	8b 55 08             	mov    0x8(%ebp),%edx
  8009ff:	88 10                	mov    %dl,(%eax)
}
  800a01:	90                   	nop
  800a02:	5d                   	pop    %ebp
  800a03:	c3                   	ret    

00800a04 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a04:	55                   	push   %ebp
  800a05:	89 e5                	mov    %esp,%ebp
  800a07:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0d:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a10:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a13:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a16:	8b 45 08             	mov    0x8(%ebp),%eax
  800a19:	01 d0                	add    %edx,%eax
  800a1b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a1e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a25:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a29:	74 06                	je     800a31 <vsnprintf+0x2d>
  800a2b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a2f:	7f 07                	jg     800a38 <vsnprintf+0x34>
		return -E_INVAL;
  800a31:	b8 03 00 00 00       	mov    $0x3,%eax
  800a36:	eb 20                	jmp    800a58 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a38:	ff 75 14             	pushl  0x14(%ebp)
  800a3b:	ff 75 10             	pushl  0x10(%ebp)
  800a3e:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a41:	50                   	push   %eax
  800a42:	68 ce 09 80 00       	push   $0x8009ce
  800a47:	e8 80 fb ff ff       	call   8005cc <vprintfmt>
  800a4c:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a4f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a52:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a55:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a58:	c9                   	leave  
  800a59:	c3                   	ret    

00800a5a <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a5a:	55                   	push   %ebp
  800a5b:	89 e5                	mov    %esp,%ebp
  800a5d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a60:	8d 45 10             	lea    0x10(%ebp),%eax
  800a63:	83 c0 04             	add    $0x4,%eax
  800a66:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a69:	8b 45 10             	mov    0x10(%ebp),%eax
  800a6c:	ff 75 f4             	pushl  -0xc(%ebp)
  800a6f:	50                   	push   %eax
  800a70:	ff 75 0c             	pushl  0xc(%ebp)
  800a73:	ff 75 08             	pushl  0x8(%ebp)
  800a76:	e8 89 ff ff ff       	call   800a04 <vsnprintf>
  800a7b:	83 c4 10             	add    $0x10,%esp
  800a7e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800a81:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800a84:	c9                   	leave  
  800a85:	c3                   	ret    

00800a86 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800a86:	55                   	push   %ebp
  800a87:	89 e5                	mov    %esp,%ebp
  800a89:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800a8c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800a93:	eb 06                	jmp    800a9b <strlen+0x15>
		n++;
  800a95:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800a98:	ff 45 08             	incl   0x8(%ebp)
  800a9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9e:	8a 00                	mov    (%eax),%al
  800aa0:	84 c0                	test   %al,%al
  800aa2:	75 f1                	jne    800a95 <strlen+0xf>
		n++;
	return n;
  800aa4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800aa7:	c9                   	leave  
  800aa8:	c3                   	ret    

00800aa9 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800aa9:	55                   	push   %ebp
  800aaa:	89 e5                	mov    %esp,%ebp
  800aac:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800aaf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ab6:	eb 09                	jmp    800ac1 <strnlen+0x18>
		n++;
  800ab8:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800abb:	ff 45 08             	incl   0x8(%ebp)
  800abe:	ff 4d 0c             	decl   0xc(%ebp)
  800ac1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ac5:	74 09                	je     800ad0 <strnlen+0x27>
  800ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aca:	8a 00                	mov    (%eax),%al
  800acc:	84 c0                	test   %al,%al
  800ace:	75 e8                	jne    800ab8 <strnlen+0xf>
		n++;
	return n;
  800ad0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ad3:	c9                   	leave  
  800ad4:	c3                   	ret    

00800ad5 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ad5:	55                   	push   %ebp
  800ad6:	89 e5                	mov    %esp,%ebp
  800ad8:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800adb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ade:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ae1:	90                   	nop
  800ae2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae5:	8d 50 01             	lea    0x1(%eax),%edx
  800ae8:	89 55 08             	mov    %edx,0x8(%ebp)
  800aeb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800aee:	8d 4a 01             	lea    0x1(%edx),%ecx
  800af1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800af4:	8a 12                	mov    (%edx),%dl
  800af6:	88 10                	mov    %dl,(%eax)
  800af8:	8a 00                	mov    (%eax),%al
  800afa:	84 c0                	test   %al,%al
  800afc:	75 e4                	jne    800ae2 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800afe:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b01:	c9                   	leave  
  800b02:	c3                   	ret    

00800b03 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b03:	55                   	push   %ebp
  800b04:	89 e5                	mov    %esp,%ebp
  800b06:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b09:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b0f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b16:	eb 1f                	jmp    800b37 <strncpy+0x34>
		*dst++ = *src;
  800b18:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1b:	8d 50 01             	lea    0x1(%eax),%edx
  800b1e:	89 55 08             	mov    %edx,0x8(%ebp)
  800b21:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b24:	8a 12                	mov    (%edx),%dl
  800b26:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b28:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b2b:	8a 00                	mov    (%eax),%al
  800b2d:	84 c0                	test   %al,%al
  800b2f:	74 03                	je     800b34 <strncpy+0x31>
			src++;
  800b31:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b34:	ff 45 fc             	incl   -0x4(%ebp)
  800b37:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b3a:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b3d:	72 d9                	jb     800b18 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b3f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b42:	c9                   	leave  
  800b43:	c3                   	ret    

00800b44 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b44:	55                   	push   %ebp
  800b45:	89 e5                	mov    %esp,%ebp
  800b47:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b50:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b54:	74 30                	je     800b86 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b56:	eb 16                	jmp    800b6e <strlcpy+0x2a>
			*dst++ = *src++;
  800b58:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5b:	8d 50 01             	lea    0x1(%eax),%edx
  800b5e:	89 55 08             	mov    %edx,0x8(%ebp)
  800b61:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b64:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b67:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b6a:	8a 12                	mov    (%edx),%dl
  800b6c:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b6e:	ff 4d 10             	decl   0x10(%ebp)
  800b71:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b75:	74 09                	je     800b80 <strlcpy+0x3c>
  800b77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b7a:	8a 00                	mov    (%eax),%al
  800b7c:	84 c0                	test   %al,%al
  800b7e:	75 d8                	jne    800b58 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800b80:	8b 45 08             	mov    0x8(%ebp),%eax
  800b83:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800b86:	8b 55 08             	mov    0x8(%ebp),%edx
  800b89:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b8c:	29 c2                	sub    %eax,%edx
  800b8e:	89 d0                	mov    %edx,%eax
}
  800b90:	c9                   	leave  
  800b91:	c3                   	ret    

00800b92 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800b92:	55                   	push   %ebp
  800b93:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800b95:	eb 06                	jmp    800b9d <strcmp+0xb>
		p++, q++;
  800b97:	ff 45 08             	incl   0x8(%ebp)
  800b9a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800b9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba0:	8a 00                	mov    (%eax),%al
  800ba2:	84 c0                	test   %al,%al
  800ba4:	74 0e                	je     800bb4 <strcmp+0x22>
  800ba6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba9:	8a 10                	mov    (%eax),%dl
  800bab:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bae:	8a 00                	mov    (%eax),%al
  800bb0:	38 c2                	cmp    %al,%dl
  800bb2:	74 e3                	je     800b97 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800bb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb7:	8a 00                	mov    (%eax),%al
  800bb9:	0f b6 d0             	movzbl %al,%edx
  800bbc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bbf:	8a 00                	mov    (%eax),%al
  800bc1:	0f b6 c0             	movzbl %al,%eax
  800bc4:	29 c2                	sub    %eax,%edx
  800bc6:	89 d0                	mov    %edx,%eax
}
  800bc8:	5d                   	pop    %ebp
  800bc9:	c3                   	ret    

00800bca <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800bca:	55                   	push   %ebp
  800bcb:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800bcd:	eb 09                	jmp    800bd8 <strncmp+0xe>
		n--, p++, q++;
  800bcf:	ff 4d 10             	decl   0x10(%ebp)
  800bd2:	ff 45 08             	incl   0x8(%ebp)
  800bd5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800bd8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bdc:	74 17                	je     800bf5 <strncmp+0x2b>
  800bde:	8b 45 08             	mov    0x8(%ebp),%eax
  800be1:	8a 00                	mov    (%eax),%al
  800be3:	84 c0                	test   %al,%al
  800be5:	74 0e                	je     800bf5 <strncmp+0x2b>
  800be7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bea:	8a 10                	mov    (%eax),%dl
  800bec:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bef:	8a 00                	mov    (%eax),%al
  800bf1:	38 c2                	cmp    %al,%dl
  800bf3:	74 da                	je     800bcf <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800bf5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bf9:	75 07                	jne    800c02 <strncmp+0x38>
		return 0;
  800bfb:	b8 00 00 00 00       	mov    $0x0,%eax
  800c00:	eb 14                	jmp    800c16 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c02:	8b 45 08             	mov    0x8(%ebp),%eax
  800c05:	8a 00                	mov    (%eax),%al
  800c07:	0f b6 d0             	movzbl %al,%edx
  800c0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0d:	8a 00                	mov    (%eax),%al
  800c0f:	0f b6 c0             	movzbl %al,%eax
  800c12:	29 c2                	sub    %eax,%edx
  800c14:	89 d0                	mov    %edx,%eax
}
  800c16:	5d                   	pop    %ebp
  800c17:	c3                   	ret    

00800c18 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c18:	55                   	push   %ebp
  800c19:	89 e5                	mov    %esp,%ebp
  800c1b:	83 ec 04             	sub    $0x4,%esp
  800c1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c21:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c24:	eb 12                	jmp    800c38 <strchr+0x20>
		if (*s == c)
  800c26:	8b 45 08             	mov    0x8(%ebp),%eax
  800c29:	8a 00                	mov    (%eax),%al
  800c2b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c2e:	75 05                	jne    800c35 <strchr+0x1d>
			return (char *) s;
  800c30:	8b 45 08             	mov    0x8(%ebp),%eax
  800c33:	eb 11                	jmp    800c46 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c35:	ff 45 08             	incl   0x8(%ebp)
  800c38:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3b:	8a 00                	mov    (%eax),%al
  800c3d:	84 c0                	test   %al,%al
  800c3f:	75 e5                	jne    800c26 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c41:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c46:	c9                   	leave  
  800c47:	c3                   	ret    

00800c48 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c48:	55                   	push   %ebp
  800c49:	89 e5                	mov    %esp,%ebp
  800c4b:	83 ec 04             	sub    $0x4,%esp
  800c4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c51:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c54:	eb 0d                	jmp    800c63 <strfind+0x1b>
		if (*s == c)
  800c56:	8b 45 08             	mov    0x8(%ebp),%eax
  800c59:	8a 00                	mov    (%eax),%al
  800c5b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c5e:	74 0e                	je     800c6e <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c60:	ff 45 08             	incl   0x8(%ebp)
  800c63:	8b 45 08             	mov    0x8(%ebp),%eax
  800c66:	8a 00                	mov    (%eax),%al
  800c68:	84 c0                	test   %al,%al
  800c6a:	75 ea                	jne    800c56 <strfind+0xe>
  800c6c:	eb 01                	jmp    800c6f <strfind+0x27>
		if (*s == c)
			break;
  800c6e:	90                   	nop
	return (char *) s;
  800c6f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c72:	c9                   	leave  
  800c73:	c3                   	ret    

00800c74 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800c74:	55                   	push   %ebp
  800c75:	89 e5                	mov    %esp,%ebp
  800c77:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800c7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800c80:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800c84:	76 63                	jbe    800ce9 <memset+0x75>
		uint64 data_block = c;
  800c86:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c89:	99                   	cltd   
  800c8a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c8d:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800c90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c93:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c96:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800c9a:	c1 e0 08             	shl    $0x8,%eax
  800c9d:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ca0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ca3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ca6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ca9:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800cad:	c1 e0 10             	shl    $0x10,%eax
  800cb0:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cb3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800cb6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cb9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cbc:	89 c2                	mov    %eax,%edx
  800cbe:	b8 00 00 00 00       	mov    $0x0,%eax
  800cc3:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cc6:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800cc9:	eb 18                	jmp    800ce3 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800ccb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800cce:	8d 41 08             	lea    0x8(%ecx),%eax
  800cd1:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800cd4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cd7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cda:	89 01                	mov    %eax,(%ecx)
  800cdc:	89 51 04             	mov    %edx,0x4(%ecx)
  800cdf:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ce3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ce7:	77 e2                	ja     800ccb <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800ce9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ced:	74 23                	je     800d12 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800cef:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800cf2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800cf5:	eb 0e                	jmp    800d05 <memset+0x91>
			*p8++ = (uint8)c;
  800cf7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800cfa:	8d 50 01             	lea    0x1(%eax),%edx
  800cfd:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d00:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d03:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d05:	8b 45 10             	mov    0x10(%ebp),%eax
  800d08:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d0b:	89 55 10             	mov    %edx,0x10(%ebp)
  800d0e:	85 c0                	test   %eax,%eax
  800d10:	75 e5                	jne    800cf7 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d12:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d15:	c9                   	leave  
  800d16:	c3                   	ret    

00800d17 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d17:	55                   	push   %ebp
  800d18:	89 e5                	mov    %esp,%ebp
  800d1a:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d20:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d23:	8b 45 08             	mov    0x8(%ebp),%eax
  800d26:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d29:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d2d:	76 24                	jbe    800d53 <memcpy+0x3c>
		while(n >= 8){
  800d2f:	eb 1c                	jmp    800d4d <memcpy+0x36>
			*d64 = *s64;
  800d31:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d34:	8b 50 04             	mov    0x4(%eax),%edx
  800d37:	8b 00                	mov    (%eax),%eax
  800d39:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d3c:	89 01                	mov    %eax,(%ecx)
  800d3e:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d41:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d45:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d49:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d4d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d51:	77 de                	ja     800d31 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d53:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d57:	74 31                	je     800d8a <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d59:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d5c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d5f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d62:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d65:	eb 16                	jmp    800d7d <memcpy+0x66>
			*d8++ = *s8++;
  800d67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d6a:	8d 50 01             	lea    0x1(%eax),%edx
  800d6d:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d70:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d73:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d76:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800d79:	8a 12                	mov    (%edx),%dl
  800d7b:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800d7d:	8b 45 10             	mov    0x10(%ebp),%eax
  800d80:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d83:	89 55 10             	mov    %edx,0x10(%ebp)
  800d86:	85 c0                	test   %eax,%eax
  800d88:	75 dd                	jne    800d67 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800d8a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d8d:	c9                   	leave  
  800d8e:	c3                   	ret    

00800d8f <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800d8f:	55                   	push   %ebp
  800d90:	89 e5                	mov    %esp,%ebp
  800d92:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800d95:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d98:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800d9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800da1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800da4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800da7:	73 50                	jae    800df9 <memmove+0x6a>
  800da9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800dac:	8b 45 10             	mov    0x10(%ebp),%eax
  800daf:	01 d0                	add    %edx,%eax
  800db1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800db4:	76 43                	jbe    800df9 <memmove+0x6a>
		s += n;
  800db6:	8b 45 10             	mov    0x10(%ebp),%eax
  800db9:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800dbc:	8b 45 10             	mov    0x10(%ebp),%eax
  800dbf:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800dc2:	eb 10                	jmp    800dd4 <memmove+0x45>
			*--d = *--s;
  800dc4:	ff 4d f8             	decl   -0x8(%ebp)
  800dc7:	ff 4d fc             	decl   -0x4(%ebp)
  800dca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dcd:	8a 10                	mov    (%eax),%dl
  800dcf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dd2:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800dd4:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd7:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dda:	89 55 10             	mov    %edx,0x10(%ebp)
  800ddd:	85 c0                	test   %eax,%eax
  800ddf:	75 e3                	jne    800dc4 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800de1:	eb 23                	jmp    800e06 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800de3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800de6:	8d 50 01             	lea    0x1(%eax),%edx
  800de9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800dec:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800def:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df2:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800df5:	8a 12                	mov    (%edx),%dl
  800df7:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800df9:	8b 45 10             	mov    0x10(%ebp),%eax
  800dfc:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dff:	89 55 10             	mov    %edx,0x10(%ebp)
  800e02:	85 c0                	test   %eax,%eax
  800e04:	75 dd                	jne    800de3 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e06:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e09:	c9                   	leave  
  800e0a:	c3                   	ret    

00800e0b <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e0b:	55                   	push   %ebp
  800e0c:	89 e5                	mov    %esp,%ebp
  800e0e:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e11:	8b 45 08             	mov    0x8(%ebp),%eax
  800e14:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e17:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1a:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e1d:	eb 2a                	jmp    800e49 <memcmp+0x3e>
		if (*s1 != *s2)
  800e1f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e22:	8a 10                	mov    (%eax),%dl
  800e24:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e27:	8a 00                	mov    (%eax),%al
  800e29:	38 c2                	cmp    %al,%dl
  800e2b:	74 16                	je     800e43 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e2d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e30:	8a 00                	mov    (%eax),%al
  800e32:	0f b6 d0             	movzbl %al,%edx
  800e35:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e38:	8a 00                	mov    (%eax),%al
  800e3a:	0f b6 c0             	movzbl %al,%eax
  800e3d:	29 c2                	sub    %eax,%edx
  800e3f:	89 d0                	mov    %edx,%eax
  800e41:	eb 18                	jmp    800e5b <memcmp+0x50>
		s1++, s2++;
  800e43:	ff 45 fc             	incl   -0x4(%ebp)
  800e46:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e49:	8b 45 10             	mov    0x10(%ebp),%eax
  800e4c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e4f:	89 55 10             	mov    %edx,0x10(%ebp)
  800e52:	85 c0                	test   %eax,%eax
  800e54:	75 c9                	jne    800e1f <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e56:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e5b:	c9                   	leave  
  800e5c:	c3                   	ret    

00800e5d <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e5d:	55                   	push   %ebp
  800e5e:	89 e5                	mov    %esp,%ebp
  800e60:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e63:	8b 55 08             	mov    0x8(%ebp),%edx
  800e66:	8b 45 10             	mov    0x10(%ebp),%eax
  800e69:	01 d0                	add    %edx,%eax
  800e6b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e6e:	eb 15                	jmp    800e85 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e70:	8b 45 08             	mov    0x8(%ebp),%eax
  800e73:	8a 00                	mov    (%eax),%al
  800e75:	0f b6 d0             	movzbl %al,%edx
  800e78:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7b:	0f b6 c0             	movzbl %al,%eax
  800e7e:	39 c2                	cmp    %eax,%edx
  800e80:	74 0d                	je     800e8f <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800e82:	ff 45 08             	incl   0x8(%ebp)
  800e85:	8b 45 08             	mov    0x8(%ebp),%eax
  800e88:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800e8b:	72 e3                	jb     800e70 <memfind+0x13>
  800e8d:	eb 01                	jmp    800e90 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800e8f:	90                   	nop
	return (void *) s;
  800e90:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e93:	c9                   	leave  
  800e94:	c3                   	ret    

00800e95 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800e95:	55                   	push   %ebp
  800e96:	89 e5                	mov    %esp,%ebp
  800e98:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800e9b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800ea2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800ea9:	eb 03                	jmp    800eae <strtol+0x19>
		s++;
  800eab:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eae:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb1:	8a 00                	mov    (%eax),%al
  800eb3:	3c 20                	cmp    $0x20,%al
  800eb5:	74 f4                	je     800eab <strtol+0x16>
  800eb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eba:	8a 00                	mov    (%eax),%al
  800ebc:	3c 09                	cmp    $0x9,%al
  800ebe:	74 eb                	je     800eab <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800ec0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec3:	8a 00                	mov    (%eax),%al
  800ec5:	3c 2b                	cmp    $0x2b,%al
  800ec7:	75 05                	jne    800ece <strtol+0x39>
		s++;
  800ec9:	ff 45 08             	incl   0x8(%ebp)
  800ecc:	eb 13                	jmp    800ee1 <strtol+0x4c>
	else if (*s == '-')
  800ece:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed1:	8a 00                	mov    (%eax),%al
  800ed3:	3c 2d                	cmp    $0x2d,%al
  800ed5:	75 0a                	jne    800ee1 <strtol+0x4c>
		s++, neg = 1;
  800ed7:	ff 45 08             	incl   0x8(%ebp)
  800eda:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800ee1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee5:	74 06                	je     800eed <strtol+0x58>
  800ee7:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800eeb:	75 20                	jne    800f0d <strtol+0x78>
  800eed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef0:	8a 00                	mov    (%eax),%al
  800ef2:	3c 30                	cmp    $0x30,%al
  800ef4:	75 17                	jne    800f0d <strtol+0x78>
  800ef6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef9:	40                   	inc    %eax
  800efa:	8a 00                	mov    (%eax),%al
  800efc:	3c 78                	cmp    $0x78,%al
  800efe:	75 0d                	jne    800f0d <strtol+0x78>
		s += 2, base = 16;
  800f00:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f04:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f0b:	eb 28                	jmp    800f35 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f0d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f11:	75 15                	jne    800f28 <strtol+0x93>
  800f13:	8b 45 08             	mov    0x8(%ebp),%eax
  800f16:	8a 00                	mov    (%eax),%al
  800f18:	3c 30                	cmp    $0x30,%al
  800f1a:	75 0c                	jne    800f28 <strtol+0x93>
		s++, base = 8;
  800f1c:	ff 45 08             	incl   0x8(%ebp)
  800f1f:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f26:	eb 0d                	jmp    800f35 <strtol+0xa0>
	else if (base == 0)
  800f28:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f2c:	75 07                	jne    800f35 <strtol+0xa0>
		base = 10;
  800f2e:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f35:	8b 45 08             	mov    0x8(%ebp),%eax
  800f38:	8a 00                	mov    (%eax),%al
  800f3a:	3c 2f                	cmp    $0x2f,%al
  800f3c:	7e 19                	jle    800f57 <strtol+0xc2>
  800f3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f41:	8a 00                	mov    (%eax),%al
  800f43:	3c 39                	cmp    $0x39,%al
  800f45:	7f 10                	jg     800f57 <strtol+0xc2>
			dig = *s - '0';
  800f47:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4a:	8a 00                	mov    (%eax),%al
  800f4c:	0f be c0             	movsbl %al,%eax
  800f4f:	83 e8 30             	sub    $0x30,%eax
  800f52:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f55:	eb 42                	jmp    800f99 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f57:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5a:	8a 00                	mov    (%eax),%al
  800f5c:	3c 60                	cmp    $0x60,%al
  800f5e:	7e 19                	jle    800f79 <strtol+0xe4>
  800f60:	8b 45 08             	mov    0x8(%ebp),%eax
  800f63:	8a 00                	mov    (%eax),%al
  800f65:	3c 7a                	cmp    $0x7a,%al
  800f67:	7f 10                	jg     800f79 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f69:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6c:	8a 00                	mov    (%eax),%al
  800f6e:	0f be c0             	movsbl %al,%eax
  800f71:	83 e8 57             	sub    $0x57,%eax
  800f74:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f77:	eb 20                	jmp    800f99 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800f79:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7c:	8a 00                	mov    (%eax),%al
  800f7e:	3c 40                	cmp    $0x40,%al
  800f80:	7e 39                	jle    800fbb <strtol+0x126>
  800f82:	8b 45 08             	mov    0x8(%ebp),%eax
  800f85:	8a 00                	mov    (%eax),%al
  800f87:	3c 5a                	cmp    $0x5a,%al
  800f89:	7f 30                	jg     800fbb <strtol+0x126>
			dig = *s - 'A' + 10;
  800f8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8e:	8a 00                	mov    (%eax),%al
  800f90:	0f be c0             	movsbl %al,%eax
  800f93:	83 e8 37             	sub    $0x37,%eax
  800f96:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800f99:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800f9c:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f9f:	7d 19                	jge    800fba <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800fa1:	ff 45 08             	incl   0x8(%ebp)
  800fa4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fa7:	0f af 45 10          	imul   0x10(%ebp),%eax
  800fab:	89 c2                	mov    %eax,%edx
  800fad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fb0:	01 d0                	add    %edx,%eax
  800fb2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800fb5:	e9 7b ff ff ff       	jmp    800f35 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800fba:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fbb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fbf:	74 08                	je     800fc9 <strtol+0x134>
		*endptr = (char *) s;
  800fc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc4:	8b 55 08             	mov    0x8(%ebp),%edx
  800fc7:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800fc9:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800fcd:	74 07                	je     800fd6 <strtol+0x141>
  800fcf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd2:	f7 d8                	neg    %eax
  800fd4:	eb 03                	jmp    800fd9 <strtol+0x144>
  800fd6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fd9:	c9                   	leave  
  800fda:	c3                   	ret    

00800fdb <ltostr>:

void
ltostr(long value, char *str)
{
  800fdb:	55                   	push   %ebp
  800fdc:	89 e5                	mov    %esp,%ebp
  800fde:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800fe1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  800fe8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  800fef:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ff3:	79 13                	jns    801008 <ltostr+0x2d>
	{
		neg = 1;
  800ff5:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  800ffc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fff:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801002:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801005:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801008:	8b 45 08             	mov    0x8(%ebp),%eax
  80100b:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801010:	99                   	cltd   
  801011:	f7 f9                	idiv   %ecx
  801013:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801016:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801019:	8d 50 01             	lea    0x1(%eax),%edx
  80101c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80101f:	89 c2                	mov    %eax,%edx
  801021:	8b 45 0c             	mov    0xc(%ebp),%eax
  801024:	01 d0                	add    %edx,%eax
  801026:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801029:	83 c2 30             	add    $0x30,%edx
  80102c:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80102e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801031:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801036:	f7 e9                	imul   %ecx
  801038:	c1 fa 02             	sar    $0x2,%edx
  80103b:	89 c8                	mov    %ecx,%eax
  80103d:	c1 f8 1f             	sar    $0x1f,%eax
  801040:	29 c2                	sub    %eax,%edx
  801042:	89 d0                	mov    %edx,%eax
  801044:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801047:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80104b:	75 bb                	jne    801008 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80104d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801054:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801057:	48                   	dec    %eax
  801058:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80105b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80105f:	74 3d                	je     80109e <ltostr+0xc3>
		start = 1 ;
  801061:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801068:	eb 34                	jmp    80109e <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80106a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80106d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801070:	01 d0                	add    %edx,%eax
  801072:	8a 00                	mov    (%eax),%al
  801074:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801077:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107d:	01 c2                	add    %eax,%edx
  80107f:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801082:	8b 45 0c             	mov    0xc(%ebp),%eax
  801085:	01 c8                	add    %ecx,%eax
  801087:	8a 00                	mov    (%eax),%al
  801089:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80108b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80108e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801091:	01 c2                	add    %eax,%edx
  801093:	8a 45 eb             	mov    -0x15(%ebp),%al
  801096:	88 02                	mov    %al,(%edx)
		start++ ;
  801098:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80109b:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80109e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010a1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010a4:	7c c4                	jl     80106a <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010a6:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8010a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ac:	01 d0                	add    %edx,%eax
  8010ae:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8010b1:	90                   	nop
  8010b2:	c9                   	leave  
  8010b3:	c3                   	ret    

008010b4 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010b4:	55                   	push   %ebp
  8010b5:	89 e5                	mov    %esp,%ebp
  8010b7:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010ba:	ff 75 08             	pushl  0x8(%ebp)
  8010bd:	e8 c4 f9 ff ff       	call   800a86 <strlen>
  8010c2:	83 c4 04             	add    $0x4,%esp
  8010c5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010c8:	ff 75 0c             	pushl  0xc(%ebp)
  8010cb:	e8 b6 f9 ff ff       	call   800a86 <strlen>
  8010d0:	83 c4 04             	add    $0x4,%esp
  8010d3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8010d6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8010dd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8010e4:	eb 17                	jmp    8010fd <strcconcat+0x49>
		final[s] = str1[s] ;
  8010e6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ec:	01 c2                	add    %eax,%edx
  8010ee:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f4:	01 c8                	add    %ecx,%eax
  8010f6:	8a 00                	mov    (%eax),%al
  8010f8:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8010fa:	ff 45 fc             	incl   -0x4(%ebp)
  8010fd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801100:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801103:	7c e1                	jl     8010e6 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801105:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80110c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801113:	eb 1f                	jmp    801134 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801115:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801118:	8d 50 01             	lea    0x1(%eax),%edx
  80111b:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80111e:	89 c2                	mov    %eax,%edx
  801120:	8b 45 10             	mov    0x10(%ebp),%eax
  801123:	01 c2                	add    %eax,%edx
  801125:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801128:	8b 45 0c             	mov    0xc(%ebp),%eax
  80112b:	01 c8                	add    %ecx,%eax
  80112d:	8a 00                	mov    (%eax),%al
  80112f:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801131:	ff 45 f8             	incl   -0x8(%ebp)
  801134:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801137:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80113a:	7c d9                	jl     801115 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80113c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80113f:	8b 45 10             	mov    0x10(%ebp),%eax
  801142:	01 d0                	add    %edx,%eax
  801144:	c6 00 00             	movb   $0x0,(%eax)
}
  801147:	90                   	nop
  801148:	c9                   	leave  
  801149:	c3                   	ret    

0080114a <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80114a:	55                   	push   %ebp
  80114b:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80114d:	8b 45 14             	mov    0x14(%ebp),%eax
  801150:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801156:	8b 45 14             	mov    0x14(%ebp),%eax
  801159:	8b 00                	mov    (%eax),%eax
  80115b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801162:	8b 45 10             	mov    0x10(%ebp),%eax
  801165:	01 d0                	add    %edx,%eax
  801167:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80116d:	eb 0c                	jmp    80117b <strsplit+0x31>
			*string++ = 0;
  80116f:	8b 45 08             	mov    0x8(%ebp),%eax
  801172:	8d 50 01             	lea    0x1(%eax),%edx
  801175:	89 55 08             	mov    %edx,0x8(%ebp)
  801178:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80117b:	8b 45 08             	mov    0x8(%ebp),%eax
  80117e:	8a 00                	mov    (%eax),%al
  801180:	84 c0                	test   %al,%al
  801182:	74 18                	je     80119c <strsplit+0x52>
  801184:	8b 45 08             	mov    0x8(%ebp),%eax
  801187:	8a 00                	mov    (%eax),%al
  801189:	0f be c0             	movsbl %al,%eax
  80118c:	50                   	push   %eax
  80118d:	ff 75 0c             	pushl  0xc(%ebp)
  801190:	e8 83 fa ff ff       	call   800c18 <strchr>
  801195:	83 c4 08             	add    $0x8,%esp
  801198:	85 c0                	test   %eax,%eax
  80119a:	75 d3                	jne    80116f <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80119c:	8b 45 08             	mov    0x8(%ebp),%eax
  80119f:	8a 00                	mov    (%eax),%al
  8011a1:	84 c0                	test   %al,%al
  8011a3:	74 5a                	je     8011ff <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8011a8:	8b 00                	mov    (%eax),%eax
  8011aa:	83 f8 0f             	cmp    $0xf,%eax
  8011ad:	75 07                	jne    8011b6 <strsplit+0x6c>
		{
			return 0;
  8011af:	b8 00 00 00 00       	mov    $0x0,%eax
  8011b4:	eb 66                	jmp    80121c <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8011b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8011b9:	8b 00                	mov    (%eax),%eax
  8011bb:	8d 48 01             	lea    0x1(%eax),%ecx
  8011be:	8b 55 14             	mov    0x14(%ebp),%edx
  8011c1:	89 0a                	mov    %ecx,(%edx)
  8011c3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011ca:	8b 45 10             	mov    0x10(%ebp),%eax
  8011cd:	01 c2                	add    %eax,%edx
  8011cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d2:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011d4:	eb 03                	jmp    8011d9 <strsplit+0x8f>
			string++;
  8011d6:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dc:	8a 00                	mov    (%eax),%al
  8011de:	84 c0                	test   %al,%al
  8011e0:	74 8b                	je     80116d <strsplit+0x23>
  8011e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e5:	8a 00                	mov    (%eax),%al
  8011e7:	0f be c0             	movsbl %al,%eax
  8011ea:	50                   	push   %eax
  8011eb:	ff 75 0c             	pushl  0xc(%ebp)
  8011ee:	e8 25 fa ff ff       	call   800c18 <strchr>
  8011f3:	83 c4 08             	add    $0x8,%esp
  8011f6:	85 c0                	test   %eax,%eax
  8011f8:	74 dc                	je     8011d6 <strsplit+0x8c>
			string++;
	}
  8011fa:	e9 6e ff ff ff       	jmp    80116d <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8011ff:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801200:	8b 45 14             	mov    0x14(%ebp),%eax
  801203:	8b 00                	mov    (%eax),%eax
  801205:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80120c:	8b 45 10             	mov    0x10(%ebp),%eax
  80120f:	01 d0                	add    %edx,%eax
  801211:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801217:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80121c:	c9                   	leave  
  80121d:	c3                   	ret    

0080121e <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80121e:	55                   	push   %ebp
  80121f:	89 e5                	mov    %esp,%ebp
  801221:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801224:	8b 45 08             	mov    0x8(%ebp),%eax
  801227:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80122a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801231:	eb 4a                	jmp    80127d <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801233:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801236:	8b 45 08             	mov    0x8(%ebp),%eax
  801239:	01 c2                	add    %eax,%edx
  80123b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80123e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801241:	01 c8                	add    %ecx,%eax
  801243:	8a 00                	mov    (%eax),%al
  801245:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801247:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80124a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80124d:	01 d0                	add    %edx,%eax
  80124f:	8a 00                	mov    (%eax),%al
  801251:	3c 40                	cmp    $0x40,%al
  801253:	7e 25                	jle    80127a <str2lower+0x5c>
  801255:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801258:	8b 45 0c             	mov    0xc(%ebp),%eax
  80125b:	01 d0                	add    %edx,%eax
  80125d:	8a 00                	mov    (%eax),%al
  80125f:	3c 5a                	cmp    $0x5a,%al
  801261:	7f 17                	jg     80127a <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801263:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801266:	8b 45 08             	mov    0x8(%ebp),%eax
  801269:	01 d0                	add    %edx,%eax
  80126b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80126e:	8b 55 08             	mov    0x8(%ebp),%edx
  801271:	01 ca                	add    %ecx,%edx
  801273:	8a 12                	mov    (%edx),%dl
  801275:	83 c2 20             	add    $0x20,%edx
  801278:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80127a:	ff 45 fc             	incl   -0x4(%ebp)
  80127d:	ff 75 0c             	pushl  0xc(%ebp)
  801280:	e8 01 f8 ff ff       	call   800a86 <strlen>
  801285:	83 c4 04             	add    $0x4,%esp
  801288:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80128b:	7f a6                	jg     801233 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80128d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801290:	c9                   	leave  
  801291:	c3                   	ret    

00801292 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801292:	55                   	push   %ebp
  801293:	89 e5                	mov    %esp,%ebp
  801295:	57                   	push   %edi
  801296:	56                   	push   %esi
  801297:	53                   	push   %ebx
  801298:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80129b:	8b 45 08             	mov    0x8(%ebp),%eax
  80129e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012a4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8012a7:	8b 7d 18             	mov    0x18(%ebp),%edi
  8012aa:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8012ad:	cd 30                	int    $0x30
  8012af:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8012b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012b5:	83 c4 10             	add    $0x10,%esp
  8012b8:	5b                   	pop    %ebx
  8012b9:	5e                   	pop    %esi
  8012ba:	5f                   	pop    %edi
  8012bb:	5d                   	pop    %ebp
  8012bc:	c3                   	ret    

008012bd <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012bd:	55                   	push   %ebp
  8012be:	89 e5                	mov    %esp,%ebp
  8012c0:	83 ec 04             	sub    $0x4,%esp
  8012c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012c9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012cc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d3:	6a 00                	push   $0x0
  8012d5:	51                   	push   %ecx
  8012d6:	52                   	push   %edx
  8012d7:	ff 75 0c             	pushl  0xc(%ebp)
  8012da:	50                   	push   %eax
  8012db:	6a 00                	push   $0x0
  8012dd:	e8 b0 ff ff ff       	call   801292 <syscall>
  8012e2:	83 c4 18             	add    $0x18,%esp
}
  8012e5:	90                   	nop
  8012e6:	c9                   	leave  
  8012e7:	c3                   	ret    

008012e8 <sys_cgetc>:

int
sys_cgetc(void)
{
  8012e8:	55                   	push   %ebp
  8012e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8012eb:	6a 00                	push   $0x0
  8012ed:	6a 00                	push   $0x0
  8012ef:	6a 00                	push   $0x0
  8012f1:	6a 00                	push   $0x0
  8012f3:	6a 00                	push   $0x0
  8012f5:	6a 02                	push   $0x2
  8012f7:	e8 96 ff ff ff       	call   801292 <syscall>
  8012fc:	83 c4 18             	add    $0x18,%esp
}
  8012ff:	c9                   	leave  
  801300:	c3                   	ret    

00801301 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801301:	55                   	push   %ebp
  801302:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801304:	6a 00                	push   $0x0
  801306:	6a 00                	push   $0x0
  801308:	6a 00                	push   $0x0
  80130a:	6a 00                	push   $0x0
  80130c:	6a 00                	push   $0x0
  80130e:	6a 03                	push   $0x3
  801310:	e8 7d ff ff ff       	call   801292 <syscall>
  801315:	83 c4 18             	add    $0x18,%esp
}
  801318:	90                   	nop
  801319:	c9                   	leave  
  80131a:	c3                   	ret    

0080131b <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80131b:	55                   	push   %ebp
  80131c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80131e:	6a 00                	push   $0x0
  801320:	6a 00                	push   $0x0
  801322:	6a 00                	push   $0x0
  801324:	6a 00                	push   $0x0
  801326:	6a 00                	push   $0x0
  801328:	6a 04                	push   $0x4
  80132a:	e8 63 ff ff ff       	call   801292 <syscall>
  80132f:	83 c4 18             	add    $0x18,%esp
}
  801332:	90                   	nop
  801333:	c9                   	leave  
  801334:	c3                   	ret    

00801335 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801335:	55                   	push   %ebp
  801336:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801338:	8b 55 0c             	mov    0xc(%ebp),%edx
  80133b:	8b 45 08             	mov    0x8(%ebp),%eax
  80133e:	6a 00                	push   $0x0
  801340:	6a 00                	push   $0x0
  801342:	6a 00                	push   $0x0
  801344:	52                   	push   %edx
  801345:	50                   	push   %eax
  801346:	6a 08                	push   $0x8
  801348:	e8 45 ff ff ff       	call   801292 <syscall>
  80134d:	83 c4 18             	add    $0x18,%esp
}
  801350:	c9                   	leave  
  801351:	c3                   	ret    

00801352 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801352:	55                   	push   %ebp
  801353:	89 e5                	mov    %esp,%ebp
  801355:	56                   	push   %esi
  801356:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801357:	8b 75 18             	mov    0x18(%ebp),%esi
  80135a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80135d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801360:	8b 55 0c             	mov    0xc(%ebp),%edx
  801363:	8b 45 08             	mov    0x8(%ebp),%eax
  801366:	56                   	push   %esi
  801367:	53                   	push   %ebx
  801368:	51                   	push   %ecx
  801369:	52                   	push   %edx
  80136a:	50                   	push   %eax
  80136b:	6a 09                	push   $0x9
  80136d:	e8 20 ff ff ff       	call   801292 <syscall>
  801372:	83 c4 18             	add    $0x18,%esp
}
  801375:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801378:	5b                   	pop    %ebx
  801379:	5e                   	pop    %esi
  80137a:	5d                   	pop    %ebp
  80137b:	c3                   	ret    

0080137c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80137c:	55                   	push   %ebp
  80137d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80137f:	6a 00                	push   $0x0
  801381:	6a 00                	push   $0x0
  801383:	6a 00                	push   $0x0
  801385:	6a 00                	push   $0x0
  801387:	ff 75 08             	pushl  0x8(%ebp)
  80138a:	6a 0a                	push   $0xa
  80138c:	e8 01 ff ff ff       	call   801292 <syscall>
  801391:	83 c4 18             	add    $0x18,%esp
}
  801394:	c9                   	leave  
  801395:	c3                   	ret    

00801396 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801396:	55                   	push   %ebp
  801397:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801399:	6a 00                	push   $0x0
  80139b:	6a 00                	push   $0x0
  80139d:	6a 00                	push   $0x0
  80139f:	ff 75 0c             	pushl  0xc(%ebp)
  8013a2:	ff 75 08             	pushl  0x8(%ebp)
  8013a5:	6a 0b                	push   $0xb
  8013a7:	e8 e6 fe ff ff       	call   801292 <syscall>
  8013ac:	83 c4 18             	add    $0x18,%esp
}
  8013af:	c9                   	leave  
  8013b0:	c3                   	ret    

008013b1 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8013b1:	55                   	push   %ebp
  8013b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013b4:	6a 00                	push   $0x0
  8013b6:	6a 00                	push   $0x0
  8013b8:	6a 00                	push   $0x0
  8013ba:	6a 00                	push   $0x0
  8013bc:	6a 00                	push   $0x0
  8013be:	6a 0c                	push   $0xc
  8013c0:	e8 cd fe ff ff       	call   801292 <syscall>
  8013c5:	83 c4 18             	add    $0x18,%esp
}
  8013c8:	c9                   	leave  
  8013c9:	c3                   	ret    

008013ca <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013ca:	55                   	push   %ebp
  8013cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013cd:	6a 00                	push   $0x0
  8013cf:	6a 00                	push   $0x0
  8013d1:	6a 00                	push   $0x0
  8013d3:	6a 00                	push   $0x0
  8013d5:	6a 00                	push   $0x0
  8013d7:	6a 0d                	push   $0xd
  8013d9:	e8 b4 fe ff ff       	call   801292 <syscall>
  8013de:	83 c4 18             	add    $0x18,%esp
}
  8013e1:	c9                   	leave  
  8013e2:	c3                   	ret    

008013e3 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8013e3:	55                   	push   %ebp
  8013e4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8013e6:	6a 00                	push   $0x0
  8013e8:	6a 00                	push   $0x0
  8013ea:	6a 00                	push   $0x0
  8013ec:	6a 00                	push   $0x0
  8013ee:	6a 00                	push   $0x0
  8013f0:	6a 0e                	push   $0xe
  8013f2:	e8 9b fe ff ff       	call   801292 <syscall>
  8013f7:	83 c4 18             	add    $0x18,%esp
}
  8013fa:	c9                   	leave  
  8013fb:	c3                   	ret    

008013fc <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8013fc:	55                   	push   %ebp
  8013fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8013ff:	6a 00                	push   $0x0
  801401:	6a 00                	push   $0x0
  801403:	6a 00                	push   $0x0
  801405:	6a 00                	push   $0x0
  801407:	6a 00                	push   $0x0
  801409:	6a 0f                	push   $0xf
  80140b:	e8 82 fe ff ff       	call   801292 <syscall>
  801410:	83 c4 18             	add    $0x18,%esp
}
  801413:	c9                   	leave  
  801414:	c3                   	ret    

00801415 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801415:	55                   	push   %ebp
  801416:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801418:	6a 00                	push   $0x0
  80141a:	6a 00                	push   $0x0
  80141c:	6a 00                	push   $0x0
  80141e:	6a 00                	push   $0x0
  801420:	ff 75 08             	pushl  0x8(%ebp)
  801423:	6a 10                	push   $0x10
  801425:	e8 68 fe ff ff       	call   801292 <syscall>
  80142a:	83 c4 18             	add    $0x18,%esp
}
  80142d:	c9                   	leave  
  80142e:	c3                   	ret    

0080142f <sys_scarce_memory>:

void sys_scarce_memory()
{
  80142f:	55                   	push   %ebp
  801430:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801432:	6a 00                	push   $0x0
  801434:	6a 00                	push   $0x0
  801436:	6a 00                	push   $0x0
  801438:	6a 00                	push   $0x0
  80143a:	6a 00                	push   $0x0
  80143c:	6a 11                	push   $0x11
  80143e:	e8 4f fe ff ff       	call   801292 <syscall>
  801443:	83 c4 18             	add    $0x18,%esp
}
  801446:	90                   	nop
  801447:	c9                   	leave  
  801448:	c3                   	ret    

00801449 <sys_cputc>:

void
sys_cputc(const char c)
{
  801449:	55                   	push   %ebp
  80144a:	89 e5                	mov    %esp,%ebp
  80144c:	83 ec 04             	sub    $0x4,%esp
  80144f:	8b 45 08             	mov    0x8(%ebp),%eax
  801452:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801455:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801459:	6a 00                	push   $0x0
  80145b:	6a 00                	push   $0x0
  80145d:	6a 00                	push   $0x0
  80145f:	6a 00                	push   $0x0
  801461:	50                   	push   %eax
  801462:	6a 01                	push   $0x1
  801464:	e8 29 fe ff ff       	call   801292 <syscall>
  801469:	83 c4 18             	add    $0x18,%esp
}
  80146c:	90                   	nop
  80146d:	c9                   	leave  
  80146e:	c3                   	ret    

0080146f <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80146f:	55                   	push   %ebp
  801470:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801472:	6a 00                	push   $0x0
  801474:	6a 00                	push   $0x0
  801476:	6a 00                	push   $0x0
  801478:	6a 00                	push   $0x0
  80147a:	6a 00                	push   $0x0
  80147c:	6a 14                	push   $0x14
  80147e:	e8 0f fe ff ff       	call   801292 <syscall>
  801483:	83 c4 18             	add    $0x18,%esp
}
  801486:	90                   	nop
  801487:	c9                   	leave  
  801488:	c3                   	ret    

00801489 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801489:	55                   	push   %ebp
  80148a:	89 e5                	mov    %esp,%ebp
  80148c:	83 ec 04             	sub    $0x4,%esp
  80148f:	8b 45 10             	mov    0x10(%ebp),%eax
  801492:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801495:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801498:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80149c:	8b 45 08             	mov    0x8(%ebp),%eax
  80149f:	6a 00                	push   $0x0
  8014a1:	51                   	push   %ecx
  8014a2:	52                   	push   %edx
  8014a3:	ff 75 0c             	pushl  0xc(%ebp)
  8014a6:	50                   	push   %eax
  8014a7:	6a 15                	push   $0x15
  8014a9:	e8 e4 fd ff ff       	call   801292 <syscall>
  8014ae:	83 c4 18             	add    $0x18,%esp
}
  8014b1:	c9                   	leave  
  8014b2:	c3                   	ret    

008014b3 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014b3:	55                   	push   %ebp
  8014b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8014b6:	8b 55 10             	mov    0x10(%ebp),%edx
  8014b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bc:	6a 00                	push   $0x0
  8014be:	6a 00                	push   $0x0
  8014c0:	52                   	push   %edx
  8014c1:	50                   	push   %eax
  8014c2:	ff 75 08             	pushl  0x8(%ebp)
  8014c5:	6a 16                	push   $0x16
  8014c7:	e8 c6 fd ff ff       	call   801292 <syscall>
  8014cc:	83 c4 18             	add    $0x18,%esp
}
  8014cf:	c9                   	leave  
  8014d0:	c3                   	ret    

008014d1 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8014d1:	55                   	push   %ebp
  8014d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014da:	6a 00                	push   $0x0
  8014dc:	6a 00                	push   $0x0
  8014de:	6a 00                	push   $0x0
  8014e0:	52                   	push   %edx
  8014e1:	50                   	push   %eax
  8014e2:	6a 17                	push   $0x17
  8014e4:	e8 a9 fd ff ff       	call   801292 <syscall>
  8014e9:	83 c4 18             	add    $0x18,%esp
}
  8014ec:	c9                   	leave  
  8014ed:	c3                   	ret    

008014ee <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8014ee:	55                   	push   %ebp
  8014ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f7:	6a 00                	push   $0x0
  8014f9:	6a 00                	push   $0x0
  8014fb:	6a 00                	push   $0x0
  8014fd:	52                   	push   %edx
  8014fe:	50                   	push   %eax
  8014ff:	6a 18                	push   $0x18
  801501:	e8 8c fd ff ff       	call   801292 <syscall>
  801506:	83 c4 18             	add    $0x18,%esp
}
  801509:	c9                   	leave  
  80150a:	c3                   	ret    

0080150b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80150b:	55                   	push   %ebp
  80150c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80150e:	8b 45 08             	mov    0x8(%ebp),%eax
  801511:	6a 00                	push   $0x0
  801513:	ff 75 14             	pushl  0x14(%ebp)
  801516:	ff 75 10             	pushl  0x10(%ebp)
  801519:	ff 75 0c             	pushl  0xc(%ebp)
  80151c:	50                   	push   %eax
  80151d:	6a 19                	push   $0x19
  80151f:	e8 6e fd ff ff       	call   801292 <syscall>
  801524:	83 c4 18             	add    $0x18,%esp
}
  801527:	c9                   	leave  
  801528:	c3                   	ret    

00801529 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801529:	55                   	push   %ebp
  80152a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80152c:	8b 45 08             	mov    0x8(%ebp),%eax
  80152f:	6a 00                	push   $0x0
  801531:	6a 00                	push   $0x0
  801533:	6a 00                	push   $0x0
  801535:	6a 00                	push   $0x0
  801537:	50                   	push   %eax
  801538:	6a 1a                	push   $0x1a
  80153a:	e8 53 fd ff ff       	call   801292 <syscall>
  80153f:	83 c4 18             	add    $0x18,%esp
}
  801542:	90                   	nop
  801543:	c9                   	leave  
  801544:	c3                   	ret    

00801545 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801545:	55                   	push   %ebp
  801546:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801548:	8b 45 08             	mov    0x8(%ebp),%eax
  80154b:	6a 00                	push   $0x0
  80154d:	6a 00                	push   $0x0
  80154f:	6a 00                	push   $0x0
  801551:	6a 00                	push   $0x0
  801553:	50                   	push   %eax
  801554:	6a 1b                	push   $0x1b
  801556:	e8 37 fd ff ff       	call   801292 <syscall>
  80155b:	83 c4 18             	add    $0x18,%esp
}
  80155e:	c9                   	leave  
  80155f:	c3                   	ret    

00801560 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801560:	55                   	push   %ebp
  801561:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801563:	6a 00                	push   $0x0
  801565:	6a 00                	push   $0x0
  801567:	6a 00                	push   $0x0
  801569:	6a 00                	push   $0x0
  80156b:	6a 00                	push   $0x0
  80156d:	6a 05                	push   $0x5
  80156f:	e8 1e fd ff ff       	call   801292 <syscall>
  801574:	83 c4 18             	add    $0x18,%esp
}
  801577:	c9                   	leave  
  801578:	c3                   	ret    

00801579 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801579:	55                   	push   %ebp
  80157a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80157c:	6a 00                	push   $0x0
  80157e:	6a 00                	push   $0x0
  801580:	6a 00                	push   $0x0
  801582:	6a 00                	push   $0x0
  801584:	6a 00                	push   $0x0
  801586:	6a 06                	push   $0x6
  801588:	e8 05 fd ff ff       	call   801292 <syscall>
  80158d:	83 c4 18             	add    $0x18,%esp
}
  801590:	c9                   	leave  
  801591:	c3                   	ret    

00801592 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801592:	55                   	push   %ebp
  801593:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801595:	6a 00                	push   $0x0
  801597:	6a 00                	push   $0x0
  801599:	6a 00                	push   $0x0
  80159b:	6a 00                	push   $0x0
  80159d:	6a 00                	push   $0x0
  80159f:	6a 07                	push   $0x7
  8015a1:	e8 ec fc ff ff       	call   801292 <syscall>
  8015a6:	83 c4 18             	add    $0x18,%esp
}
  8015a9:	c9                   	leave  
  8015aa:	c3                   	ret    

008015ab <sys_exit_env>:


void sys_exit_env(void)
{
  8015ab:	55                   	push   %ebp
  8015ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8015ae:	6a 00                	push   $0x0
  8015b0:	6a 00                	push   $0x0
  8015b2:	6a 00                	push   $0x0
  8015b4:	6a 00                	push   $0x0
  8015b6:	6a 00                	push   $0x0
  8015b8:	6a 1c                	push   $0x1c
  8015ba:	e8 d3 fc ff ff       	call   801292 <syscall>
  8015bf:	83 c4 18             	add    $0x18,%esp
}
  8015c2:	90                   	nop
  8015c3:	c9                   	leave  
  8015c4:	c3                   	ret    

008015c5 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015c5:	55                   	push   %ebp
  8015c6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015c8:	6a 00                	push   $0x0
  8015ca:	6a 00                	push   $0x0
  8015cc:	ff 75 10             	pushl  0x10(%ebp)
  8015cf:	ff 75 0c             	pushl  0xc(%ebp)
  8015d2:	ff 75 08             	pushl  0x8(%ebp)
  8015d5:	6a 13                	push   $0x13
  8015d7:	e8 b6 fc ff ff       	call   801292 <syscall>
  8015dc:	83 c4 18             	add    $0x18,%esp
	return ;
  8015df:	90                   	nop
}
  8015e0:	c9                   	leave  
  8015e1:	c3                   	ret    

008015e2 <sys_rcr2>:
uint32 sys_rcr2()
{
  8015e2:	55                   	push   %ebp
  8015e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8015e5:	6a 00                	push   $0x0
  8015e7:	6a 00                	push   $0x0
  8015e9:	6a 00                	push   $0x0
  8015eb:	6a 00                	push   $0x0
  8015ed:	6a 00                	push   $0x0
  8015ef:	6a 1e                	push   $0x1e
  8015f1:	e8 9c fc ff ff       	call   801292 <syscall>
  8015f6:	83 c4 18             	add    $0x18,%esp
}
  8015f9:	c9                   	leave  
  8015fa:	c3                   	ret    

008015fb <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8015fb:	55                   	push   %ebp
  8015fc:	89 e5                	mov    %esp,%ebp
  8015fe:	83 ec 04             	sub    $0x4,%esp
  801601:	8b 45 08             	mov    0x8(%ebp),%eax
  801604:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801607:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80160b:	6a 00                	push   $0x0
  80160d:	6a 00                	push   $0x0
  80160f:	6a 00                	push   $0x0
  801611:	6a 00                	push   $0x0
  801613:	50                   	push   %eax
  801614:	6a 1f                	push   $0x1f
  801616:	e8 77 fc ff ff       	call   801292 <syscall>
  80161b:	83 c4 18             	add    $0x18,%esp
	return ;
  80161e:	90                   	nop
}
  80161f:	c9                   	leave  
  801620:	c3                   	ret    

00801621 <rsttst>:
void rsttst()
{
  801621:	55                   	push   %ebp
  801622:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801624:	6a 00                	push   $0x0
  801626:	6a 00                	push   $0x0
  801628:	6a 00                	push   $0x0
  80162a:	6a 00                	push   $0x0
  80162c:	6a 00                	push   $0x0
  80162e:	6a 21                	push   $0x21
  801630:	e8 5d fc ff ff       	call   801292 <syscall>
  801635:	83 c4 18             	add    $0x18,%esp
	return ;
  801638:	90                   	nop
}
  801639:	c9                   	leave  
  80163a:	c3                   	ret    

0080163b <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80163b:	55                   	push   %ebp
  80163c:	89 e5                	mov    %esp,%ebp
  80163e:	83 ec 04             	sub    $0x4,%esp
  801641:	8b 45 14             	mov    0x14(%ebp),%eax
  801644:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801647:	8b 55 18             	mov    0x18(%ebp),%edx
  80164a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80164e:	52                   	push   %edx
  80164f:	50                   	push   %eax
  801650:	ff 75 10             	pushl  0x10(%ebp)
  801653:	ff 75 0c             	pushl  0xc(%ebp)
  801656:	ff 75 08             	pushl  0x8(%ebp)
  801659:	6a 20                	push   $0x20
  80165b:	e8 32 fc ff ff       	call   801292 <syscall>
  801660:	83 c4 18             	add    $0x18,%esp
	return ;
  801663:	90                   	nop
}
  801664:	c9                   	leave  
  801665:	c3                   	ret    

00801666 <chktst>:
void chktst(uint32 n)
{
  801666:	55                   	push   %ebp
  801667:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801669:	6a 00                	push   $0x0
  80166b:	6a 00                	push   $0x0
  80166d:	6a 00                	push   $0x0
  80166f:	6a 00                	push   $0x0
  801671:	ff 75 08             	pushl  0x8(%ebp)
  801674:	6a 22                	push   $0x22
  801676:	e8 17 fc ff ff       	call   801292 <syscall>
  80167b:	83 c4 18             	add    $0x18,%esp
	return ;
  80167e:	90                   	nop
}
  80167f:	c9                   	leave  
  801680:	c3                   	ret    

00801681 <inctst>:

void inctst()
{
  801681:	55                   	push   %ebp
  801682:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801684:	6a 00                	push   $0x0
  801686:	6a 00                	push   $0x0
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	6a 00                	push   $0x0
  80168e:	6a 23                	push   $0x23
  801690:	e8 fd fb ff ff       	call   801292 <syscall>
  801695:	83 c4 18             	add    $0x18,%esp
	return ;
  801698:	90                   	nop
}
  801699:	c9                   	leave  
  80169a:	c3                   	ret    

0080169b <gettst>:
uint32 gettst()
{
  80169b:	55                   	push   %ebp
  80169c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80169e:	6a 00                	push   $0x0
  8016a0:	6a 00                	push   $0x0
  8016a2:	6a 00                	push   $0x0
  8016a4:	6a 00                	push   $0x0
  8016a6:	6a 00                	push   $0x0
  8016a8:	6a 24                	push   $0x24
  8016aa:	e8 e3 fb ff ff       	call   801292 <syscall>
  8016af:	83 c4 18             	add    $0x18,%esp
}
  8016b2:	c9                   	leave  
  8016b3:	c3                   	ret    

008016b4 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016b4:	55                   	push   %ebp
  8016b5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8016b7:	6a 00                	push   $0x0
  8016b9:	6a 00                	push   $0x0
  8016bb:	6a 00                	push   $0x0
  8016bd:	6a 00                	push   $0x0
  8016bf:	6a 00                	push   $0x0
  8016c1:	6a 25                	push   $0x25
  8016c3:	e8 ca fb ff ff       	call   801292 <syscall>
  8016c8:	83 c4 18             	add    $0x18,%esp
  8016cb:	a3 c8 68 81 00       	mov    %eax,0x8168c8
	return uheapPlaceStrategy ;
  8016d0:	a1 c8 68 81 00       	mov    0x8168c8,%eax
}
  8016d5:	c9                   	leave  
  8016d6:	c3                   	ret    

008016d7 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8016d7:	55                   	push   %ebp
  8016d8:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8016da:	8b 45 08             	mov    0x8(%ebp),%eax
  8016dd:	a3 c8 68 81 00       	mov    %eax,0x8168c8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8016e2:	6a 00                	push   $0x0
  8016e4:	6a 00                	push   $0x0
  8016e6:	6a 00                	push   $0x0
  8016e8:	6a 00                	push   $0x0
  8016ea:	ff 75 08             	pushl  0x8(%ebp)
  8016ed:	6a 26                	push   $0x26
  8016ef:	e8 9e fb ff ff       	call   801292 <syscall>
  8016f4:	83 c4 18             	add    $0x18,%esp
	return ;
  8016f7:	90                   	nop
}
  8016f8:	c9                   	leave  
  8016f9:	c3                   	ret    

008016fa <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8016fa:	55                   	push   %ebp
  8016fb:	89 e5                	mov    %esp,%ebp
  8016fd:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8016fe:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801701:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801704:	8b 55 0c             	mov    0xc(%ebp),%edx
  801707:	8b 45 08             	mov    0x8(%ebp),%eax
  80170a:	6a 00                	push   $0x0
  80170c:	53                   	push   %ebx
  80170d:	51                   	push   %ecx
  80170e:	52                   	push   %edx
  80170f:	50                   	push   %eax
  801710:	6a 27                	push   $0x27
  801712:	e8 7b fb ff ff       	call   801292 <syscall>
  801717:	83 c4 18             	add    $0x18,%esp
}
  80171a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80171d:	c9                   	leave  
  80171e:	c3                   	ret    

0080171f <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80171f:	55                   	push   %ebp
  801720:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801722:	8b 55 0c             	mov    0xc(%ebp),%edx
  801725:	8b 45 08             	mov    0x8(%ebp),%eax
  801728:	6a 00                	push   $0x0
  80172a:	6a 00                	push   $0x0
  80172c:	6a 00                	push   $0x0
  80172e:	52                   	push   %edx
  80172f:	50                   	push   %eax
  801730:	6a 28                	push   $0x28
  801732:	e8 5b fb ff ff       	call   801292 <syscall>
  801737:	83 c4 18             	add    $0x18,%esp
}
  80173a:	c9                   	leave  
  80173b:	c3                   	ret    

0080173c <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80173c:	55                   	push   %ebp
  80173d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80173f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801742:	8b 55 0c             	mov    0xc(%ebp),%edx
  801745:	8b 45 08             	mov    0x8(%ebp),%eax
  801748:	6a 00                	push   $0x0
  80174a:	51                   	push   %ecx
  80174b:	ff 75 10             	pushl  0x10(%ebp)
  80174e:	52                   	push   %edx
  80174f:	50                   	push   %eax
  801750:	6a 29                	push   $0x29
  801752:	e8 3b fb ff ff       	call   801292 <syscall>
  801757:	83 c4 18             	add    $0x18,%esp
}
  80175a:	c9                   	leave  
  80175b:	c3                   	ret    

0080175c <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80175c:	55                   	push   %ebp
  80175d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80175f:	6a 00                	push   $0x0
  801761:	6a 00                	push   $0x0
  801763:	ff 75 10             	pushl  0x10(%ebp)
  801766:	ff 75 0c             	pushl  0xc(%ebp)
  801769:	ff 75 08             	pushl  0x8(%ebp)
  80176c:	6a 12                	push   $0x12
  80176e:	e8 1f fb ff ff       	call   801292 <syscall>
  801773:	83 c4 18             	add    $0x18,%esp
	return ;
  801776:	90                   	nop
}
  801777:	c9                   	leave  
  801778:	c3                   	ret    

00801779 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801779:	55                   	push   %ebp
  80177a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80177c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80177f:	8b 45 08             	mov    0x8(%ebp),%eax
  801782:	6a 00                	push   $0x0
  801784:	6a 00                	push   $0x0
  801786:	6a 00                	push   $0x0
  801788:	52                   	push   %edx
  801789:	50                   	push   %eax
  80178a:	6a 2a                	push   $0x2a
  80178c:	e8 01 fb ff ff       	call   801292 <syscall>
  801791:	83 c4 18             	add    $0x18,%esp
	return;
  801794:	90                   	nop
}
  801795:	c9                   	leave  
  801796:	c3                   	ret    

00801797 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801797:	55                   	push   %ebp
  801798:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80179a:	6a 00                	push   $0x0
  80179c:	6a 00                	push   $0x0
  80179e:	6a 00                	push   $0x0
  8017a0:	6a 00                	push   $0x0
  8017a2:	6a 00                	push   $0x0
  8017a4:	6a 2b                	push   $0x2b
  8017a6:	e8 e7 fa ff ff       	call   801292 <syscall>
  8017ab:	83 c4 18             	add    $0x18,%esp
}
  8017ae:	c9                   	leave  
  8017af:	c3                   	ret    

008017b0 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8017b0:	55                   	push   %ebp
  8017b1:	89 e5                	mov    %esp,%ebp
  8017b3:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8017b6:	83 ec 04             	sub    $0x4,%esp
  8017b9:	68 88 22 80 00       	push   $0x802288
  8017be:	68 0a 01 00 00       	push   $0x10a
  8017c3:	68 98 22 80 00       	push   $0x802298
  8017c8:	e8 38 00 00 00       	call   801805 <_panic>

008017cd <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017cd:	55                   	push   %ebp
  8017ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017d0:	6a 00                	push   $0x0
  8017d2:	6a 00                	push   $0x0
  8017d4:	6a 00                	push   $0x0
  8017d6:	ff 75 0c             	pushl  0xc(%ebp)
  8017d9:	ff 75 08             	pushl  0x8(%ebp)
  8017dc:	6a 33                	push   $0x33
  8017de:	e8 af fa ff ff       	call   801292 <syscall>
  8017e3:	83 c4 18             	add    $0x18,%esp
	return;
  8017e6:	90                   	nop
}
  8017e7:	c9                   	leave  
  8017e8:	c3                   	ret    

008017e9 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8017e9:	55                   	push   %ebp
  8017ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8017ec:	6a 00                	push   $0x0
  8017ee:	6a 00                	push   $0x0
  8017f0:	6a 00                	push   $0x0
  8017f2:	ff 75 0c             	pushl  0xc(%ebp)
  8017f5:	ff 75 08             	pushl  0x8(%ebp)
  8017f8:	6a 34                	push   $0x34
  8017fa:	e8 93 fa ff ff       	call   801292 <syscall>
  8017ff:	83 c4 18             	add    $0x18,%esp
	return ;
  801802:	90                   	nop
}
  801803:	c9                   	leave  
  801804:	c3                   	ret    

00801805 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801805:	55                   	push   %ebp
  801806:	89 e5                	mov    %esp,%ebp
  801808:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80180b:	8d 45 10             	lea    0x10(%ebp),%eax
  80180e:	83 c0 04             	add    $0x4,%eax
  801811:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801814:	a1 ac 69 81 00       	mov    0x8169ac,%eax
  801819:	85 c0                	test   %eax,%eax
  80181b:	74 16                	je     801833 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80181d:	a1 ac 69 81 00       	mov    0x8169ac,%eax
  801822:	83 ec 08             	sub    $0x8,%esp
  801825:	50                   	push   %eax
  801826:	68 a8 22 80 00       	push   $0x8022a8
  80182b:	e8 7d eb ff ff       	call   8003ad <cprintf>
  801830:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801833:	a1 04 30 80 00       	mov    0x803004,%eax
  801838:	83 ec 0c             	sub    $0xc,%esp
  80183b:	ff 75 0c             	pushl  0xc(%ebp)
  80183e:	ff 75 08             	pushl  0x8(%ebp)
  801841:	50                   	push   %eax
  801842:	68 b0 22 80 00       	push   $0x8022b0
  801847:	6a 74                	push   $0x74
  801849:	e8 8c eb ff ff       	call   8003da <cprintf_colored>
  80184e:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801851:	8b 45 10             	mov    0x10(%ebp),%eax
  801854:	83 ec 08             	sub    $0x8,%esp
  801857:	ff 75 f4             	pushl  -0xc(%ebp)
  80185a:	50                   	push   %eax
  80185b:	e8 de ea ff ff       	call   80033e <vcprintf>
  801860:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801863:	83 ec 08             	sub    $0x8,%esp
  801866:	6a 00                	push   $0x0
  801868:	68 d8 22 80 00       	push   $0x8022d8
  80186d:	e8 cc ea ff ff       	call   80033e <vcprintf>
  801872:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801875:	e8 45 ea ff ff       	call   8002bf <exit>

	// should not return here
	while (1) ;
  80187a:	eb fe                	jmp    80187a <_panic+0x75>

0080187c <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80187c:	55                   	push   %ebp
  80187d:	89 e5                	mov    %esp,%ebp
  80187f:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801882:	a1 20 30 80 00       	mov    0x803020,%eax
  801887:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80188d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801890:	39 c2                	cmp    %eax,%edx
  801892:	74 14                	je     8018a8 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801894:	83 ec 04             	sub    $0x4,%esp
  801897:	68 dc 22 80 00       	push   $0x8022dc
  80189c:	6a 26                	push   $0x26
  80189e:	68 28 23 80 00       	push   $0x802328
  8018a3:	e8 5d ff ff ff       	call   801805 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8018a8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8018af:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018b6:	e9 c5 00 00 00       	jmp    801980 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018be:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c8:	01 d0                	add    %edx,%eax
  8018ca:	8b 00                	mov    (%eax),%eax
  8018cc:	85 c0                	test   %eax,%eax
  8018ce:	75 08                	jne    8018d8 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018d0:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8018d3:	e9 a5 00 00 00       	jmp    80197d <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8018d8:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018df:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8018e6:	eb 69                	jmp    801951 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8018e8:	a1 20 30 80 00       	mov    0x803020,%eax
  8018ed:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8018f3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8018f6:	89 d0                	mov    %edx,%eax
  8018f8:	01 c0                	add    %eax,%eax
  8018fa:	01 d0                	add    %edx,%eax
  8018fc:	c1 e0 03             	shl    $0x3,%eax
  8018ff:	01 c8                	add    %ecx,%eax
  801901:	8a 40 04             	mov    0x4(%eax),%al
  801904:	84 c0                	test   %al,%al
  801906:	75 46                	jne    80194e <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801908:	a1 20 30 80 00       	mov    0x803020,%eax
  80190d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801913:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801916:	89 d0                	mov    %edx,%eax
  801918:	01 c0                	add    %eax,%eax
  80191a:	01 d0                	add    %edx,%eax
  80191c:	c1 e0 03             	shl    $0x3,%eax
  80191f:	01 c8                	add    %ecx,%eax
  801921:	8b 00                	mov    (%eax),%eax
  801923:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801926:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801929:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80192e:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801930:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801933:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80193a:	8b 45 08             	mov    0x8(%ebp),%eax
  80193d:	01 c8                	add    %ecx,%eax
  80193f:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801941:	39 c2                	cmp    %eax,%edx
  801943:	75 09                	jne    80194e <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801945:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80194c:	eb 15                	jmp    801963 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80194e:	ff 45 e8             	incl   -0x18(%ebp)
  801951:	a1 20 30 80 00       	mov    0x803020,%eax
  801956:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80195c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80195f:	39 c2                	cmp    %eax,%edx
  801961:	77 85                	ja     8018e8 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801963:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801967:	75 14                	jne    80197d <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801969:	83 ec 04             	sub    $0x4,%esp
  80196c:	68 34 23 80 00       	push   $0x802334
  801971:	6a 3a                	push   $0x3a
  801973:	68 28 23 80 00       	push   $0x802328
  801978:	e8 88 fe ff ff       	call   801805 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80197d:	ff 45 f0             	incl   -0x10(%ebp)
  801980:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801983:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801986:	0f 8c 2f ff ff ff    	jl     8018bb <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80198c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801993:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80199a:	eb 26                	jmp    8019c2 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80199c:	a1 20 30 80 00       	mov    0x803020,%eax
  8019a1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8019a7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019aa:	89 d0                	mov    %edx,%eax
  8019ac:	01 c0                	add    %eax,%eax
  8019ae:	01 d0                	add    %edx,%eax
  8019b0:	c1 e0 03             	shl    $0x3,%eax
  8019b3:	01 c8                	add    %ecx,%eax
  8019b5:	8a 40 04             	mov    0x4(%eax),%al
  8019b8:	3c 01                	cmp    $0x1,%al
  8019ba:	75 03                	jne    8019bf <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019bc:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019bf:	ff 45 e0             	incl   -0x20(%ebp)
  8019c2:	a1 20 30 80 00       	mov    0x803020,%eax
  8019c7:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8019cd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019d0:	39 c2                	cmp    %eax,%edx
  8019d2:	77 c8                	ja     80199c <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8019d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019d7:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8019da:	74 14                	je     8019f0 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8019dc:	83 ec 04             	sub    $0x4,%esp
  8019df:	68 88 23 80 00       	push   $0x802388
  8019e4:	6a 44                	push   $0x44
  8019e6:	68 28 23 80 00       	push   $0x802328
  8019eb:	e8 15 fe ff ff       	call   801805 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8019f0:	90                   	nop
  8019f1:	c9                   	leave  
  8019f2:	c3                   	ret    
  8019f3:	90                   	nop

008019f4 <__udivdi3>:
  8019f4:	55                   	push   %ebp
  8019f5:	57                   	push   %edi
  8019f6:	56                   	push   %esi
  8019f7:	53                   	push   %ebx
  8019f8:	83 ec 1c             	sub    $0x1c,%esp
  8019fb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8019ff:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a03:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a07:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a0b:	89 ca                	mov    %ecx,%edx
  801a0d:	89 f8                	mov    %edi,%eax
  801a0f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a13:	85 f6                	test   %esi,%esi
  801a15:	75 2d                	jne    801a44 <__udivdi3+0x50>
  801a17:	39 cf                	cmp    %ecx,%edi
  801a19:	77 65                	ja     801a80 <__udivdi3+0x8c>
  801a1b:	89 fd                	mov    %edi,%ebp
  801a1d:	85 ff                	test   %edi,%edi
  801a1f:	75 0b                	jne    801a2c <__udivdi3+0x38>
  801a21:	b8 01 00 00 00       	mov    $0x1,%eax
  801a26:	31 d2                	xor    %edx,%edx
  801a28:	f7 f7                	div    %edi
  801a2a:	89 c5                	mov    %eax,%ebp
  801a2c:	31 d2                	xor    %edx,%edx
  801a2e:	89 c8                	mov    %ecx,%eax
  801a30:	f7 f5                	div    %ebp
  801a32:	89 c1                	mov    %eax,%ecx
  801a34:	89 d8                	mov    %ebx,%eax
  801a36:	f7 f5                	div    %ebp
  801a38:	89 cf                	mov    %ecx,%edi
  801a3a:	89 fa                	mov    %edi,%edx
  801a3c:	83 c4 1c             	add    $0x1c,%esp
  801a3f:	5b                   	pop    %ebx
  801a40:	5e                   	pop    %esi
  801a41:	5f                   	pop    %edi
  801a42:	5d                   	pop    %ebp
  801a43:	c3                   	ret    
  801a44:	39 ce                	cmp    %ecx,%esi
  801a46:	77 28                	ja     801a70 <__udivdi3+0x7c>
  801a48:	0f bd fe             	bsr    %esi,%edi
  801a4b:	83 f7 1f             	xor    $0x1f,%edi
  801a4e:	75 40                	jne    801a90 <__udivdi3+0x9c>
  801a50:	39 ce                	cmp    %ecx,%esi
  801a52:	72 0a                	jb     801a5e <__udivdi3+0x6a>
  801a54:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a58:	0f 87 9e 00 00 00    	ja     801afc <__udivdi3+0x108>
  801a5e:	b8 01 00 00 00       	mov    $0x1,%eax
  801a63:	89 fa                	mov    %edi,%edx
  801a65:	83 c4 1c             	add    $0x1c,%esp
  801a68:	5b                   	pop    %ebx
  801a69:	5e                   	pop    %esi
  801a6a:	5f                   	pop    %edi
  801a6b:	5d                   	pop    %ebp
  801a6c:	c3                   	ret    
  801a6d:	8d 76 00             	lea    0x0(%esi),%esi
  801a70:	31 ff                	xor    %edi,%edi
  801a72:	31 c0                	xor    %eax,%eax
  801a74:	89 fa                	mov    %edi,%edx
  801a76:	83 c4 1c             	add    $0x1c,%esp
  801a79:	5b                   	pop    %ebx
  801a7a:	5e                   	pop    %esi
  801a7b:	5f                   	pop    %edi
  801a7c:	5d                   	pop    %ebp
  801a7d:	c3                   	ret    
  801a7e:	66 90                	xchg   %ax,%ax
  801a80:	89 d8                	mov    %ebx,%eax
  801a82:	f7 f7                	div    %edi
  801a84:	31 ff                	xor    %edi,%edi
  801a86:	89 fa                	mov    %edi,%edx
  801a88:	83 c4 1c             	add    $0x1c,%esp
  801a8b:	5b                   	pop    %ebx
  801a8c:	5e                   	pop    %esi
  801a8d:	5f                   	pop    %edi
  801a8e:	5d                   	pop    %ebp
  801a8f:	c3                   	ret    
  801a90:	bd 20 00 00 00       	mov    $0x20,%ebp
  801a95:	89 eb                	mov    %ebp,%ebx
  801a97:	29 fb                	sub    %edi,%ebx
  801a99:	89 f9                	mov    %edi,%ecx
  801a9b:	d3 e6                	shl    %cl,%esi
  801a9d:	89 c5                	mov    %eax,%ebp
  801a9f:	88 d9                	mov    %bl,%cl
  801aa1:	d3 ed                	shr    %cl,%ebp
  801aa3:	89 e9                	mov    %ebp,%ecx
  801aa5:	09 f1                	or     %esi,%ecx
  801aa7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801aab:	89 f9                	mov    %edi,%ecx
  801aad:	d3 e0                	shl    %cl,%eax
  801aaf:	89 c5                	mov    %eax,%ebp
  801ab1:	89 d6                	mov    %edx,%esi
  801ab3:	88 d9                	mov    %bl,%cl
  801ab5:	d3 ee                	shr    %cl,%esi
  801ab7:	89 f9                	mov    %edi,%ecx
  801ab9:	d3 e2                	shl    %cl,%edx
  801abb:	8b 44 24 08          	mov    0x8(%esp),%eax
  801abf:	88 d9                	mov    %bl,%cl
  801ac1:	d3 e8                	shr    %cl,%eax
  801ac3:	09 c2                	or     %eax,%edx
  801ac5:	89 d0                	mov    %edx,%eax
  801ac7:	89 f2                	mov    %esi,%edx
  801ac9:	f7 74 24 0c          	divl   0xc(%esp)
  801acd:	89 d6                	mov    %edx,%esi
  801acf:	89 c3                	mov    %eax,%ebx
  801ad1:	f7 e5                	mul    %ebp
  801ad3:	39 d6                	cmp    %edx,%esi
  801ad5:	72 19                	jb     801af0 <__udivdi3+0xfc>
  801ad7:	74 0b                	je     801ae4 <__udivdi3+0xf0>
  801ad9:	89 d8                	mov    %ebx,%eax
  801adb:	31 ff                	xor    %edi,%edi
  801add:	e9 58 ff ff ff       	jmp    801a3a <__udivdi3+0x46>
  801ae2:	66 90                	xchg   %ax,%ax
  801ae4:	8b 54 24 08          	mov    0x8(%esp),%edx
  801ae8:	89 f9                	mov    %edi,%ecx
  801aea:	d3 e2                	shl    %cl,%edx
  801aec:	39 c2                	cmp    %eax,%edx
  801aee:	73 e9                	jae    801ad9 <__udivdi3+0xe5>
  801af0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801af3:	31 ff                	xor    %edi,%edi
  801af5:	e9 40 ff ff ff       	jmp    801a3a <__udivdi3+0x46>
  801afa:	66 90                	xchg   %ax,%ax
  801afc:	31 c0                	xor    %eax,%eax
  801afe:	e9 37 ff ff ff       	jmp    801a3a <__udivdi3+0x46>
  801b03:	90                   	nop

00801b04 <__umoddi3>:
  801b04:	55                   	push   %ebp
  801b05:	57                   	push   %edi
  801b06:	56                   	push   %esi
  801b07:	53                   	push   %ebx
  801b08:	83 ec 1c             	sub    $0x1c,%esp
  801b0b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b0f:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b13:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b17:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b1b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b1f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b23:	89 f3                	mov    %esi,%ebx
  801b25:	89 fa                	mov    %edi,%edx
  801b27:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b2b:	89 34 24             	mov    %esi,(%esp)
  801b2e:	85 c0                	test   %eax,%eax
  801b30:	75 1a                	jne    801b4c <__umoddi3+0x48>
  801b32:	39 f7                	cmp    %esi,%edi
  801b34:	0f 86 a2 00 00 00    	jbe    801bdc <__umoddi3+0xd8>
  801b3a:	89 c8                	mov    %ecx,%eax
  801b3c:	89 f2                	mov    %esi,%edx
  801b3e:	f7 f7                	div    %edi
  801b40:	89 d0                	mov    %edx,%eax
  801b42:	31 d2                	xor    %edx,%edx
  801b44:	83 c4 1c             	add    $0x1c,%esp
  801b47:	5b                   	pop    %ebx
  801b48:	5e                   	pop    %esi
  801b49:	5f                   	pop    %edi
  801b4a:	5d                   	pop    %ebp
  801b4b:	c3                   	ret    
  801b4c:	39 f0                	cmp    %esi,%eax
  801b4e:	0f 87 ac 00 00 00    	ja     801c00 <__umoddi3+0xfc>
  801b54:	0f bd e8             	bsr    %eax,%ebp
  801b57:	83 f5 1f             	xor    $0x1f,%ebp
  801b5a:	0f 84 ac 00 00 00    	je     801c0c <__umoddi3+0x108>
  801b60:	bf 20 00 00 00       	mov    $0x20,%edi
  801b65:	29 ef                	sub    %ebp,%edi
  801b67:	89 fe                	mov    %edi,%esi
  801b69:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b6d:	89 e9                	mov    %ebp,%ecx
  801b6f:	d3 e0                	shl    %cl,%eax
  801b71:	89 d7                	mov    %edx,%edi
  801b73:	89 f1                	mov    %esi,%ecx
  801b75:	d3 ef                	shr    %cl,%edi
  801b77:	09 c7                	or     %eax,%edi
  801b79:	89 e9                	mov    %ebp,%ecx
  801b7b:	d3 e2                	shl    %cl,%edx
  801b7d:	89 14 24             	mov    %edx,(%esp)
  801b80:	89 d8                	mov    %ebx,%eax
  801b82:	d3 e0                	shl    %cl,%eax
  801b84:	89 c2                	mov    %eax,%edx
  801b86:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b8a:	d3 e0                	shl    %cl,%eax
  801b8c:	89 44 24 04          	mov    %eax,0x4(%esp)
  801b90:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b94:	89 f1                	mov    %esi,%ecx
  801b96:	d3 e8                	shr    %cl,%eax
  801b98:	09 d0                	or     %edx,%eax
  801b9a:	d3 eb                	shr    %cl,%ebx
  801b9c:	89 da                	mov    %ebx,%edx
  801b9e:	f7 f7                	div    %edi
  801ba0:	89 d3                	mov    %edx,%ebx
  801ba2:	f7 24 24             	mull   (%esp)
  801ba5:	89 c6                	mov    %eax,%esi
  801ba7:	89 d1                	mov    %edx,%ecx
  801ba9:	39 d3                	cmp    %edx,%ebx
  801bab:	0f 82 87 00 00 00    	jb     801c38 <__umoddi3+0x134>
  801bb1:	0f 84 91 00 00 00    	je     801c48 <__umoddi3+0x144>
  801bb7:	8b 54 24 04          	mov    0x4(%esp),%edx
  801bbb:	29 f2                	sub    %esi,%edx
  801bbd:	19 cb                	sbb    %ecx,%ebx
  801bbf:	89 d8                	mov    %ebx,%eax
  801bc1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801bc5:	d3 e0                	shl    %cl,%eax
  801bc7:	89 e9                	mov    %ebp,%ecx
  801bc9:	d3 ea                	shr    %cl,%edx
  801bcb:	09 d0                	or     %edx,%eax
  801bcd:	89 e9                	mov    %ebp,%ecx
  801bcf:	d3 eb                	shr    %cl,%ebx
  801bd1:	89 da                	mov    %ebx,%edx
  801bd3:	83 c4 1c             	add    $0x1c,%esp
  801bd6:	5b                   	pop    %ebx
  801bd7:	5e                   	pop    %esi
  801bd8:	5f                   	pop    %edi
  801bd9:	5d                   	pop    %ebp
  801bda:	c3                   	ret    
  801bdb:	90                   	nop
  801bdc:	89 fd                	mov    %edi,%ebp
  801bde:	85 ff                	test   %edi,%edi
  801be0:	75 0b                	jne    801bed <__umoddi3+0xe9>
  801be2:	b8 01 00 00 00       	mov    $0x1,%eax
  801be7:	31 d2                	xor    %edx,%edx
  801be9:	f7 f7                	div    %edi
  801beb:	89 c5                	mov    %eax,%ebp
  801bed:	89 f0                	mov    %esi,%eax
  801bef:	31 d2                	xor    %edx,%edx
  801bf1:	f7 f5                	div    %ebp
  801bf3:	89 c8                	mov    %ecx,%eax
  801bf5:	f7 f5                	div    %ebp
  801bf7:	89 d0                	mov    %edx,%eax
  801bf9:	e9 44 ff ff ff       	jmp    801b42 <__umoddi3+0x3e>
  801bfe:	66 90                	xchg   %ax,%ax
  801c00:	89 c8                	mov    %ecx,%eax
  801c02:	89 f2                	mov    %esi,%edx
  801c04:	83 c4 1c             	add    $0x1c,%esp
  801c07:	5b                   	pop    %ebx
  801c08:	5e                   	pop    %esi
  801c09:	5f                   	pop    %edi
  801c0a:	5d                   	pop    %ebp
  801c0b:	c3                   	ret    
  801c0c:	3b 04 24             	cmp    (%esp),%eax
  801c0f:	72 06                	jb     801c17 <__umoddi3+0x113>
  801c11:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c15:	77 0f                	ja     801c26 <__umoddi3+0x122>
  801c17:	89 f2                	mov    %esi,%edx
  801c19:	29 f9                	sub    %edi,%ecx
  801c1b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c1f:	89 14 24             	mov    %edx,(%esp)
  801c22:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c26:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c2a:	8b 14 24             	mov    (%esp),%edx
  801c2d:	83 c4 1c             	add    $0x1c,%esp
  801c30:	5b                   	pop    %ebx
  801c31:	5e                   	pop    %esi
  801c32:	5f                   	pop    %edi
  801c33:	5d                   	pop    %ebp
  801c34:	c3                   	ret    
  801c35:	8d 76 00             	lea    0x0(%esi),%esi
  801c38:	2b 04 24             	sub    (%esp),%eax
  801c3b:	19 fa                	sbb    %edi,%edx
  801c3d:	89 d1                	mov    %edx,%ecx
  801c3f:	89 c6                	mov    %eax,%esi
  801c41:	e9 71 ff ff ff       	jmp    801bb7 <__umoddi3+0xb3>
  801c46:	66 90                	xchg   %ax,%ax
  801c48:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c4c:	72 ea                	jb     801c38 <__umoddi3+0x134>
  801c4e:	89 d9                	mov    %ebx,%ecx
  801c50:	e9 62 ff ff ff       	jmp    801bb7 <__umoddi3+0xb3>
