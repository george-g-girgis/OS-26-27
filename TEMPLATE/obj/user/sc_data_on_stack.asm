
obj/user/sc_data_on_stack:     file format elf32-i386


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
  800031:	e8 23 00 00 00       	call   800059 <libmain>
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
  800049:	e8 d9 03 00 00       	call   800427 <atomic_cprintf>
  80004e:	83 c4 10             	add    $0x10,%esp

	inctst();
  800051:	e8 33 16 00 00       	call   801689 <inctst>

	return;
  800056:	90                   	nop
}
  800057:	c9                   	leave  
  800058:	c3                   	ret    

00800059 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800059:	55                   	push   %ebp
  80005a:	89 e5                	mov    %esp,%ebp
  80005c:	57                   	push   %edi
  80005d:	56                   	push   %esi
  80005e:	53                   	push   %ebx
  80005f:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800065:	e8 17 15 00 00       	call   801581 <sys_getenvindex>
  80006a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80006d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800070:	89 d0                	mov    %edx,%eax
  800072:	c1 e0 03             	shl    $0x3,%eax
  800075:	01 d0                	add    %edx,%eax
  800077:	c1 e0 05             	shl    $0x5,%eax
  80007a:	01 d0                	add    %edx,%eax
  80007c:	c1 e0 04             	shl    $0x4,%eax
  80007f:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800084:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800089:	a1 20 30 80 00       	mov    0x803020,%eax
  80008e:	8a 40 10             	mov    0x10(%eax),%al
  800091:	84 c0                	test   %al,%al
  800093:	74 0d                	je     8000a2 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800095:	a1 20 30 80 00       	mov    0x803020,%eax
  80009a:	83 c0 10             	add    $0x10,%eax
  80009d:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8000a2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000a6:	7e 0a                	jle    8000b2 <libmain+0x59>
		binaryname = argv[0];
  8000a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000ab:	8b 00                	mov    (%eax),%eax
  8000ad:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000b2:	83 ec 08             	sub    $0x8,%esp
  8000b5:	ff 75 0c             	pushl  0xc(%ebp)
  8000b8:	ff 75 08             	pushl  0x8(%ebp)
  8000bb:	e8 78 ff ff ff       	call   800038 <_main>
  8000c0:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000c3:	a1 00 30 80 00       	mov    0x803000,%eax
  8000c8:	85 c0                	test   %eax,%eax
  8000ca:	0f 84 d3 01 00 00    	je     8002a3 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000d0:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000d6:	bb ff 1d 80 00       	mov    $0x801dff,%ebx
  8000db:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000e0:	89 c7                	mov    %eax,%edi
  8000e2:	89 de                	mov    %ebx,%esi
  8000e4:	89 d1                	mov    %edx,%ecx
  8000e6:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e8:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8000ee:	b9 56 00 00 00       	mov    $0x56,%ecx
  8000f3:	b0 00                	mov    $0x0,%al
  8000f5:	89 d7                	mov    %edx,%edi
  8000f7:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8000f9:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800100:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	50                   	push   %eax
  800107:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80010d:	50                   	push   %eax
  80010e:	e8 6e 16 00 00       	call   801781 <sys_utilities>
  800113:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800116:	e8 ee 11 00 00       	call   801309 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80011b:	83 ec 0c             	sub    $0xc,%esp
  80011e:	68 9c 1c 80 00       	push   $0x801c9c
  800123:	e8 8d 02 00 00       	call   8003b5 <cprintf>
  800128:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80012b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80012e:	85 c0                	test   %eax,%eax
  800130:	74 58                	je     80018a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800132:	e8 68 16 00 00       	call   80179f <sys_get_optimal_num_faults>
  800137:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80013a:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800140:	bb 63 1e 80 00       	mov    $0x801e63,%ebx
  800145:	ba 11 00 00 00       	mov    $0x11,%edx
  80014a:	89 c7                	mov    %eax,%edi
  80014c:	89 de                	mov    %ebx,%esi
  80014e:	89 d1                	mov    %edx,%ecx
  800150:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800152:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800155:	b9 53 00 00 00       	mov    $0x53,%ecx
  80015a:	b0 00                	mov    $0x0,%al
  80015c:	89 d7                	mov    %edx,%edi
  80015e:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800160:	83 ec 08             	sub    $0x8,%esp
  800163:	ff 75 dc             	pushl  -0x24(%ebp)
  800166:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80016c:	50                   	push   %eax
  80016d:	e8 0f 16 00 00       	call   801781 <sys_utilities>
  800172:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800175:	83 ec 08             	sub    $0x8,%esp
  800178:	ff 75 dc             	pushl  -0x24(%ebp)
  80017b:	68 c4 1c 80 00       	push   $0x801cc4
  800180:	e8 30 02 00 00       	call   8003b5 <cprintf>
  800185:	83 c4 10             	add    $0x10,%esp
  800188:	eb 59                	jmp    8001e3 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80018a:	a1 20 30 80 00       	mov    0x803020,%eax
  80018f:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800195:	a1 20 30 80 00       	mov    0x803020,%eax
  80019a:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001a0:	83 ec 04             	sub    $0x4,%esp
  8001a3:	52                   	push   %edx
  8001a4:	50                   	push   %eax
  8001a5:	68 e8 1c 80 00       	push   $0x801ce8
  8001aa:	e8 06 02 00 00       	call   8003b5 <cprintf>
  8001af:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001b2:	a1 20 30 80 00       	mov    0x803020,%eax
  8001b7:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8001bd:	a1 20 30 80 00       	mov    0x803020,%eax
  8001c2:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8001c8:	a1 20 30 80 00       	mov    0x803020,%eax
  8001cd:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8001d3:	51                   	push   %ecx
  8001d4:	52                   	push   %edx
  8001d5:	50                   	push   %eax
  8001d6:	68 14 1d 80 00       	push   $0x801d14
  8001db:	e8 d5 01 00 00       	call   8003b5 <cprintf>
  8001e0:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8001e3:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e8:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8001ee:	83 ec 08             	sub    $0x8,%esp
  8001f1:	50                   	push   %eax
  8001f2:	68 71 1d 80 00       	push   $0x801d71
  8001f7:	e8 b9 01 00 00       	call   8003b5 <cprintf>
  8001fc:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8001ff:	83 ec 0c             	sub    $0xc,%esp
  800202:	68 8a 1d 80 00       	push   $0x801d8a
  800207:	e8 a9 01 00 00       	call   8003b5 <cprintf>
  80020c:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80020f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800216:	eb 28                	jmp    800240 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800218:	a1 20 30 80 00       	mov    0x803020,%eax
  80021d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800220:	81 c2 74 04 00 00    	add    $0x474,%edx
  800226:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800229:	83 ec 04             	sub    $0x4,%esp
  80022c:	50                   	push   %eax
  80022d:	ff 75 e4             	pushl  -0x1c(%ebp)
  800230:	68 a6 1d 80 00       	push   $0x801da6
  800235:	e8 7b 01 00 00       	call   8003b5 <cprintf>
  80023a:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80023d:	ff 45 e4             	incl   -0x1c(%ebp)
  800240:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800244:	7e d2                	jle    800218 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800246:	83 ec 0c             	sub    $0xc,%esp
  800249:	68 b5 1d 80 00       	push   $0x801db5
  80024e:	e8 62 01 00 00       	call   8003b5 <cprintf>
  800253:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800256:	a1 20 30 80 00       	mov    0x803020,%eax
  80025b:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800261:	83 ec 08             	sub    $0x8,%esp
  800264:	50                   	push   %eax
  800265:	68 bc 1d 80 00       	push   $0x801dbc
  80026a:	e8 46 01 00 00       	call   8003b5 <cprintf>
  80026f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800272:	a1 20 30 80 00       	mov    0x803020,%eax
  800277:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80027d:	83 ec 08             	sub    $0x8,%esp
  800280:	50                   	push   %eax
  800281:	68 dc 1d 80 00       	push   $0x801ddc
  800286:	e8 2a 01 00 00       	call   8003b5 <cprintf>
  80028b:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80028e:	83 ec 0c             	sub    $0xc,%esp
  800291:	68 9c 1c 80 00       	push   $0x801c9c
  800296:	e8 1a 01 00 00       	call   8003b5 <cprintf>
  80029b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80029e:	e8 80 10 00 00       	call   801323 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002a3:	e8 1f 00 00 00       	call   8002c7 <exit>
}
  8002a8:	90                   	nop
  8002a9:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002ac:	5b                   	pop    %ebx
  8002ad:	5e                   	pop    %esi
  8002ae:	5f                   	pop    %edi
  8002af:	5d                   	pop    %ebp
  8002b0:	c3                   	ret    

008002b1 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002b1:	55                   	push   %ebp
  8002b2:	89 e5                	mov    %esp,%ebp
  8002b4:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002b7:	83 ec 0c             	sub    $0xc,%esp
  8002ba:	6a 00                	push   $0x0
  8002bc:	e8 8c 12 00 00       	call   80154d <sys_destroy_env>
  8002c1:	83 c4 10             	add    $0x10,%esp
}
  8002c4:	90                   	nop
  8002c5:	c9                   	leave  
  8002c6:	c3                   	ret    

008002c7 <exit>:

void
exit(void)
{
  8002c7:	55                   	push   %ebp
  8002c8:	89 e5                	mov    %esp,%ebp
  8002ca:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002cd:	e8 e1 12 00 00       	call   8015b3 <sys_exit_env>
}
  8002d2:	90                   	nop
  8002d3:	c9                   	leave  
  8002d4:	c3                   	ret    

008002d5 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002d5:	55                   	push   %ebp
  8002d6:	89 e5                	mov    %esp,%ebp
  8002d8:	53                   	push   %ebx
  8002d9:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8002dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002df:	8b 00                	mov    (%eax),%eax
  8002e1:	8d 48 01             	lea    0x1(%eax),%ecx
  8002e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002e7:	89 0a                	mov    %ecx,(%edx)
  8002e9:	8b 55 08             	mov    0x8(%ebp),%edx
  8002ec:	88 d1                	mov    %dl,%cl
  8002ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002f1:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8002f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f8:	8b 00                	mov    (%eax),%eax
  8002fa:	3d ff 00 00 00       	cmp    $0xff,%eax
  8002ff:	75 30                	jne    800331 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800301:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800307:	a0 40 30 80 00       	mov    0x803040,%al
  80030c:	0f b6 c0             	movzbl %al,%eax
  80030f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800312:	8b 09                	mov    (%ecx),%ecx
  800314:	89 cb                	mov    %ecx,%ebx
  800316:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800319:	83 c1 08             	add    $0x8,%ecx
  80031c:	52                   	push   %edx
  80031d:	50                   	push   %eax
  80031e:	53                   	push   %ebx
  80031f:	51                   	push   %ecx
  800320:	e8 a0 0f 00 00       	call   8012c5 <sys_cputs>
  800325:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800328:	8b 45 0c             	mov    0xc(%ebp),%eax
  80032b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800331:	8b 45 0c             	mov    0xc(%ebp),%eax
  800334:	8b 40 04             	mov    0x4(%eax),%eax
  800337:	8d 50 01             	lea    0x1(%eax),%edx
  80033a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80033d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800340:	90                   	nop
  800341:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800344:	c9                   	leave  
  800345:	c3                   	ret    

00800346 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800346:	55                   	push   %ebp
  800347:	89 e5                	mov    %esp,%ebp
  800349:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80034f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800356:	00 00 00 
	b.cnt = 0;
  800359:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800360:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800363:	ff 75 0c             	pushl  0xc(%ebp)
  800366:	ff 75 08             	pushl  0x8(%ebp)
  800369:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80036f:	50                   	push   %eax
  800370:	68 d5 02 80 00       	push   $0x8002d5
  800375:	e8 5a 02 00 00       	call   8005d4 <vprintfmt>
  80037a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80037d:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800383:	a0 40 30 80 00       	mov    0x803040,%al
  800388:	0f b6 c0             	movzbl %al,%eax
  80038b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800391:	52                   	push   %edx
  800392:	50                   	push   %eax
  800393:	51                   	push   %ecx
  800394:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80039a:	83 c0 08             	add    $0x8,%eax
  80039d:	50                   	push   %eax
  80039e:	e8 22 0f 00 00       	call   8012c5 <sys_cputs>
  8003a3:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003a6:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8003ad:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8003b3:	c9                   	leave  
  8003b4:	c3                   	ret    

008003b5 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8003b5:	55                   	push   %ebp
  8003b6:	89 e5                	mov    %esp,%ebp
  8003b8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003bb:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8003c2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003c5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003cb:	83 ec 08             	sub    $0x8,%esp
  8003ce:	ff 75 f4             	pushl  -0xc(%ebp)
  8003d1:	50                   	push   %eax
  8003d2:	e8 6f ff ff ff       	call   800346 <vcprintf>
  8003d7:	83 c4 10             	add    $0x10,%esp
  8003da:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8003dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8003e0:	c9                   	leave  
  8003e1:	c3                   	ret    

008003e2 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8003e2:	55                   	push   %ebp
  8003e3:	89 e5                	mov    %esp,%ebp
  8003e5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003e8:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8003ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f2:	c1 e0 08             	shl    $0x8,%eax
  8003f5:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  8003fa:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003fd:	83 c0 04             	add    $0x4,%eax
  800400:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800403:	8b 45 0c             	mov    0xc(%ebp),%eax
  800406:	83 ec 08             	sub    $0x8,%esp
  800409:	ff 75 f4             	pushl  -0xc(%ebp)
  80040c:	50                   	push   %eax
  80040d:	e8 34 ff ff ff       	call   800346 <vcprintf>
  800412:	83 c4 10             	add    $0x10,%esp
  800415:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800418:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  80041f:	07 00 00 

	return cnt;
  800422:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800425:	c9                   	leave  
  800426:	c3                   	ret    

00800427 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800427:	55                   	push   %ebp
  800428:	89 e5                	mov    %esp,%ebp
  80042a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80042d:	e8 d7 0e 00 00       	call   801309 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800432:	8d 45 0c             	lea    0xc(%ebp),%eax
  800435:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800438:	8b 45 08             	mov    0x8(%ebp),%eax
  80043b:	83 ec 08             	sub    $0x8,%esp
  80043e:	ff 75 f4             	pushl  -0xc(%ebp)
  800441:	50                   	push   %eax
  800442:	e8 ff fe ff ff       	call   800346 <vcprintf>
  800447:	83 c4 10             	add    $0x10,%esp
  80044a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80044d:	e8 d1 0e 00 00       	call   801323 <sys_unlock_cons>
	return cnt;
  800452:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800455:	c9                   	leave  
  800456:	c3                   	ret    

