
obj/user/sc_static_data_section:     file format elf32-i386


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
  800031:	e8 20 00 00 00       	call   800056 <libmain>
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
  800046:	e8 d9 03 00 00       	call   800424 <atomic_cprintf>
  80004b:	83 c4 10             	add    $0x10,%esp
	inctst();
  80004e:	e8 33 16 00 00       	call   801686 <inctst>
	return;
  800053:	90                   	nop
}
  800054:	c9                   	leave  
  800055:	c3                   	ret    

00800056 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800056:	55                   	push   %ebp
  800057:	89 e5                	mov    %esp,%ebp
  800059:	57                   	push   %edi
  80005a:	56                   	push   %esi
  80005b:	53                   	push   %ebx
  80005c:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800062:	e8 17 15 00 00       	call   80157e <sys_getenvindex>
  800067:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80006a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80006d:	89 d0                	mov    %edx,%eax
  80006f:	c1 e0 03             	shl    $0x3,%eax
  800072:	01 d0                	add    %edx,%eax
  800074:	c1 e0 05             	shl    $0x5,%eax
  800077:	01 d0                	add    %edx,%eax
  800079:	c1 e0 04             	shl    $0x4,%eax
  80007c:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800081:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800086:	a1 20 30 80 00       	mov    0x803020,%eax
  80008b:	8a 40 10             	mov    0x10(%eax),%al
  80008e:	84 c0                	test   %al,%al
  800090:	74 0d                	je     80009f <libmain+0x49>
		binaryname = myEnv->prog_name;
  800092:	a1 20 30 80 00       	mov    0x803020,%eax
  800097:	83 c0 10             	add    $0x10,%eax
  80009a:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80009f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000a3:	7e 0a                	jle    8000af <libmain+0x59>
		binaryname = argv[0];
  8000a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000a8:	8b 00                	mov    (%eax),%eax
  8000aa:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000af:	83 ec 08             	sub    $0x8,%esp
  8000b2:	ff 75 0c             	pushl  0xc(%ebp)
  8000b5:	ff 75 08             	pushl  0x8(%ebp)
  8000b8:	e8 7b ff ff ff       	call   800038 <_main>
  8000bd:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000c0:	a1 00 30 80 00       	mov    0x803000,%eax
  8000c5:	85 c0                	test   %eax,%eax
  8000c7:	0f 84 d3 01 00 00    	je     8002a0 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000cd:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000d3:	bb 07 1e 80 00       	mov    $0x801e07,%ebx
  8000d8:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000dd:	89 c7                	mov    %eax,%edi
  8000df:	89 de                	mov    %ebx,%esi
  8000e1:	89 d1                	mov    %edx,%ecx
  8000e3:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e5:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8000eb:	b9 56 00 00 00       	mov    $0x56,%ecx
  8000f0:	b0 00                	mov    $0x0,%al
  8000f2:	89 d7                	mov    %edx,%edi
  8000f4:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8000f6:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8000fd:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800100:	83 ec 08             	sub    $0x8,%esp
  800103:	50                   	push   %eax
  800104:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80010a:	50                   	push   %eax
  80010b:	e8 6e 16 00 00       	call   80177e <sys_utilities>
  800110:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800113:	e8 ee 11 00 00       	call   801306 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800118:	83 ec 0c             	sub    $0xc,%esp
  80011b:	68 a4 1c 80 00       	push   $0x801ca4
  800120:	e8 8d 02 00 00       	call   8003b2 <cprintf>
  800125:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800128:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80012b:	85 c0                	test   %eax,%eax
  80012d:	74 58                	je     800187 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80012f:	e8 68 16 00 00       	call   80179c <sys_get_optimal_num_faults>
  800134:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800137:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80013d:	bb 6b 1e 80 00       	mov    $0x801e6b,%ebx
  800142:	ba 11 00 00 00       	mov    $0x11,%edx
  800147:	89 c7                	mov    %eax,%edi
  800149:	89 de                	mov    %ebx,%esi
  80014b:	89 d1                	mov    %edx,%ecx
  80014d:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80014f:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800152:	b9 53 00 00 00       	mov    $0x53,%ecx
  800157:	b0 00                	mov    $0x0,%al
  800159:	89 d7                	mov    %edx,%edi
  80015b:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80015d:	83 ec 08             	sub    $0x8,%esp
  800160:	ff 75 dc             	pushl  -0x24(%ebp)
  800163:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800169:	50                   	push   %eax
  80016a:	e8 0f 16 00 00       	call   80177e <sys_utilities>
  80016f:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800172:	83 ec 08             	sub    $0x8,%esp
  800175:	ff 75 dc             	pushl  -0x24(%ebp)
  800178:	68 cc 1c 80 00       	push   $0x801ccc
  80017d:	e8 30 02 00 00       	call   8003b2 <cprintf>
  800182:	83 c4 10             	add    $0x10,%esp
  800185:	eb 59                	jmp    8001e0 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800187:	a1 20 30 80 00       	mov    0x803020,%eax
  80018c:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800192:	a1 20 30 80 00       	mov    0x803020,%eax
  800197:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80019d:	83 ec 04             	sub    $0x4,%esp
  8001a0:	52                   	push   %edx
  8001a1:	50                   	push   %eax
  8001a2:	68 f0 1c 80 00       	push   $0x801cf0
  8001a7:	e8 06 02 00 00       	call   8003b2 <cprintf>
  8001ac:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001af:	a1 20 30 80 00       	mov    0x803020,%eax
  8001b4:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8001ba:	a1 20 30 80 00       	mov    0x803020,%eax
  8001bf:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8001c5:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ca:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8001d0:	51                   	push   %ecx
  8001d1:	52                   	push   %edx
  8001d2:	50                   	push   %eax
  8001d3:	68 1c 1d 80 00       	push   $0x801d1c
  8001d8:	e8 d5 01 00 00       	call   8003b2 <cprintf>
  8001dd:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8001e0:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e5:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8001eb:	83 ec 08             	sub    $0x8,%esp
  8001ee:	50                   	push   %eax
  8001ef:	68 79 1d 80 00       	push   $0x801d79
  8001f4:	e8 b9 01 00 00       	call   8003b2 <cprintf>
  8001f9:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8001fc:	83 ec 0c             	sub    $0xc,%esp
  8001ff:	68 92 1d 80 00       	push   $0x801d92
  800204:	e8 a9 01 00 00       	call   8003b2 <cprintf>
  800209:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80020c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800213:	eb 28                	jmp    80023d <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800215:	a1 20 30 80 00       	mov    0x803020,%eax
  80021a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80021d:	81 c2 74 04 00 00    	add    $0x474,%edx
  800223:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800226:	83 ec 04             	sub    $0x4,%esp
  800229:	50                   	push   %eax
  80022a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80022d:	68 ae 1d 80 00       	push   $0x801dae
  800232:	e8 7b 01 00 00       	call   8003b2 <cprintf>
  800237:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80023a:	ff 45 e4             	incl   -0x1c(%ebp)
  80023d:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800241:	7e d2                	jle    800215 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800243:	83 ec 0c             	sub    $0xc,%esp
  800246:	68 bd 1d 80 00       	push   $0x801dbd
  80024b:	e8 62 01 00 00       	call   8003b2 <cprintf>
  800250:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800253:	a1 20 30 80 00       	mov    0x803020,%eax
  800258:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80025e:	83 ec 08             	sub    $0x8,%esp
  800261:	50                   	push   %eax
  800262:	68 c4 1d 80 00       	push   $0x801dc4
  800267:	e8 46 01 00 00       	call   8003b2 <cprintf>
  80026c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80026f:	a1 20 30 80 00       	mov    0x803020,%eax
  800274:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80027a:	83 ec 08             	sub    $0x8,%esp
  80027d:	50                   	push   %eax
  80027e:	68 e4 1d 80 00       	push   $0x801de4
  800283:	e8 2a 01 00 00       	call   8003b2 <cprintf>
  800288:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80028b:	83 ec 0c             	sub    $0xc,%esp
  80028e:	68 a4 1c 80 00       	push   $0x801ca4
  800293:	e8 1a 01 00 00       	call   8003b2 <cprintf>
  800298:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80029b:	e8 80 10 00 00       	call   801320 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002a0:	e8 1f 00 00 00       	call   8002c4 <exit>
}
  8002a5:	90                   	nop
  8002a6:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002a9:	5b                   	pop    %ebx
  8002aa:	5e                   	pop    %esi
  8002ab:	5f                   	pop    %edi
  8002ac:	5d                   	pop    %ebp
  8002ad:	c3                   	ret    

008002ae <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002ae:	55                   	push   %ebp
  8002af:	89 e5                	mov    %esp,%ebp
  8002b1:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002b4:	83 ec 0c             	sub    $0xc,%esp
  8002b7:	6a 00                	push   $0x0
  8002b9:	e8 8c 12 00 00       	call   80154a <sys_destroy_env>
  8002be:	83 c4 10             	add    $0x10,%esp
}
  8002c1:	90                   	nop
  8002c2:	c9                   	leave  
  8002c3:	c3                   	ret    

008002c4 <exit>:

void
exit(void)
{
  8002c4:	55                   	push   %ebp
  8002c5:	89 e5                	mov    %esp,%ebp
  8002c7:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002ca:	e8 e1 12 00 00       	call   8015b0 <sys_exit_env>
}
  8002cf:	90                   	nop
  8002d0:	c9                   	leave  
  8002d1:	c3                   	ret    

008002d2 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002d2:	55                   	push   %ebp
  8002d3:	89 e5                	mov    %esp,%ebp
  8002d5:	53                   	push   %ebx
  8002d6:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8002d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002dc:	8b 00                	mov    (%eax),%eax
  8002de:	8d 48 01             	lea    0x1(%eax),%ecx
  8002e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002e4:	89 0a                	mov    %ecx,(%edx)
  8002e6:	8b 55 08             	mov    0x8(%ebp),%edx
  8002e9:	88 d1                	mov    %dl,%cl
  8002eb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002ee:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8002f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f5:	8b 00                	mov    (%eax),%eax
  8002f7:	3d ff 00 00 00       	cmp    $0xff,%eax
  8002fc:	75 30                	jne    80032e <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8002fe:	8b 15 a8 69 81 00    	mov    0x8169a8,%edx
  800304:	a0 c0 68 81 00       	mov    0x8168c0,%al
  800309:	0f b6 c0             	movzbl %al,%eax
  80030c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80030f:	8b 09                	mov    (%ecx),%ecx
  800311:	89 cb                	mov    %ecx,%ebx
  800313:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800316:	83 c1 08             	add    $0x8,%ecx
  800319:	52                   	push   %edx
  80031a:	50                   	push   %eax
  80031b:	53                   	push   %ebx
  80031c:	51                   	push   %ecx
  80031d:	e8 a0 0f 00 00       	call   8012c2 <sys_cputs>
  800322:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800325:	8b 45 0c             	mov    0xc(%ebp),%eax
  800328:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80032e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800331:	8b 40 04             	mov    0x4(%eax),%eax
  800334:	8d 50 01             	lea    0x1(%eax),%edx
  800337:	8b 45 0c             	mov    0xc(%ebp),%eax
  80033a:	89 50 04             	mov    %edx,0x4(%eax)
}
  80033d:	90                   	nop
  80033e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800341:	c9                   	leave  
  800342:	c3                   	ret    

00800343 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800343:	55                   	push   %ebp
  800344:	89 e5                	mov    %esp,%ebp
  800346:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80034c:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800353:	00 00 00 
	b.cnt = 0;
  800356:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80035d:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800360:	ff 75 0c             	pushl  0xc(%ebp)
  800363:	ff 75 08             	pushl  0x8(%ebp)
  800366:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80036c:	50                   	push   %eax
  80036d:	68 d2 02 80 00       	push   $0x8002d2
  800372:	e8 5a 02 00 00       	call   8005d1 <vprintfmt>
  800377:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80037a:	8b 15 a8 69 81 00    	mov    0x8169a8,%edx
  800380:	a0 c0 68 81 00       	mov    0x8168c0,%al
  800385:	0f b6 c0             	movzbl %al,%eax
  800388:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80038e:	52                   	push   %edx
  80038f:	50                   	push   %eax
  800390:	51                   	push   %ecx
  800391:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800397:	83 c0 08             	add    $0x8,%eax
  80039a:	50                   	push   %eax
  80039b:	e8 22 0f 00 00       	call   8012c2 <sys_cputs>
  8003a0:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003a3:	c6 05 c0 68 81 00 00 	movb   $0x0,0x8168c0
	return b.cnt;
  8003aa:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8003b0:	c9                   	leave  
  8003b1:	c3                   	ret    

008003b2 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8003b2:	55                   	push   %ebp
  8003b3:	89 e5                	mov    %esp,%ebp
  8003b5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003b8:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
	va_start(ap, fmt);
  8003bf:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003c2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8003c8:	83 ec 08             	sub    $0x8,%esp
  8003cb:	ff 75 f4             	pushl  -0xc(%ebp)
  8003ce:	50                   	push   %eax
  8003cf:	e8 6f ff ff ff       	call   800343 <vcprintf>
  8003d4:	83 c4 10             	add    $0x10,%esp
  8003d7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8003da:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8003dd:	c9                   	leave  
  8003de:	c3                   	ret    

008003df <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8003df:	55                   	push   %ebp
  8003e0:	89 e5                	mov    %esp,%ebp
  8003e2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003e5:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
	curTextClr = (textClr << 8) ; //set text color by the given value
  8003ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ef:	c1 e0 08             	shl    $0x8,%eax
  8003f2:	a3 a8 69 81 00       	mov    %eax,0x8169a8
	va_start(ap, fmt);
  8003f7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003fa:	83 c0 04             	add    $0x4,%eax
  8003fd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800400:	8b 45 0c             	mov    0xc(%ebp),%eax
  800403:	83 ec 08             	sub    $0x8,%esp
  800406:	ff 75 f4             	pushl  -0xc(%ebp)
  800409:	50                   	push   %eax
  80040a:	e8 34 ff ff ff       	call   800343 <vcprintf>
  80040f:	83 c4 10             	add    $0x10,%esp
  800412:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800415:	c7 05 a8 69 81 00 00 	movl   $0x700,0x8169a8
  80041c:	07 00 00 

	return cnt;
  80041f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800422:	c9                   	leave  
  800423:	c3                   	ret    