00800457 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800457:	55                   	push   %ebp
  800458:	89 e5                	mov    %esp,%ebp
  80045a:	53                   	push   %ebx
  80045b:	83 ec 14             	sub    $0x14,%esp
  80045e:	8b 45 10             	mov    0x10(%ebp),%eax
  800461:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800464:	8b 45 14             	mov    0x14(%ebp),%eax
  800467:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80046a:	8b 45 18             	mov    0x18(%ebp),%eax
  80046d:	ba 00 00 00 00       	mov    $0x0,%edx
  800472:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800475:	77 55                	ja     8004cc <printnum+0x75>
  800477:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80047a:	72 05                	jb     800481 <printnum+0x2a>
  80047c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80047f:	77 4b                	ja     8004cc <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800481:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800484:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800487:	8b 45 18             	mov    0x18(%ebp),%eax
  80048a:	ba 00 00 00 00       	mov    $0x0,%edx
  80048f:	52                   	push   %edx
  800490:	50                   	push   %eax
  800491:	ff 75 f4             	pushl  -0xc(%ebp)
  800494:	ff 75 f0             	pushl  -0x10(%ebp)
  800497:	e8 60 15 00 00       	call   8019fc <__udivdi3>
  80049c:	83 c4 10             	add    $0x10,%esp
  80049f:	83 ec 04             	sub    $0x4,%esp
  8004a2:	ff 75 20             	pushl  0x20(%ebp)
  8004a5:	53                   	push   %ebx
  8004a6:	ff 75 18             	pushl  0x18(%ebp)
  8004a9:	52                   	push   %edx
  8004aa:	50                   	push   %eax
  8004ab:	ff 75 0c             	pushl  0xc(%ebp)
  8004ae:	ff 75 08             	pushl  0x8(%ebp)
  8004b1:	e8 a1 ff ff ff       	call   800457 <printnum>
  8004b6:	83 c4 20             	add    $0x20,%esp
  8004b9:	eb 1a                	jmp    8004d5 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004bb:	83 ec 08             	sub    $0x8,%esp
  8004be:	ff 75 0c             	pushl  0xc(%ebp)
  8004c1:	ff 75 20             	pushl  0x20(%ebp)
  8004c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8004c7:	ff d0                	call   *%eax
  8004c9:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004cc:	ff 4d 1c             	decl   0x1c(%ebp)
  8004cf:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004d3:	7f e6                	jg     8004bb <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004d5:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004d8:	bb 00 00 00 00       	mov    $0x0,%ebx
  8004dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004e0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8004e3:	53                   	push   %ebx
  8004e4:	51                   	push   %ecx
  8004e5:	52                   	push   %edx
  8004e6:	50                   	push   %eax
  8004e7:	e8 20 16 00 00       	call   801b0c <__umoddi3>
  8004ec:	83 c4 10             	add    $0x10,%esp
  8004ef:	05 f4 20 80 00       	add    $0x8020f4,%eax
  8004f4:	8a 00                	mov    (%eax),%al
  8004f6:	0f be c0             	movsbl %al,%eax
  8004f9:	83 ec 08             	sub    $0x8,%esp
  8004fc:	ff 75 0c             	pushl  0xc(%ebp)
  8004ff:	50                   	push   %eax
  800500:	8b 45 08             	mov    0x8(%ebp),%eax
  800503:	ff d0                	call   *%eax
  800505:	83 c4 10             	add    $0x10,%esp
}
  800508:	90                   	nop
  800509:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80050c:	c9                   	leave  
  80050d:	c3                   	ret    

0080050e <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80050e:	55                   	push   %ebp
  80050f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800511:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800515:	7e 1c                	jle    800533 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800517:	8b 45 08             	mov    0x8(%ebp),%eax
  80051a:	8b 00                	mov    (%eax),%eax
  80051c:	8d 50 08             	lea    0x8(%eax),%edx
  80051f:	8b 45 08             	mov    0x8(%ebp),%eax
  800522:	89 10                	mov    %edx,(%eax)
  800524:	8b 45 08             	mov    0x8(%ebp),%eax
  800527:	8b 00                	mov    (%eax),%eax
  800529:	83 e8 08             	sub    $0x8,%eax
  80052c:	8b 50 04             	mov    0x4(%eax),%edx
  80052f:	8b 00                	mov    (%eax),%eax
  800531:	eb 40                	jmp    800573 <getuint+0x65>
	else if (lflag)
  800533:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800537:	74 1e                	je     800557 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800539:	8b 45 08             	mov    0x8(%ebp),%eax
  80053c:	8b 00                	mov    (%eax),%eax
  80053e:	8d 50 04             	lea    0x4(%eax),%edx
  800541:	8b 45 08             	mov    0x8(%ebp),%eax
  800544:	89 10                	mov    %edx,(%eax)
  800546:	8b 45 08             	mov    0x8(%ebp),%eax
  800549:	8b 00                	mov    (%eax),%eax
  80054b:	83 e8 04             	sub    $0x4,%eax
  80054e:	8b 00                	mov    (%eax),%eax
  800550:	ba 00 00 00 00       	mov    $0x0,%edx
  800555:	eb 1c                	jmp    800573 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800557:	8b 45 08             	mov    0x8(%ebp),%eax
  80055a:	8b 00                	mov    (%eax),%eax
  80055c:	8d 50 04             	lea    0x4(%eax),%edx
  80055f:	8b 45 08             	mov    0x8(%ebp),%eax
  800562:	89 10                	mov    %edx,(%eax)
  800564:	8b 45 08             	mov    0x8(%ebp),%eax
  800567:	8b 00                	mov    (%eax),%eax
  800569:	83 e8 04             	sub    $0x4,%eax
  80056c:	8b 00                	mov    (%eax),%eax
  80056e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800573:	5d                   	pop    %ebp
  800574:	c3                   	ret    

00800575 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800575:	55                   	push   %ebp
  800576:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800578:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80057c:	7e 1c                	jle    80059a <getint+0x25>
		return va_arg(*ap, long long);
  80057e:	8b 45 08             	mov    0x8(%ebp),%eax
  800581:	8b 00                	mov    (%eax),%eax
  800583:	8d 50 08             	lea    0x8(%eax),%edx
  800586:	8b 45 08             	mov    0x8(%ebp),%eax
  800589:	89 10                	mov    %edx,(%eax)
  80058b:	8b 45 08             	mov    0x8(%ebp),%eax
  80058e:	8b 00                	mov    (%eax),%eax
  800590:	83 e8 08             	sub    $0x8,%eax
  800593:	8b 50 04             	mov    0x4(%eax),%edx
  800596:	8b 00                	mov    (%eax),%eax
  800598:	eb 38                	jmp    8005d2 <getint+0x5d>
	else if (lflag)
  80059a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80059e:	74 1a                	je     8005ba <getint+0x45>
		return va_arg(*ap, long);
  8005a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a3:	8b 00                	mov    (%eax),%eax
  8005a5:	8d 50 04             	lea    0x4(%eax),%edx
  8005a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ab:	89 10                	mov    %edx,(%eax)
  8005ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b0:	8b 00                	mov    (%eax),%eax
  8005b2:	83 e8 04             	sub    $0x4,%eax
  8005b5:	8b 00                	mov    (%eax),%eax
  8005b7:	99                   	cltd   
  8005b8:	eb 18                	jmp    8005d2 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8005ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bd:	8b 00                	mov    (%eax),%eax
  8005bf:	8d 50 04             	lea    0x4(%eax),%edx
  8005c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c5:	89 10                	mov    %edx,(%eax)
  8005c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ca:	8b 00                	mov    (%eax),%eax
  8005cc:	83 e8 04             	sub    $0x4,%eax
  8005cf:	8b 00                	mov    (%eax),%eax
  8005d1:	99                   	cltd   
}
  8005d2:	5d                   	pop    %ebp
  8005d3:	c3                   	ret    

008005d4 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005d4:	55                   	push   %ebp
  8005d5:	89 e5                	mov    %esp,%ebp
  8005d7:	56                   	push   %esi
  8005d8:	53                   	push   %ebx
  8005d9:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005dc:	eb 17                	jmp    8005f5 <vprintfmt+0x21>
			if (ch == '\0')
  8005de:	85 db                	test   %ebx,%ebx
  8005e0:	0f 84 c1 03 00 00    	je     8009a7 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8005e6:	83 ec 08             	sub    $0x8,%esp
  8005e9:	ff 75 0c             	pushl  0xc(%ebp)
  8005ec:	53                   	push   %ebx
  8005ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f0:	ff d0                	call   *%eax
  8005f2:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8005f8:	8d 50 01             	lea    0x1(%eax),%edx
  8005fb:	89 55 10             	mov    %edx,0x10(%ebp)
  8005fe:	8a 00                	mov    (%eax),%al
  800600:	0f b6 d8             	movzbl %al,%ebx
  800603:	83 fb 25             	cmp    $0x25,%ebx
  800606:	75 d6                	jne    8005de <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800608:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80060c:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800613:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80061a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800621:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800628:	8b 45 10             	mov    0x10(%ebp),%eax
  80062b:	8d 50 01             	lea    0x1(%eax),%edx
  80062e:	89 55 10             	mov    %edx,0x10(%ebp)
  800631:	8a 00                	mov    (%eax),%al
  800633:	0f b6 d8             	movzbl %al,%ebx
  800636:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800639:	83 f8 5b             	cmp    $0x5b,%eax
  80063c:	0f 87 3d 03 00 00    	ja     80097f <vprintfmt+0x3ab>
  800642:	8b 04 85 18 21 80 00 	mov    0x802118(,%eax,4),%eax
  800649:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80064b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80064f:	eb d7                	jmp    800628 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800651:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800655:	eb d1                	jmp    800628 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800657:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80065e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800661:	89 d0                	mov    %edx,%eax
  800663:	c1 e0 02             	shl    $0x2,%eax
  800666:	01 d0                	add    %edx,%eax
  800668:	01 c0                	add    %eax,%eax
  80066a:	01 d8                	add    %ebx,%eax
  80066c:	83 e8 30             	sub    $0x30,%eax
  80066f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800672:	8b 45 10             	mov    0x10(%ebp),%eax
  800675:	8a 00                	mov    (%eax),%al
  800677:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80067a:	83 fb 2f             	cmp    $0x2f,%ebx
  80067d:	7e 3e                	jle    8006bd <vprintfmt+0xe9>
  80067f:	83 fb 39             	cmp    $0x39,%ebx
  800682:	7f 39                	jg     8006bd <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800684:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800687:	eb d5                	jmp    80065e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800689:	8b 45 14             	mov    0x14(%ebp),%eax
  80068c:	83 c0 04             	add    $0x4,%eax
  80068f:	89 45 14             	mov    %eax,0x14(%ebp)
  800692:	8b 45 14             	mov    0x14(%ebp),%eax
  800695:	83 e8 04             	sub    $0x4,%eax
  800698:	8b 00                	mov    (%eax),%eax
  80069a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80069d:	eb 1f                	jmp    8006be <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80069f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006a3:	79 83                	jns    800628 <vprintfmt+0x54>
				width = 0;
  8006a5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006ac:	e9 77 ff ff ff       	jmp    800628 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8006b1:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8006b8:	e9 6b ff ff ff       	jmp    800628 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8006bd:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8006be:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006c2:	0f 89 60 ff ff ff    	jns    800628 <vprintfmt+0x54>
				width = precision, precision = -1;
  8006c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006cb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006ce:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006d5:	e9 4e ff ff ff       	jmp    800628 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8006da:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8006dd:	e9 46 ff ff ff       	jmp    800628 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8006e2:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e5:	83 c0 04             	add    $0x4,%eax
  8006e8:	89 45 14             	mov    %eax,0x14(%ebp)
  8006eb:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ee:	83 e8 04             	sub    $0x4,%eax
  8006f1:	8b 00                	mov    (%eax),%eax
  8006f3:	83 ec 08             	sub    $0x8,%esp
  8006f6:	ff 75 0c             	pushl  0xc(%ebp)
  8006f9:	50                   	push   %eax
  8006fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8006fd:	ff d0                	call   *%eax
  8006ff:	83 c4 10             	add    $0x10,%esp
			break;
  800702:	e9 9b 02 00 00       	jmp    8009a2 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800707:	8b 45 14             	mov    0x14(%ebp),%eax
  80070a:	83 c0 04             	add    $0x4,%eax
  80070d:	89 45 14             	mov    %eax,0x14(%ebp)
  800710:	8b 45 14             	mov    0x14(%ebp),%eax
  800713:	83 e8 04             	sub    $0x4,%eax
  800716:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800718:	85 db                	test   %ebx,%ebx
  80071a:	79 02                	jns    80071e <vprintfmt+0x14a>
				err = -err;
  80071c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80071e:	83 fb 64             	cmp    $0x64,%ebx
  800721:	7f 0b                	jg     80072e <vprintfmt+0x15a>
  800723:	8b 34 9d 60 1f 80 00 	mov    0x801f60(,%ebx,4),%esi
  80072a:	85 f6                	test   %esi,%esi
  80072c:	75 19                	jne    800747 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80072e:	53                   	push   %ebx
  80072f:	68 05 21 80 00       	push   $0x802105
  800734:	ff 75 0c             	pushl  0xc(%ebp)
  800737:	ff 75 08             	pushl  0x8(%ebp)
  80073a:	e8 70 02 00 00       	call   8009af <printfmt>
  80073f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800742:	e9 5b 02 00 00       	jmp    8009a2 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800747:	56                   	push   %esi
  800748:	68 0e 21 80 00       	push   $0x80210e
  80074d:	ff 75 0c             	pushl  0xc(%ebp)
  800750:	ff 75 08             	pushl  0x8(%ebp)
  800753:	e8 57 02 00 00       	call   8009af <printfmt>
  800758:	83 c4 10             	add    $0x10,%esp
			break;
  80075b:	e9 42 02 00 00       	jmp    8009a2 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800760:	8b 45 14             	mov    0x14(%ebp),%eax
  800763:	83 c0 04             	add    $0x4,%eax
  800766:	89 45 14             	mov    %eax,0x14(%ebp)
  800769:	8b 45 14             	mov    0x14(%ebp),%eax
  80076c:	83 e8 04             	sub    $0x4,%eax
  80076f:	8b 30                	mov    (%eax),%esi
  800771:	85 f6                	test   %esi,%esi
  800773:	75 05                	jne    80077a <vprintfmt+0x1a6>
				p = "(null)";
  800775:	be 11 21 80 00       	mov    $0x802111,%esi
			if (width > 0 && padc != '-')
  80077a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80077e:	7e 6d                	jle    8007ed <vprintfmt+0x219>
  800780:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800784:	74 67                	je     8007ed <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800786:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800789:	83 ec 08             	sub    $0x8,%esp
  80078c:	50                   	push   %eax
  80078d:	56                   	push   %esi
  80078e:	e8 1e 03 00 00       	call   800ab1 <strnlen>
  800793:	83 c4 10             	add    $0x10,%esp
  800796:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800799:	eb 16                	jmp    8007b1 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80079b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80079f:	83 ec 08             	sub    $0x8,%esp
  8007a2:	ff 75 0c             	pushl  0xc(%ebp)
  8007a5:	50                   	push   %eax
  8007a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a9:	ff d0                	call   *%eax
  8007ab:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007ae:	ff 4d e4             	decl   -0x1c(%ebp)
  8007b1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007b5:	7f e4                	jg     80079b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007b7:	eb 34                	jmp    8007ed <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8007b9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8007bd:	74 1c                	je     8007db <vprintfmt+0x207>
  8007bf:	83 fb 1f             	cmp    $0x1f,%ebx
  8007c2:	7e 05                	jle    8007c9 <vprintfmt+0x1f5>
  8007c4:	83 fb 7e             	cmp    $0x7e,%ebx
  8007c7:	7e 12                	jle    8007db <vprintfmt+0x207>
					putch('?', putdat);
  8007c9:	83 ec 08             	sub    $0x8,%esp
  8007cc:	ff 75 0c             	pushl  0xc(%ebp)
  8007cf:	6a 3f                	push   $0x3f
  8007d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d4:	ff d0                	call   *%eax
  8007d6:	83 c4 10             	add    $0x10,%esp
  8007d9:	eb 0f                	jmp    8007ea <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8007db:	83 ec 08             	sub    $0x8,%esp
  8007de:	ff 75 0c             	pushl  0xc(%ebp)
  8007e1:	53                   	push   %ebx
  8007e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e5:	ff d0                	call   *%eax
  8007e7:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007ea:	ff 4d e4             	decl   -0x1c(%ebp)
  8007ed:	89 f0                	mov    %esi,%eax
  8007ef:	8d 70 01             	lea    0x1(%eax),%esi
  8007f2:	8a 00                	mov    (%eax),%al
  8007f4:	0f be d8             	movsbl %al,%ebx
  8007f7:	85 db                	test   %ebx,%ebx
  8007f9:	74 24                	je     80081f <vprintfmt+0x24b>
  8007fb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007ff:	78 b8                	js     8007b9 <vprintfmt+0x1e5>
  800801:	ff 4d e0             	decl   -0x20(%ebp)
  800804:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800808:	79 af                	jns    8007b9 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80080a:	eb 13                	jmp    80081f <vprintfmt+0x24b>
				putch(' ', putdat);
  80080c:	83 ec 08             	sub    $0x8,%esp
  80080f:	ff 75 0c             	pushl  0xc(%ebp)
  800812:	6a 20                	push   $0x20
  800814:	8b 45 08             	mov    0x8(%ebp),%eax
  800817:	ff d0                	call   *%eax
  800819:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80081c:	ff 4d e4             	decl   -0x1c(%ebp)
  80081f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800823:	7f e7                	jg     80080c <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800825:	e9 78 01 00 00       	jmp    8009a2 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80082a:	83 ec 08             	sub    $0x8,%esp
  80082d:	ff 75 e8             	pushl  -0x18(%ebp)
  800830:	8d 45 14             	lea    0x14(%ebp),%eax
  800833:	50                   	push   %eax
  800834:	e8 3c fd ff ff       	call   800575 <getint>
  800839:	83 c4 10             	add    $0x10,%esp
  80083c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80083f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800842:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800845:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800848:	85 d2                	test   %edx,%edx
  80084a:	79 23                	jns    80086f <vprintfmt+0x29b>
				putch('-', putdat);
  80084c:	83 ec 08             	sub    $0x8,%esp
  80084f:	ff 75 0c             	pushl  0xc(%ebp)
  800852:	6a 2d                	push   $0x2d
  800854:	8b 45 08             	mov    0x8(%ebp),%eax
  800857:	ff d0                	call   *%eax
  800859:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80085c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80085f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800862:	f7 d8                	neg    %eax
  800864:	83 d2 00             	adc    $0x0,%edx
  800867:	f7 da                	neg    %edx
  800869:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80086c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80086f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800876:	e9 bc 00 00 00       	jmp    800937 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80087b:	83 ec 08             	sub    $0x8,%esp
  80087e:	ff 75 e8             	pushl  -0x18(%ebp)
  800881:	8d 45 14             	lea    0x14(%ebp),%eax
  800884:	50                   	push   %eax
  800885:	e8 84 fc ff ff       	call   80050e <getuint>
  80088a:	83 c4 10             	add    $0x10,%esp
  80088d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800890:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800893:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80089a:	e9 98 00 00 00       	jmp    800937 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80089f:	83 ec 08             	sub    $0x8,%esp
  8008a2:	ff 75 0c             	pushl  0xc(%ebp)
  8008a5:	6a 58                	push   $0x58
  8008a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008aa:	ff d0                	call   *%eax
  8008ac:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008af:	83 ec 08             	sub    $0x8,%esp
  8008b2:	ff 75 0c             	pushl  0xc(%ebp)
  8008b5:	6a 58                	push   $0x58
  8008b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ba:	ff d0                	call   *%eax
  8008bc:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008bf:	83 ec 08             	sub    $0x8,%esp
  8008c2:	ff 75 0c             	pushl  0xc(%ebp)
  8008c5:	6a 58                	push   $0x58
  8008c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ca:	ff d0                	call   *%eax
  8008cc:	83 c4 10             	add    $0x10,%esp
			break;
  8008cf:	e9 ce 00 00 00       	jmp    8009a2 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008d4:	83 ec 08             	sub    $0x8,%esp
  8008d7:	ff 75 0c             	pushl  0xc(%ebp)
  8008da:	6a 30                	push   $0x30
  8008dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008df:	ff d0                	call   *%eax
  8008e1:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8008e4:	83 ec 08             	sub    $0x8,%esp
  8008e7:	ff 75 0c             	pushl  0xc(%ebp)
  8008ea:	6a 78                	push   $0x78
  8008ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ef:	ff d0                	call   *%eax
  8008f1:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8008f4:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f7:	83 c0 04             	add    $0x4,%eax
  8008fa:	89 45 14             	mov    %eax,0x14(%ebp)
  8008fd:	8b 45 14             	mov    0x14(%ebp),%eax
  800900:	83 e8 04             	sub    $0x4,%eax
  800903:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800905:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800908:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80090f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800916:	eb 1f                	jmp    800937 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800918:	83 ec 08             	sub    $0x8,%esp
  80091b:	ff 75 e8             	pushl  -0x18(%ebp)
  80091e:	8d 45 14             	lea    0x14(%ebp),%eax
  800921:	50                   	push   %eax
  800922:	e8 e7 fb ff ff       	call   80050e <getuint>
  800927:	83 c4 10             	add    $0x10,%esp
  80092a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80092d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800930:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800937:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80093b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80093e:	83 ec 04             	sub    $0x4,%esp
  800941:	52                   	push   %edx
  800942:	ff 75 e4             	pushl  -0x1c(%ebp)
  800945:	50                   	push   %eax
  800946:	ff 75 f4             	pushl  -0xc(%ebp)
  800949:	ff 75 f0             	pushl  -0x10(%ebp)
  80094c:	ff 75 0c             	pushl  0xc(%ebp)
  80094f:	ff 75 08             	pushl  0x8(%ebp)
  800952:	e8 00 fb ff ff       	call   800457 <printnum>
  800957:	83 c4 20             	add    $0x20,%esp
			break;
  80095a:	eb 46                	jmp    8009a2 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80095c:	83 ec 08             	sub    $0x8,%esp
  80095f:	ff 75 0c             	pushl  0xc(%ebp)
  800962:	53                   	push   %ebx
  800963:	8b 45 08             	mov    0x8(%ebp),%eax
  800966:	ff d0                	call   *%eax
  800968:	83 c4 10             	add    $0x10,%esp
			break;
  80096b:	eb 35                	jmp    8009a2 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80096d:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800974:	eb 2c                	jmp    8009a2 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800976:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  80097d:	eb 23                	jmp    8009a2 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80097f:	83 ec 08             	sub    $0x8,%esp
  800982:	ff 75 0c             	pushl  0xc(%ebp)
  800985:	6a 25                	push   $0x25
  800987:	8b 45 08             	mov    0x8(%ebp),%eax
  80098a:	ff d0                	call   *%eax
  80098c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80098f:	ff 4d 10             	decl   0x10(%ebp)
  800992:	eb 03                	jmp    800997 <vprintfmt+0x3c3>
  800994:	ff 4d 10             	decl   0x10(%ebp)
  800997:	8b 45 10             	mov    0x10(%ebp),%eax
  80099a:	48                   	dec    %eax
  80099b:	8a 00                	mov    (%eax),%al
  80099d:	3c 25                	cmp    $0x25,%al
  80099f:	75 f3                	jne    800994 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8009a1:	90                   	nop
		}
	}
  8009a2:	e9 35 fc ff ff       	jmp    8005dc <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009a7:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009a8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009ab:	5b                   	pop    %ebx
  8009ac:	5e                   	pop    %esi
  8009ad:	5d                   	pop    %ebp
  8009ae:	c3                   	ret    