00800424 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800424:	55                   	push   %ebp
  800425:	89 e5                	mov    %esp,%ebp
  800427:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80042a:	e8 d7 0e 00 00       	call   801306 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80042f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800432:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800435:	8b 45 08             	mov    0x8(%ebp),%eax
  800438:	83 ec 08             	sub    $0x8,%esp
  80043b:	ff 75 f4             	pushl  -0xc(%ebp)
  80043e:	50                   	push   %eax
  80043f:	e8 ff fe ff ff       	call   800343 <vcprintf>
  800444:	83 c4 10             	add    $0x10,%esp
  800447:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80044a:	e8 d1 0e 00 00       	call   801320 <sys_unlock_cons>
	return cnt;
  80044f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800452:	c9                   	leave  
  800453:	c3                   	ret    

00800454 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800454:	55                   	push   %ebp
  800455:	89 e5                	mov    %esp,%ebp
  800457:	53                   	push   %ebx
  800458:	83 ec 14             	sub    $0x14,%esp
  80045b:	8b 45 10             	mov    0x10(%ebp),%eax
  80045e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800461:	8b 45 14             	mov    0x14(%ebp),%eax
  800464:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800467:	8b 45 18             	mov    0x18(%ebp),%eax
  80046a:	ba 00 00 00 00       	mov    $0x0,%edx
  80046f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800472:	77 55                	ja     8004c9 <printnum+0x75>
  800474:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800477:	72 05                	jb     80047e <printnum+0x2a>
  800479:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80047c:	77 4b                	ja     8004c9 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80047e:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800481:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800484:	8b 45 18             	mov    0x18(%ebp),%eax
  800487:	ba 00 00 00 00       	mov    $0x0,%edx
  80048c:	52                   	push   %edx
  80048d:	50                   	push   %eax
  80048e:	ff 75 f4             	pushl  -0xc(%ebp)
  800491:	ff 75 f0             	pushl  -0x10(%ebp)
  800494:	e8 5f 15 00 00       	call   8019f8 <__udivdi3>
  800499:	83 c4 10             	add    $0x10,%esp
  80049c:	83 ec 04             	sub    $0x4,%esp
  80049f:	ff 75 20             	pushl  0x20(%ebp)
  8004a2:	53                   	push   %ebx
  8004a3:	ff 75 18             	pushl  0x18(%ebp)
  8004a6:	52                   	push   %edx
  8004a7:	50                   	push   %eax
  8004a8:	ff 75 0c             	pushl  0xc(%ebp)
  8004ab:	ff 75 08             	pushl  0x8(%ebp)
  8004ae:	e8 a1 ff ff ff       	call   800454 <printnum>
  8004b3:	83 c4 20             	add    $0x20,%esp
  8004b6:	eb 1a                	jmp    8004d2 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004b8:	83 ec 08             	sub    $0x8,%esp
  8004bb:	ff 75 0c             	pushl  0xc(%ebp)
  8004be:	ff 75 20             	pushl  0x20(%ebp)
  8004c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8004c4:	ff d0                	call   *%eax
  8004c6:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004c9:	ff 4d 1c             	decl   0x1c(%ebp)
  8004cc:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004d0:	7f e6                	jg     8004b8 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004d2:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004d5:	bb 00 00 00 00       	mov    $0x0,%ebx
  8004da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004dd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8004e0:	53                   	push   %ebx
  8004e1:	51                   	push   %ecx
  8004e2:	52                   	push   %edx
  8004e3:	50                   	push   %eax
  8004e4:	e8 1f 16 00 00       	call   801b08 <__umoddi3>
  8004e9:	83 c4 10             	add    $0x10,%esp
  8004ec:	05 f4 20 80 00       	add    $0x8020f4,%eax
  8004f1:	8a 00                	mov    (%eax),%al
  8004f3:	0f be c0             	movsbl %al,%eax
  8004f6:	83 ec 08             	sub    $0x8,%esp
  8004f9:	ff 75 0c             	pushl  0xc(%ebp)
  8004fc:	50                   	push   %eax
  8004fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800500:	ff d0                	call   *%eax
  800502:	83 c4 10             	add    $0x10,%esp
}
  800505:	90                   	nop
  800506:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800509:	c9                   	leave  
  80050a:	c3                   	ret    

0080050b <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80050b:	55                   	push   %ebp
  80050c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80050e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800512:	7e 1c                	jle    800530 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800514:	8b 45 08             	mov    0x8(%ebp),%eax
  800517:	8b 00                	mov    (%eax),%eax
  800519:	8d 50 08             	lea    0x8(%eax),%edx
  80051c:	8b 45 08             	mov    0x8(%ebp),%eax
  80051f:	89 10                	mov    %edx,(%eax)
  800521:	8b 45 08             	mov    0x8(%ebp),%eax
  800524:	8b 00                	mov    (%eax),%eax
  800526:	83 e8 08             	sub    $0x8,%eax
  800529:	8b 50 04             	mov    0x4(%eax),%edx
  80052c:	8b 00                	mov    (%eax),%eax
  80052e:	eb 40                	jmp    800570 <getuint+0x65>
	else if (lflag)
  800530:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800534:	74 1e                	je     800554 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800536:	8b 45 08             	mov    0x8(%ebp),%eax
  800539:	8b 00                	mov    (%eax),%eax
  80053b:	8d 50 04             	lea    0x4(%eax),%edx
  80053e:	8b 45 08             	mov    0x8(%ebp),%eax
  800541:	89 10                	mov    %edx,(%eax)
  800543:	8b 45 08             	mov    0x8(%ebp),%eax
  800546:	8b 00                	mov    (%eax),%eax
  800548:	83 e8 04             	sub    $0x4,%eax
  80054b:	8b 00                	mov    (%eax),%eax
  80054d:	ba 00 00 00 00       	mov    $0x0,%edx
  800552:	eb 1c                	jmp    800570 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800554:	8b 45 08             	mov    0x8(%ebp),%eax
  800557:	8b 00                	mov    (%eax),%eax
  800559:	8d 50 04             	lea    0x4(%eax),%edx
  80055c:	8b 45 08             	mov    0x8(%ebp),%eax
  80055f:	89 10                	mov    %edx,(%eax)
  800561:	8b 45 08             	mov    0x8(%ebp),%eax
  800564:	8b 00                	mov    (%eax),%eax
  800566:	83 e8 04             	sub    $0x4,%eax
  800569:	8b 00                	mov    (%eax),%eax
  80056b:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800570:	5d                   	pop    %ebp
  800571:	c3                   	ret    

00800572 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800572:	55                   	push   %ebp
  800573:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800575:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800579:	7e 1c                	jle    800597 <getint+0x25>
		return va_arg(*ap, long long);
  80057b:	8b 45 08             	mov    0x8(%ebp),%eax
  80057e:	8b 00                	mov    (%eax),%eax
  800580:	8d 50 08             	lea    0x8(%eax),%edx
  800583:	8b 45 08             	mov    0x8(%ebp),%eax
  800586:	89 10                	mov    %edx,(%eax)
  800588:	8b 45 08             	mov    0x8(%ebp),%eax
  80058b:	8b 00                	mov    (%eax),%eax
  80058d:	83 e8 08             	sub    $0x8,%eax
  800590:	8b 50 04             	mov    0x4(%eax),%edx
  800593:	8b 00                	mov    (%eax),%eax
  800595:	eb 38                	jmp    8005cf <getint+0x5d>
	else if (lflag)
  800597:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80059b:	74 1a                	je     8005b7 <getint+0x45>
		return va_arg(*ap, long);
  80059d:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a0:	8b 00                	mov    (%eax),%eax
  8005a2:	8d 50 04             	lea    0x4(%eax),%edx
  8005a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a8:	89 10                	mov    %edx,(%eax)
  8005aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ad:	8b 00                	mov    (%eax),%eax
  8005af:	83 e8 04             	sub    $0x4,%eax
  8005b2:	8b 00                	mov    (%eax),%eax
  8005b4:	99                   	cltd   
  8005b5:	eb 18                	jmp    8005cf <getint+0x5d>
	else
		return va_arg(*ap, int);
  8005b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ba:	8b 00                	mov    (%eax),%eax
  8005bc:	8d 50 04             	lea    0x4(%eax),%edx
  8005bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c2:	89 10                	mov    %edx,(%eax)
  8005c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c7:	8b 00                	mov    (%eax),%eax
  8005c9:	83 e8 04             	sub    $0x4,%eax
  8005cc:	8b 00                	mov    (%eax),%eax
  8005ce:	99                   	cltd   
}
  8005cf:	5d                   	pop    %ebp
  8005d0:	c3                   	ret    