008009af <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8009af:	55                   	push   %ebp
  8009b0:	89 e5                	mov    %esp,%ebp
  8009b2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8009b5:	8d 45 10             	lea    0x10(%ebp),%eax
  8009b8:	83 c0 04             	add    $0x4,%eax
  8009bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8009be:	8b 45 10             	mov    0x10(%ebp),%eax
  8009c1:	ff 75 f4             	pushl  -0xc(%ebp)
  8009c4:	50                   	push   %eax
  8009c5:	ff 75 0c             	pushl  0xc(%ebp)
  8009c8:	ff 75 08             	pushl  0x8(%ebp)
  8009cb:	e8 04 fc ff ff       	call   8005d4 <vprintfmt>
  8009d0:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009d3:	90                   	nop
  8009d4:	c9                   	leave  
  8009d5:	c3                   	ret    

008009d6 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009d6:	55                   	push   %ebp
  8009d7:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8009d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009dc:	8b 40 08             	mov    0x8(%eax),%eax
  8009df:	8d 50 01             	lea    0x1(%eax),%edx
  8009e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009e5:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8009e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009eb:	8b 10                	mov    (%eax),%edx
  8009ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009f0:	8b 40 04             	mov    0x4(%eax),%eax
  8009f3:	39 c2                	cmp    %eax,%edx
  8009f5:	73 12                	jae    800a09 <sprintputch+0x33>
		*b->buf++ = ch;
  8009f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009fa:	8b 00                	mov    (%eax),%eax
  8009fc:	8d 48 01             	lea    0x1(%eax),%ecx
  8009ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a02:	89 0a                	mov    %ecx,(%edx)
  800a04:	8b 55 08             	mov    0x8(%ebp),%edx
  800a07:	88 10                	mov    %dl,(%eax)
}
  800a09:	90                   	nop
  800a0a:	5d                   	pop    %ebp
  800a0b:	c3                   	ret    

00800a0c <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a0c:	55                   	push   %ebp
  800a0d:	89 e5                	mov    %esp,%ebp
  800a0f:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a12:	8b 45 08             	mov    0x8(%ebp),%eax
  800a15:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a18:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a1b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a21:	01 d0                	add    %edx,%eax
  800a23:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a26:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a2d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a31:	74 06                	je     800a39 <vsnprintf+0x2d>
  800a33:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a37:	7f 07                	jg     800a40 <vsnprintf+0x34>
		return -E_INVAL;
  800a39:	b8 03 00 00 00       	mov    $0x3,%eax
  800a3e:	eb 20                	jmp    800a60 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a40:	ff 75 14             	pushl  0x14(%ebp)
  800a43:	ff 75 10             	pushl  0x10(%ebp)
  800a46:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a49:	50                   	push   %eax
  800a4a:	68 d6 09 80 00       	push   $0x8009d6
  800a4f:	e8 80 fb ff ff       	call   8005d4 <vprintfmt>
  800a54:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a57:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a5a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a5d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a60:	c9                   	leave  
  800a61:	c3                   	ret    

00800a62 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a62:	55                   	push   %ebp
  800a63:	89 e5                	mov    %esp,%ebp
  800a65:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a68:	8d 45 10             	lea    0x10(%ebp),%eax
  800a6b:	83 c0 04             	add    $0x4,%eax
  800a6e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a71:	8b 45 10             	mov    0x10(%ebp),%eax
  800a74:	ff 75 f4             	pushl  -0xc(%ebp)
  800a77:	50                   	push   %eax
  800a78:	ff 75 0c             	pushl  0xc(%ebp)
  800a7b:	ff 75 08             	pushl  0x8(%ebp)
  800a7e:	e8 89 ff ff ff       	call   800a0c <vsnprintf>
  800a83:	83 c4 10             	add    $0x10,%esp
  800a86:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800a89:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800a8c:	c9                   	leave  
  800a8d:	c3                   	ret    

00800a8e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800a8e:	55                   	push   %ebp
  800a8f:	89 e5                	mov    %esp,%ebp
  800a91:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800a94:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800a9b:	eb 06                	jmp    800aa3 <strlen+0x15>
		n++;
  800a9d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800aa0:	ff 45 08             	incl   0x8(%ebp)
  800aa3:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa6:	8a 00                	mov    (%eax),%al
  800aa8:	84 c0                	test   %al,%al
  800aaa:	75 f1                	jne    800a9d <strlen+0xf>
		n++;
	return n;
  800aac:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800aaf:	c9                   	leave  
  800ab0:	c3                   	ret    

00800ab1 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ab1:	55                   	push   %ebp
  800ab2:	89 e5                	mov    %esp,%ebp
  800ab4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ab7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800abe:	eb 09                	jmp    800ac9 <strnlen+0x18>
		n++;
  800ac0:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ac3:	ff 45 08             	incl   0x8(%ebp)
  800ac6:	ff 4d 0c             	decl   0xc(%ebp)
  800ac9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800acd:	74 09                	je     800ad8 <strnlen+0x27>
  800acf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad2:	8a 00                	mov    (%eax),%al
  800ad4:	84 c0                	test   %al,%al
  800ad6:	75 e8                	jne    800ac0 <strnlen+0xf>
		n++;
	return n;
  800ad8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800adb:	c9                   	leave  
  800adc:	c3                   	ret    

00800add <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800add:	55                   	push   %ebp
  800ade:	89 e5                	mov    %esp,%ebp
  800ae0:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ae3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ae9:	90                   	nop
  800aea:	8b 45 08             	mov    0x8(%ebp),%eax
  800aed:	8d 50 01             	lea    0x1(%eax),%edx
  800af0:	89 55 08             	mov    %edx,0x8(%ebp)
  800af3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800af6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800af9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800afc:	8a 12                	mov    (%edx),%dl
  800afe:	88 10                	mov    %dl,(%eax)
  800b00:	8a 00                	mov    (%eax),%al
  800b02:	84 c0                	test   %al,%al
  800b04:	75 e4                	jne    800aea <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b06:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b09:	c9                   	leave  
  800b0a:	c3                   	ret    

00800b0b <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b0b:	55                   	push   %ebp
  800b0c:	89 e5                	mov    %esp,%ebp
  800b0e:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b11:	8b 45 08             	mov    0x8(%ebp),%eax
  800b14:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b17:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b1e:	eb 1f                	jmp    800b3f <strncpy+0x34>
		*dst++ = *src;
  800b20:	8b 45 08             	mov    0x8(%ebp),%eax
  800b23:	8d 50 01             	lea    0x1(%eax),%edx
  800b26:	89 55 08             	mov    %edx,0x8(%ebp)
  800b29:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b2c:	8a 12                	mov    (%edx),%dl
  800b2e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b30:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b33:	8a 00                	mov    (%eax),%al
  800b35:	84 c0                	test   %al,%al
  800b37:	74 03                	je     800b3c <strncpy+0x31>
			src++;
  800b39:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b3c:	ff 45 fc             	incl   -0x4(%ebp)
  800b3f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b42:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b45:	72 d9                	jb     800b20 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b47:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b4a:	c9                   	leave  
  800b4b:	c3                   	ret    

00800b4c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b4c:	55                   	push   %ebp
  800b4d:	89 e5                	mov    %esp,%ebp
  800b4f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b52:	8b 45 08             	mov    0x8(%ebp),%eax
  800b55:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b58:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b5c:	74 30                	je     800b8e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b5e:	eb 16                	jmp    800b76 <strlcpy+0x2a>
			*dst++ = *src++;
  800b60:	8b 45 08             	mov    0x8(%ebp),%eax
  800b63:	8d 50 01             	lea    0x1(%eax),%edx
  800b66:	89 55 08             	mov    %edx,0x8(%ebp)
  800b69:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b6c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b6f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b72:	8a 12                	mov    (%edx),%dl
  800b74:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b76:	ff 4d 10             	decl   0x10(%ebp)
  800b79:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b7d:	74 09                	je     800b88 <strlcpy+0x3c>
  800b7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b82:	8a 00                	mov    (%eax),%al
  800b84:	84 c0                	test   %al,%al
  800b86:	75 d8                	jne    800b60 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800b88:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800b8e:	8b 55 08             	mov    0x8(%ebp),%edx
  800b91:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b94:	29 c2                	sub    %eax,%edx
  800b96:	89 d0                	mov    %edx,%eax
}
  800b98:	c9                   	leave  
  800b99:	c3                   	ret    