008005d1 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005d1:	55                   	push   %ebp
  8005d2:	89 e5                	mov    %esp,%ebp
  8005d4:	56                   	push   %esi
  8005d5:	53                   	push   %ebx
  8005d6:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005d9:	eb 17                	jmp    8005f2 <vprintfmt+0x21>
			if (ch == '\0')
  8005db:	85 db                	test   %ebx,%ebx
  8005dd:	0f 84 c1 03 00 00    	je     8009a4 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8005e3:	83 ec 08             	sub    $0x8,%esp
  8005e6:	ff 75 0c             	pushl  0xc(%ebp)
  8005e9:	53                   	push   %ebx
  8005ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ed:	ff d0                	call   *%eax
  8005ef:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8005f5:	8d 50 01             	lea    0x1(%eax),%edx
  8005f8:	89 55 10             	mov    %edx,0x10(%ebp)
  8005fb:	8a 00                	mov    (%eax),%al
  8005fd:	0f b6 d8             	movzbl %al,%ebx
  800600:	83 fb 25             	cmp    $0x25,%ebx
  800603:	75 d6                	jne    8005db <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800605:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800609:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800610:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800617:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80061e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800625:	8b 45 10             	mov    0x10(%ebp),%eax
  800628:	8d 50 01             	lea    0x1(%eax),%edx
  80062b:	89 55 10             	mov    %edx,0x10(%ebp)
  80062e:	8a 00                	mov    (%eax),%al
  800630:	0f b6 d8             	movzbl %al,%ebx
  800633:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800636:	83 f8 5b             	cmp    $0x5b,%eax
  800639:	0f 87 3d 03 00 00    	ja     80097c <vprintfmt+0x3ab>
  80063f:	8b 04 85 18 21 80 00 	mov    0x802118(,%eax,4),%eax
  800646:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800648:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80064c:	eb d7                	jmp    800625 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80064e:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800652:	eb d1                	jmp    800625 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800654:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80065b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80065e:	89 d0                	mov    %edx,%eax
  800660:	c1 e0 02             	shl    $0x2,%eax
  800663:	01 d0                	add    %edx,%eax
  800665:	01 c0                	add    %eax,%eax
  800667:	01 d8                	add    %ebx,%eax
  800669:	83 e8 30             	sub    $0x30,%eax
  80066c:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80066f:	8b 45 10             	mov    0x10(%ebp),%eax
  800672:	8a 00                	mov    (%eax),%al
  800674:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800677:	83 fb 2f             	cmp    $0x2f,%ebx
  80067a:	7e 3e                	jle    8006ba <vprintfmt+0xe9>
  80067c:	83 fb 39             	cmp    $0x39,%ebx
  80067f:	7f 39                	jg     8006ba <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800681:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800684:	eb d5                	jmp    80065b <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800686:	8b 45 14             	mov    0x14(%ebp),%eax
  800689:	83 c0 04             	add    $0x4,%eax
  80068c:	89 45 14             	mov    %eax,0x14(%ebp)
  80068f:	8b 45 14             	mov    0x14(%ebp),%eax
  800692:	83 e8 04             	sub    $0x4,%eax
  800695:	8b 00                	mov    (%eax),%eax
  800697:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80069a:	eb 1f                	jmp    8006bb <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80069c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006a0:	79 83                	jns    800625 <vprintfmt+0x54>
				width = 0;
  8006a2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006a9:	e9 77 ff ff ff       	jmp    800625 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8006ae:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8006b5:	e9 6b ff ff ff       	jmp    800625 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8006ba:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8006bb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006bf:	0f 89 60 ff ff ff    	jns    800625 <vprintfmt+0x54>
				width = precision, precision = -1;
  8006c5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006c8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006cb:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006d2:	e9 4e ff ff ff       	jmp    800625 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8006d7:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8006da:	e9 46 ff ff ff       	jmp    800625 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8006df:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e2:	83 c0 04             	add    $0x4,%eax
  8006e5:	89 45 14             	mov    %eax,0x14(%ebp)
  8006e8:	8b 45 14             	mov    0x14(%ebp),%eax
  8006eb:	83 e8 04             	sub    $0x4,%eax
  8006ee:	8b 00                	mov    (%eax),%eax
  8006f0:	83 ec 08             	sub    $0x8,%esp
  8006f3:	ff 75 0c             	pushl  0xc(%ebp)
  8006f6:	50                   	push   %eax
  8006f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006fa:	ff d0                	call   *%eax
  8006fc:	83 c4 10             	add    $0x10,%esp
			break;
  8006ff:	e9 9b 02 00 00       	jmp    80099f <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800704:	8b 45 14             	mov    0x14(%ebp),%eax
  800707:	83 c0 04             	add    $0x4,%eax
  80070a:	89 45 14             	mov    %eax,0x14(%ebp)
  80070d:	8b 45 14             	mov    0x14(%ebp),%eax
  800710:	83 e8 04             	sub    $0x4,%eax
  800713:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800715:	85 db                	test   %ebx,%ebx
  800717:	79 02                	jns    80071b <vprintfmt+0x14a>
				err = -err;
  800719:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80071b:	83 fb 64             	cmp    $0x64,%ebx
  80071e:	7f 0b                	jg     80072b <vprintfmt+0x15a>
  800720:	8b 34 9d 60 1f 80 00 	mov    0x801f60(,%ebx,4),%esi
  800727:	85 f6                	test   %esi,%esi
  800729:	75 19                	jne    800744 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80072b:	53                   	push   %ebx
  80072c:	68 05 21 80 00       	push   $0x802105
  800731:	ff 75 0c             	pushl  0xc(%ebp)
  800734:	ff 75 08             	pushl  0x8(%ebp)
  800737:	e8 70 02 00 00       	call   8009ac <printfmt>
  80073c:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80073f:	e9 5b 02 00 00       	jmp    80099f <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800744:	56                   	push   %esi
  800745:	68 0e 21 80 00       	push   $0x80210e
  80074a:	ff 75 0c             	pushl  0xc(%ebp)
  80074d:	ff 75 08             	pushl  0x8(%ebp)
  800750:	e8 57 02 00 00       	call   8009ac <printfmt>
  800755:	83 c4 10             	add    $0x10,%esp
			break;
  800758:	e9 42 02 00 00       	jmp    80099f <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80075d:	8b 45 14             	mov    0x14(%ebp),%eax
  800760:	83 c0 04             	add    $0x4,%eax
  800763:	89 45 14             	mov    %eax,0x14(%ebp)
  800766:	8b 45 14             	mov    0x14(%ebp),%eax
  800769:	83 e8 04             	sub    $0x4,%eax
  80076c:	8b 30                	mov    (%eax),%esi
  80076e:	85 f6                	test   %esi,%esi
  800770:	75 05                	jne    800777 <vprintfmt+0x1a6>
				p = "(null)";
  800772:	be 11 21 80 00       	mov    $0x802111,%esi
			if (width > 0 && padc != '-')
  800777:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80077b:	7e 6d                	jle    8007ea <vprintfmt+0x219>
  80077d:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800781:	74 67                	je     8007ea <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800783:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800786:	83 ec 08             	sub    $0x8,%esp
  800789:	50                   	push   %eax
  80078a:	56                   	push   %esi
  80078b:	e8 1e 03 00 00       	call   800aae <strnlen>
  800790:	83 c4 10             	add    $0x10,%esp
  800793:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800796:	eb 16                	jmp    8007ae <vprintfmt+0x1dd>
					putch(padc, putdat);
  800798:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80079c:	83 ec 08             	sub    $0x8,%esp
  80079f:	ff 75 0c             	pushl  0xc(%ebp)
  8007a2:	50                   	push   %eax
  8007a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a6:	ff d0                	call   *%eax
  8007a8:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007ab:	ff 4d e4             	decl   -0x1c(%ebp)
  8007ae:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007b2:	7f e4                	jg     800798 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007b4:	eb 34                	jmp    8007ea <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8007b6:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8007ba:	74 1c                	je     8007d8 <vprintfmt+0x207>
  8007bc:	83 fb 1f             	cmp    $0x1f,%ebx
  8007bf:	7e 05                	jle    8007c6 <vprintfmt+0x1f5>
  8007c1:	83 fb 7e             	cmp    $0x7e,%ebx
  8007c4:	7e 12                	jle    8007d8 <vprintfmt+0x207>
					putch('?', putdat);
  8007c6:	83 ec 08             	sub    $0x8,%esp
  8007c9:	ff 75 0c             	pushl  0xc(%ebp)
  8007cc:	6a 3f                	push   $0x3f
  8007ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d1:	ff d0                	call   *%eax
  8007d3:	83 c4 10             	add    $0x10,%esp
  8007d6:	eb 0f                	jmp    8007e7 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8007d8:	83 ec 08             	sub    $0x8,%esp
  8007db:	ff 75 0c             	pushl  0xc(%ebp)
  8007de:	53                   	push   %ebx
  8007df:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e2:	ff d0                	call   *%eax
  8007e4:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007e7:	ff 4d e4             	decl   -0x1c(%ebp)
  8007ea:	89 f0                	mov    %esi,%eax
  8007ec:	8d 70 01             	lea    0x1(%eax),%esi
  8007ef:	8a 00                	mov    (%eax),%al
  8007f1:	0f be d8             	movsbl %al,%ebx
  8007f4:	85 db                	test   %ebx,%ebx
  8007f6:	74 24                	je     80081c <vprintfmt+0x24b>
  8007f8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007fc:	78 b8                	js     8007b6 <vprintfmt+0x1e5>
  8007fe:	ff 4d e0             	decl   -0x20(%ebp)
  800801:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800805:	79 af                	jns    8007b6 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800807:	eb 13                	jmp    80081c <vprintfmt+0x24b>
				putch(' ', putdat);
  800809:	83 ec 08             	sub    $0x8,%esp
  80080c:	ff 75 0c             	pushl  0xc(%ebp)
  80080f:	6a 20                	push   $0x20
  800811:	8b 45 08             	mov    0x8(%ebp),%eax
  800814:	ff d0                	call   *%eax
  800816:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800819:	ff 4d e4             	decl   -0x1c(%ebp)
  80081c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800820:	7f e7                	jg     800809 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800822:	e9 78 01 00 00       	jmp    80099f <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800827:	83 ec 08             	sub    $0x8,%esp
  80082a:	ff 75 e8             	pushl  -0x18(%ebp)
  80082d:	8d 45 14             	lea    0x14(%ebp),%eax
  800830:	50                   	push   %eax
  800831:	e8 3c fd ff ff       	call   800572 <getint>
  800836:	83 c4 10             	add    $0x10,%esp
  800839:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80083c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80083f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800842:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800845:	85 d2                	test   %edx,%edx
  800847:	79 23                	jns    80086c <vprintfmt+0x29b>
				putch('-', putdat);
  800849:	83 ec 08             	sub    $0x8,%esp
  80084c:	ff 75 0c             	pushl  0xc(%ebp)
  80084f:	6a 2d                	push   $0x2d
  800851:	8b 45 08             	mov    0x8(%ebp),%eax
  800854:	ff d0                	call   *%eax
  800856:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800859:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80085c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80085f:	f7 d8                	neg    %eax
  800861:	83 d2 00             	adc    $0x0,%edx
  800864:	f7 da                	neg    %edx
  800866:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800869:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80086c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800873:	e9 bc 00 00 00       	jmp    800934 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800878:	83 ec 08             	sub    $0x8,%esp
  80087b:	ff 75 e8             	pushl  -0x18(%ebp)
  80087e:	8d 45 14             	lea    0x14(%ebp),%eax
  800881:	50                   	push   %eax
  800882:	e8 84 fc ff ff       	call   80050b <getuint>
  800887:	83 c4 10             	add    $0x10,%esp
  80088a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80088d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800890:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800897:	e9 98 00 00 00       	jmp    800934 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80089c:	83 ec 08             	sub    $0x8,%esp
  80089f:	ff 75 0c             	pushl  0xc(%ebp)
  8008a2:	6a 58                	push   $0x58
  8008a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a7:	ff d0                	call   *%eax
  8008a9:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008ac:	83 ec 08             	sub    $0x8,%esp
  8008af:	ff 75 0c             	pushl  0xc(%ebp)
  8008b2:	6a 58                	push   $0x58
  8008b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b7:	ff d0                	call   *%eax
  8008b9:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008bc:	83 ec 08             	sub    $0x8,%esp
  8008bf:	ff 75 0c             	pushl  0xc(%ebp)
  8008c2:	6a 58                	push   $0x58
  8008c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c7:	ff d0                	call   *%eax
  8008c9:	83 c4 10             	add    $0x10,%esp
			break;
  8008cc:	e9 ce 00 00 00       	jmp    80099f <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008d1:	83 ec 08             	sub    $0x8,%esp
  8008d4:	ff 75 0c             	pushl  0xc(%ebp)
  8008d7:	6a 30                	push   $0x30
  8008d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008dc:	ff d0                	call   *%eax
  8008de:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8008e1:	83 ec 08             	sub    $0x8,%esp
  8008e4:	ff 75 0c             	pushl  0xc(%ebp)
  8008e7:	6a 78                	push   $0x78
  8008e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ec:	ff d0                	call   *%eax
  8008ee:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8008f1:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f4:	83 c0 04             	add    $0x4,%eax
  8008f7:	89 45 14             	mov    %eax,0x14(%ebp)
  8008fa:	8b 45 14             	mov    0x14(%ebp),%eax
  8008fd:	83 e8 04             	sub    $0x4,%eax
  800900:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800902:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800905:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80090c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800913:	eb 1f                	jmp    800934 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800915:	83 ec 08             	sub    $0x8,%esp
  800918:	ff 75 e8             	pushl  -0x18(%ebp)
  80091b:	8d 45 14             	lea    0x14(%ebp),%eax
  80091e:	50                   	push   %eax
  80091f:	e8 e7 fb ff ff       	call   80050b <getuint>
  800924:	83 c4 10             	add    $0x10,%esp
  800927:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80092a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80092d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800934:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800938:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80093b:	83 ec 04             	sub    $0x4,%esp
  80093e:	52                   	push   %edx
  80093f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800942:	50                   	push   %eax
  800943:	ff 75 f4             	pushl  -0xc(%ebp)
  800946:	ff 75 f0             	pushl  -0x10(%ebp)
  800949:	ff 75 0c             	pushl  0xc(%ebp)
  80094c:	ff 75 08             	pushl  0x8(%ebp)
  80094f:	e8 00 fb ff ff       	call   800454 <printnum>
  800954:	83 c4 20             	add    $0x20,%esp
			break;
  800957:	eb 46                	jmp    80099f <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800959:	83 ec 08             	sub    $0x8,%esp
  80095c:	ff 75 0c             	pushl  0xc(%ebp)
  80095f:	53                   	push   %ebx
  800960:	8b 45 08             	mov    0x8(%ebp),%eax
  800963:	ff d0                	call   *%eax
  800965:	83 c4 10             	add    $0x10,%esp
			break;
  800968:	eb 35                	jmp    80099f <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80096a:	c6 05 c0 68 81 00 00 	movb   $0x0,0x8168c0
			break;
  800971:	eb 2c                	jmp    80099f <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800973:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
			break;
  80097a:	eb 23                	jmp    80099f <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80097c:	83 ec 08             	sub    $0x8,%esp
  80097f:	ff 75 0c             	pushl  0xc(%ebp)
  800982:	6a 25                	push   $0x25
  800984:	8b 45 08             	mov    0x8(%ebp),%eax
  800987:	ff d0                	call   *%eax
  800989:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80098c:	ff 4d 10             	decl   0x10(%ebp)
  80098f:	eb 03                	jmp    800994 <vprintfmt+0x3c3>
  800991:	ff 4d 10             	decl   0x10(%ebp)
  800994:	8b 45 10             	mov    0x10(%ebp),%eax
  800997:	48                   	dec    %eax
  800998:	8a 00                	mov    (%eax),%al
  80099a:	3c 25                	cmp    $0x25,%al
  80099c:	75 f3                	jne    800991 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80099e:	90                   	nop
		}
	}
  80099f:	e9 35 fc ff ff       	jmp    8005d9 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009a4:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009a5:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009a8:	5b                   	pop    %ebx
  8009a9:	5e                   	pop    %esi
  8009aa:	5d                   	pop    %ebp
  8009ab:	c3                   	ret    

008009ac <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8009ac:	55                   	push   %ebp
  8009ad:	89 e5                	mov    %esp,%ebp
  8009af:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8009b2:	8d 45 10             	lea    0x10(%ebp),%eax
  8009b5:	83 c0 04             	add    $0x4,%eax
  8009b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8009bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8009be:	ff 75 f4             	pushl  -0xc(%ebp)
  8009c1:	50                   	push   %eax
  8009c2:	ff 75 0c             	pushl  0xc(%ebp)
  8009c5:	ff 75 08             	pushl  0x8(%ebp)
  8009c8:	e8 04 fc ff ff       	call   8005d1 <vprintfmt>
  8009cd:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009d0:	90                   	nop
  8009d1:	c9                   	leave  
  8009d2:	c3                   	ret    

008009d3 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009d3:	55                   	push   %ebp
  8009d4:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8009d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009d9:	8b 40 08             	mov    0x8(%eax),%eax
  8009dc:	8d 50 01             	lea    0x1(%eax),%edx
  8009df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009e2:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8009e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009e8:	8b 10                	mov    (%eax),%edx
  8009ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009ed:	8b 40 04             	mov    0x4(%eax),%eax
  8009f0:	39 c2                	cmp    %eax,%edx
  8009f2:	73 12                	jae    800a06 <sprintputch+0x33>
		*b->buf++ = ch;
  8009f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009f7:	8b 00                	mov    (%eax),%eax
  8009f9:	8d 48 01             	lea    0x1(%eax),%ecx
  8009fc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009ff:	89 0a                	mov    %ecx,(%edx)
  800a01:	8b 55 08             	mov    0x8(%ebp),%edx
  800a04:	88 10                	mov    %dl,(%eax)
}
  800a06:	90                   	nop
  800a07:	5d                   	pop    %ebp
  800a08:	c3                   	ret    

00800a09 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a09:	55                   	push   %ebp
  800a0a:	89 e5                	mov    %esp,%ebp
  800a0c:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a12:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a18:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1e:	01 d0                	add    %edx,%eax
  800a20:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a23:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a2a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a2e:	74 06                	je     800a36 <vsnprintf+0x2d>
  800a30:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a34:	7f 07                	jg     800a3d <vsnprintf+0x34>
		return -E_INVAL;
  800a36:	b8 03 00 00 00       	mov    $0x3,%eax
  800a3b:	eb 20                	jmp    800a5d <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a3d:	ff 75 14             	pushl  0x14(%ebp)
  800a40:	ff 75 10             	pushl  0x10(%ebp)
  800a43:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a46:	50                   	push   %eax
  800a47:	68 d3 09 80 00       	push   $0x8009d3
  800a4c:	e8 80 fb ff ff       	call   8005d1 <vprintfmt>
  800a51:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a54:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a57:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a5a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a5d:	c9                   	leave  
  800a5e:	c3                   	ret    

00800a5f <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a5f:	55                   	push   %ebp
  800a60:	89 e5                	mov    %esp,%ebp
  800a62:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a65:	8d 45 10             	lea    0x10(%ebp),%eax
  800a68:	83 c0 04             	add    $0x4,%eax
  800a6b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a6e:	8b 45 10             	mov    0x10(%ebp),%eax
  800a71:	ff 75 f4             	pushl  -0xc(%ebp)
  800a74:	50                   	push   %eax
  800a75:	ff 75 0c             	pushl  0xc(%ebp)
  800a78:	ff 75 08             	pushl  0x8(%ebp)
  800a7b:	e8 89 ff ff ff       	call   800a09 <vsnprintf>
  800a80:	83 c4 10             	add    $0x10,%esp
  800a83:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800a86:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800a89:	c9                   	leave  
  800a8a:	c3                   	ret    

00800a8b <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800a8b:	55                   	push   %ebp
  800a8c:	89 e5                	mov    %esp,%ebp
  800a8e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800a91:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800a98:	eb 06                	jmp    800aa0 <strlen+0x15>
		n++;
  800a9a:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800a9d:	ff 45 08             	incl   0x8(%ebp)
  800aa0:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa3:	8a 00                	mov    (%eax),%al
  800aa5:	84 c0                	test   %al,%al
  800aa7:	75 f1                	jne    800a9a <strlen+0xf>
		n++;
	return n;
  800aa9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800aac:	c9                   	leave  
  800aad:	c3                   	ret    

00800aae <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800aae:	55                   	push   %ebp
  800aaf:	89 e5                	mov    %esp,%ebp
  800ab1:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ab4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800abb:	eb 09                	jmp    800ac6 <strnlen+0x18>
		n++;
  800abd:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ac0:	ff 45 08             	incl   0x8(%ebp)
  800ac3:	ff 4d 0c             	decl   0xc(%ebp)
  800ac6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800aca:	74 09                	je     800ad5 <strnlen+0x27>
  800acc:	8b 45 08             	mov    0x8(%ebp),%eax
  800acf:	8a 00                	mov    (%eax),%al
  800ad1:	84 c0                	test   %al,%al
  800ad3:	75 e8                	jne    800abd <strnlen+0xf>
		n++;
	return n;
  800ad5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ad8:	c9                   	leave  
  800ad9:	c3                   	ret    

00800ada <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ada:	55                   	push   %ebp
  800adb:	89 e5                	mov    %esp,%ebp
  800add:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ae0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ae6:	90                   	nop
  800ae7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aea:	8d 50 01             	lea    0x1(%eax),%edx
  800aed:	89 55 08             	mov    %edx,0x8(%ebp)
  800af0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800af3:	8d 4a 01             	lea    0x1(%edx),%ecx
  800af6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800af9:	8a 12                	mov    (%edx),%dl
  800afb:	88 10                	mov    %dl,(%eax)
  800afd:	8a 00                	mov    (%eax),%al
  800aff:	84 c0                	test   %al,%al
  800b01:	75 e4                	jne    800ae7 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b03:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b06:	c9                   	leave  
  800b07:	c3                   	ret    

00800b08 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b08:	55                   	push   %ebp
  800b09:	89 e5                	mov    %esp,%ebp
  800b0b:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b11:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b14:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b1b:	eb 1f                	jmp    800b3c <strncpy+0x34>
		*dst++ = *src;
  800b1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b20:	8d 50 01             	lea    0x1(%eax),%edx
  800b23:	89 55 08             	mov    %edx,0x8(%ebp)
  800b26:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b29:	8a 12                	mov    (%edx),%dl
  800b2b:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b30:	8a 00                	mov    (%eax),%al
  800b32:	84 c0                	test   %al,%al
  800b34:	74 03                	je     800b39 <strncpy+0x31>
			src++;
  800b36:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b39:	ff 45 fc             	incl   -0x4(%ebp)
  800b3c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b3f:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b42:	72 d9                	jb     800b1d <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b44:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b47:	c9                   	leave  
  800b48:	c3                   	ret    

00800b49 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b49:	55                   	push   %ebp
  800b4a:	89 e5                	mov    %esp,%ebp
  800b4c:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b52:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b55:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b59:	74 30                	je     800b8b <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b5b:	eb 16                	jmp    800b73 <strlcpy+0x2a>
			*dst++ = *src++;
  800b5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b60:	8d 50 01             	lea    0x1(%eax),%edx
  800b63:	89 55 08             	mov    %edx,0x8(%ebp)
  800b66:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b69:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b6c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b6f:	8a 12                	mov    (%edx),%dl
  800b71:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b73:	ff 4d 10             	decl   0x10(%ebp)
  800b76:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b7a:	74 09                	je     800b85 <strlcpy+0x3c>
  800b7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b7f:	8a 00                	mov    (%eax),%al
  800b81:	84 c0                	test   %al,%al
  800b83:	75 d8                	jne    800b5d <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800b85:	8b 45 08             	mov    0x8(%ebp),%eax
  800b88:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800b8b:	8b 55 08             	mov    0x8(%ebp),%edx
  800b8e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b91:	29 c2                	sub    %eax,%edx
  800b93:	89 d0                	mov    %edx,%eax
}
  800b95:	c9                   	leave  
  800b96:	c3                   	ret    

00800b97 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800b97:	55                   	push   %ebp
  800b98:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800b9a:	eb 06                	jmp    800ba2 <strcmp+0xb>
		p++, q++;
  800b9c:	ff 45 08             	incl   0x8(%ebp)
  800b9f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ba2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba5:	8a 00                	mov    (%eax),%al
  800ba7:	84 c0                	test   %al,%al
  800ba9:	74 0e                	je     800bb9 <strcmp+0x22>
  800bab:	8b 45 08             	mov    0x8(%ebp),%eax
  800bae:	8a 10                	mov    (%eax),%dl
  800bb0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb3:	8a 00                	mov    (%eax),%al
  800bb5:	38 c2                	cmp    %al,%dl
  800bb7:	74 e3                	je     800b9c <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800bb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbc:	8a 00                	mov    (%eax),%al
  800bbe:	0f b6 d0             	movzbl %al,%edx
  800bc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc4:	8a 00                	mov    (%eax),%al
  800bc6:	0f b6 c0             	movzbl %al,%eax
  800bc9:	29 c2                	sub    %eax,%edx
  800bcb:	89 d0                	mov    %edx,%eax
}
  800bcd:	5d                   	pop    %ebp
  800bce:	c3                   	ret    

00800bcf <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800bcf:	55                   	push   %ebp
  800bd0:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800bd2:	eb 09                	jmp    800bdd <strncmp+0xe>
		n--, p++, q++;
  800bd4:	ff 4d 10             	decl   0x10(%ebp)
  800bd7:	ff 45 08             	incl   0x8(%ebp)
  800bda:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800bdd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800be1:	74 17                	je     800bfa <strncmp+0x2b>
  800be3:	8b 45 08             	mov    0x8(%ebp),%eax
  800be6:	8a 00                	mov    (%eax),%al
  800be8:	84 c0                	test   %al,%al
  800bea:	74 0e                	je     800bfa <strncmp+0x2b>
  800bec:	8b 45 08             	mov    0x8(%ebp),%eax
  800bef:	8a 10                	mov    (%eax),%dl
  800bf1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf4:	8a 00                	mov    (%eax),%al
  800bf6:	38 c2                	cmp    %al,%dl
  800bf8:	74 da                	je     800bd4 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800bfa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bfe:	75 07                	jne    800c07 <strncmp+0x38>
		return 0;
  800c00:	b8 00 00 00 00       	mov    $0x0,%eax
  800c05:	eb 14                	jmp    800c1b <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c07:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0a:	8a 00                	mov    (%eax),%al
  800c0c:	0f b6 d0             	movzbl %al,%edx
  800c0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c12:	8a 00                	mov    (%eax),%al
  800c14:	0f b6 c0             	movzbl %al,%eax
  800c17:	29 c2                	sub    %eax,%edx
  800c19:	89 d0                	mov    %edx,%eax
}
  800c1b:	5d                   	pop    %ebp
  800c1c:	c3                   	ret    

00800c1d <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c1d:	55                   	push   %ebp
  800c1e:	89 e5                	mov    %esp,%ebp
  800c20:	83 ec 04             	sub    $0x4,%esp
  800c23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c26:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c29:	eb 12                	jmp    800c3d <strchr+0x20>
		if (*s == c)
  800c2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2e:	8a 00                	mov    (%eax),%al
  800c30:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c33:	75 05                	jne    800c3a <strchr+0x1d>
			return (char *) s;
  800c35:	8b 45 08             	mov    0x8(%ebp),%eax
  800c38:	eb 11                	jmp    800c4b <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c3a:	ff 45 08             	incl   0x8(%ebp)
  800c3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c40:	8a 00                	mov    (%eax),%al
  800c42:	84 c0                	test   %al,%al
  800c44:	75 e5                	jne    800c2b <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c46:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c4b:	c9                   	leave  
  800c4c:	c3                   	ret    

00800c4d <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c4d:	55                   	push   %ebp
  800c4e:	89 e5                	mov    %esp,%ebp
  800c50:	83 ec 04             	sub    $0x4,%esp
  800c53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c56:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c59:	eb 0d                	jmp    800c68 <strfind+0x1b>
		if (*s == c)
  800c5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5e:	8a 00                	mov    (%eax),%al
  800c60:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c63:	74 0e                	je     800c73 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c65:	ff 45 08             	incl   0x8(%ebp)
  800c68:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6b:	8a 00                	mov    (%eax),%al
  800c6d:	84 c0                	test   %al,%al
  800c6f:	75 ea                	jne    800c5b <strfind+0xe>
  800c71:	eb 01                	jmp    800c74 <strfind+0x27>
		if (*s == c)
			break;
  800c73:	90                   	nop
	return (char *) s;
  800c74:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c77:	c9                   	leave  
  800c78:	c3                   	ret    

00800c79 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800c79:	55                   	push   %ebp
  800c7a:	89 e5                	mov    %esp,%ebp
  800c7c:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800c7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c82:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800c85:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800c89:	76 63                	jbe    800cee <memset+0x75>
		uint64 data_block = c;
  800c8b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8e:	99                   	cltd   
  800c8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c92:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800c95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c98:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c9b:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800c9f:	c1 e0 08             	shl    $0x8,%eax
  800ca2:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ca5:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ca8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cae:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800cb2:	c1 e0 10             	shl    $0x10,%eax
  800cb5:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cb8:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800cbb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cbe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cc1:	89 c2                	mov    %eax,%edx
  800cc3:	b8 00 00 00 00       	mov    $0x0,%eax
  800cc8:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ccb:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800cce:	eb 18                	jmp    800ce8 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800cd0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800cd3:	8d 41 08             	lea    0x8(%ecx),%eax
  800cd6:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800cd9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cdc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cdf:	89 01                	mov    %eax,(%ecx)
  800ce1:	89 51 04             	mov    %edx,0x4(%ecx)
  800ce4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ce8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800cec:	77 e2                	ja     800cd0 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800cee:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cf2:	74 23                	je     800d17 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800cf4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800cf7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800cfa:	eb 0e                	jmp    800d0a <memset+0x91>
			*p8++ = (uint8)c;
  800cfc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800cff:	8d 50 01             	lea    0x1(%eax),%edx
  800d02:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d05:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d08:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d0a:	8b 45 10             	mov    0x10(%ebp),%eax
  800d0d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d10:	89 55 10             	mov    %edx,0x10(%ebp)
  800d13:	85 c0                	test   %eax,%eax
  800d15:	75 e5                	jne    800cfc <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d17:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d1a:	c9                   	leave  
  800d1b:	c3                   	ret    