00800b9a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800b9a:	55                   	push   %ebp
  800b9b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800b9d:	eb 06                	jmp    800ba5 <strcmp+0xb>
		p++, q++;
  800b9f:	ff 45 08             	incl   0x8(%ebp)
  800ba2:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ba5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba8:	8a 00                	mov    (%eax),%al
  800baa:	84 c0                	test   %al,%al
  800bac:	74 0e                	je     800bbc <strcmp+0x22>
  800bae:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb1:	8a 10                	mov    (%eax),%dl
  800bb3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb6:	8a 00                	mov    (%eax),%al
  800bb8:	38 c2                	cmp    %al,%dl
  800bba:	74 e3                	je     800b9f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800bbc:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbf:	8a 00                	mov    (%eax),%al
  800bc1:	0f b6 d0             	movzbl %al,%edx
  800bc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc7:	8a 00                	mov    (%eax),%al
  800bc9:	0f b6 c0             	movzbl %al,%eax
  800bcc:	29 c2                	sub    %eax,%edx
  800bce:	89 d0                	mov    %edx,%eax
}
  800bd0:	5d                   	pop    %ebp
  800bd1:	c3                   	ret    

00800bd2 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800bd2:	55                   	push   %ebp
  800bd3:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800bd5:	eb 09                	jmp    800be0 <strncmp+0xe>
		n--, p++, q++;
  800bd7:	ff 4d 10             	decl   0x10(%ebp)
  800bda:	ff 45 08             	incl   0x8(%ebp)
  800bdd:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800be0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800be4:	74 17                	je     800bfd <strncmp+0x2b>
  800be6:	8b 45 08             	mov    0x8(%ebp),%eax
  800be9:	8a 00                	mov    (%eax),%al
  800beb:	84 c0                	test   %al,%al
  800bed:	74 0e                	je     800bfd <strncmp+0x2b>
  800bef:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf2:	8a 10                	mov    (%eax),%dl
  800bf4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf7:	8a 00                	mov    (%eax),%al
  800bf9:	38 c2                	cmp    %al,%dl
  800bfb:	74 da                	je     800bd7 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800bfd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c01:	75 07                	jne    800c0a <strncmp+0x38>
		return 0;
  800c03:	b8 00 00 00 00       	mov    $0x0,%eax
  800c08:	eb 14                	jmp    800c1e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0d:	8a 00                	mov    (%eax),%al
  800c0f:	0f b6 d0             	movzbl %al,%edx
  800c12:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c15:	8a 00                	mov    (%eax),%al
  800c17:	0f b6 c0             	movzbl %al,%eax
  800c1a:	29 c2                	sub    %eax,%edx
  800c1c:	89 d0                	mov    %edx,%eax
}
  800c1e:	5d                   	pop    %ebp
  800c1f:	c3                   	ret    

00800c20 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c20:	55                   	push   %ebp
  800c21:	89 e5                	mov    %esp,%ebp
  800c23:	83 ec 04             	sub    $0x4,%esp
  800c26:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c29:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c2c:	eb 12                	jmp    800c40 <strchr+0x20>
		if (*s == c)
  800c2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c31:	8a 00                	mov    (%eax),%al
  800c33:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c36:	75 05                	jne    800c3d <strchr+0x1d>
			return (char *) s;
  800c38:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3b:	eb 11                	jmp    800c4e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c3d:	ff 45 08             	incl   0x8(%ebp)
  800c40:	8b 45 08             	mov    0x8(%ebp),%eax
  800c43:	8a 00                	mov    (%eax),%al
  800c45:	84 c0                	test   %al,%al
  800c47:	75 e5                	jne    800c2e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c49:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c4e:	c9                   	leave  
  800c4f:	c3                   	ret    

00800c50 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c50:	55                   	push   %ebp
  800c51:	89 e5                	mov    %esp,%ebp
  800c53:	83 ec 04             	sub    $0x4,%esp
  800c56:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c59:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c5c:	eb 0d                	jmp    800c6b <strfind+0x1b>
		if (*s == c)
  800c5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c61:	8a 00                	mov    (%eax),%al
  800c63:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c66:	74 0e                	je     800c76 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c68:	ff 45 08             	incl   0x8(%ebp)
  800c6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6e:	8a 00                	mov    (%eax),%al
  800c70:	84 c0                	test   %al,%al
  800c72:	75 ea                	jne    800c5e <strfind+0xe>
  800c74:	eb 01                	jmp    800c77 <strfind+0x27>
		if (*s == c)
			break;
  800c76:	90                   	nop
	return (char *) s;
  800c77:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c7a:	c9                   	leave  
  800c7b:	c3                   	ret    

00800c7c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800c7c:	55                   	push   %ebp
  800c7d:	89 e5                	mov    %esp,%ebp
  800c7f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800c82:	8b 45 08             	mov    0x8(%ebp),%eax
  800c85:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800c88:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800c8c:	76 63                	jbe    800cf1 <memset+0x75>
		uint64 data_block = c;
  800c8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c91:	99                   	cltd   
  800c92:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c95:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800c98:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c9b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c9e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800ca2:	c1 e0 08             	shl    $0x8,%eax
  800ca5:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ca8:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800cab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cb1:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800cb5:	c1 e0 10             	shl    $0x10,%eax
  800cb8:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cbb:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800cbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cc1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cc4:	89 c2                	mov    %eax,%edx
  800cc6:	b8 00 00 00 00       	mov    $0x0,%eax
  800ccb:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cce:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800cd1:	eb 18                	jmp    800ceb <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800cd3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800cd6:	8d 41 08             	lea    0x8(%ecx),%eax
  800cd9:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800cdc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cdf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ce2:	89 01                	mov    %eax,(%ecx)
  800ce4:	89 51 04             	mov    %edx,0x4(%ecx)
  800ce7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ceb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800cef:	77 e2                	ja     800cd3 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800cf1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cf5:	74 23                	je     800d1a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800cf7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800cfa:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800cfd:	eb 0e                	jmp    800d0d <memset+0x91>
			*p8++ = (uint8)c;
  800cff:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d02:	8d 50 01             	lea    0x1(%eax),%edx
  800d05:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d08:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d0b:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d0d:	8b 45 10             	mov    0x10(%ebp),%eax
  800d10:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d13:	89 55 10             	mov    %edx,0x10(%ebp)
  800d16:	85 c0                	test   %eax,%eax
  800d18:	75 e5                	jne    800cff <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d1a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d1d:	c9                   	leave  
  800d1e:	c3                   	ret    