00800d1c <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d1c:	55                   	push   %ebp
  800d1d:	89 e5                	mov    %esp,%ebp
  800d1f:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d25:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d28:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d2e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d32:	76 24                	jbe    800d58 <memcpy+0x3c>
		while(n >= 8){
  800d34:	eb 1c                	jmp    800d52 <memcpy+0x36>
			*d64 = *s64;
  800d36:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d39:	8b 50 04             	mov    0x4(%eax),%edx
  800d3c:	8b 00                	mov    (%eax),%eax
  800d3e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d41:	89 01                	mov    %eax,(%ecx)
  800d43:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d46:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d4a:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d4e:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d52:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d56:	77 de                	ja     800d36 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d58:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d5c:	74 31                	je     800d8f <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d5e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d61:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d64:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d67:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d6a:	eb 16                	jmp    800d82 <memcpy+0x66>
			*d8++ = *s8++;
  800d6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d6f:	8d 50 01             	lea    0x1(%eax),%edx
  800d72:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d75:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d78:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d7b:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800d7e:	8a 12                	mov    (%edx),%dl
  800d80:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800d82:	8b 45 10             	mov    0x10(%ebp),%eax
  800d85:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d88:	89 55 10             	mov    %edx,0x10(%ebp)
  800d8b:	85 c0                	test   %eax,%eax
  800d8d:	75 dd                	jne    800d6c <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800d8f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d92:	c9                   	leave  
  800d93:	c3                   	ret    

00800d94 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800d94:	55                   	push   %ebp
  800d95:	89 e5                	mov    %esp,%ebp
  800d97:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800d9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800da0:	8b 45 08             	mov    0x8(%ebp),%eax
  800da3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800da6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800da9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800dac:	73 50                	jae    800dfe <memmove+0x6a>
  800dae:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800db1:	8b 45 10             	mov    0x10(%ebp),%eax
  800db4:	01 d0                	add    %edx,%eax
  800db6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800db9:	76 43                	jbe    800dfe <memmove+0x6a>
		s += n;
  800dbb:	8b 45 10             	mov    0x10(%ebp),%eax
  800dbe:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800dc1:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc4:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800dc7:	eb 10                	jmp    800dd9 <memmove+0x45>
			*--d = *--s;
  800dc9:	ff 4d f8             	decl   -0x8(%ebp)
  800dcc:	ff 4d fc             	decl   -0x4(%ebp)
  800dcf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd2:	8a 10                	mov    (%eax),%dl
  800dd4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dd7:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800dd9:	8b 45 10             	mov    0x10(%ebp),%eax
  800ddc:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ddf:	89 55 10             	mov    %edx,0x10(%ebp)
  800de2:	85 c0                	test   %eax,%eax
  800de4:	75 e3                	jne    800dc9 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800de6:	eb 23                	jmp    800e0b <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800de8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800deb:	8d 50 01             	lea    0x1(%eax),%edx
  800dee:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800df1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800df4:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df7:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800dfa:	8a 12                	mov    (%edx),%dl
  800dfc:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800dfe:	8b 45 10             	mov    0x10(%ebp),%eax
  800e01:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e04:	89 55 10             	mov    %edx,0x10(%ebp)
  800e07:	85 c0                	test   %eax,%eax
  800e09:	75 dd                	jne    800de8 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e0b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e0e:	c9                   	leave  
  800e0f:	c3                   	ret    

00800e10 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e10:	55                   	push   %ebp
  800e11:	89 e5                	mov    %esp,%ebp
  800e13:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e16:	8b 45 08             	mov    0x8(%ebp),%eax
  800e19:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1f:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e22:	eb 2a                	jmp    800e4e <memcmp+0x3e>
		if (*s1 != *s2)
  800e24:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e27:	8a 10                	mov    (%eax),%dl
  800e29:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e2c:	8a 00                	mov    (%eax),%al
  800e2e:	38 c2                	cmp    %al,%dl
  800e30:	74 16                	je     800e48 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e32:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e35:	8a 00                	mov    (%eax),%al
  800e37:	0f b6 d0             	movzbl %al,%edx
  800e3a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e3d:	8a 00                	mov    (%eax),%al
  800e3f:	0f b6 c0             	movzbl %al,%eax
  800e42:	29 c2                	sub    %eax,%edx
  800e44:	89 d0                	mov    %edx,%eax
  800e46:	eb 18                	jmp    800e60 <memcmp+0x50>
		s1++, s2++;
  800e48:	ff 45 fc             	incl   -0x4(%ebp)
  800e4b:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e4e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e51:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e54:	89 55 10             	mov    %edx,0x10(%ebp)
  800e57:	85 c0                	test   %eax,%eax
  800e59:	75 c9                	jne    800e24 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e5b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e60:	c9                   	leave  
  800e61:	c3                   	ret    

00800e62 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e62:	55                   	push   %ebp
  800e63:	89 e5                	mov    %esp,%ebp
  800e65:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e68:	8b 55 08             	mov    0x8(%ebp),%edx
  800e6b:	8b 45 10             	mov    0x10(%ebp),%eax
  800e6e:	01 d0                	add    %edx,%eax
  800e70:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e73:	eb 15                	jmp    800e8a <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e75:	8b 45 08             	mov    0x8(%ebp),%eax
  800e78:	8a 00                	mov    (%eax),%al
  800e7a:	0f b6 d0             	movzbl %al,%edx
  800e7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e80:	0f b6 c0             	movzbl %al,%eax
  800e83:	39 c2                	cmp    %eax,%edx
  800e85:	74 0d                	je     800e94 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800e87:	ff 45 08             	incl   0x8(%ebp)
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800e90:	72 e3                	jb     800e75 <memfind+0x13>
  800e92:	eb 01                	jmp    800e95 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800e94:	90                   	nop
	return (void *) s;
  800e95:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e98:	c9                   	leave  
  800e99:	c3                   	ret    

00800e9a <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800e9a:	55                   	push   %ebp
  800e9b:	89 e5                	mov    %esp,%ebp
  800e9d:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800ea0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800ea7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eae:	eb 03                	jmp    800eb3 <strtol+0x19>
		s++;
  800eb0:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb6:	8a 00                	mov    (%eax),%al
  800eb8:	3c 20                	cmp    $0x20,%al
  800eba:	74 f4                	je     800eb0 <strtol+0x16>
  800ebc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebf:	8a 00                	mov    (%eax),%al
  800ec1:	3c 09                	cmp    $0x9,%al
  800ec3:	74 eb                	je     800eb0 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800ec5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec8:	8a 00                	mov    (%eax),%al
  800eca:	3c 2b                	cmp    $0x2b,%al
  800ecc:	75 05                	jne    800ed3 <strtol+0x39>
		s++;
  800ece:	ff 45 08             	incl   0x8(%ebp)
  800ed1:	eb 13                	jmp    800ee6 <strtol+0x4c>
	else if (*s == '-')
  800ed3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed6:	8a 00                	mov    (%eax),%al
  800ed8:	3c 2d                	cmp    $0x2d,%al
  800eda:	75 0a                	jne    800ee6 <strtol+0x4c>
		s++, neg = 1;
  800edc:	ff 45 08             	incl   0x8(%ebp)
  800edf:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800ee6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eea:	74 06                	je     800ef2 <strtol+0x58>
  800eec:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800ef0:	75 20                	jne    800f12 <strtol+0x78>
  800ef2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef5:	8a 00                	mov    (%eax),%al
  800ef7:	3c 30                	cmp    $0x30,%al
  800ef9:	75 17                	jne    800f12 <strtol+0x78>
  800efb:	8b 45 08             	mov    0x8(%ebp),%eax
  800efe:	40                   	inc    %eax
  800eff:	8a 00                	mov    (%eax),%al
  800f01:	3c 78                	cmp    $0x78,%al
  800f03:	75 0d                	jne    800f12 <strtol+0x78>
		s += 2, base = 16;
  800f05:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f09:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f10:	eb 28                	jmp    800f3a <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f12:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f16:	75 15                	jne    800f2d <strtol+0x93>
  800f18:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1b:	8a 00                	mov    (%eax),%al
  800f1d:	3c 30                	cmp    $0x30,%al
  800f1f:	75 0c                	jne    800f2d <strtol+0x93>
		s++, base = 8;
  800f21:	ff 45 08             	incl   0x8(%ebp)
  800f24:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f2b:	eb 0d                	jmp    800f3a <strtol+0xa0>
	else if (base == 0)
  800f2d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f31:	75 07                	jne    800f3a <strtol+0xa0>
		base = 10;
  800f33:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3d:	8a 00                	mov    (%eax),%al
  800f3f:	3c 2f                	cmp    $0x2f,%al
  800f41:	7e 19                	jle    800f5c <strtol+0xc2>
  800f43:	8b 45 08             	mov    0x8(%ebp),%eax
  800f46:	8a 00                	mov    (%eax),%al
  800f48:	3c 39                	cmp    $0x39,%al
  800f4a:	7f 10                	jg     800f5c <strtol+0xc2>
			dig = *s - '0';
  800f4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4f:	8a 00                	mov    (%eax),%al
  800f51:	0f be c0             	movsbl %al,%eax
  800f54:	83 e8 30             	sub    $0x30,%eax
  800f57:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f5a:	eb 42                	jmp    800f9e <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5f:	8a 00                	mov    (%eax),%al
  800f61:	3c 60                	cmp    $0x60,%al
  800f63:	7e 19                	jle    800f7e <strtol+0xe4>
  800f65:	8b 45 08             	mov    0x8(%ebp),%eax
  800f68:	8a 00                	mov    (%eax),%al
  800f6a:	3c 7a                	cmp    $0x7a,%al
  800f6c:	7f 10                	jg     800f7e <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f71:	8a 00                	mov    (%eax),%al
  800f73:	0f be c0             	movsbl %al,%eax
  800f76:	83 e8 57             	sub    $0x57,%eax
  800f79:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f7c:	eb 20                	jmp    800f9e <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800f7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f81:	8a 00                	mov    (%eax),%al
  800f83:	3c 40                	cmp    $0x40,%al
  800f85:	7e 39                	jle    800fc0 <strtol+0x126>
  800f87:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8a:	8a 00                	mov    (%eax),%al
  800f8c:	3c 5a                	cmp    $0x5a,%al
  800f8e:	7f 30                	jg     800fc0 <strtol+0x126>
			dig = *s - 'A' + 10;
  800f90:	8b 45 08             	mov    0x8(%ebp),%eax
  800f93:	8a 00                	mov    (%eax),%al
  800f95:	0f be c0             	movsbl %al,%eax
  800f98:	83 e8 37             	sub    $0x37,%eax
  800f9b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800f9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fa1:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fa4:	7d 19                	jge    800fbf <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800fa6:	ff 45 08             	incl   0x8(%ebp)
  800fa9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fac:	0f af 45 10          	imul   0x10(%ebp),%eax
  800fb0:	89 c2                	mov    %eax,%edx
  800fb2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fb5:	01 d0                	add    %edx,%eax
  800fb7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800fba:	e9 7b ff ff ff       	jmp    800f3a <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800fbf:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fc0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fc4:	74 08                	je     800fce <strtol+0x134>
		*endptr = (char *) s;
  800fc6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc9:	8b 55 08             	mov    0x8(%ebp),%edx
  800fcc:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800fce:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800fd2:	74 07                	je     800fdb <strtol+0x141>
  800fd4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd7:	f7 d8                	neg    %eax
  800fd9:	eb 03                	jmp    800fde <strtol+0x144>
  800fdb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fde:	c9                   	leave  
  800fdf:	c3                   	ret    

00800fe0 <ltostr>:

void
ltostr(long value, char *str)
{
  800fe0:	55                   	push   %ebp
  800fe1:	89 e5                	mov    %esp,%ebp
  800fe3:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800fe6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  800fed:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  800ff4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ff8:	79 13                	jns    80100d <ltostr+0x2d>
	{
		neg = 1;
  800ffa:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801001:	8b 45 0c             	mov    0xc(%ebp),%eax
  801004:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801007:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80100a:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80100d:	8b 45 08             	mov    0x8(%ebp),%eax
  801010:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801015:	99                   	cltd   
  801016:	f7 f9                	idiv   %ecx
  801018:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80101b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101e:	8d 50 01             	lea    0x1(%eax),%edx
  801021:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801024:	89 c2                	mov    %eax,%edx
  801026:	8b 45 0c             	mov    0xc(%ebp),%eax
  801029:	01 d0                	add    %edx,%eax
  80102b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80102e:	83 c2 30             	add    $0x30,%edx
  801031:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801033:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801036:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80103b:	f7 e9                	imul   %ecx
  80103d:	c1 fa 02             	sar    $0x2,%edx
  801040:	89 c8                	mov    %ecx,%eax
  801042:	c1 f8 1f             	sar    $0x1f,%eax
  801045:	29 c2                	sub    %eax,%edx
  801047:	89 d0                	mov    %edx,%eax
  801049:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80104c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801050:	75 bb                	jne    80100d <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801052:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801059:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105c:	48                   	dec    %eax
  80105d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801060:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801064:	74 3d                	je     8010a3 <ltostr+0xc3>
		start = 1 ;
  801066:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80106d:	eb 34                	jmp    8010a3 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80106f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801072:	8b 45 0c             	mov    0xc(%ebp),%eax
  801075:	01 d0                	add    %edx,%eax
  801077:	8a 00                	mov    (%eax),%al
  801079:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80107c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801082:	01 c2                	add    %eax,%edx
  801084:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801087:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108a:	01 c8                	add    %ecx,%eax
  80108c:	8a 00                	mov    (%eax),%al
  80108e:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801090:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801093:	8b 45 0c             	mov    0xc(%ebp),%eax
  801096:	01 c2                	add    %eax,%edx
  801098:	8a 45 eb             	mov    -0x15(%ebp),%al
  80109b:	88 02                	mov    %al,(%edx)
		start++ ;
  80109d:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8010a0:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010a6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010a9:	7c c4                	jl     80106f <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010ab:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8010ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b1:	01 d0                	add    %edx,%eax
  8010b3:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8010b6:	90                   	nop
  8010b7:	c9                   	leave  
  8010b8:	c3                   	ret    

008010b9 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010b9:	55                   	push   %ebp
  8010ba:	89 e5                	mov    %esp,%ebp
  8010bc:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010bf:	ff 75 08             	pushl  0x8(%ebp)
  8010c2:	e8 c4 f9 ff ff       	call   800a8b <strlen>
  8010c7:	83 c4 04             	add    $0x4,%esp
  8010ca:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010cd:	ff 75 0c             	pushl  0xc(%ebp)
  8010d0:	e8 b6 f9 ff ff       	call   800a8b <strlen>
  8010d5:	83 c4 04             	add    $0x4,%esp
  8010d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8010db:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8010e2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8010e9:	eb 17                	jmp    801102 <strcconcat+0x49>
		final[s] = str1[s] ;
  8010eb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f1:	01 c2                	add    %eax,%edx
  8010f3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f9:	01 c8                	add    %ecx,%eax
  8010fb:	8a 00                	mov    (%eax),%al
  8010fd:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8010ff:	ff 45 fc             	incl   -0x4(%ebp)
  801102:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801105:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801108:	7c e1                	jl     8010eb <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80110a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801111:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801118:	eb 1f                	jmp    801139 <strcconcat+0x80>
		final[s++] = str2[i] ;
  80111a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80111d:	8d 50 01             	lea    0x1(%eax),%edx
  801120:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801123:	89 c2                	mov    %eax,%edx
  801125:	8b 45 10             	mov    0x10(%ebp),%eax
  801128:	01 c2                	add    %eax,%edx
  80112a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80112d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801130:	01 c8                	add    %ecx,%eax
  801132:	8a 00                	mov    (%eax),%al
  801134:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801136:	ff 45 f8             	incl   -0x8(%ebp)
  801139:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80113f:	7c d9                	jl     80111a <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801141:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801144:	8b 45 10             	mov    0x10(%ebp),%eax
  801147:	01 d0                	add    %edx,%eax
  801149:	c6 00 00             	movb   $0x0,(%eax)
}
  80114c:	90                   	nop
  80114d:	c9                   	leave  
  80114e:	c3                   	ret    

0080114f <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80114f:	55                   	push   %ebp
  801150:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801152:	8b 45 14             	mov    0x14(%ebp),%eax
  801155:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80115b:	8b 45 14             	mov    0x14(%ebp),%eax
  80115e:	8b 00                	mov    (%eax),%eax
  801160:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801167:	8b 45 10             	mov    0x10(%ebp),%eax
  80116a:	01 d0                	add    %edx,%eax
  80116c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801172:	eb 0c                	jmp    801180 <strsplit+0x31>
			*string++ = 0;
  801174:	8b 45 08             	mov    0x8(%ebp),%eax
  801177:	8d 50 01             	lea    0x1(%eax),%edx
  80117a:	89 55 08             	mov    %edx,0x8(%ebp)
  80117d:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801180:	8b 45 08             	mov    0x8(%ebp),%eax
  801183:	8a 00                	mov    (%eax),%al
  801185:	84 c0                	test   %al,%al
  801187:	74 18                	je     8011a1 <strsplit+0x52>
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	8a 00                	mov    (%eax),%al
  80118e:	0f be c0             	movsbl %al,%eax
  801191:	50                   	push   %eax
  801192:	ff 75 0c             	pushl  0xc(%ebp)
  801195:	e8 83 fa ff ff       	call   800c1d <strchr>
  80119a:	83 c4 08             	add    $0x8,%esp
  80119d:	85 c0                	test   %eax,%eax
  80119f:	75 d3                	jne    801174 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a4:	8a 00                	mov    (%eax),%al
  8011a6:	84 c0                	test   %al,%al
  8011a8:	74 5a                	je     801204 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011aa:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ad:	8b 00                	mov    (%eax),%eax
  8011af:	83 f8 0f             	cmp    $0xf,%eax
  8011b2:	75 07                	jne    8011bb <strsplit+0x6c>
		{
			return 0;
  8011b4:	b8 00 00 00 00       	mov    $0x0,%eax
  8011b9:	eb 66                	jmp    801221 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8011bb:	8b 45 14             	mov    0x14(%ebp),%eax
  8011be:	8b 00                	mov    (%eax),%eax
  8011c0:	8d 48 01             	lea    0x1(%eax),%ecx
  8011c3:	8b 55 14             	mov    0x14(%ebp),%edx
  8011c6:	89 0a                	mov    %ecx,(%edx)
  8011c8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d2:	01 c2                	add    %eax,%edx
  8011d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d7:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011d9:	eb 03                	jmp    8011de <strsplit+0x8f>
			string++;
  8011db:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011de:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e1:	8a 00                	mov    (%eax),%al
  8011e3:	84 c0                	test   %al,%al
  8011e5:	74 8b                	je     801172 <strsplit+0x23>
  8011e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ea:	8a 00                	mov    (%eax),%al
  8011ec:	0f be c0             	movsbl %al,%eax
  8011ef:	50                   	push   %eax
  8011f0:	ff 75 0c             	pushl  0xc(%ebp)
  8011f3:	e8 25 fa ff ff       	call   800c1d <strchr>
  8011f8:	83 c4 08             	add    $0x8,%esp
  8011fb:	85 c0                	test   %eax,%eax
  8011fd:	74 dc                	je     8011db <strsplit+0x8c>
			string++;
	}
  8011ff:	e9 6e ff ff ff       	jmp    801172 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801204:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801205:	8b 45 14             	mov    0x14(%ebp),%eax
  801208:	8b 00                	mov    (%eax),%eax
  80120a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801211:	8b 45 10             	mov    0x10(%ebp),%eax
  801214:	01 d0                	add    %edx,%eax
  801216:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80121c:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801221:	c9                   	leave  
  801222:	c3                   	ret    

00801223 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801223:	55                   	push   %ebp
  801224:	89 e5                	mov    %esp,%ebp
  801226:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801229:	8b 45 08             	mov    0x8(%ebp),%eax
  80122c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80122f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801236:	eb 4a                	jmp    801282 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801238:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80123b:	8b 45 08             	mov    0x8(%ebp),%eax
  80123e:	01 c2                	add    %eax,%edx
  801240:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801243:	8b 45 0c             	mov    0xc(%ebp),%eax
  801246:	01 c8                	add    %ecx,%eax
  801248:	8a 00                	mov    (%eax),%al
  80124a:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80124c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80124f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801252:	01 d0                	add    %edx,%eax
  801254:	8a 00                	mov    (%eax),%al
  801256:	3c 40                	cmp    $0x40,%al
  801258:	7e 25                	jle    80127f <str2lower+0x5c>
  80125a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80125d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801260:	01 d0                	add    %edx,%eax
  801262:	8a 00                	mov    (%eax),%al
  801264:	3c 5a                	cmp    $0x5a,%al
  801266:	7f 17                	jg     80127f <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801268:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80126b:	8b 45 08             	mov    0x8(%ebp),%eax
  80126e:	01 d0                	add    %edx,%eax
  801270:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801273:	8b 55 08             	mov    0x8(%ebp),%edx
  801276:	01 ca                	add    %ecx,%edx
  801278:	8a 12                	mov    (%edx),%dl
  80127a:	83 c2 20             	add    $0x20,%edx
  80127d:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80127f:	ff 45 fc             	incl   -0x4(%ebp)
  801282:	ff 75 0c             	pushl  0xc(%ebp)
  801285:	e8 01 f8 ff ff       	call   800a8b <strlen>
  80128a:	83 c4 04             	add    $0x4,%esp
  80128d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801290:	7f a6                	jg     801238 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801292:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801295:	c9                   	leave  
  801296:	c3                   	ret    

00801297 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801297:	55                   	push   %ebp
  801298:	89 e5                	mov    %esp,%ebp
  80129a:	57                   	push   %edi
  80129b:	56                   	push   %esi
  80129c:	53                   	push   %ebx
  80129d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8012a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012a9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8012ac:	8b 7d 18             	mov    0x18(%ebp),%edi
  8012af:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8012b2:	cd 30                	int    $0x30
  8012b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8012b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012ba:	83 c4 10             	add    $0x10,%esp
  8012bd:	5b                   	pop    %ebx
  8012be:	5e                   	pop    %esi
  8012bf:	5f                   	pop    %edi
  8012c0:	5d                   	pop    %ebp
  8012c1:	c3                   	ret    

008012c2 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012c2:	55                   	push   %ebp
  8012c3:	89 e5                	mov    %esp,%ebp
  8012c5:	83 ec 04             	sub    $0x4,%esp
  8012c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8012cb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012ce:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012d1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d8:	6a 00                	push   $0x0
  8012da:	51                   	push   %ecx
  8012db:	52                   	push   %edx
  8012dc:	ff 75 0c             	pushl  0xc(%ebp)
  8012df:	50                   	push   %eax
  8012e0:	6a 00                	push   $0x0
  8012e2:	e8 b0 ff ff ff       	call   801297 <syscall>
  8012e7:	83 c4 18             	add    $0x18,%esp
}
  8012ea:	90                   	nop
  8012eb:	c9                   	leave  
  8012ec:	c3                   	ret    

008012ed <sys_cgetc>:

int
sys_cgetc(void)
{
  8012ed:	55                   	push   %ebp
  8012ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8012f0:	6a 00                	push   $0x0
  8012f2:	6a 00                	push   $0x0
  8012f4:	6a 00                	push   $0x0
  8012f6:	6a 00                	push   $0x0
  8012f8:	6a 00                	push   $0x0
  8012fa:	6a 02                	push   $0x2
  8012fc:	e8 96 ff ff ff       	call   801297 <syscall>
  801301:	83 c4 18             	add    $0x18,%esp
}
  801304:	c9                   	leave  
  801305:	c3                   	ret    

00801306 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801306:	55                   	push   %ebp
  801307:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801309:	6a 00                	push   $0x0
  80130b:	6a 00                	push   $0x0
  80130d:	6a 00                	push   $0x0
  80130f:	6a 00                	push   $0x0
  801311:	6a 00                	push   $0x0
  801313:	6a 03                	push   $0x3
  801315:	e8 7d ff ff ff       	call   801297 <syscall>
  80131a:	83 c4 18             	add    $0x18,%esp
}
  80131d:	90                   	nop
  80131e:	c9                   	leave  
  80131f:	c3                   	ret    

00801320 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801320:	55                   	push   %ebp
  801321:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801323:	6a 00                	push   $0x0
  801325:	6a 00                	push   $0x0
  801327:	6a 00                	push   $0x0
  801329:	6a 00                	push   $0x0
  80132b:	6a 00                	push   $0x0
  80132d:	6a 04                	push   $0x4
  80132f:	e8 63 ff ff ff       	call   801297 <syscall>
  801334:	83 c4 18             	add    $0x18,%esp
}
  801337:	90                   	nop
  801338:	c9                   	leave  
  801339:	c3                   	ret    

0080133a <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80133a:	55                   	push   %ebp
  80133b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80133d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801340:	8b 45 08             	mov    0x8(%ebp),%eax
  801343:	6a 00                	push   $0x0
  801345:	6a 00                	push   $0x0
  801347:	6a 00                	push   $0x0
  801349:	52                   	push   %edx
  80134a:	50                   	push   %eax
  80134b:	6a 08                	push   $0x8
  80134d:	e8 45 ff ff ff       	call   801297 <syscall>
  801352:	83 c4 18             	add    $0x18,%esp
}
  801355:	c9                   	leave  
  801356:	c3                   	ret    

00801357 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801357:	55                   	push   %ebp
  801358:	89 e5                	mov    %esp,%ebp
  80135a:	56                   	push   %esi
  80135b:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80135c:	8b 75 18             	mov    0x18(%ebp),%esi
  80135f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801362:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801365:	8b 55 0c             	mov    0xc(%ebp),%edx
  801368:	8b 45 08             	mov    0x8(%ebp),%eax
  80136b:	56                   	push   %esi
  80136c:	53                   	push   %ebx
  80136d:	51                   	push   %ecx
  80136e:	52                   	push   %edx
  80136f:	50                   	push   %eax
  801370:	6a 09                	push   $0x9
  801372:	e8 20 ff ff ff       	call   801297 <syscall>
  801377:	83 c4 18             	add    $0x18,%esp
}
  80137a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80137d:	5b                   	pop    %ebx
  80137e:	5e                   	pop    %esi
  80137f:	5d                   	pop    %ebp
  801380:	c3                   	ret    

00801381 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801381:	55                   	push   %ebp
  801382:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801384:	6a 00                	push   $0x0
  801386:	6a 00                	push   $0x0
  801388:	6a 00                	push   $0x0
  80138a:	6a 00                	push   $0x0
  80138c:	ff 75 08             	pushl  0x8(%ebp)
  80138f:	6a 0a                	push   $0xa
  801391:	e8 01 ff ff ff       	call   801297 <syscall>
  801396:	83 c4 18             	add    $0x18,%esp
}
  801399:	c9                   	leave  
  80139a:	c3                   	ret    

0080139b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80139b:	55                   	push   %ebp
  80139c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80139e:	6a 00                	push   $0x0
  8013a0:	6a 00                	push   $0x0
  8013a2:	6a 00                	push   $0x0
  8013a4:	ff 75 0c             	pushl  0xc(%ebp)
  8013a7:	ff 75 08             	pushl  0x8(%ebp)
  8013aa:	6a 0b                	push   $0xb
  8013ac:	e8 e6 fe ff ff       	call   801297 <syscall>
  8013b1:	83 c4 18             	add    $0x18,%esp
}
  8013b4:	c9                   	leave  
  8013b5:	c3                   	ret    

008013b6 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8013b6:	55                   	push   %ebp
  8013b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013b9:	6a 00                	push   $0x0
  8013bb:	6a 00                	push   $0x0
  8013bd:	6a 00                	push   $0x0
  8013bf:	6a 00                	push   $0x0
  8013c1:	6a 00                	push   $0x0
  8013c3:	6a 0c                	push   $0xc
  8013c5:	e8 cd fe ff ff       	call   801297 <syscall>
  8013ca:	83 c4 18             	add    $0x18,%esp
}
  8013cd:	c9                   	leave  
  8013ce:	c3                   	ret    

008013cf <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013cf:	55                   	push   %ebp
  8013d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013d2:	6a 00                	push   $0x0
  8013d4:	6a 00                	push   $0x0
  8013d6:	6a 00                	push   $0x0
  8013d8:	6a 00                	push   $0x0
  8013da:	6a 00                	push   $0x0
  8013dc:	6a 0d                	push   $0xd
  8013de:	e8 b4 fe ff ff       	call   801297 <syscall>
  8013e3:	83 c4 18             	add    $0x18,%esp
}
  8013e6:	c9                   	leave  
  8013e7:	c3                   	ret    

008013e8 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8013e8:	55                   	push   %ebp
  8013e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8013eb:	6a 00                	push   $0x0
  8013ed:	6a 00                	push   $0x0
  8013ef:	6a 00                	push   $0x0
  8013f1:	6a 00                	push   $0x0
  8013f3:	6a 00                	push   $0x0
  8013f5:	6a 0e                	push   $0xe
  8013f7:	e8 9b fe ff ff       	call   801297 <syscall>
  8013fc:	83 c4 18             	add    $0x18,%esp
}
  8013ff:	c9                   	leave  
  801400:	c3                   	ret    

00801401 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801401:	55                   	push   %ebp
  801402:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801404:	6a 00                	push   $0x0
  801406:	6a 00                	push   $0x0
  801408:	6a 00                	push   $0x0
  80140a:	6a 00                	push   $0x0
  80140c:	6a 00                	push   $0x0
  80140e:	6a 0f                	push   $0xf
  801410:	e8 82 fe ff ff       	call   801297 <syscall>
  801415:	83 c4 18             	add    $0x18,%esp
}
  801418:	c9                   	leave  
  801419:	c3                   	ret    