00800d1f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d1f:	55                   	push   %ebp
  800d20:	89 e5                	mov    %esp,%ebp
  800d22:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d25:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d28:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d31:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d35:	76 24                	jbe    800d5b <memcpy+0x3c>
		while(n >= 8){
  800d37:	eb 1c                	jmp    800d55 <memcpy+0x36>
			*d64 = *s64;
  800d39:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d3c:	8b 50 04             	mov    0x4(%eax),%edx
  800d3f:	8b 00                	mov    (%eax),%eax
  800d41:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d44:	89 01                	mov    %eax,(%ecx)
  800d46:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d49:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d4d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d51:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d55:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d59:	77 de                	ja     800d39 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d5b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d5f:	74 31                	je     800d92 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d61:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d64:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d67:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d6a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d6d:	eb 16                	jmp    800d85 <memcpy+0x66>
			*d8++ = *s8++;
  800d6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d72:	8d 50 01             	lea    0x1(%eax),%edx
  800d75:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d78:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d7b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d7e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800d81:	8a 12                	mov    (%edx),%dl
  800d83:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800d85:	8b 45 10             	mov    0x10(%ebp),%eax
  800d88:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d8b:	89 55 10             	mov    %edx,0x10(%ebp)
  800d8e:	85 c0                	test   %eax,%eax
  800d90:	75 dd                	jne    800d6f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800d92:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d95:	c9                   	leave  
  800d96:	c3                   	ret    

00800d97 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800d97:	55                   	push   %ebp
  800d98:	89 e5                	mov    %esp,%ebp
  800d9a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800d9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800da0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800da3:	8b 45 08             	mov    0x8(%ebp),%eax
  800da6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800da9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dac:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800daf:	73 50                	jae    800e01 <memmove+0x6a>
  800db1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800db4:	8b 45 10             	mov    0x10(%ebp),%eax
  800db7:	01 d0                	add    %edx,%eax
  800db9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800dbc:	76 43                	jbe    800e01 <memmove+0x6a>
		s += n;
  800dbe:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc1:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800dc4:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc7:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800dca:	eb 10                	jmp    800ddc <memmove+0x45>
			*--d = *--s;
  800dcc:	ff 4d f8             	decl   -0x8(%ebp)
  800dcf:	ff 4d fc             	decl   -0x4(%ebp)
  800dd2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd5:	8a 10                	mov    (%eax),%dl
  800dd7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dda:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800ddc:	8b 45 10             	mov    0x10(%ebp),%eax
  800ddf:	8d 50 ff             	lea    -0x1(%eax),%edx
  800de2:	89 55 10             	mov    %edx,0x10(%ebp)
  800de5:	85 c0                	test   %eax,%eax
  800de7:	75 e3                	jne    800dcc <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800de9:	eb 23                	jmp    800e0e <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800deb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dee:	8d 50 01             	lea    0x1(%eax),%edx
  800df1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800df4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800df7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dfa:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800dfd:	8a 12                	mov    (%edx),%dl
  800dff:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e01:	8b 45 10             	mov    0x10(%ebp),%eax
  800e04:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e07:	89 55 10             	mov    %edx,0x10(%ebp)
  800e0a:	85 c0                	test   %eax,%eax
  800e0c:	75 dd                	jne    800deb <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e0e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e11:	c9                   	leave  
  800e12:	c3                   	ret    

00800e13 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e13:	55                   	push   %ebp
  800e14:	89 e5                	mov    %esp,%ebp
  800e16:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e19:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e22:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e25:	eb 2a                	jmp    800e51 <memcmp+0x3e>
		if (*s1 != *s2)
  800e27:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e2a:	8a 10                	mov    (%eax),%dl
  800e2c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e2f:	8a 00                	mov    (%eax),%al
  800e31:	38 c2                	cmp    %al,%dl
  800e33:	74 16                	je     800e4b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e35:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e38:	8a 00                	mov    (%eax),%al
  800e3a:	0f b6 d0             	movzbl %al,%edx
  800e3d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e40:	8a 00                	mov    (%eax),%al
  800e42:	0f b6 c0             	movzbl %al,%eax
  800e45:	29 c2                	sub    %eax,%edx
  800e47:	89 d0                	mov    %edx,%eax
  800e49:	eb 18                	jmp    800e63 <memcmp+0x50>
		s1++, s2++;
  800e4b:	ff 45 fc             	incl   -0x4(%ebp)
  800e4e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e51:	8b 45 10             	mov    0x10(%ebp),%eax
  800e54:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e57:	89 55 10             	mov    %edx,0x10(%ebp)
  800e5a:	85 c0                	test   %eax,%eax
  800e5c:	75 c9                	jne    800e27 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e5e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e63:	c9                   	leave  
  800e64:	c3                   	ret    

00800e65 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e65:	55                   	push   %ebp
  800e66:	89 e5                	mov    %esp,%ebp
  800e68:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e6b:	8b 55 08             	mov    0x8(%ebp),%edx
  800e6e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e71:	01 d0                	add    %edx,%eax
  800e73:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e76:	eb 15                	jmp    800e8d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	8a 00                	mov    (%eax),%al
  800e7d:	0f b6 d0             	movzbl %al,%edx
  800e80:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e83:	0f b6 c0             	movzbl %al,%eax
  800e86:	39 c2                	cmp    %eax,%edx
  800e88:	74 0d                	je     800e97 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800e8a:	ff 45 08             	incl   0x8(%ebp)
  800e8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e90:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800e93:	72 e3                	jb     800e78 <memfind+0x13>
  800e95:	eb 01                	jmp    800e98 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800e97:	90                   	nop
	return (void *) s;
  800e98:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e9b:	c9                   	leave  
  800e9c:	c3                   	ret    

00800e9d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800e9d:	55                   	push   %ebp
  800e9e:	89 e5                	mov    %esp,%ebp
  800ea0:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800ea3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800eaa:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eb1:	eb 03                	jmp    800eb6 <strtol+0x19>
		s++;
  800eb3:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb9:	8a 00                	mov    (%eax),%al
  800ebb:	3c 20                	cmp    $0x20,%al
  800ebd:	74 f4                	je     800eb3 <strtol+0x16>
  800ebf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec2:	8a 00                	mov    (%eax),%al
  800ec4:	3c 09                	cmp    $0x9,%al
  800ec6:	74 eb                	je     800eb3 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800ec8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecb:	8a 00                	mov    (%eax),%al
  800ecd:	3c 2b                	cmp    $0x2b,%al
  800ecf:	75 05                	jne    800ed6 <strtol+0x39>
		s++;
  800ed1:	ff 45 08             	incl   0x8(%ebp)
  800ed4:	eb 13                	jmp    800ee9 <strtol+0x4c>
	else if (*s == '-')
  800ed6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed9:	8a 00                	mov    (%eax),%al
  800edb:	3c 2d                	cmp    $0x2d,%al
  800edd:	75 0a                	jne    800ee9 <strtol+0x4c>
		s++, neg = 1;
  800edf:	ff 45 08             	incl   0x8(%ebp)
  800ee2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800ee9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eed:	74 06                	je     800ef5 <strtol+0x58>
  800eef:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800ef3:	75 20                	jne    800f15 <strtol+0x78>
  800ef5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef8:	8a 00                	mov    (%eax),%al
  800efa:	3c 30                	cmp    $0x30,%al
  800efc:	75 17                	jne    800f15 <strtol+0x78>
  800efe:	8b 45 08             	mov    0x8(%ebp),%eax
  800f01:	40                   	inc    %eax
  800f02:	8a 00                	mov    (%eax),%al
  800f04:	3c 78                	cmp    $0x78,%al
  800f06:	75 0d                	jne    800f15 <strtol+0x78>
		s += 2, base = 16;
  800f08:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f0c:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f13:	eb 28                	jmp    800f3d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f15:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f19:	75 15                	jne    800f30 <strtol+0x93>
  800f1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1e:	8a 00                	mov    (%eax),%al
  800f20:	3c 30                	cmp    $0x30,%al
  800f22:	75 0c                	jne    800f30 <strtol+0x93>
		s++, base = 8;
  800f24:	ff 45 08             	incl   0x8(%ebp)
  800f27:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f2e:	eb 0d                	jmp    800f3d <strtol+0xa0>
	else if (base == 0)
  800f30:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f34:	75 07                	jne    800f3d <strtol+0xa0>
		base = 10;
  800f36:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f40:	8a 00                	mov    (%eax),%al
  800f42:	3c 2f                	cmp    $0x2f,%al
  800f44:	7e 19                	jle    800f5f <strtol+0xc2>
  800f46:	8b 45 08             	mov    0x8(%ebp),%eax
  800f49:	8a 00                	mov    (%eax),%al
  800f4b:	3c 39                	cmp    $0x39,%al
  800f4d:	7f 10                	jg     800f5f <strtol+0xc2>
			dig = *s - '0';
  800f4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f52:	8a 00                	mov    (%eax),%al
  800f54:	0f be c0             	movsbl %al,%eax
  800f57:	83 e8 30             	sub    $0x30,%eax
  800f5a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f5d:	eb 42                	jmp    800fa1 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f62:	8a 00                	mov    (%eax),%al
  800f64:	3c 60                	cmp    $0x60,%al
  800f66:	7e 19                	jle    800f81 <strtol+0xe4>
  800f68:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6b:	8a 00                	mov    (%eax),%al
  800f6d:	3c 7a                	cmp    $0x7a,%al
  800f6f:	7f 10                	jg     800f81 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f71:	8b 45 08             	mov    0x8(%ebp),%eax
  800f74:	8a 00                	mov    (%eax),%al
  800f76:	0f be c0             	movsbl %al,%eax
  800f79:	83 e8 57             	sub    $0x57,%eax
  800f7c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f7f:	eb 20                	jmp    800fa1 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800f81:	8b 45 08             	mov    0x8(%ebp),%eax
  800f84:	8a 00                	mov    (%eax),%al
  800f86:	3c 40                	cmp    $0x40,%al
  800f88:	7e 39                	jle    800fc3 <strtol+0x126>
  800f8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8d:	8a 00                	mov    (%eax),%al
  800f8f:	3c 5a                	cmp    $0x5a,%al
  800f91:	7f 30                	jg     800fc3 <strtol+0x126>
			dig = *s - 'A' + 10;
  800f93:	8b 45 08             	mov    0x8(%ebp),%eax
  800f96:	8a 00                	mov    (%eax),%al
  800f98:	0f be c0             	movsbl %al,%eax
  800f9b:	83 e8 37             	sub    $0x37,%eax
  800f9e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800fa1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fa4:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fa7:	7d 19                	jge    800fc2 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800fa9:	ff 45 08             	incl   0x8(%ebp)
  800fac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800faf:	0f af 45 10          	imul   0x10(%ebp),%eax
  800fb3:	89 c2                	mov    %eax,%edx
  800fb5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fb8:	01 d0                	add    %edx,%eax
  800fba:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800fbd:	e9 7b ff ff ff       	jmp    800f3d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800fc2:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fc3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fc7:	74 08                	je     800fd1 <strtol+0x134>
		*endptr = (char *) s;
  800fc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fcc:	8b 55 08             	mov    0x8(%ebp),%edx
  800fcf:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800fd1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800fd5:	74 07                	je     800fde <strtol+0x141>
  800fd7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fda:	f7 d8                	neg    %eax
  800fdc:	eb 03                	jmp    800fe1 <strtol+0x144>
  800fde:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fe1:	c9                   	leave  
  800fe2:	c3                   	ret    

00800fe3 <ltostr>:

void
ltostr(long value, char *str)
{
  800fe3:	55                   	push   %ebp
  800fe4:	89 e5                	mov    %esp,%ebp
  800fe6:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800fe9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  800ff0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  800ff7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ffb:	79 13                	jns    801010 <ltostr+0x2d>
	{
		neg = 1;
  800ffd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801004:	8b 45 0c             	mov    0xc(%ebp),%eax
  801007:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80100a:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80100d:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801010:	8b 45 08             	mov    0x8(%ebp),%eax
  801013:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801018:	99                   	cltd   
  801019:	f7 f9                	idiv   %ecx
  80101b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80101e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801021:	8d 50 01             	lea    0x1(%eax),%edx
  801024:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801027:	89 c2                	mov    %eax,%edx
  801029:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102c:	01 d0                	add    %edx,%eax
  80102e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801031:	83 c2 30             	add    $0x30,%edx
  801034:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801036:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801039:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80103e:	f7 e9                	imul   %ecx
  801040:	c1 fa 02             	sar    $0x2,%edx
  801043:	89 c8                	mov    %ecx,%eax
  801045:	c1 f8 1f             	sar    $0x1f,%eax
  801048:	29 c2                	sub    %eax,%edx
  80104a:	89 d0                	mov    %edx,%eax
  80104c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80104f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801053:	75 bb                	jne    801010 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801055:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80105c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105f:	48                   	dec    %eax
  801060:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801063:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801067:	74 3d                	je     8010a6 <ltostr+0xc3>
		start = 1 ;
  801069:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801070:	eb 34                	jmp    8010a6 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801072:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801075:	8b 45 0c             	mov    0xc(%ebp),%eax
  801078:	01 d0                	add    %edx,%eax
  80107a:	8a 00                	mov    (%eax),%al
  80107c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80107f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801082:	8b 45 0c             	mov    0xc(%ebp),%eax
  801085:	01 c2                	add    %eax,%edx
  801087:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80108a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108d:	01 c8                	add    %ecx,%eax
  80108f:	8a 00                	mov    (%eax),%al
  801091:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801093:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801096:	8b 45 0c             	mov    0xc(%ebp),%eax
  801099:	01 c2                	add    %eax,%edx
  80109b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80109e:	88 02                	mov    %al,(%edx)
		start++ ;
  8010a0:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8010a3:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010a9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010ac:	7c c4                	jl     801072 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010ae:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8010b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b4:	01 d0                	add    %edx,%eax
  8010b6:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8010b9:	90                   	nop
  8010ba:	c9                   	leave  
  8010bb:	c3                   	ret    

008010bc <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010bc:	55                   	push   %ebp
  8010bd:	89 e5                	mov    %esp,%ebp
  8010bf:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010c2:	ff 75 08             	pushl  0x8(%ebp)
  8010c5:	e8 c4 f9 ff ff       	call   800a8e <strlen>
  8010ca:	83 c4 04             	add    $0x4,%esp
  8010cd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010d0:	ff 75 0c             	pushl  0xc(%ebp)
  8010d3:	e8 b6 f9 ff ff       	call   800a8e <strlen>
  8010d8:	83 c4 04             	add    $0x4,%esp
  8010db:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8010de:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8010e5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8010ec:	eb 17                	jmp    801105 <strcconcat+0x49>
		final[s] = str1[s] ;
  8010ee:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f4:	01 c2                	add    %eax,%edx
  8010f6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fc:	01 c8                	add    %ecx,%eax
  8010fe:	8a 00                	mov    (%eax),%al
  801100:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801102:	ff 45 fc             	incl   -0x4(%ebp)
  801105:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801108:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80110b:	7c e1                	jl     8010ee <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80110d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801114:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80111b:	eb 1f                	jmp    80113c <strcconcat+0x80>
		final[s++] = str2[i] ;
  80111d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801120:	8d 50 01             	lea    0x1(%eax),%edx
  801123:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801126:	89 c2                	mov    %eax,%edx
  801128:	8b 45 10             	mov    0x10(%ebp),%eax
  80112b:	01 c2                	add    %eax,%edx
  80112d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801130:	8b 45 0c             	mov    0xc(%ebp),%eax
  801133:	01 c8                	add    %ecx,%eax
  801135:	8a 00                	mov    (%eax),%al
  801137:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801139:	ff 45 f8             	incl   -0x8(%ebp)
  80113c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801142:	7c d9                	jl     80111d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801144:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801147:	8b 45 10             	mov    0x10(%ebp),%eax
  80114a:	01 d0                	add    %edx,%eax
  80114c:	c6 00 00             	movb   $0x0,(%eax)
}
  80114f:	90                   	nop
  801150:	c9                   	leave  
  801151:	c3                   	ret    

00801152 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801152:	55                   	push   %ebp
  801153:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801155:	8b 45 14             	mov    0x14(%ebp),%eax
  801158:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80115e:	8b 45 14             	mov    0x14(%ebp),%eax
  801161:	8b 00                	mov    (%eax),%eax
  801163:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80116a:	8b 45 10             	mov    0x10(%ebp),%eax
  80116d:	01 d0                	add    %edx,%eax
  80116f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801175:	eb 0c                	jmp    801183 <strsplit+0x31>
			*string++ = 0;
  801177:	8b 45 08             	mov    0x8(%ebp),%eax
  80117a:	8d 50 01             	lea    0x1(%eax),%edx
  80117d:	89 55 08             	mov    %edx,0x8(%ebp)
  801180:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801183:	8b 45 08             	mov    0x8(%ebp),%eax
  801186:	8a 00                	mov    (%eax),%al
  801188:	84 c0                	test   %al,%al
  80118a:	74 18                	je     8011a4 <strsplit+0x52>
  80118c:	8b 45 08             	mov    0x8(%ebp),%eax
  80118f:	8a 00                	mov    (%eax),%al
  801191:	0f be c0             	movsbl %al,%eax
  801194:	50                   	push   %eax
  801195:	ff 75 0c             	pushl  0xc(%ebp)
  801198:	e8 83 fa ff ff       	call   800c20 <strchr>
  80119d:	83 c4 08             	add    $0x8,%esp
  8011a0:	85 c0                	test   %eax,%eax
  8011a2:	75 d3                	jne    801177 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a7:	8a 00                	mov    (%eax),%al
  8011a9:	84 c0                	test   %al,%al
  8011ab:	74 5a                	je     801207 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011ad:	8b 45 14             	mov    0x14(%ebp),%eax
  8011b0:	8b 00                	mov    (%eax),%eax
  8011b2:	83 f8 0f             	cmp    $0xf,%eax
  8011b5:	75 07                	jne    8011be <strsplit+0x6c>
		{
			return 0;
  8011b7:	b8 00 00 00 00       	mov    $0x0,%eax
  8011bc:	eb 66                	jmp    801224 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8011be:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c1:	8b 00                	mov    (%eax),%eax
  8011c3:	8d 48 01             	lea    0x1(%eax),%ecx
  8011c6:	8b 55 14             	mov    0x14(%ebp),%edx
  8011c9:	89 0a                	mov    %ecx,(%edx)
  8011cb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d5:	01 c2                	add    %eax,%edx
  8011d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011da:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011dc:	eb 03                	jmp    8011e1 <strsplit+0x8f>
			string++;
  8011de:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e4:	8a 00                	mov    (%eax),%al
  8011e6:	84 c0                	test   %al,%al
  8011e8:	74 8b                	je     801175 <strsplit+0x23>
  8011ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ed:	8a 00                	mov    (%eax),%al
  8011ef:	0f be c0             	movsbl %al,%eax
  8011f2:	50                   	push   %eax
  8011f3:	ff 75 0c             	pushl  0xc(%ebp)
  8011f6:	e8 25 fa ff ff       	call   800c20 <strchr>
  8011fb:	83 c4 08             	add    $0x8,%esp
  8011fe:	85 c0                	test   %eax,%eax
  801200:	74 dc                	je     8011de <strsplit+0x8c>
			string++;
	}
  801202:	e9 6e ff ff ff       	jmp    801175 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801207:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801208:	8b 45 14             	mov    0x14(%ebp),%eax
  80120b:	8b 00                	mov    (%eax),%eax
  80120d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801214:	8b 45 10             	mov    0x10(%ebp),%eax
  801217:	01 d0                	add    %edx,%eax
  801219:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80121f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801224:	c9                   	leave  
  801225:	c3                   	ret    

00801226 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801226:	55                   	push   %ebp
  801227:	89 e5                	mov    %esp,%ebp
  801229:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80122c:	8b 45 08             	mov    0x8(%ebp),%eax
  80122f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801232:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801239:	eb 4a                	jmp    801285 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80123b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80123e:	8b 45 08             	mov    0x8(%ebp),%eax
  801241:	01 c2                	add    %eax,%edx
  801243:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801246:	8b 45 0c             	mov    0xc(%ebp),%eax
  801249:	01 c8                	add    %ecx,%eax
  80124b:	8a 00                	mov    (%eax),%al
  80124d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80124f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801252:	8b 45 0c             	mov    0xc(%ebp),%eax
  801255:	01 d0                	add    %edx,%eax
  801257:	8a 00                	mov    (%eax),%al
  801259:	3c 40                	cmp    $0x40,%al
  80125b:	7e 25                	jle    801282 <str2lower+0x5c>
  80125d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801260:	8b 45 0c             	mov    0xc(%ebp),%eax
  801263:	01 d0                	add    %edx,%eax
  801265:	8a 00                	mov    (%eax),%al
  801267:	3c 5a                	cmp    $0x5a,%al
  801269:	7f 17                	jg     801282 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80126b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80126e:	8b 45 08             	mov    0x8(%ebp),%eax
  801271:	01 d0                	add    %edx,%eax
  801273:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801276:	8b 55 08             	mov    0x8(%ebp),%edx
  801279:	01 ca                	add    %ecx,%edx
  80127b:	8a 12                	mov    (%edx),%dl
  80127d:	83 c2 20             	add    $0x20,%edx
  801280:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801282:	ff 45 fc             	incl   -0x4(%ebp)
  801285:	ff 75 0c             	pushl  0xc(%ebp)
  801288:	e8 01 f8 ff ff       	call   800a8e <strlen>
  80128d:	83 c4 04             	add    $0x4,%esp
  801290:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801293:	7f a6                	jg     80123b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801295:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801298:	c9                   	leave  
  801299:	c3                   	ret    

0080129a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80129a:	55                   	push   %ebp
  80129b:	89 e5                	mov    %esp,%ebp
  80129d:	57                   	push   %edi
  80129e:	56                   	push   %esi
  80129f:	53                   	push   %ebx
  8012a0:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8012a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012ac:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8012af:	8b 7d 18             	mov    0x18(%ebp),%edi
  8012b2:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8012b5:	cd 30                	int    $0x30
  8012b7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8012ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012bd:	83 c4 10             	add    $0x10,%esp
  8012c0:	5b                   	pop    %ebx
  8012c1:	5e                   	pop    %esi
  8012c2:	5f                   	pop    %edi
  8012c3:	5d                   	pop    %ebp
  8012c4:	c3                   	ret    

008012c5 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012c5:	55                   	push   %ebp
  8012c6:	89 e5                	mov    %esp,%ebp
  8012c8:	83 ec 04             	sub    $0x4,%esp
  8012cb:	8b 45 10             	mov    0x10(%ebp),%eax
  8012ce:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012d1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012d4:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012db:	6a 00                	push   $0x0
  8012dd:	51                   	push   %ecx
  8012de:	52                   	push   %edx
  8012df:	ff 75 0c             	pushl  0xc(%ebp)
  8012e2:	50                   	push   %eax
  8012e3:	6a 00                	push   $0x0
  8012e5:	e8 b0 ff ff ff       	call   80129a <syscall>
  8012ea:	83 c4 18             	add    $0x18,%esp
}
  8012ed:	90                   	nop
  8012ee:	c9                   	leave  
  8012ef:	c3                   	ret    

008012f0 <sys_cgetc>:

int
sys_cgetc(void)
{
  8012f0:	55                   	push   %ebp
  8012f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8012f3:	6a 00                	push   $0x0
  8012f5:	6a 00                	push   $0x0
  8012f7:	6a 00                	push   $0x0
  8012f9:	6a 00                	push   $0x0
  8012fb:	6a 00                	push   $0x0
  8012fd:	6a 02                	push   $0x2
  8012ff:	e8 96 ff ff ff       	call   80129a <syscall>
  801304:	83 c4 18             	add    $0x18,%esp
}
  801307:	c9                   	leave  
  801308:	c3                   	ret    

00801309 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801309:	55                   	push   %ebp
  80130a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80130c:	6a 00                	push   $0x0
  80130e:	6a 00                	push   $0x0
  801310:	6a 00                	push   $0x0
  801312:	6a 00                	push   $0x0
  801314:	6a 00                	push   $0x0
  801316:	6a 03                	push   $0x3
  801318:	e8 7d ff ff ff       	call   80129a <syscall>
  80131d:	83 c4 18             	add    $0x18,%esp
}
  801320:	90                   	nop
  801321:	c9                   	leave  
  801322:	c3                   	ret    

00801323 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801323:	55                   	push   %ebp
  801324:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801326:	6a 00                	push   $0x0
  801328:	6a 00                	push   $0x0
  80132a:	6a 00                	push   $0x0
  80132c:	6a 00                	push   $0x0
  80132e:	6a 00                	push   $0x0
  801330:	6a 04                	push   $0x4
  801332:	e8 63 ff ff ff       	call   80129a <syscall>
  801337:	83 c4 18             	add    $0x18,%esp
}
  80133a:	90                   	nop
  80133b:	c9                   	leave  
  80133c:	c3                   	ret    

0080133d <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80133d:	55                   	push   %ebp
  80133e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801340:	8b 55 0c             	mov    0xc(%ebp),%edx
  801343:	8b 45 08             	mov    0x8(%ebp),%eax
  801346:	6a 00                	push   $0x0
  801348:	6a 00                	push   $0x0
  80134a:	6a 00                	push   $0x0
  80134c:	52                   	push   %edx
  80134d:	50                   	push   %eax
  80134e:	6a 08                	push   $0x8
  801350:	e8 45 ff ff ff       	call   80129a <syscall>
  801355:	83 c4 18             	add    $0x18,%esp
}
  801358:	c9                   	leave  
  801359:	c3                   	ret    

0080135a <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80135a:	55                   	push   %ebp
  80135b:	89 e5                	mov    %esp,%ebp
  80135d:	56                   	push   %esi
  80135e:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80135f:	8b 75 18             	mov    0x18(%ebp),%esi
  801362:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801365:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801368:	8b 55 0c             	mov    0xc(%ebp),%edx
  80136b:	8b 45 08             	mov    0x8(%ebp),%eax
  80136e:	56                   	push   %esi
  80136f:	53                   	push   %ebx
  801370:	51                   	push   %ecx
  801371:	52                   	push   %edx
  801372:	50                   	push   %eax
  801373:	6a 09                	push   $0x9
  801375:	e8 20 ff ff ff       	call   80129a <syscall>
  80137a:	83 c4 18             	add    $0x18,%esp
}
  80137d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801380:	5b                   	pop    %ebx
  801381:	5e                   	pop    %esi
  801382:	5d                   	pop    %ebp
  801383:	c3                   	ret    

00801384 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801384:	55                   	push   %ebp
  801385:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801387:	6a 00                	push   $0x0
  801389:	6a 00                	push   $0x0
  80138b:	6a 00                	push   $0x0
  80138d:	6a 00                	push   $0x0
  80138f:	ff 75 08             	pushl  0x8(%ebp)
  801392:	6a 0a                	push   $0xa
  801394:	e8 01 ff ff ff       	call   80129a <syscall>
  801399:	83 c4 18             	add    $0x18,%esp
}
  80139c:	c9                   	leave  
  80139d:	c3                   	ret    

0080139e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80139e:	55                   	push   %ebp
  80139f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8013a1:	6a 00                	push   $0x0
  8013a3:	6a 00                	push   $0x0
  8013a5:	6a 00                	push   $0x0
  8013a7:	ff 75 0c             	pushl  0xc(%ebp)
  8013aa:	ff 75 08             	pushl  0x8(%ebp)
  8013ad:	6a 0b                	push   $0xb
  8013af:	e8 e6 fe ff ff       	call   80129a <syscall>
  8013b4:	83 c4 18             	add    $0x18,%esp
}
  8013b7:	c9                   	leave  
  8013b8:	c3                   	ret    

008013b9 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8013b9:	55                   	push   %ebp
  8013ba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013bc:	6a 00                	push   $0x0
  8013be:	6a 00                	push   $0x0
  8013c0:	6a 00                	push   $0x0
  8013c2:	6a 00                	push   $0x0
  8013c4:	6a 00                	push   $0x0
  8013c6:	6a 0c                	push   $0xc
  8013c8:	e8 cd fe ff ff       	call   80129a <syscall>
  8013cd:	83 c4 18             	add    $0x18,%esp
}
  8013d0:	c9                   	leave  
  8013d1:	c3                   	ret    

008013d2 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013d2:	55                   	push   %ebp
  8013d3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013d5:	6a 00                	push   $0x0
  8013d7:	6a 00                	push   $0x0
  8013d9:	6a 00                	push   $0x0
  8013db:	6a 00                	push   $0x0
  8013dd:	6a 00                	push   $0x0
  8013df:	6a 0d                	push   $0xd
  8013e1:	e8 b4 fe ff ff       	call   80129a <syscall>
  8013e6:	83 c4 18             	add    $0x18,%esp
}
  8013e9:	c9                   	leave  
  8013ea:	c3                   	ret    

008013eb <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8013eb:	55                   	push   %ebp
  8013ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8013ee:	6a 00                	push   $0x0
  8013f0:	6a 00                	push   $0x0
  8013f2:	6a 00                	push   $0x0
  8013f4:	6a 00                	push   $0x0
  8013f6:	6a 00                	push   $0x0
  8013f8:	6a 0e                	push   $0xe
  8013fa:	e8 9b fe ff ff       	call   80129a <syscall>
  8013ff:	83 c4 18             	add    $0x18,%esp
}
  801402:	c9                   	leave  
  801403:	c3                   	ret    

00801404 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801404:	55                   	push   %ebp
  801405:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801407:	6a 00                	push   $0x0
  801409:	6a 00                	push   $0x0
  80140b:	6a 00                	push   $0x0
  80140d:	6a 00                	push   $0x0
  80140f:	6a 00                	push   $0x0
  801411:	6a 0f                	push   $0xf
  801413:	e8 82 fe ff ff       	call   80129a <syscall>
  801418:	83 c4 18             	add    $0x18,%esp
}
  80141b:	c9                   	leave  
  80141c:	c3                   	ret    

0080141d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80141d:	55                   	push   %ebp
  80141e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801420:	6a 00                	push   $0x0
  801422:	6a 00                	push   $0x0
  801424:	6a 00                	push   $0x0
  801426:	6a 00                	push   $0x0
  801428:	ff 75 08             	pushl  0x8(%ebp)
  80142b:	6a 10                	push   $0x10
  80142d:	e8 68 fe ff ff       	call   80129a <syscall>
  801432:	83 c4 18             	add    $0x18,%esp
}
  801435:	c9                   	leave  
  801436:	c3                   	ret    

00801437 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801437:	55                   	push   %ebp
  801438:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80143a:	6a 00                	push   $0x0
  80143c:	6a 00                	push   $0x0
  80143e:	6a 00                	push   $0x0
  801440:	6a 00                	push   $0x0
  801442:	6a 00                	push   $0x0
  801444:	6a 11                	push   $0x11
  801446:	e8 4f fe ff ff       	call   80129a <syscall>
  80144b:	83 c4 18             	add    $0x18,%esp
}
  80144e:	90                   	nop
  80144f:	c9                   	leave  
  801450:	c3                   	ret    

00801451 <sys_cputc>:

void
sys_cputc(const char c)
{
  801451:	55                   	push   %ebp
  801452:	89 e5                	mov    %esp,%ebp
  801454:	83 ec 04             	sub    $0x4,%esp
  801457:	8b 45 08             	mov    0x8(%ebp),%eax
  80145a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80145d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801461:	6a 00                	push   $0x0
  801463:	6a 00                	push   $0x0
  801465:	6a 00                	push   $0x0
  801467:	6a 00                	push   $0x0
  801469:	50                   	push   %eax
  80146a:	6a 01                	push   $0x1
  80146c:	e8 29 fe ff ff       	call   80129a <syscall>
  801471:	83 c4 18             	add    $0x18,%esp
}
  801474:	90                   	nop
  801475:	c9                   	leave  
  801476:	c3                   	ret    

00801477 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801477:	55                   	push   %ebp
  801478:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80147a:	6a 00                	push   $0x0
  80147c:	6a 00                	push   $0x0
  80147e:	6a 00                	push   $0x0
  801480:	6a 00                	push   $0x0
  801482:	6a 00                	push   $0x0
  801484:	6a 14                	push   $0x14
  801486:	e8 0f fe ff ff       	call   80129a <syscall>
  80148b:	83 c4 18             	add    $0x18,%esp
}
  80148e:	90                   	nop
  80148f:	c9                   	leave  
  801490:	c3                   	ret    

00801491 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801491:	55                   	push   %ebp
  801492:	89 e5                	mov    %esp,%ebp
  801494:	83 ec 04             	sub    $0x4,%esp
  801497:	8b 45 10             	mov    0x10(%ebp),%eax
  80149a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80149d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014a0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a7:	6a 00                	push   $0x0
  8014a9:	51                   	push   %ecx
  8014aa:	52                   	push   %edx
  8014ab:	ff 75 0c             	pushl  0xc(%ebp)
  8014ae:	50                   	push   %eax
  8014af:	6a 15                	push   $0x15
  8014b1:	e8 e4 fd ff ff       	call   80129a <syscall>
  8014b6:	83 c4 18             	add    $0x18,%esp
}
  8014b9:	c9                   	leave  
  8014ba:	c3                   	ret    

008014bb <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014bb:	55                   	push   %ebp
  8014bc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8014be:	8b 55 10             	mov    0x10(%ebp),%edx
  8014c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c4:	6a 00                	push   $0x0
  8014c6:	6a 00                	push   $0x0
  8014c8:	52                   	push   %edx
  8014c9:	50                   	push   %eax
  8014ca:	ff 75 08             	pushl  0x8(%ebp)
  8014cd:	6a 16                	push   $0x16
  8014cf:	e8 c6 fd ff ff       	call   80129a <syscall>
  8014d4:	83 c4 18             	add    $0x18,%esp
}
  8014d7:	c9                   	leave  
  8014d8:	c3                   	ret    

008014d9 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8014d9:	55                   	push   %ebp
  8014da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014dc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014df:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e2:	6a 00                	push   $0x0
  8014e4:	6a 00                	push   $0x0
  8014e6:	6a 00                	push   $0x0
  8014e8:	52                   	push   %edx
  8014e9:	50                   	push   %eax
  8014ea:	6a 17                	push   $0x17
  8014ec:	e8 a9 fd ff ff       	call   80129a <syscall>
  8014f1:	83 c4 18             	add    $0x18,%esp
}
  8014f4:	c9                   	leave  
  8014f5:	c3                   	ret    

008014f6 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8014f6:	55                   	push   %ebp
  8014f7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014f9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ff:	6a 00                	push   $0x0
  801501:	6a 00                	push   $0x0
  801503:	6a 00                	push   $0x0
  801505:	52                   	push   %edx
  801506:	50                   	push   %eax
  801507:	6a 18                	push   $0x18
  801509:	e8 8c fd ff ff       	call   80129a <syscall>
  80150e:	83 c4 18             	add    $0x18,%esp
}
  801511:	c9                   	leave  
  801512:	c3                   	ret    

00801513 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801513:	55                   	push   %ebp
  801514:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801516:	8b 45 08             	mov    0x8(%ebp),%eax
  801519:	6a 00                	push   $0x0
  80151b:	ff 75 14             	pushl  0x14(%ebp)
  80151e:	ff 75 10             	pushl  0x10(%ebp)
  801521:	ff 75 0c             	pushl  0xc(%ebp)
  801524:	50                   	push   %eax
  801525:	6a 19                	push   $0x19
  801527:	e8 6e fd ff ff       	call   80129a <syscall>
  80152c:	83 c4 18             	add    $0x18,%esp
}
  80152f:	c9                   	leave  
  801530:	c3                   	ret    

00801531 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801531:	55                   	push   %ebp
  801532:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801534:	8b 45 08             	mov    0x8(%ebp),%eax
  801537:	6a 00                	push   $0x0
  801539:	6a 00                	push   $0x0
  80153b:	6a 00                	push   $0x0
  80153d:	6a 00                	push   $0x0
  80153f:	50                   	push   %eax
  801540:	6a 1a                	push   $0x1a
  801542:	e8 53 fd ff ff       	call   80129a <syscall>
  801547:	83 c4 18             	add    $0x18,%esp
}
  80154a:	90                   	nop
  80154b:	c9                   	leave  
  80154c:	c3                   	ret    

0080154d <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80154d:	55                   	push   %ebp
  80154e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801550:	8b 45 08             	mov    0x8(%ebp),%eax
  801553:	6a 00                	push   $0x0
  801555:	6a 00                	push   $0x0
  801557:	6a 00                	push   $0x0
  801559:	6a 00                	push   $0x0
  80155b:	50                   	push   %eax
  80155c:	6a 1b                	push   $0x1b
  80155e:	e8 37 fd ff ff       	call   80129a <syscall>
  801563:	83 c4 18             	add    $0x18,%esp
}
  801566:	c9                   	leave  
  801567:	c3                   	ret    

00801568 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801568:	55                   	push   %ebp
  801569:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80156b:	6a 00                	push   $0x0
  80156d:	6a 00                	push   $0x0
  80156f:	6a 00                	push   $0x0
  801571:	6a 00                	push   $0x0
  801573:	6a 00                	push   $0x0
  801575:	6a 05                	push   $0x5
  801577:	e8 1e fd ff ff       	call   80129a <syscall>
  80157c:	83 c4 18             	add    $0x18,%esp
}
  80157f:	c9                   	leave  
  801580:	c3                   	ret    

00801581 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801581:	55                   	push   %ebp
  801582:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801584:	6a 00                	push   $0x0
  801586:	6a 00                	push   $0x0
  801588:	6a 00                	push   $0x0
  80158a:	6a 00                	push   $0x0
  80158c:	6a 00                	push   $0x0
  80158e:	6a 06                	push   $0x6
  801590:	e8 05 fd ff ff       	call   80129a <syscall>
  801595:	83 c4 18             	add    $0x18,%esp
}
  801598:	c9                   	leave  
  801599:	c3                   	ret    

0080159a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80159a:	55                   	push   %ebp
  80159b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80159d:	6a 00                	push   $0x0
  80159f:	6a 00                	push   $0x0
  8015a1:	6a 00                	push   $0x0
  8015a3:	6a 00                	push   $0x0
  8015a5:	6a 00                	push   $0x0
  8015a7:	6a 07                	push   $0x7
  8015a9:	e8 ec fc ff ff       	call   80129a <syscall>
  8015ae:	83 c4 18             	add    $0x18,%esp
}
  8015b1:	c9                   	leave  
  8015b2:	c3                   	ret    

008015b3 <sys_exit_env>:


void sys_exit_env(void)
{
  8015b3:	55                   	push   %ebp
  8015b4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8015b6:	6a 00                	push   $0x0
  8015b8:	6a 00                	push   $0x0
  8015ba:	6a 00                	push   $0x0
  8015bc:	6a 00                	push   $0x0
  8015be:	6a 00                	push   $0x0
  8015c0:	6a 1c                	push   $0x1c
  8015c2:	e8 d3 fc ff ff       	call   80129a <syscall>
  8015c7:	83 c4 18             	add    $0x18,%esp
}
  8015ca:	90                   	nop
  8015cb:	c9                   	leave  
  8015cc:	c3                   	ret    

008015cd <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015cd:	55                   	push   %ebp
  8015ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015d0:	6a 00                	push   $0x0
  8015d2:	6a 00                	push   $0x0
  8015d4:	ff 75 10             	pushl  0x10(%ebp)
  8015d7:	ff 75 0c             	pushl  0xc(%ebp)
  8015da:	ff 75 08             	pushl  0x8(%ebp)
  8015dd:	6a 13                	push   $0x13
  8015df:	e8 b6 fc ff ff       	call   80129a <syscall>
  8015e4:	83 c4 18             	add    $0x18,%esp
	return ;
  8015e7:	90                   	nop
}
  8015e8:	c9                   	leave  
  8015e9:	c3                   	ret    

008015ea <sys_rcr2>:
uint32 sys_rcr2()
{
  8015ea:	55                   	push   %ebp
  8015eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8015ed:	6a 00                	push   $0x0
  8015ef:	6a 00                	push   $0x0
  8015f1:	6a 00                	push   $0x0
  8015f3:	6a 00                	push   $0x0
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 1e                	push   $0x1e
  8015f9:	e8 9c fc ff ff       	call   80129a <syscall>
  8015fe:	83 c4 18             	add    $0x18,%esp
}
  801601:	c9                   	leave  
  801602:	c3                   	ret    