0080141a <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80141a:	55                   	push   %ebp
  80141b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80141d:	6a 00                	push   $0x0
  80141f:	6a 00                	push   $0x0
  801421:	6a 00                	push   $0x0
  801423:	6a 00                	push   $0x0
  801425:	ff 75 08             	pushl  0x8(%ebp)
  801428:	6a 10                	push   $0x10
  80142a:	e8 68 fe ff ff       	call   801297 <syscall>
  80142f:	83 c4 18             	add    $0x18,%esp
}
  801432:	c9                   	leave  
  801433:	c3                   	ret    

00801434 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801434:	55                   	push   %ebp
  801435:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801437:	6a 00                	push   $0x0
  801439:	6a 00                	push   $0x0
  80143b:	6a 00                	push   $0x0
  80143d:	6a 00                	push   $0x0
  80143f:	6a 00                	push   $0x0
  801441:	6a 11                	push   $0x11
  801443:	e8 4f fe ff ff       	call   801297 <syscall>
  801448:	83 c4 18             	add    $0x18,%esp
}
  80144b:	90                   	nop
  80144c:	c9                   	leave  
  80144d:	c3                   	ret    

0080144e <sys_cputc>:

void
sys_cputc(const char c)
{
  80144e:	55                   	push   %ebp
  80144f:	89 e5                	mov    %esp,%ebp
  801451:	83 ec 04             	sub    $0x4,%esp
  801454:	8b 45 08             	mov    0x8(%ebp),%eax
  801457:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80145a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80145e:	6a 00                	push   $0x0
  801460:	6a 00                	push   $0x0
  801462:	6a 00                	push   $0x0
  801464:	6a 00                	push   $0x0
  801466:	50                   	push   %eax
  801467:	6a 01                	push   $0x1
  801469:	e8 29 fe ff ff       	call   801297 <syscall>
  80146e:	83 c4 18             	add    $0x18,%esp
}
  801471:	90                   	nop
  801472:	c9                   	leave  
  801473:	c3                   	ret    

00801474 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801474:	55                   	push   %ebp
  801475:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801477:	6a 00                	push   $0x0
  801479:	6a 00                	push   $0x0
  80147b:	6a 00                	push   $0x0
  80147d:	6a 00                	push   $0x0
  80147f:	6a 00                	push   $0x0
  801481:	6a 14                	push   $0x14
  801483:	e8 0f fe ff ff       	call   801297 <syscall>
  801488:	83 c4 18             	add    $0x18,%esp
}
  80148b:	90                   	nop
  80148c:	c9                   	leave  
  80148d:	c3                   	ret    

0080148e <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80148e:	55                   	push   %ebp
  80148f:	89 e5                	mov    %esp,%ebp
  801491:	83 ec 04             	sub    $0x4,%esp
  801494:	8b 45 10             	mov    0x10(%ebp),%eax
  801497:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80149a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80149d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a4:	6a 00                	push   $0x0
  8014a6:	51                   	push   %ecx
  8014a7:	52                   	push   %edx
  8014a8:	ff 75 0c             	pushl  0xc(%ebp)
  8014ab:	50                   	push   %eax
  8014ac:	6a 15                	push   $0x15
  8014ae:	e8 e4 fd ff ff       	call   801297 <syscall>
  8014b3:	83 c4 18             	add    $0x18,%esp
}
  8014b6:	c9                   	leave  
  8014b7:	c3                   	ret    

008014b8 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014b8:	55                   	push   %ebp
  8014b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8014bb:	8b 55 10             	mov    0x10(%ebp),%edx
  8014be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c1:	6a 00                	push   $0x0
  8014c3:	6a 00                	push   $0x0
  8014c5:	52                   	push   %edx
  8014c6:	50                   	push   %eax
  8014c7:	ff 75 08             	pushl  0x8(%ebp)
  8014ca:	6a 16                	push   $0x16
  8014cc:	e8 c6 fd ff ff       	call   801297 <syscall>
  8014d1:	83 c4 18             	add    $0x18,%esp
}
  8014d4:	c9                   	leave  
  8014d5:	c3                   	ret    

008014d6 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8014d6:	55                   	push   %ebp
  8014d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014df:	6a 00                	push   $0x0
  8014e1:	6a 00                	push   $0x0
  8014e3:	6a 00                	push   $0x0
  8014e5:	52                   	push   %edx
  8014e6:	50                   	push   %eax
  8014e7:	6a 17                	push   $0x17
  8014e9:	e8 a9 fd ff ff       	call   801297 <syscall>
  8014ee:	83 c4 18             	add    $0x18,%esp
}
  8014f1:	c9                   	leave  
  8014f2:	c3                   	ret    

008014f3 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8014f3:	55                   	push   %ebp
  8014f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014f6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fc:	6a 00                	push   $0x0
  8014fe:	6a 00                	push   $0x0
  801500:	6a 00                	push   $0x0
  801502:	52                   	push   %edx
  801503:	50                   	push   %eax
  801504:	6a 18                	push   $0x18
  801506:	e8 8c fd ff ff       	call   801297 <syscall>
  80150b:	83 c4 18             	add    $0x18,%esp
}
  80150e:	c9                   	leave  
  80150f:	c3                   	ret    

00801510 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801510:	55                   	push   %ebp
  801511:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801513:	8b 45 08             	mov    0x8(%ebp),%eax
  801516:	6a 00                	push   $0x0
  801518:	ff 75 14             	pushl  0x14(%ebp)
  80151b:	ff 75 10             	pushl  0x10(%ebp)
  80151e:	ff 75 0c             	pushl  0xc(%ebp)
  801521:	50                   	push   %eax
  801522:	6a 19                	push   $0x19
  801524:	e8 6e fd ff ff       	call   801297 <syscall>
  801529:	83 c4 18             	add    $0x18,%esp
}
  80152c:	c9                   	leave  
  80152d:	c3                   	ret    

0080152e <sys_run_env>:

void sys_run_env(int32 envId)
{
  80152e:	55                   	push   %ebp
  80152f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801531:	8b 45 08             	mov    0x8(%ebp),%eax
  801534:	6a 00                	push   $0x0
  801536:	6a 00                	push   $0x0
  801538:	6a 00                	push   $0x0
  80153a:	6a 00                	push   $0x0
  80153c:	50                   	push   %eax
  80153d:	6a 1a                	push   $0x1a
  80153f:	e8 53 fd ff ff       	call   801297 <syscall>
  801544:	83 c4 18             	add    $0x18,%esp
}
  801547:	90                   	nop
  801548:	c9                   	leave  
  801549:	c3                   	ret    

0080154a <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80154a:	55                   	push   %ebp
  80154b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80154d:	8b 45 08             	mov    0x8(%ebp),%eax
  801550:	6a 00                	push   $0x0
  801552:	6a 00                	push   $0x0
  801554:	6a 00                	push   $0x0
  801556:	6a 00                	push   $0x0
  801558:	50                   	push   %eax
  801559:	6a 1b                	push   $0x1b
  80155b:	e8 37 fd ff ff       	call   801297 <syscall>
  801560:	83 c4 18             	add    $0x18,%esp
}
  801563:	c9                   	leave  
  801564:	c3                   	ret    

00801565 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801565:	55                   	push   %ebp
  801566:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801568:	6a 00                	push   $0x0
  80156a:	6a 00                	push   $0x0
  80156c:	6a 00                	push   $0x0
  80156e:	6a 00                	push   $0x0
  801570:	6a 00                	push   $0x0
  801572:	6a 05                	push   $0x5
  801574:	e8 1e fd ff ff       	call   801297 <syscall>
  801579:	83 c4 18             	add    $0x18,%esp
}
  80157c:	c9                   	leave  
  80157d:	c3                   	ret    

0080157e <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80157e:	55                   	push   %ebp
  80157f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801581:	6a 00                	push   $0x0
  801583:	6a 00                	push   $0x0
  801585:	6a 00                	push   $0x0
  801587:	6a 00                	push   $0x0
  801589:	6a 00                	push   $0x0
  80158b:	6a 06                	push   $0x6
  80158d:	e8 05 fd ff ff       	call   801297 <syscall>
  801592:	83 c4 18             	add    $0x18,%esp
}
  801595:	c9                   	leave  
  801596:	c3                   	ret    

00801597 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801597:	55                   	push   %ebp
  801598:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80159a:	6a 00                	push   $0x0
  80159c:	6a 00                	push   $0x0
  80159e:	6a 00                	push   $0x0
  8015a0:	6a 00                	push   $0x0
  8015a2:	6a 00                	push   $0x0
  8015a4:	6a 07                	push   $0x7
  8015a6:	e8 ec fc ff ff       	call   801297 <syscall>
  8015ab:	83 c4 18             	add    $0x18,%esp
}
  8015ae:	c9                   	leave  
  8015af:	c3                   	ret    

008015b0 <sys_exit_env>:


void sys_exit_env(void)
{
  8015b0:	55                   	push   %ebp
  8015b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8015b3:	6a 00                	push   $0x0
  8015b5:	6a 00                	push   $0x0
  8015b7:	6a 00                	push   $0x0
  8015b9:	6a 00                	push   $0x0
  8015bb:	6a 00                	push   $0x0
  8015bd:	6a 1c                	push   $0x1c
  8015bf:	e8 d3 fc ff ff       	call   801297 <syscall>
  8015c4:	83 c4 18             	add    $0x18,%esp
}
  8015c7:	90                   	nop
  8015c8:	c9                   	leave  
  8015c9:	c3                   	ret    

008015ca <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015ca:	55                   	push   %ebp
  8015cb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015cd:	6a 00                	push   $0x0
  8015cf:	6a 00                	push   $0x0
  8015d1:	ff 75 10             	pushl  0x10(%ebp)
  8015d4:	ff 75 0c             	pushl  0xc(%ebp)
  8015d7:	ff 75 08             	pushl  0x8(%ebp)
  8015da:	6a 13                	push   $0x13
  8015dc:	e8 b6 fc ff ff       	call   801297 <syscall>
  8015e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8015e4:	90                   	nop
}
  8015e5:	c9                   	leave  
  8015e6:	c3                   	ret    

008015e7 <sys_rcr2>:
uint32 sys_rcr2()
{
  8015e7:	55                   	push   %ebp
  8015e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8015ea:	6a 00                	push   $0x0
  8015ec:	6a 00                	push   $0x0
  8015ee:	6a 00                	push   $0x0
  8015f0:	6a 00                	push   $0x0
  8015f2:	6a 00                	push   $0x0
  8015f4:	6a 1e                	push   $0x1e
  8015f6:	e8 9c fc ff ff       	call   801297 <syscall>
  8015fb:	83 c4 18             	add    $0x18,%esp
}
  8015fe:	c9                   	leave  
  8015ff:	c3                   	ret    

00801600 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801600:	55                   	push   %ebp
  801601:	89 e5                	mov    %esp,%ebp
  801603:	83 ec 04             	sub    $0x4,%esp
  801606:	8b 45 08             	mov    0x8(%ebp),%eax
  801609:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80160c:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	6a 00                	push   $0x0
  801618:	50                   	push   %eax
  801619:	6a 1f                	push   $0x1f
  80161b:	e8 77 fc ff ff       	call   801297 <syscall>
  801620:	83 c4 18             	add    $0x18,%esp
	return ;
  801623:	90                   	nop
}
  801624:	c9                   	leave  
  801625:	c3                   	ret    

00801626 <rsttst>:
void rsttst()
{
  801626:	55                   	push   %ebp
  801627:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801629:	6a 00                	push   $0x0
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	6a 00                	push   $0x0
  801631:	6a 00                	push   $0x0
  801633:	6a 21                	push   $0x21
  801635:	e8 5d fc ff ff       	call   801297 <syscall>
  80163a:	83 c4 18             	add    $0x18,%esp
	return ;
  80163d:	90                   	nop
}
  80163e:	c9                   	leave  
  80163f:	c3                   	ret    

00801640 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801640:	55                   	push   %ebp
  801641:	89 e5                	mov    %esp,%ebp
  801643:	83 ec 04             	sub    $0x4,%esp
  801646:	8b 45 14             	mov    0x14(%ebp),%eax
  801649:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80164c:	8b 55 18             	mov    0x18(%ebp),%edx
  80164f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801653:	52                   	push   %edx
  801654:	50                   	push   %eax
  801655:	ff 75 10             	pushl  0x10(%ebp)
  801658:	ff 75 0c             	pushl  0xc(%ebp)
  80165b:	ff 75 08             	pushl  0x8(%ebp)
  80165e:	6a 20                	push   $0x20
  801660:	e8 32 fc ff ff       	call   801297 <syscall>
  801665:	83 c4 18             	add    $0x18,%esp
	return ;
  801668:	90                   	nop
}
  801669:	c9                   	leave  
  80166a:	c3                   	ret    

0080166b <chktst>:
void chktst(uint32 n)
{
  80166b:	55                   	push   %ebp
  80166c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80166e:	6a 00                	push   $0x0
  801670:	6a 00                	push   $0x0
  801672:	6a 00                	push   $0x0
  801674:	6a 00                	push   $0x0
  801676:	ff 75 08             	pushl  0x8(%ebp)
  801679:	6a 22                	push   $0x22
  80167b:	e8 17 fc ff ff       	call   801297 <syscall>
  801680:	83 c4 18             	add    $0x18,%esp
	return ;
  801683:	90                   	nop
}
  801684:	c9                   	leave  
  801685:	c3                   	ret    

00801686 <inctst>:

void inctst()
{
  801686:	55                   	push   %ebp
  801687:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801689:	6a 00                	push   $0x0
  80168b:	6a 00                	push   $0x0
  80168d:	6a 00                	push   $0x0
  80168f:	6a 00                	push   $0x0
  801691:	6a 00                	push   $0x0
  801693:	6a 23                	push   $0x23
  801695:	e8 fd fb ff ff       	call   801297 <syscall>
  80169a:	83 c4 18             	add    $0x18,%esp
	return ;
  80169d:	90                   	nop
}
  80169e:	c9                   	leave  
  80169f:	c3                   	ret    