00801603 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801603:	55                   	push   %ebp
  801604:	89 e5                	mov    %esp,%ebp
  801606:	83 ec 04             	sub    $0x4,%esp
  801609:	8b 45 08             	mov    0x8(%ebp),%eax
  80160c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80160f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	6a 00                	push   $0x0
  801619:	6a 00                	push   $0x0
  80161b:	50                   	push   %eax
  80161c:	6a 1f                	push   $0x1f
  80161e:	e8 77 fc ff ff       	call   80129a <syscall>
  801623:	83 c4 18             	add    $0x18,%esp
	return ;
  801626:	90                   	nop
}
  801627:	c9                   	leave  
  801628:	c3                   	ret    

00801629 <rsttst>:
void rsttst()
{
  801629:	55                   	push   %ebp
  80162a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80162c:	6a 00                	push   $0x0
  80162e:	6a 00                	push   $0x0
  801630:	6a 00                	push   $0x0
  801632:	6a 00                	push   $0x0
  801634:	6a 00                	push   $0x0
  801636:	6a 21                	push   $0x21
  801638:	e8 5d fc ff ff       	call   80129a <syscall>
  80163d:	83 c4 18             	add    $0x18,%esp
	return ;
  801640:	90                   	nop
}
  801641:	c9                   	leave  
  801642:	c3                   	ret    

00801643 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801643:	55                   	push   %ebp
  801644:	89 e5                	mov    %esp,%ebp
  801646:	83 ec 04             	sub    $0x4,%esp
  801649:	8b 45 14             	mov    0x14(%ebp),%eax
  80164c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80164f:	8b 55 18             	mov    0x18(%ebp),%edx
  801652:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801656:	52                   	push   %edx
  801657:	50                   	push   %eax
  801658:	ff 75 10             	pushl  0x10(%ebp)
  80165b:	ff 75 0c             	pushl  0xc(%ebp)
  80165e:	ff 75 08             	pushl  0x8(%ebp)
  801661:	6a 20                	push   $0x20
  801663:	e8 32 fc ff ff       	call   80129a <syscall>
  801668:	83 c4 18             	add    $0x18,%esp
	return ;
  80166b:	90                   	nop
}
  80166c:	c9                   	leave  
  80166d:	c3                   	ret    

0080166e <chktst>:
void chktst(uint32 n)
{
  80166e:	55                   	push   %ebp
  80166f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801671:	6a 00                	push   $0x0
  801673:	6a 00                	push   $0x0
  801675:	6a 00                	push   $0x0
  801677:	6a 00                	push   $0x0
  801679:	ff 75 08             	pushl  0x8(%ebp)
  80167c:	6a 22                	push   $0x22
  80167e:	e8 17 fc ff ff       	call   80129a <syscall>
  801683:	83 c4 18             	add    $0x18,%esp
	return ;
  801686:	90                   	nop
}
  801687:	c9                   	leave  
  801688:	c3                   	ret    

00801689 <inctst>:

void inctst()
{
  801689:	55                   	push   %ebp
  80168a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	6a 00                	push   $0x0
  801692:	6a 00                	push   $0x0
  801694:	6a 00                	push   $0x0
  801696:	6a 23                	push   $0x23
  801698:	e8 fd fb ff ff       	call   80129a <syscall>
  80169d:	83 c4 18             	add    $0x18,%esp
	return ;
  8016a0:	90                   	nop
}
  8016a1:	c9                   	leave  
  8016a2:	c3                   	ret    

008016a3 <gettst>:
uint32 gettst()
{
  8016a3:	55                   	push   %ebp
  8016a4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016a6:	6a 00                	push   $0x0
  8016a8:	6a 00                	push   $0x0
  8016aa:	6a 00                	push   $0x0
  8016ac:	6a 00                	push   $0x0
  8016ae:	6a 00                	push   $0x0
  8016b0:	6a 24                	push   $0x24
  8016b2:	e8 e3 fb ff ff       	call   80129a <syscall>
  8016b7:	83 c4 18             	add    $0x18,%esp
}
  8016ba:	c9                   	leave  
  8016bb:	c3                   	ret    

008016bc <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016bc:	55                   	push   %ebp
  8016bd:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8016bf:	6a 00                	push   $0x0
  8016c1:	6a 00                	push   $0x0
  8016c3:	6a 00                	push   $0x0
  8016c5:	6a 00                	push   $0x0
  8016c7:	6a 00                	push   $0x0
  8016c9:	6a 25                	push   $0x25
  8016cb:	e8 ca fb ff ff       	call   80129a <syscall>
  8016d0:	83 c4 18             	add    $0x18,%esp
  8016d3:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  8016d8:	a1 48 30 80 00       	mov    0x803048,%eax
}
  8016dd:	c9                   	leave  
  8016de:	c3                   	ret    

008016df <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8016df:	55                   	push   %ebp
  8016e0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8016e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e5:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8016ea:	6a 00                	push   $0x0
  8016ec:	6a 00                	push   $0x0
  8016ee:	6a 00                	push   $0x0
  8016f0:	6a 00                	push   $0x0
  8016f2:	ff 75 08             	pushl  0x8(%ebp)
  8016f5:	6a 26                	push   $0x26
  8016f7:	e8 9e fb ff ff       	call   80129a <syscall>
  8016fc:	83 c4 18             	add    $0x18,%esp
	return ;
  8016ff:	90                   	nop
}
  801700:	c9                   	leave  
  801701:	c3                   	ret    

00801702 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801702:	55                   	push   %ebp
  801703:	89 e5                	mov    %esp,%ebp
  801705:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801706:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801709:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80170c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80170f:	8b 45 08             	mov    0x8(%ebp),%eax
  801712:	6a 00                	push   $0x0
  801714:	53                   	push   %ebx
  801715:	51                   	push   %ecx
  801716:	52                   	push   %edx
  801717:	50                   	push   %eax
  801718:	6a 27                	push   $0x27
  80171a:	e8 7b fb ff ff       	call   80129a <syscall>
  80171f:	83 c4 18             	add    $0x18,%esp
}
  801722:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801725:	c9                   	leave  
  801726:	c3                   	ret    

00801727 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801727:	55                   	push   %ebp
  801728:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80172a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80172d:	8b 45 08             	mov    0x8(%ebp),%eax
  801730:	6a 00                	push   $0x0
  801732:	6a 00                	push   $0x0
  801734:	6a 00                	push   $0x0
  801736:	52                   	push   %edx
  801737:	50                   	push   %eax
  801738:	6a 28                	push   $0x28
  80173a:	e8 5b fb ff ff       	call   80129a <syscall>
  80173f:	83 c4 18             	add    $0x18,%esp
}
  801742:	c9                   	leave  
  801743:	c3                   	ret    

00801744 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801744:	55                   	push   %ebp
  801745:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801747:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80174a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80174d:	8b 45 08             	mov    0x8(%ebp),%eax
  801750:	6a 00                	push   $0x0
  801752:	51                   	push   %ecx
  801753:	ff 75 10             	pushl  0x10(%ebp)
  801756:	52                   	push   %edx
  801757:	50                   	push   %eax
  801758:	6a 29                	push   $0x29
  80175a:	e8 3b fb ff ff       	call   80129a <syscall>
  80175f:	83 c4 18             	add    $0x18,%esp
}
  801762:	c9                   	leave  
  801763:	c3                   	ret    

00801764 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801764:	55                   	push   %ebp
  801765:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801767:	6a 00                	push   $0x0
  801769:	6a 00                	push   $0x0
  80176b:	ff 75 10             	pushl  0x10(%ebp)
  80176e:	ff 75 0c             	pushl  0xc(%ebp)
  801771:	ff 75 08             	pushl  0x8(%ebp)
  801774:	6a 12                	push   $0x12
  801776:	e8 1f fb ff ff       	call   80129a <syscall>
  80177b:	83 c4 18             	add    $0x18,%esp
	return ;
  80177e:	90                   	nop
}
  80177f:	c9                   	leave  
  801780:	c3                   	ret    

00801781 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801781:	55                   	push   %ebp
  801782:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801784:	8b 55 0c             	mov    0xc(%ebp),%edx
  801787:	8b 45 08             	mov    0x8(%ebp),%eax
  80178a:	6a 00                	push   $0x0
  80178c:	6a 00                	push   $0x0
  80178e:	6a 00                	push   $0x0
  801790:	52                   	push   %edx
  801791:	50                   	push   %eax
  801792:	6a 2a                	push   $0x2a
  801794:	e8 01 fb ff ff       	call   80129a <syscall>
  801799:	83 c4 18             	add    $0x18,%esp
	return;
  80179c:	90                   	nop
}
  80179d:	c9                   	leave  
  80179e:	c3                   	ret    

0080179f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80179f:	55                   	push   %ebp
  8017a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8017a2:	6a 00                	push   $0x0
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 00                	push   $0x0
  8017aa:	6a 00                	push   $0x0
  8017ac:	6a 2b                	push   $0x2b
  8017ae:	e8 e7 fa ff ff       	call   80129a <syscall>
  8017b3:	83 c4 18             	add    $0x18,%esp
}
  8017b6:	c9                   	leave  
  8017b7:	c3                   	ret    

008017b8 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8017b8:	55                   	push   %ebp
  8017b9:	89 e5                	mov    %esp,%ebp
  8017bb:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8017be:	83 ec 04             	sub    $0x4,%esp
  8017c1:	68 88 22 80 00       	push   $0x802288
  8017c6:	68 0a 01 00 00       	push   $0x10a
  8017cb:	68 98 22 80 00       	push   $0x802298
  8017d0:	e8 38 00 00 00       	call   80180d <_panic>

008017d5 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017d5:	55                   	push   %ebp
  8017d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	ff 75 0c             	pushl  0xc(%ebp)
  8017e1:	ff 75 08             	pushl  0x8(%ebp)
  8017e4:	6a 33                	push   $0x33
  8017e6:	e8 af fa ff ff       	call   80129a <syscall>
  8017eb:	83 c4 18             	add    $0x18,%esp
	return;
  8017ee:	90                   	nop
}
  8017ef:	c9                   	leave  
  8017f0:	c3                   	ret    

008017f1 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8017f1:	55                   	push   %ebp
  8017f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	ff 75 0c             	pushl  0xc(%ebp)
  8017fd:	ff 75 08             	pushl  0x8(%ebp)
  801800:	6a 34                	push   $0x34
  801802:	e8 93 fa ff ff       	call   80129a <syscall>
  801807:	83 c4 18             	add    $0x18,%esp
	return ;
  80180a:	90                   	nop
}
  80180b:	c9                   	leave  
  80180c:	c3                   	ret    

0080180d <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80180d:	55                   	push   %ebp
  80180e:	89 e5                	mov    %esp,%ebp
  801810:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801813:	8d 45 10             	lea    0x10(%ebp),%eax
  801816:	83 c0 04             	add    $0x4,%eax
  801819:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80181c:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801821:	85 c0                	test   %eax,%eax
  801823:	74 16                	je     80183b <_panic+0x2e>
		cprintf("%s: ", argv0);
  801825:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80182a:	83 ec 08             	sub    $0x8,%esp
  80182d:	50                   	push   %eax
  80182e:	68 a8 22 80 00       	push   $0x8022a8
  801833:	e8 7d eb ff ff       	call   8003b5 <cprintf>
  801838:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80183b:	a1 04 30 80 00       	mov    0x803004,%eax
  801840:	83 ec 0c             	sub    $0xc,%esp
  801843:	ff 75 0c             	pushl  0xc(%ebp)
  801846:	ff 75 08             	pushl  0x8(%ebp)
  801849:	50                   	push   %eax
  80184a:	68 b0 22 80 00       	push   $0x8022b0
  80184f:	6a 74                	push   $0x74
  801851:	e8 8c eb ff ff       	call   8003e2 <cprintf_colored>
  801856:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801859:	8b 45 10             	mov    0x10(%ebp),%eax
  80185c:	83 ec 08             	sub    $0x8,%esp
  80185f:	ff 75 f4             	pushl  -0xc(%ebp)
  801862:	50                   	push   %eax
  801863:	e8 de ea ff ff       	call   800346 <vcprintf>
  801868:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80186b:	83 ec 08             	sub    $0x8,%esp
  80186e:	6a 00                	push   $0x0
  801870:	68 d8 22 80 00       	push   $0x8022d8
  801875:	e8 cc ea ff ff       	call   800346 <vcprintf>
  80187a:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80187d:	e8 45 ea ff ff       	call   8002c7 <exit>

	// should not return here
	while (1) ;
  801882:	eb fe                	jmp    801882 <_panic+0x75>

00801884 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801884:	55                   	push   %ebp
  801885:	89 e5                	mov    %esp,%ebp
  801887:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80188a:	a1 20 30 80 00       	mov    0x803020,%eax
  80188f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801895:	8b 45 0c             	mov    0xc(%ebp),%eax
  801898:	39 c2                	cmp    %eax,%edx
  80189a:	74 14                	je     8018b0 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80189c:	83 ec 04             	sub    $0x4,%esp
  80189f:	68 dc 22 80 00       	push   $0x8022dc
  8018a4:	6a 26                	push   $0x26
  8018a6:	68 28 23 80 00       	push   $0x802328
  8018ab:	e8 5d ff ff ff       	call   80180d <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8018b0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8018b7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018be:	e9 c5 00 00 00       	jmp    801988 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018c6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d0:	01 d0                	add    %edx,%eax
  8018d2:	8b 00                	mov    (%eax),%eax
  8018d4:	85 c0                	test   %eax,%eax
  8018d6:	75 08                	jne    8018e0 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018d8:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8018db:	e9 a5 00 00 00       	jmp    801985 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8018e0:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018e7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8018ee:	eb 69                	jmp    801959 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8018f0:	a1 20 30 80 00       	mov    0x803020,%eax
  8018f5:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8018fb:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8018fe:	89 d0                	mov    %edx,%eax
  801900:	01 c0                	add    %eax,%eax
  801902:	01 d0                	add    %edx,%eax
  801904:	c1 e0 03             	shl    $0x3,%eax
  801907:	01 c8                	add    %ecx,%eax
  801909:	8a 40 04             	mov    0x4(%eax),%al
  80190c:	84 c0                	test   %al,%al
  80190e:	75 46                	jne    801956 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801910:	a1 20 30 80 00       	mov    0x803020,%eax
  801915:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80191b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80191e:	89 d0                	mov    %edx,%eax
  801920:	01 c0                	add    %eax,%eax
  801922:	01 d0                	add    %edx,%eax
  801924:	c1 e0 03             	shl    $0x3,%eax
  801927:	01 c8                	add    %ecx,%eax
  801929:	8b 00                	mov    (%eax),%eax
  80192b:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80192e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801931:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801936:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801938:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80193b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801942:	8b 45 08             	mov    0x8(%ebp),%eax
  801945:	01 c8                	add    %ecx,%eax
  801947:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801949:	39 c2                	cmp    %eax,%edx
  80194b:	75 09                	jne    801956 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80194d:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801954:	eb 15                	jmp    80196b <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801956:	ff 45 e8             	incl   -0x18(%ebp)
  801959:	a1 20 30 80 00       	mov    0x803020,%eax
  80195e:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801964:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801967:	39 c2                	cmp    %eax,%edx
  801969:	77 85                	ja     8018f0 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80196b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80196f:	75 14                	jne    801985 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801971:	83 ec 04             	sub    $0x4,%esp
  801974:	68 34 23 80 00       	push   $0x802334
  801979:	6a 3a                	push   $0x3a
  80197b:	68 28 23 80 00       	push   $0x802328
  801980:	e8 88 fe ff ff       	call   80180d <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801985:	ff 45 f0             	incl   -0x10(%ebp)
  801988:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80198b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80198e:	0f 8c 2f ff ff ff    	jl     8018c3 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801994:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80199b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8019a2:	eb 26                	jmp    8019ca <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019a4:	a1 20 30 80 00       	mov    0x803020,%eax
  8019a9:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8019af:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019b2:	89 d0                	mov    %edx,%eax
  8019b4:	01 c0                	add    %eax,%eax
  8019b6:	01 d0                	add    %edx,%eax
  8019b8:	c1 e0 03             	shl    $0x3,%eax
  8019bb:	01 c8                	add    %ecx,%eax
  8019bd:	8a 40 04             	mov    0x4(%eax),%al
  8019c0:	3c 01                	cmp    $0x1,%al
  8019c2:	75 03                	jne    8019c7 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019c4:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019c7:	ff 45 e0             	incl   -0x20(%ebp)
  8019ca:	a1 20 30 80 00       	mov    0x803020,%eax
  8019cf:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8019d5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019d8:	39 c2                	cmp    %eax,%edx
  8019da:	77 c8                	ja     8019a4 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8019dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019df:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8019e2:	74 14                	je     8019f8 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8019e4:	83 ec 04             	sub    $0x4,%esp
  8019e7:	68 88 23 80 00       	push   $0x802388
  8019ec:	6a 44                	push   $0x44
  8019ee:	68 28 23 80 00       	push   $0x802328
  8019f3:	e8 15 fe ff ff       	call   80180d <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8019f8:	90                   	nop
  8019f9:	c9                   	leave  
  8019fa:	c3                   	ret    
  8019fb:	90                   	nop

008019fc <__udivdi3>:
  8019fc:	55                   	push   %ebp
  8019fd:	57                   	push   %edi
  8019fe:	56                   	push   %esi
  8019ff:	53                   	push   %ebx
  801a00:	83 ec 1c             	sub    $0x1c,%esp
  801a03:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a07:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a0b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a0f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a13:	89 ca                	mov    %ecx,%edx
  801a15:	89 f8                	mov    %edi,%eax
  801a17:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a1b:	85 f6                	test   %esi,%esi
  801a1d:	75 2d                	jne    801a4c <__udivdi3+0x50>
  801a1f:	39 cf                	cmp    %ecx,%edi
  801a21:	77 65                	ja     801a88 <__udivdi3+0x8c>
  801a23:	89 fd                	mov    %edi,%ebp
  801a25:	85 ff                	test   %edi,%edi
  801a27:	75 0b                	jne    801a34 <__udivdi3+0x38>
  801a29:	b8 01 00 00 00       	mov    $0x1,%eax
  801a2e:	31 d2                	xor    %edx,%edx
  801a30:	f7 f7                	div    %edi
  801a32:	89 c5                	mov    %eax,%ebp
  801a34:	31 d2                	xor    %edx,%edx
  801a36:	89 c8                	mov    %ecx,%eax
  801a38:	f7 f5                	div    %ebp
  801a3a:	89 c1                	mov    %eax,%ecx
  801a3c:	89 d8                	mov    %ebx,%eax
  801a3e:	f7 f5                	div    %ebp
  801a40:	89 cf                	mov    %ecx,%edi
  801a42:	89 fa                	mov    %edi,%edx
  801a44:	83 c4 1c             	add    $0x1c,%esp
  801a47:	5b                   	pop    %ebx
  801a48:	5e                   	pop    %esi
  801a49:	5f                   	pop    %edi
  801a4a:	5d                   	pop    %ebp
  801a4b:	c3                   	ret    
  801a4c:	39 ce                	cmp    %ecx,%esi
  801a4e:	77 28                	ja     801a78 <__udivdi3+0x7c>
  801a50:	0f bd fe             	bsr    %esi,%edi
  801a53:	83 f7 1f             	xor    $0x1f,%edi
  801a56:	75 40                	jne    801a98 <__udivdi3+0x9c>
  801a58:	39 ce                	cmp    %ecx,%esi
  801a5a:	72 0a                	jb     801a66 <__udivdi3+0x6a>
  801a5c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a60:	0f 87 9e 00 00 00    	ja     801b04 <__udivdi3+0x108>
  801a66:	b8 01 00 00 00       	mov    $0x1,%eax
  801a6b:	89 fa                	mov    %edi,%edx
  801a6d:	83 c4 1c             	add    $0x1c,%esp
  801a70:	5b                   	pop    %ebx
  801a71:	5e                   	pop    %esi
  801a72:	5f                   	pop    %edi
  801a73:	5d                   	pop    %ebp
  801a74:	c3                   	ret    
  801a75:	8d 76 00             	lea    0x0(%esi),%esi
  801a78:	31 ff                	xor    %edi,%edi
  801a7a:	31 c0                	xor    %eax,%eax
  801a7c:	89 fa                	mov    %edi,%edx
  801a7e:	83 c4 1c             	add    $0x1c,%esp
  801a81:	5b                   	pop    %ebx
  801a82:	5e                   	pop    %esi
  801a83:	5f                   	pop    %edi
  801a84:	5d                   	pop    %ebp
  801a85:	c3                   	ret    
  801a86:	66 90                	xchg   %ax,%ax
  801a88:	89 d8                	mov    %ebx,%eax
  801a8a:	f7 f7                	div    %edi
  801a8c:	31 ff                	xor    %edi,%edi
  801a8e:	89 fa                	mov    %edi,%edx
  801a90:	83 c4 1c             	add    $0x1c,%esp
  801a93:	5b                   	pop    %ebx
  801a94:	5e                   	pop    %esi
  801a95:	5f                   	pop    %edi
  801a96:	5d                   	pop    %ebp
  801a97:	c3                   	ret    
  801a98:	bd 20 00 00 00       	mov    $0x20,%ebp
  801a9d:	89 eb                	mov    %ebp,%ebx
  801a9f:	29 fb                	sub    %edi,%ebx
  801aa1:	89 f9                	mov    %edi,%ecx
  801aa3:	d3 e6                	shl    %cl,%esi
  801aa5:	89 c5                	mov    %eax,%ebp
  801aa7:	88 d9                	mov    %bl,%cl
  801aa9:	d3 ed                	shr    %cl,%ebp
  801aab:	89 e9                	mov    %ebp,%ecx
  801aad:	09 f1                	or     %esi,%ecx
  801aaf:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801ab3:	89 f9                	mov    %edi,%ecx
  801ab5:	d3 e0                	shl    %cl,%eax
  801ab7:	89 c5                	mov    %eax,%ebp
  801ab9:	89 d6                	mov    %edx,%esi
  801abb:	88 d9                	mov    %bl,%cl
  801abd:	d3 ee                	shr    %cl,%esi
  801abf:	89 f9                	mov    %edi,%ecx
  801ac1:	d3 e2                	shl    %cl,%edx
  801ac3:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ac7:	88 d9                	mov    %bl,%cl
  801ac9:	d3 e8                	shr    %cl,%eax
  801acb:	09 c2                	or     %eax,%edx
  801acd:	89 d0                	mov    %edx,%eax
  801acf:	89 f2                	mov    %esi,%edx
  801ad1:	f7 74 24 0c          	divl   0xc(%esp)
  801ad5:	89 d6                	mov    %edx,%esi
  801ad7:	89 c3                	mov    %eax,%ebx
  801ad9:	f7 e5                	mul    %ebp
  801adb:	39 d6                	cmp    %edx,%esi
  801add:	72 19                	jb     801af8 <__udivdi3+0xfc>
  801adf:	74 0b                	je     801aec <__udivdi3+0xf0>
  801ae1:	89 d8                	mov    %ebx,%eax
  801ae3:	31 ff                	xor    %edi,%edi
  801ae5:	e9 58 ff ff ff       	jmp    801a42 <__udivdi3+0x46>
  801aea:	66 90                	xchg   %ax,%ax
  801aec:	8b 54 24 08          	mov    0x8(%esp),%edx
  801af0:	89 f9                	mov    %edi,%ecx
  801af2:	d3 e2                	shl    %cl,%edx
  801af4:	39 c2                	cmp    %eax,%edx
  801af6:	73 e9                	jae    801ae1 <__udivdi3+0xe5>
  801af8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801afb:	31 ff                	xor    %edi,%edi
  801afd:	e9 40 ff ff ff       	jmp    801a42 <__udivdi3+0x46>
  801b02:	66 90                	xchg   %ax,%ax
  801b04:	31 c0                	xor    %eax,%eax
  801b06:	e9 37 ff ff ff       	jmp    801a42 <__udivdi3+0x46>
  801b0b:	90                   	nop

00801b0c <__umoddi3>:
  801b0c:	55                   	push   %ebp
  801b0d:	57                   	push   %edi
  801b0e:	56                   	push   %esi
  801b0f:	53                   	push   %ebx
  801b10:	83 ec 1c             	sub    $0x1c,%esp
  801b13:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b17:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b1b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b1f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b23:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b27:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b2b:	89 f3                	mov    %esi,%ebx
  801b2d:	89 fa                	mov    %edi,%edx
  801b2f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b33:	89 34 24             	mov    %esi,(%esp)
  801b36:	85 c0                	test   %eax,%eax
  801b38:	75 1a                	jne    801b54 <__umoddi3+0x48>
  801b3a:	39 f7                	cmp    %esi,%edi
  801b3c:	0f 86 a2 00 00 00    	jbe    801be4 <__umoddi3+0xd8>
  801b42:	89 c8                	mov    %ecx,%eax
  801b44:	89 f2                	mov    %esi,%edx
  801b46:	f7 f7                	div    %edi
  801b48:	89 d0                	mov    %edx,%eax
  801b4a:	31 d2                	xor    %edx,%edx
  801b4c:	83 c4 1c             	add    $0x1c,%esp
  801b4f:	5b                   	pop    %ebx
  801b50:	5e                   	pop    %esi
  801b51:	5f                   	pop    %edi
  801b52:	5d                   	pop    %ebp
  801b53:	c3                   	ret    
  801b54:	39 f0                	cmp    %esi,%eax
  801b56:	0f 87 ac 00 00 00    	ja     801c08 <__umoddi3+0xfc>
  801b5c:	0f bd e8             	bsr    %eax,%ebp
  801b5f:	83 f5 1f             	xor    $0x1f,%ebp
  801b62:	0f 84 ac 00 00 00    	je     801c14 <__umoddi3+0x108>
  801b68:	bf 20 00 00 00       	mov    $0x20,%edi
  801b6d:	29 ef                	sub    %ebp,%edi
  801b6f:	89 fe                	mov    %edi,%esi
  801b71:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b75:	89 e9                	mov    %ebp,%ecx
  801b77:	d3 e0                	shl    %cl,%eax
  801b79:	89 d7                	mov    %edx,%edi
  801b7b:	89 f1                	mov    %esi,%ecx
  801b7d:	d3 ef                	shr    %cl,%edi
  801b7f:	09 c7                	or     %eax,%edi
  801b81:	89 e9                	mov    %ebp,%ecx
  801b83:	d3 e2                	shl    %cl,%edx
  801b85:	89 14 24             	mov    %edx,(%esp)
  801b88:	89 d8                	mov    %ebx,%eax
  801b8a:	d3 e0                	shl    %cl,%eax
  801b8c:	89 c2                	mov    %eax,%edx
  801b8e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b92:	d3 e0                	shl    %cl,%eax
  801b94:	89 44 24 04          	mov    %eax,0x4(%esp)
  801b98:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b9c:	89 f1                	mov    %esi,%ecx
  801b9e:	d3 e8                	shr    %cl,%eax
  801ba0:	09 d0                	or     %edx,%eax
  801ba2:	d3 eb                	shr    %cl,%ebx
  801ba4:	89 da                	mov    %ebx,%edx
  801ba6:	f7 f7                	div    %edi
  801ba8:	89 d3                	mov    %edx,%ebx
  801baa:	f7 24 24             	mull   (%esp)
  801bad:	89 c6                	mov    %eax,%esi
  801baf:	89 d1                	mov    %edx,%ecx
  801bb1:	39 d3                	cmp    %edx,%ebx
  801bb3:	0f 82 87 00 00 00    	jb     801c40 <__umoddi3+0x134>
  801bb9:	0f 84 91 00 00 00    	je     801c50 <__umoddi3+0x144>
  801bbf:	8b 54 24 04          	mov    0x4(%esp),%edx
  801bc3:	29 f2                	sub    %esi,%edx
  801bc5:	19 cb                	sbb    %ecx,%ebx
  801bc7:	89 d8                	mov    %ebx,%eax
  801bc9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801bcd:	d3 e0                	shl    %cl,%eax
  801bcf:	89 e9                	mov    %ebp,%ecx
  801bd1:	d3 ea                	shr    %cl,%edx
  801bd3:	09 d0                	or     %edx,%eax
  801bd5:	89 e9                	mov    %ebp,%ecx
  801bd7:	d3 eb                	shr    %cl,%ebx
  801bd9:	89 da                	mov    %ebx,%edx
  801bdb:	83 c4 1c             	add    $0x1c,%esp
  801bde:	5b                   	pop    %ebx
  801bdf:	5e                   	pop    %esi
  801be0:	5f                   	pop    %edi
  801be1:	5d                   	pop    %ebp
  801be2:	c3                   	ret    
  801be3:	90                   	nop
  801be4:	89 fd                	mov    %edi,%ebp
  801be6:	85 ff                	test   %edi,%edi
  801be8:	75 0b                	jne    801bf5 <__umoddi3+0xe9>
  801bea:	b8 01 00 00 00       	mov    $0x1,%eax
  801bef:	31 d2                	xor    %edx,%edx
  801bf1:	f7 f7                	div    %edi
  801bf3:	89 c5                	mov    %eax,%ebp
  801bf5:	89 f0                	mov    %esi,%eax
  801bf7:	31 d2                	xor    %edx,%edx
  801bf9:	f7 f5                	div    %ebp
  801bfb:	89 c8                	mov    %ecx,%eax
  801bfd:	f7 f5                	div    %ebp
  801bff:	89 d0                	mov    %edx,%eax
  801c01:	e9 44 ff ff ff       	jmp    801b4a <__umoddi3+0x3e>
  801c06:	66 90                	xchg   %ax,%ax
  801c08:	89 c8                	mov    %ecx,%eax
  801c0a:	89 f2                	mov    %esi,%edx
  801c0c:	83 c4 1c             	add    $0x1c,%esp
  801c0f:	5b                   	pop    %ebx
  801c10:	5e                   	pop    %esi
  801c11:	5f                   	pop    %edi
  801c12:	5d                   	pop    %ebp
  801c13:	c3                   	ret    
  801c14:	3b 04 24             	cmp    (%esp),%eax
  801c17:	72 06                	jb     801c1f <__umoddi3+0x113>
  801c19:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c1d:	77 0f                	ja     801c2e <__umoddi3+0x122>
  801c1f:	89 f2                	mov    %esi,%edx
  801c21:	29 f9                	sub    %edi,%ecx
  801c23:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c27:	89 14 24             	mov    %edx,(%esp)
  801c2a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c2e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c32:	8b 14 24             	mov    (%esp),%edx
  801c35:	83 c4 1c             	add    $0x1c,%esp
  801c38:	5b                   	pop    %ebx
  801c39:	5e                   	pop    %esi
  801c3a:	5f                   	pop    %edi
  801c3b:	5d                   	pop    %ebp
  801c3c:	c3                   	ret    
  801c3d:	8d 76 00             	lea    0x0(%esi),%esi
  801c40:	2b 04 24             	sub    (%esp),%eax
  801c43:	19 fa                	sbb    %edi,%edx
  801c45:	89 d1                	mov    %edx,%ecx
  801c47:	89 c6                	mov    %eax,%esi
  801c49:	e9 71 ff ff ff       	jmp    801bbf <__umoddi3+0xb3>
  801c4e:	66 90                	xchg   %ax,%ax
  801c50:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c54:	72 ea                	jb     801c40 <__umoddi3+0x134>
  801c56:	89 d9                	mov    %ebx,%ecx
  801c58:	e9 62 ff ff ff       	jmp    801bbf <__umoddi3+0xb3>