008016a0 <gettst>:
uint32 gettst()
{
  8016a0:	55                   	push   %ebp
  8016a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 24                	push   $0x24
  8016af:	e8 e3 fb ff ff       	call   801297 <syscall>
  8016b4:	83 c4 18             	add    $0x18,%esp
}
  8016b7:	c9                   	leave  
  8016b8:	c3                   	ret    

008016b9 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016b9:	55                   	push   %ebp
  8016ba:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8016bc:	6a 00                	push   $0x0
  8016be:	6a 00                	push   $0x0
  8016c0:	6a 00                	push   $0x0
  8016c2:	6a 00                	push   $0x0
  8016c4:	6a 00                	push   $0x0
  8016c6:	6a 25                	push   $0x25
  8016c8:	e8 ca fb ff ff       	call   801297 <syscall>
  8016cd:	83 c4 18             	add    $0x18,%esp
  8016d0:	a3 c8 68 81 00       	mov    %eax,0x8168c8
	return uheapPlaceStrategy ;
  8016d5:	a1 c8 68 81 00       	mov    0x8168c8,%eax
}
  8016da:	c9                   	leave  
  8016db:	c3                   	ret    

008016dc <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8016dc:	55                   	push   %ebp
  8016dd:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8016df:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e2:	a3 c8 68 81 00       	mov    %eax,0x8168c8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8016e7:	6a 00                	push   $0x0
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	6a 00                	push   $0x0
  8016ef:	ff 75 08             	pushl  0x8(%ebp)
  8016f2:	6a 26                	push   $0x26
  8016f4:	e8 9e fb ff ff       	call   801297 <syscall>
  8016f9:	83 c4 18             	add    $0x18,%esp
	return ;
  8016fc:	90                   	nop
}
  8016fd:	c9                   	leave  
  8016fe:	c3                   	ret    

008016ff <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8016ff:	55                   	push   %ebp
  801700:	89 e5                	mov    %esp,%ebp
  801702:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801703:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801706:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801709:	8b 55 0c             	mov    0xc(%ebp),%edx
  80170c:	8b 45 08             	mov    0x8(%ebp),%eax
  80170f:	6a 00                	push   $0x0
  801711:	53                   	push   %ebx
  801712:	51                   	push   %ecx
  801713:	52                   	push   %edx
  801714:	50                   	push   %eax
  801715:	6a 27                	push   $0x27
  801717:	e8 7b fb ff ff       	call   801297 <syscall>
  80171c:	83 c4 18             	add    $0x18,%esp
}
  80171f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801722:	c9                   	leave  
  801723:	c3                   	ret    

00801724 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801724:	55                   	push   %ebp
  801725:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801727:	8b 55 0c             	mov    0xc(%ebp),%edx
  80172a:	8b 45 08             	mov    0x8(%ebp),%eax
  80172d:	6a 00                	push   $0x0
  80172f:	6a 00                	push   $0x0
  801731:	6a 00                	push   $0x0
  801733:	52                   	push   %edx
  801734:	50                   	push   %eax
  801735:	6a 28                	push   $0x28
  801737:	e8 5b fb ff ff       	call   801297 <syscall>
  80173c:	83 c4 18             	add    $0x18,%esp
}
  80173f:	c9                   	leave  
  801740:	c3                   	ret    

00801741 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801741:	55                   	push   %ebp
  801742:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801744:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801747:	8b 55 0c             	mov    0xc(%ebp),%edx
  80174a:	8b 45 08             	mov    0x8(%ebp),%eax
  80174d:	6a 00                	push   $0x0
  80174f:	51                   	push   %ecx
  801750:	ff 75 10             	pushl  0x10(%ebp)
  801753:	52                   	push   %edx
  801754:	50                   	push   %eax
  801755:	6a 29                	push   $0x29
  801757:	e8 3b fb ff ff       	call   801297 <syscall>
  80175c:	83 c4 18             	add    $0x18,%esp
}
  80175f:	c9                   	leave  
  801760:	c3                   	ret    

00801761 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801761:	55                   	push   %ebp
  801762:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801764:	6a 00                	push   $0x0
  801766:	6a 00                	push   $0x0
  801768:	ff 75 10             	pushl  0x10(%ebp)
  80176b:	ff 75 0c             	pushl  0xc(%ebp)
  80176e:	ff 75 08             	pushl  0x8(%ebp)
  801771:	6a 12                	push   $0x12
  801773:	e8 1f fb ff ff       	call   801297 <syscall>
  801778:	83 c4 18             	add    $0x18,%esp
	return ;
  80177b:	90                   	nop
}
  80177c:	c9                   	leave  
  80177d:	c3                   	ret    

0080177e <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80177e:	55                   	push   %ebp
  80177f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801781:	8b 55 0c             	mov    0xc(%ebp),%edx
  801784:	8b 45 08             	mov    0x8(%ebp),%eax
  801787:	6a 00                	push   $0x0
  801789:	6a 00                	push   $0x0
  80178b:	6a 00                	push   $0x0
  80178d:	52                   	push   %edx
  80178e:	50                   	push   %eax
  80178f:	6a 2a                	push   $0x2a
  801791:	e8 01 fb ff ff       	call   801297 <syscall>
  801796:	83 c4 18             	add    $0x18,%esp
	return;
  801799:	90                   	nop
}
  80179a:	c9                   	leave  
  80179b:	c3                   	ret    

0080179c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80179c:	55                   	push   %ebp
  80179d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80179f:	6a 00                	push   $0x0
  8017a1:	6a 00                	push   $0x0
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	6a 2b                	push   $0x2b
  8017ab:	e8 e7 fa ff ff       	call   801297 <syscall>
  8017b0:	83 c4 18             	add    $0x18,%esp
}
  8017b3:	c9                   	leave  
  8017b4:	c3                   	ret    

008017b5 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8017b5:	55                   	push   %ebp
  8017b6:	89 e5                	mov    %esp,%ebp
  8017b8:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8017bb:	83 ec 04             	sub    $0x4,%esp
  8017be:	68 88 22 80 00       	push   $0x802288
  8017c3:	68 0a 01 00 00       	push   $0x10a
  8017c8:	68 98 22 80 00       	push   $0x802298
  8017cd:	e8 38 00 00 00       	call   80180a <_panic>

008017d2 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017d2:	55                   	push   %ebp
  8017d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017d5:	6a 00                	push   $0x0
  8017d7:	6a 00                	push   $0x0
  8017d9:	6a 00                	push   $0x0
  8017db:	ff 75 0c             	pushl  0xc(%ebp)
  8017de:	ff 75 08             	pushl  0x8(%ebp)
  8017e1:	6a 33                	push   $0x33
  8017e3:	e8 af fa ff ff       	call   801297 <syscall>
  8017e8:	83 c4 18             	add    $0x18,%esp
	return;
  8017eb:	90                   	nop
}
  8017ec:	c9                   	leave  
  8017ed:	c3                   	ret    

008017ee <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8017ee:	55                   	push   %ebp
  8017ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8017f1:	6a 00                	push   $0x0
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	ff 75 0c             	pushl  0xc(%ebp)
  8017fa:	ff 75 08             	pushl  0x8(%ebp)
  8017fd:	6a 34                	push   $0x34
  8017ff:	e8 93 fa ff ff       	call   801297 <syscall>
  801804:	83 c4 18             	add    $0x18,%esp
	return ;
  801807:	90                   	nop
}
  801808:	c9                   	leave  
  801809:	c3                   	ret    

0080180a <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80180a:	55                   	push   %ebp
  80180b:	89 e5                	mov    %esp,%ebp
  80180d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801810:	8d 45 10             	lea    0x10(%ebp),%eax
  801813:	83 c0 04             	add    $0x4,%eax
  801816:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801819:	a1 ac 69 81 00       	mov    0x8169ac,%eax
  80181e:	85 c0                	test   %eax,%eax
  801820:	74 16                	je     801838 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801822:	a1 ac 69 81 00       	mov    0x8169ac,%eax
  801827:	83 ec 08             	sub    $0x8,%esp
  80182a:	50                   	push   %eax
  80182b:	68 a8 22 80 00       	push   $0x8022a8
  801830:	e8 7d eb ff ff       	call   8003b2 <cprintf>
  801835:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801838:	a1 04 30 80 00       	mov    0x803004,%eax
  80183d:	83 ec 0c             	sub    $0xc,%esp
  801840:	ff 75 0c             	pushl  0xc(%ebp)
  801843:	ff 75 08             	pushl  0x8(%ebp)
  801846:	50                   	push   %eax
  801847:	68 b0 22 80 00       	push   $0x8022b0
  80184c:	6a 74                	push   $0x74
  80184e:	e8 8c eb ff ff       	call   8003df <cprintf_colored>
  801853:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801856:	8b 45 10             	mov    0x10(%ebp),%eax
  801859:	83 ec 08             	sub    $0x8,%esp
  80185c:	ff 75 f4             	pushl  -0xc(%ebp)
  80185f:	50                   	push   %eax
  801860:	e8 de ea ff ff       	call   800343 <vcprintf>
  801865:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801868:	83 ec 08             	sub    $0x8,%esp
  80186b:	6a 00                	push   $0x0
  80186d:	68 d8 22 80 00       	push   $0x8022d8
  801872:	e8 cc ea ff ff       	call   800343 <vcprintf>
  801877:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80187a:	e8 45 ea ff ff       	call   8002c4 <exit>

	// should not return here
	while (1) ;
  80187f:	eb fe                	jmp    80187f <_panic+0x75>

00801881 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801881:	55                   	push   %ebp
  801882:	89 e5                	mov    %esp,%ebp
  801884:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801887:	a1 20 30 80 00       	mov    0x803020,%eax
  80188c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801892:	8b 45 0c             	mov    0xc(%ebp),%eax
  801895:	39 c2                	cmp    %eax,%edx
  801897:	74 14                	je     8018ad <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801899:	83 ec 04             	sub    $0x4,%esp
  80189c:	68 dc 22 80 00       	push   $0x8022dc
  8018a1:	6a 26                	push   $0x26
  8018a3:	68 28 23 80 00       	push   $0x802328
  8018a8:	e8 5d ff ff ff       	call   80180a <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8018ad:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8018b4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018bb:	e9 c5 00 00 00       	jmp    801985 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018c3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cd:	01 d0                	add    %edx,%eax
  8018cf:	8b 00                	mov    (%eax),%eax
  8018d1:	85 c0                	test   %eax,%eax
  8018d3:	75 08                	jne    8018dd <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018d5:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8018d8:	e9 a5 00 00 00       	jmp    801982 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8018dd:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018e4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8018eb:	eb 69                	jmp    801956 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8018ed:	a1 20 30 80 00       	mov    0x803020,%eax
  8018f2:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8018f8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8018fb:	89 d0                	mov    %edx,%eax
  8018fd:	01 c0                	add    %eax,%eax
  8018ff:	01 d0                	add    %edx,%eax
  801901:	c1 e0 03             	shl    $0x3,%eax
  801904:	01 c8                	add    %ecx,%eax
  801906:	8a 40 04             	mov    0x4(%eax),%al
  801909:	84 c0                	test   %al,%al
  80190b:	75 46                	jne    801953 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80190d:	a1 20 30 80 00       	mov    0x803020,%eax
  801912:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801918:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80191b:	89 d0                	mov    %edx,%eax
  80191d:	01 c0                	add    %eax,%eax
  80191f:	01 d0                	add    %edx,%eax
  801921:	c1 e0 03             	shl    $0x3,%eax
  801924:	01 c8                	add    %ecx,%eax
  801926:	8b 00                	mov    (%eax),%eax
  801928:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80192b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80192e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801933:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801935:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801938:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80193f:	8b 45 08             	mov    0x8(%ebp),%eax
  801942:	01 c8                	add    %ecx,%eax
  801944:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801946:	39 c2                	cmp    %eax,%edx
  801948:	75 09                	jne    801953 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80194a:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801951:	eb 15                	jmp    801968 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801953:	ff 45 e8             	incl   -0x18(%ebp)
  801956:	a1 20 30 80 00       	mov    0x803020,%eax
  80195b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801961:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801964:	39 c2                	cmp    %eax,%edx
  801966:	77 85                	ja     8018ed <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801968:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80196c:	75 14                	jne    801982 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80196e:	83 ec 04             	sub    $0x4,%esp
  801971:	68 34 23 80 00       	push   $0x802334
  801976:	6a 3a                	push   $0x3a
  801978:	68 28 23 80 00       	push   $0x802328
  80197d:	e8 88 fe ff ff       	call   80180a <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801982:	ff 45 f0             	incl   -0x10(%ebp)
  801985:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801988:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80198b:	0f 8c 2f ff ff ff    	jl     8018c0 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801991:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801998:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80199f:	eb 26                	jmp    8019c7 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019a1:	a1 20 30 80 00       	mov    0x803020,%eax
  8019a6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8019ac:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019af:	89 d0                	mov    %edx,%eax
  8019b1:	01 c0                	add    %eax,%eax
  8019b3:	01 d0                	add    %edx,%eax
  8019b5:	c1 e0 03             	shl    $0x3,%eax
  8019b8:	01 c8                	add    %ecx,%eax
  8019ba:	8a 40 04             	mov    0x4(%eax),%al
  8019bd:	3c 01                	cmp    $0x1,%al
  8019bf:	75 03                	jne    8019c4 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019c1:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019c4:	ff 45 e0             	incl   -0x20(%ebp)
  8019c7:	a1 20 30 80 00       	mov    0x803020,%eax
  8019cc:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8019d2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019d5:	39 c2                	cmp    %eax,%edx
  8019d7:	77 c8                	ja     8019a1 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8019d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019dc:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8019df:	74 14                	je     8019f5 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8019e1:	83 ec 04             	sub    $0x4,%esp
  8019e4:	68 88 23 80 00       	push   $0x802388
  8019e9:	6a 44                	push   $0x44
  8019eb:	68 28 23 80 00       	push   $0x802328
  8019f0:	e8 15 fe ff ff       	call   80180a <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8019f5:	90                   	nop
  8019f6:	c9                   	leave  
  8019f7:	c3                   	ret    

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
