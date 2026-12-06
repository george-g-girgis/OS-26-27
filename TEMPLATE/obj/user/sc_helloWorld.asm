
obj/user/sc_helloWorld:     file format elf32-i386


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
  800031:	e8 36 00 00 00       	call   80006c <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
// hello, world
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 08             	sub    $0x8,%esp
	extern unsigned char * etext;
	//cprintf("HELLO WORLD , FOS IS SAYING HI :D:D:D %d\n",4);
	atomic_cprintf("HELLO WORLD , FOS IS SAYING HI :D:D:D \n");
  80003e:	83 ec 0c             	sub    $0xc,%esp
  800041:	68 80 1c 80 00       	push   $0x801c80
  800046:	e8 ef 03 00 00       	call   80043a <atomic_cprintf>
  80004b:	83 c4 10             	add    $0x10,%esp
	atomic_cprintf("end of code = %x\n",etext);
  80004e:	a1 71 1c 80 00       	mov    0x801c71,%eax
  800053:	83 ec 08             	sub    $0x8,%esp
  800056:	50                   	push   %eax
  800057:	68 a8 1c 80 00       	push   $0x801ca8
  80005c:	e8 d9 03 00 00       	call   80043a <atomic_cprintf>
  800061:	83 c4 10             	add    $0x10,%esp

	inctst();
  800064:	e8 33 16 00 00       	call   80169c <inctst>
}
  800069:	90                   	nop
  80006a:	c9                   	leave  
  80006b:	c3                   	ret    

0080006c <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80006c:	55                   	push   %ebp
  80006d:	89 e5                	mov    %esp,%ebp
  80006f:	57                   	push   %edi
  800070:	56                   	push   %esi
  800071:	53                   	push   %ebx
  800072:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800078:	e8 17 15 00 00       	call   801594 <sys_getenvindex>
  80007d:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800080:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800083:	89 d0                	mov    %edx,%eax
  800085:	c1 e0 03             	shl    $0x3,%eax
  800088:	01 d0                	add    %edx,%eax
  80008a:	c1 e0 05             	shl    $0x5,%eax
  80008d:	01 d0                	add    %edx,%eax
  80008f:	c1 e0 04             	shl    $0x4,%eax
  800092:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800097:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80009c:	a1 20 30 80 00       	mov    0x803020,%eax
  8000a1:	8a 40 10             	mov    0x10(%eax),%al
  8000a4:	84 c0                	test   %al,%al
  8000a6:	74 0d                	je     8000b5 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8000a8:	a1 20 30 80 00       	mov    0x803020,%eax
  8000ad:	83 c0 10             	add    $0x10,%eax
  8000b0:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8000b5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000b9:	7e 0a                	jle    8000c5 <libmain+0x59>
		binaryname = argv[0];
  8000bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000be:	8b 00                	mov    (%eax),%eax
  8000c0:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000c5:	83 ec 08             	sub    $0x8,%esp
  8000c8:	ff 75 0c             	pushl  0xc(%ebp)
  8000cb:	ff 75 08             	pushl  0x8(%ebp)
  8000ce:	e8 65 ff ff ff       	call   800038 <_main>
  8000d3:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000d6:	a1 00 30 80 00       	mov    0x803000,%eax
  8000db:	85 c0                	test   %eax,%eax
  8000dd:	0f 84 d3 01 00 00    	je     8002b6 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000e3:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000e9:	bb 37 1e 80 00       	mov    $0x801e37,%ebx
  8000ee:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000f3:	89 c7                	mov    %eax,%edi
  8000f5:	89 de                	mov    %ebx,%esi
  8000f7:	89 d1                	mov    %edx,%ecx
  8000f9:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000fb:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800101:	b9 56 00 00 00       	mov    $0x56,%ecx
  800106:	b0 00                	mov    $0x0,%al
  800108:	89 d7                	mov    %edx,%edi
  80010a:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80010c:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800113:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800116:	83 ec 08             	sub    $0x8,%esp
  800119:	50                   	push   %eax
  80011a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800120:	50                   	push   %eax
  800121:	e8 6e 16 00 00       	call   801794 <sys_utilities>
  800126:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800129:	e8 ee 11 00 00       	call   80131c <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80012e:	83 ec 0c             	sub    $0xc,%esp
  800131:	68 d4 1c 80 00       	push   $0x801cd4
  800136:	e8 8d 02 00 00       	call   8003c8 <cprintf>
  80013b:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80013e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800141:	85 c0                	test   %eax,%eax
  800143:	74 58                	je     80019d <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800145:	e8 68 16 00 00       	call   8017b2 <sys_get_optimal_num_faults>
  80014a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80014d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800153:	bb 9b 1e 80 00       	mov    $0x801e9b,%ebx
  800158:	ba 11 00 00 00       	mov    $0x11,%edx
  80015d:	89 c7                	mov    %eax,%edi
  80015f:	89 de                	mov    %ebx,%esi
  800161:	89 d1                	mov    %edx,%ecx
  800163:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800165:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800168:	b9 53 00 00 00       	mov    $0x53,%ecx
  80016d:	b0 00                	mov    $0x0,%al
  80016f:	89 d7                	mov    %edx,%edi
  800171:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800173:	83 ec 08             	sub    $0x8,%esp
  800176:	ff 75 dc             	pushl  -0x24(%ebp)
  800179:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80017f:	50                   	push   %eax
  800180:	e8 0f 16 00 00       	call   801794 <sys_utilities>
  800185:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800188:	83 ec 08             	sub    $0x8,%esp
  80018b:	ff 75 dc             	pushl  -0x24(%ebp)
  80018e:	68 fc 1c 80 00       	push   $0x801cfc
  800193:	e8 30 02 00 00       	call   8003c8 <cprintf>
  800198:	83 c4 10             	add    $0x10,%esp
  80019b:	eb 59                	jmp    8001f6 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80019d:	a1 20 30 80 00       	mov    0x803020,%eax
  8001a2:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8001a8:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ad:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001b3:	83 ec 04             	sub    $0x4,%esp
  8001b6:	52                   	push   %edx
  8001b7:	50                   	push   %eax
  8001b8:	68 20 1d 80 00       	push   $0x801d20
  8001bd:	e8 06 02 00 00       	call   8003c8 <cprintf>
  8001c2:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001c5:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ca:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8001d0:	a1 20 30 80 00       	mov    0x803020,%eax
  8001d5:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8001db:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e0:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8001e6:	51                   	push   %ecx
  8001e7:	52                   	push   %edx
  8001e8:	50                   	push   %eax
  8001e9:	68 4c 1d 80 00       	push   $0x801d4c
  8001ee:	e8 d5 01 00 00       	call   8003c8 <cprintf>
  8001f3:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8001f6:	a1 20 30 80 00       	mov    0x803020,%eax
  8001fb:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800201:	83 ec 08             	sub    $0x8,%esp
  800204:	50                   	push   %eax
  800205:	68 a9 1d 80 00       	push   $0x801da9
  80020a:	e8 b9 01 00 00       	call   8003c8 <cprintf>
  80020f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800212:	83 ec 0c             	sub    $0xc,%esp
  800215:	68 c2 1d 80 00       	push   $0x801dc2
  80021a:	e8 a9 01 00 00       	call   8003c8 <cprintf>
  80021f:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800222:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800229:	eb 28                	jmp    800253 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80022b:	a1 20 30 80 00       	mov    0x803020,%eax
  800230:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800233:	81 c2 74 04 00 00    	add    $0x474,%edx
  800239:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80023c:	83 ec 04             	sub    $0x4,%esp
  80023f:	50                   	push   %eax
  800240:	ff 75 e4             	pushl  -0x1c(%ebp)
  800243:	68 de 1d 80 00       	push   $0x801dde
  800248:	e8 7b 01 00 00       	call   8003c8 <cprintf>
  80024d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800250:	ff 45 e4             	incl   -0x1c(%ebp)
  800253:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800257:	7e d2                	jle    80022b <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800259:	83 ec 0c             	sub    $0xc,%esp
  80025c:	68 ed 1d 80 00       	push   $0x801ded
  800261:	e8 62 01 00 00       	call   8003c8 <cprintf>
  800266:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800269:	a1 20 30 80 00       	mov    0x803020,%eax
  80026e:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800274:	83 ec 08             	sub    $0x8,%esp
  800277:	50                   	push   %eax
  800278:	68 f4 1d 80 00       	push   $0x801df4
  80027d:	e8 46 01 00 00       	call   8003c8 <cprintf>
  800282:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800285:	a1 20 30 80 00       	mov    0x803020,%eax
  80028a:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800290:	83 ec 08             	sub    $0x8,%esp
  800293:	50                   	push   %eax
  800294:	68 14 1e 80 00       	push   $0x801e14
  800299:	e8 2a 01 00 00       	call   8003c8 <cprintf>
  80029e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002a1:	83 ec 0c             	sub    $0xc,%esp
  8002a4:	68 d4 1c 80 00       	push   $0x801cd4
  8002a9:	e8 1a 01 00 00       	call   8003c8 <cprintf>
  8002ae:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002b1:	e8 80 10 00 00       	call   801336 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002b6:	e8 1f 00 00 00       	call   8002da <exit>
}
  8002bb:	90                   	nop
  8002bc:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002bf:	5b                   	pop    %ebx
  8002c0:	5e                   	pop    %esi
  8002c1:	5f                   	pop    %edi
  8002c2:	5d                   	pop    %ebp
  8002c3:	c3                   	ret    

008002c4 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002c4:	55                   	push   %ebp
  8002c5:	89 e5                	mov    %esp,%ebp
  8002c7:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002ca:	83 ec 0c             	sub    $0xc,%esp
  8002cd:	6a 00                	push   $0x0
  8002cf:	e8 8c 12 00 00       	call   801560 <sys_destroy_env>
  8002d4:	83 c4 10             	add    $0x10,%esp
}
  8002d7:	90                   	nop
  8002d8:	c9                   	leave  
  8002d9:	c3                   	ret    

008002da <exit>:

void
exit(void)
{
  8002da:	55                   	push   %ebp
  8002db:	89 e5                	mov    %esp,%ebp
  8002dd:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002e0:	e8 e1 12 00 00       	call   8015c6 <sys_exit_env>
}
  8002e5:	90                   	nop
  8002e6:	c9                   	leave  
  8002e7:	c3                   	ret    

008002e8 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002e8:	55                   	push   %ebp
  8002e9:	89 e5                	mov    %esp,%ebp
  8002eb:	53                   	push   %ebx
  8002ec:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8002ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f2:	8b 00                	mov    (%eax),%eax
  8002f4:	8d 48 01             	lea    0x1(%eax),%ecx
  8002f7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002fa:	89 0a                	mov    %ecx,(%edx)
  8002fc:	8b 55 08             	mov    0x8(%ebp),%edx
  8002ff:	88 d1                	mov    %dl,%cl
  800301:	8b 55 0c             	mov    0xc(%ebp),%edx
  800304:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800308:	8b 45 0c             	mov    0xc(%ebp),%eax
  80030b:	8b 00                	mov    (%eax),%eax
  80030d:	3d ff 00 00 00       	cmp    $0xff,%eax
  800312:	75 30                	jne    800344 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800314:	8b 15 28 31 80 00    	mov    0x803128,%edx
  80031a:	a0 40 30 80 00       	mov    0x803040,%al
  80031f:	0f b6 c0             	movzbl %al,%eax
  800322:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800325:	8b 09                	mov    (%ecx),%ecx
  800327:	89 cb                	mov    %ecx,%ebx
  800329:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80032c:	83 c1 08             	add    $0x8,%ecx
  80032f:	52                   	push   %edx
  800330:	50                   	push   %eax
  800331:	53                   	push   %ebx
  800332:	51                   	push   %ecx
  800333:	e8 a0 0f 00 00       	call   8012d8 <sys_cputs>
  800338:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80033b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80033e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800344:	8b 45 0c             	mov    0xc(%ebp),%eax
  800347:	8b 40 04             	mov    0x4(%eax),%eax
  80034a:	8d 50 01             	lea    0x1(%eax),%edx
  80034d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800350:	89 50 04             	mov    %edx,0x4(%eax)
}
  800353:	90                   	nop
  800354:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800357:	c9                   	leave  
  800358:	c3                   	ret    

00800359 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800359:	55                   	push   %ebp
  80035a:	89 e5                	mov    %esp,%ebp
  80035c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800362:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800369:	00 00 00 
	b.cnt = 0;
  80036c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800373:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800376:	ff 75 0c             	pushl  0xc(%ebp)
  800379:	ff 75 08             	pushl  0x8(%ebp)
  80037c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800382:	50                   	push   %eax
  800383:	68 e8 02 80 00       	push   $0x8002e8
  800388:	e8 5a 02 00 00       	call   8005e7 <vprintfmt>
  80038d:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800390:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800396:	a0 40 30 80 00       	mov    0x803040,%al
  80039b:	0f b6 c0             	movzbl %al,%eax
  80039e:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8003a4:	52                   	push   %edx
  8003a5:	50                   	push   %eax
  8003a6:	51                   	push   %ecx
  8003a7:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003ad:	83 c0 08             	add    $0x8,%eax
  8003b0:	50                   	push   %eax
  8003b1:	e8 22 0f 00 00       	call   8012d8 <sys_cputs>
  8003b6:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003b9:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8003c0:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8003c6:	c9                   	leave  
  8003c7:	c3                   	ret    

008003c8 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8003c8:	55                   	push   %ebp
  8003c9:	89 e5                	mov    %esp,%ebp
  8003cb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003ce:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8003d5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003db:	8b 45 08             	mov    0x8(%ebp),%eax
  8003de:	83 ec 08             	sub    $0x8,%esp
  8003e1:	ff 75 f4             	pushl  -0xc(%ebp)
  8003e4:	50                   	push   %eax
  8003e5:	e8 6f ff ff ff       	call   800359 <vcprintf>
  8003ea:	83 c4 10             	add    $0x10,%esp
  8003ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8003f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8003f3:	c9                   	leave  
  8003f4:	c3                   	ret    

008003f5 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8003f5:	55                   	push   %ebp
  8003f6:	89 e5                	mov    %esp,%ebp
  8003f8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003fb:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800402:	8b 45 08             	mov    0x8(%ebp),%eax
  800405:	c1 e0 08             	shl    $0x8,%eax
  800408:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80040d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800410:	83 c0 04             	add    $0x4,%eax
  800413:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800416:	8b 45 0c             	mov    0xc(%ebp),%eax
  800419:	83 ec 08             	sub    $0x8,%esp
  80041c:	ff 75 f4             	pushl  -0xc(%ebp)
  80041f:	50                   	push   %eax
  800420:	e8 34 ff ff ff       	call   800359 <vcprintf>
  800425:	83 c4 10             	add    $0x10,%esp
  800428:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80042b:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  800432:	07 00 00 

	return cnt;
  800435:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800438:	c9                   	leave  
  800439:	c3                   	ret    

0080043a <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80043a:	55                   	push   %ebp
  80043b:	89 e5                	mov    %esp,%ebp
  80043d:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800440:	e8 d7 0e 00 00       	call   80131c <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800445:	8d 45 0c             	lea    0xc(%ebp),%eax
  800448:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80044b:	8b 45 08             	mov    0x8(%ebp),%eax
  80044e:	83 ec 08             	sub    $0x8,%esp
  800451:	ff 75 f4             	pushl  -0xc(%ebp)
  800454:	50                   	push   %eax
  800455:	e8 ff fe ff ff       	call   800359 <vcprintf>
  80045a:	83 c4 10             	add    $0x10,%esp
  80045d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800460:	e8 d1 0e 00 00       	call   801336 <sys_unlock_cons>
	return cnt;
  800465:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800468:	c9                   	leave  
  800469:	c3                   	ret    

0080046a <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80046a:	55                   	push   %ebp
  80046b:	89 e5                	mov    %esp,%ebp
  80046d:	53                   	push   %ebx
  80046e:	83 ec 14             	sub    $0x14,%esp
  800471:	8b 45 10             	mov    0x10(%ebp),%eax
  800474:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800477:	8b 45 14             	mov    0x14(%ebp),%eax
  80047a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80047d:	8b 45 18             	mov    0x18(%ebp),%eax
  800480:	ba 00 00 00 00       	mov    $0x0,%edx
  800485:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800488:	77 55                	ja     8004df <printnum+0x75>
  80048a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80048d:	72 05                	jb     800494 <printnum+0x2a>
  80048f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800492:	77 4b                	ja     8004df <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800494:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800497:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80049a:	8b 45 18             	mov    0x18(%ebp),%eax
  80049d:	ba 00 00 00 00       	mov    $0x0,%edx
  8004a2:	52                   	push   %edx
  8004a3:	50                   	push   %eax
  8004a4:	ff 75 f4             	pushl  -0xc(%ebp)
  8004a7:	ff 75 f0             	pushl  -0x10(%ebp)
  8004aa:	e8 61 15 00 00       	call   801a10 <__udivdi3>
  8004af:	83 c4 10             	add    $0x10,%esp
  8004b2:	83 ec 04             	sub    $0x4,%esp
  8004b5:	ff 75 20             	pushl  0x20(%ebp)
  8004b8:	53                   	push   %ebx
  8004b9:	ff 75 18             	pushl  0x18(%ebp)
  8004bc:	52                   	push   %edx
  8004bd:	50                   	push   %eax
  8004be:	ff 75 0c             	pushl  0xc(%ebp)
  8004c1:	ff 75 08             	pushl  0x8(%ebp)
  8004c4:	e8 a1 ff ff ff       	call   80046a <printnum>
  8004c9:	83 c4 20             	add    $0x20,%esp
  8004cc:	eb 1a                	jmp    8004e8 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004ce:	83 ec 08             	sub    $0x8,%esp
  8004d1:	ff 75 0c             	pushl  0xc(%ebp)
  8004d4:	ff 75 20             	pushl  0x20(%ebp)
  8004d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004da:	ff d0                	call   *%eax
  8004dc:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004df:	ff 4d 1c             	decl   0x1c(%ebp)
  8004e2:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004e6:	7f e6                	jg     8004ce <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004e8:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004eb:	bb 00 00 00 00       	mov    $0x0,%ebx
  8004f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004f3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8004f6:	53                   	push   %ebx
  8004f7:	51                   	push   %ecx
  8004f8:	52                   	push   %edx
  8004f9:	50                   	push   %eax
  8004fa:	e8 21 16 00 00       	call   801b20 <__umoddi3>
  8004ff:	83 c4 10             	add    $0x10,%esp
  800502:	05 14 21 80 00       	add    $0x802114,%eax
  800507:	8a 00                	mov    (%eax),%al
  800509:	0f be c0             	movsbl %al,%eax
  80050c:	83 ec 08             	sub    $0x8,%esp
  80050f:	ff 75 0c             	pushl  0xc(%ebp)
  800512:	50                   	push   %eax
  800513:	8b 45 08             	mov    0x8(%ebp),%eax
  800516:	ff d0                	call   *%eax
  800518:	83 c4 10             	add    $0x10,%esp
}
  80051b:	90                   	nop
  80051c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80051f:	c9                   	leave  
  800520:	c3                   	ret    

00800521 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800521:	55                   	push   %ebp
  800522:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800524:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800528:	7e 1c                	jle    800546 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80052a:	8b 45 08             	mov    0x8(%ebp),%eax
  80052d:	8b 00                	mov    (%eax),%eax
  80052f:	8d 50 08             	lea    0x8(%eax),%edx
  800532:	8b 45 08             	mov    0x8(%ebp),%eax
  800535:	89 10                	mov    %edx,(%eax)
  800537:	8b 45 08             	mov    0x8(%ebp),%eax
  80053a:	8b 00                	mov    (%eax),%eax
  80053c:	83 e8 08             	sub    $0x8,%eax
  80053f:	8b 50 04             	mov    0x4(%eax),%edx
  800542:	8b 00                	mov    (%eax),%eax
  800544:	eb 40                	jmp    800586 <getuint+0x65>
	else if (lflag)
  800546:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80054a:	74 1e                	je     80056a <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80054c:	8b 45 08             	mov    0x8(%ebp),%eax
  80054f:	8b 00                	mov    (%eax),%eax
  800551:	8d 50 04             	lea    0x4(%eax),%edx
  800554:	8b 45 08             	mov    0x8(%ebp),%eax
  800557:	89 10                	mov    %edx,(%eax)
  800559:	8b 45 08             	mov    0x8(%ebp),%eax
  80055c:	8b 00                	mov    (%eax),%eax
  80055e:	83 e8 04             	sub    $0x4,%eax
  800561:	8b 00                	mov    (%eax),%eax
  800563:	ba 00 00 00 00       	mov    $0x0,%edx
  800568:	eb 1c                	jmp    800586 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80056a:	8b 45 08             	mov    0x8(%ebp),%eax
  80056d:	8b 00                	mov    (%eax),%eax
  80056f:	8d 50 04             	lea    0x4(%eax),%edx
  800572:	8b 45 08             	mov    0x8(%ebp),%eax
  800575:	89 10                	mov    %edx,(%eax)
  800577:	8b 45 08             	mov    0x8(%ebp),%eax
  80057a:	8b 00                	mov    (%eax),%eax
  80057c:	83 e8 04             	sub    $0x4,%eax
  80057f:	8b 00                	mov    (%eax),%eax
  800581:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800586:	5d                   	pop    %ebp
  800587:	c3                   	ret    

00800588 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800588:	55                   	push   %ebp
  800589:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80058b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80058f:	7e 1c                	jle    8005ad <getint+0x25>
		return va_arg(*ap, long long);
  800591:	8b 45 08             	mov    0x8(%ebp),%eax
  800594:	8b 00                	mov    (%eax),%eax
  800596:	8d 50 08             	lea    0x8(%eax),%edx
  800599:	8b 45 08             	mov    0x8(%ebp),%eax
  80059c:	89 10                	mov    %edx,(%eax)
  80059e:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a1:	8b 00                	mov    (%eax),%eax
  8005a3:	83 e8 08             	sub    $0x8,%eax
  8005a6:	8b 50 04             	mov    0x4(%eax),%edx
  8005a9:	8b 00                	mov    (%eax),%eax
  8005ab:	eb 38                	jmp    8005e5 <getint+0x5d>
	else if (lflag)
  8005ad:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005b1:	74 1a                	je     8005cd <getint+0x45>
		return va_arg(*ap, long);
  8005b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b6:	8b 00                	mov    (%eax),%eax
  8005b8:	8d 50 04             	lea    0x4(%eax),%edx
  8005bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8005be:	89 10                	mov    %edx,(%eax)
  8005c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c3:	8b 00                	mov    (%eax),%eax
  8005c5:	83 e8 04             	sub    $0x4,%eax
  8005c8:	8b 00                	mov    (%eax),%eax
  8005ca:	99                   	cltd   
  8005cb:	eb 18                	jmp    8005e5 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8005cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d0:	8b 00                	mov    (%eax),%eax
  8005d2:	8d 50 04             	lea    0x4(%eax),%edx
  8005d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d8:	89 10                	mov    %edx,(%eax)
  8005da:	8b 45 08             	mov    0x8(%ebp),%eax
  8005dd:	8b 00                	mov    (%eax),%eax
  8005df:	83 e8 04             	sub    $0x4,%eax
  8005e2:	8b 00                	mov    (%eax),%eax
  8005e4:	99                   	cltd   
}
  8005e5:	5d                   	pop    %ebp
  8005e6:	c3                   	ret    

008005e7 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005e7:	55                   	push   %ebp
  8005e8:	89 e5                	mov    %esp,%ebp
  8005ea:	56                   	push   %esi
  8005eb:	53                   	push   %ebx
  8005ec:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005ef:	eb 17                	jmp    800608 <vprintfmt+0x21>
			if (ch == '\0')
  8005f1:	85 db                	test   %ebx,%ebx
  8005f3:	0f 84 c1 03 00 00    	je     8009ba <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8005f9:	83 ec 08             	sub    $0x8,%esp
  8005fc:	ff 75 0c             	pushl  0xc(%ebp)
  8005ff:	53                   	push   %ebx
  800600:	8b 45 08             	mov    0x8(%ebp),%eax
  800603:	ff d0                	call   *%eax
  800605:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800608:	8b 45 10             	mov    0x10(%ebp),%eax
  80060b:	8d 50 01             	lea    0x1(%eax),%edx
  80060e:	89 55 10             	mov    %edx,0x10(%ebp)
  800611:	8a 00                	mov    (%eax),%al
  800613:	0f b6 d8             	movzbl %al,%ebx
  800616:	83 fb 25             	cmp    $0x25,%ebx
  800619:	75 d6                	jne    8005f1 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80061b:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80061f:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800626:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80062d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800634:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80063b:	8b 45 10             	mov    0x10(%ebp),%eax
  80063e:	8d 50 01             	lea    0x1(%eax),%edx
  800641:	89 55 10             	mov    %edx,0x10(%ebp)
  800644:	8a 00                	mov    (%eax),%al
  800646:	0f b6 d8             	movzbl %al,%ebx
  800649:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80064c:	83 f8 5b             	cmp    $0x5b,%eax
  80064f:	0f 87 3d 03 00 00    	ja     800992 <vprintfmt+0x3ab>
  800655:	8b 04 85 38 21 80 00 	mov    0x802138(,%eax,4),%eax
  80065c:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80065e:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800662:	eb d7                	jmp    80063b <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800664:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800668:	eb d1                	jmp    80063b <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80066a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800671:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800674:	89 d0                	mov    %edx,%eax
  800676:	c1 e0 02             	shl    $0x2,%eax
  800679:	01 d0                	add    %edx,%eax
  80067b:	01 c0                	add    %eax,%eax
  80067d:	01 d8                	add    %ebx,%eax
  80067f:	83 e8 30             	sub    $0x30,%eax
  800682:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800685:	8b 45 10             	mov    0x10(%ebp),%eax
  800688:	8a 00                	mov    (%eax),%al
  80068a:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80068d:	83 fb 2f             	cmp    $0x2f,%ebx
  800690:	7e 3e                	jle    8006d0 <vprintfmt+0xe9>
  800692:	83 fb 39             	cmp    $0x39,%ebx
  800695:	7f 39                	jg     8006d0 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800697:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80069a:	eb d5                	jmp    800671 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80069c:	8b 45 14             	mov    0x14(%ebp),%eax
  80069f:	83 c0 04             	add    $0x4,%eax
  8006a2:	89 45 14             	mov    %eax,0x14(%ebp)
  8006a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8006a8:	83 e8 04             	sub    $0x4,%eax
  8006ab:	8b 00                	mov    (%eax),%eax
  8006ad:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8006b0:	eb 1f                	jmp    8006d1 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8006b2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006b6:	79 83                	jns    80063b <vprintfmt+0x54>
				width = 0;
  8006b8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006bf:	e9 77 ff ff ff       	jmp    80063b <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8006c4:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8006cb:	e9 6b ff ff ff       	jmp    80063b <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8006d0:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8006d1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006d5:	0f 89 60 ff ff ff    	jns    80063b <vprintfmt+0x54>
				width = precision, precision = -1;
  8006db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006de:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006e1:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006e8:	e9 4e ff ff ff       	jmp    80063b <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8006ed:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8006f0:	e9 46 ff ff ff       	jmp    80063b <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8006f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8006f8:	83 c0 04             	add    $0x4,%eax
  8006fb:	89 45 14             	mov    %eax,0x14(%ebp)
  8006fe:	8b 45 14             	mov    0x14(%ebp),%eax
  800701:	83 e8 04             	sub    $0x4,%eax
  800704:	8b 00                	mov    (%eax),%eax
  800706:	83 ec 08             	sub    $0x8,%esp
  800709:	ff 75 0c             	pushl  0xc(%ebp)
  80070c:	50                   	push   %eax
  80070d:	8b 45 08             	mov    0x8(%ebp),%eax
  800710:	ff d0                	call   *%eax
  800712:	83 c4 10             	add    $0x10,%esp
			break;
  800715:	e9 9b 02 00 00       	jmp    8009b5 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80071a:	8b 45 14             	mov    0x14(%ebp),%eax
  80071d:	83 c0 04             	add    $0x4,%eax
  800720:	89 45 14             	mov    %eax,0x14(%ebp)
  800723:	8b 45 14             	mov    0x14(%ebp),%eax
  800726:	83 e8 04             	sub    $0x4,%eax
  800729:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80072b:	85 db                	test   %ebx,%ebx
  80072d:	79 02                	jns    800731 <vprintfmt+0x14a>
				err = -err;
  80072f:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800731:	83 fb 64             	cmp    $0x64,%ebx
  800734:	7f 0b                	jg     800741 <vprintfmt+0x15a>
  800736:	8b 34 9d 80 1f 80 00 	mov    0x801f80(,%ebx,4),%esi
  80073d:	85 f6                	test   %esi,%esi
  80073f:	75 19                	jne    80075a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800741:	53                   	push   %ebx
  800742:	68 25 21 80 00       	push   $0x802125
  800747:	ff 75 0c             	pushl  0xc(%ebp)
  80074a:	ff 75 08             	pushl  0x8(%ebp)
  80074d:	e8 70 02 00 00       	call   8009c2 <printfmt>
  800752:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800755:	e9 5b 02 00 00       	jmp    8009b5 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80075a:	56                   	push   %esi
  80075b:	68 2e 21 80 00       	push   $0x80212e
  800760:	ff 75 0c             	pushl  0xc(%ebp)
  800763:	ff 75 08             	pushl  0x8(%ebp)
  800766:	e8 57 02 00 00       	call   8009c2 <printfmt>
  80076b:	83 c4 10             	add    $0x10,%esp
			break;
  80076e:	e9 42 02 00 00       	jmp    8009b5 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800773:	8b 45 14             	mov    0x14(%ebp),%eax
  800776:	83 c0 04             	add    $0x4,%eax
  800779:	89 45 14             	mov    %eax,0x14(%ebp)
  80077c:	8b 45 14             	mov    0x14(%ebp),%eax
  80077f:	83 e8 04             	sub    $0x4,%eax
  800782:	8b 30                	mov    (%eax),%esi
  800784:	85 f6                	test   %esi,%esi
  800786:	75 05                	jne    80078d <vprintfmt+0x1a6>
				p = "(null)";
  800788:	be 31 21 80 00       	mov    $0x802131,%esi
			if (width > 0 && padc != '-')
  80078d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800791:	7e 6d                	jle    800800 <vprintfmt+0x219>
  800793:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800797:	74 67                	je     800800 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800799:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80079c:	83 ec 08             	sub    $0x8,%esp
  80079f:	50                   	push   %eax
  8007a0:	56                   	push   %esi
  8007a1:	e8 1e 03 00 00       	call   800ac4 <strnlen>
  8007a6:	83 c4 10             	add    $0x10,%esp
  8007a9:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8007ac:	eb 16                	jmp    8007c4 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8007ae:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8007b2:	83 ec 08             	sub    $0x8,%esp
  8007b5:	ff 75 0c             	pushl  0xc(%ebp)
  8007b8:	50                   	push   %eax
  8007b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007bc:	ff d0                	call   *%eax
  8007be:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007c1:	ff 4d e4             	decl   -0x1c(%ebp)
  8007c4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007c8:	7f e4                	jg     8007ae <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007ca:	eb 34                	jmp    800800 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8007cc:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8007d0:	74 1c                	je     8007ee <vprintfmt+0x207>
  8007d2:	83 fb 1f             	cmp    $0x1f,%ebx
  8007d5:	7e 05                	jle    8007dc <vprintfmt+0x1f5>
  8007d7:	83 fb 7e             	cmp    $0x7e,%ebx
  8007da:	7e 12                	jle    8007ee <vprintfmt+0x207>
					putch('?', putdat);
  8007dc:	83 ec 08             	sub    $0x8,%esp
  8007df:	ff 75 0c             	pushl  0xc(%ebp)
  8007e2:	6a 3f                	push   $0x3f
  8007e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e7:	ff d0                	call   *%eax
  8007e9:	83 c4 10             	add    $0x10,%esp
  8007ec:	eb 0f                	jmp    8007fd <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8007ee:	83 ec 08             	sub    $0x8,%esp
  8007f1:	ff 75 0c             	pushl  0xc(%ebp)
  8007f4:	53                   	push   %ebx
  8007f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f8:	ff d0                	call   *%eax
  8007fa:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007fd:	ff 4d e4             	decl   -0x1c(%ebp)
  800800:	89 f0                	mov    %esi,%eax
  800802:	8d 70 01             	lea    0x1(%eax),%esi
  800805:	8a 00                	mov    (%eax),%al
  800807:	0f be d8             	movsbl %al,%ebx
  80080a:	85 db                	test   %ebx,%ebx
  80080c:	74 24                	je     800832 <vprintfmt+0x24b>
  80080e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800812:	78 b8                	js     8007cc <vprintfmt+0x1e5>
  800814:	ff 4d e0             	decl   -0x20(%ebp)
  800817:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80081b:	79 af                	jns    8007cc <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80081d:	eb 13                	jmp    800832 <vprintfmt+0x24b>
				putch(' ', putdat);
  80081f:	83 ec 08             	sub    $0x8,%esp
  800822:	ff 75 0c             	pushl  0xc(%ebp)
  800825:	6a 20                	push   $0x20
  800827:	8b 45 08             	mov    0x8(%ebp),%eax
  80082a:	ff d0                	call   *%eax
  80082c:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80082f:	ff 4d e4             	decl   -0x1c(%ebp)
  800832:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800836:	7f e7                	jg     80081f <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800838:	e9 78 01 00 00       	jmp    8009b5 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80083d:	83 ec 08             	sub    $0x8,%esp
  800840:	ff 75 e8             	pushl  -0x18(%ebp)
  800843:	8d 45 14             	lea    0x14(%ebp),%eax
  800846:	50                   	push   %eax
  800847:	e8 3c fd ff ff       	call   800588 <getint>
  80084c:	83 c4 10             	add    $0x10,%esp
  80084f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800852:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800855:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800858:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80085b:	85 d2                	test   %edx,%edx
  80085d:	79 23                	jns    800882 <vprintfmt+0x29b>
				putch('-', putdat);
  80085f:	83 ec 08             	sub    $0x8,%esp
  800862:	ff 75 0c             	pushl  0xc(%ebp)
  800865:	6a 2d                	push   $0x2d
  800867:	8b 45 08             	mov    0x8(%ebp),%eax
  80086a:	ff d0                	call   *%eax
  80086c:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80086f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800872:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800875:	f7 d8                	neg    %eax
  800877:	83 d2 00             	adc    $0x0,%edx
  80087a:	f7 da                	neg    %edx
  80087c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80087f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800882:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800889:	e9 bc 00 00 00       	jmp    80094a <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80088e:	83 ec 08             	sub    $0x8,%esp
  800891:	ff 75 e8             	pushl  -0x18(%ebp)
  800894:	8d 45 14             	lea    0x14(%ebp),%eax
  800897:	50                   	push   %eax
  800898:	e8 84 fc ff ff       	call   800521 <getuint>
  80089d:	83 c4 10             	add    $0x10,%esp
  8008a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008a3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8008a6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008ad:	e9 98 00 00 00       	jmp    80094a <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8008b2:	83 ec 08             	sub    $0x8,%esp
  8008b5:	ff 75 0c             	pushl  0xc(%ebp)
  8008b8:	6a 58                	push   $0x58
  8008ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8008bd:	ff d0                	call   *%eax
  8008bf:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008c2:	83 ec 08             	sub    $0x8,%esp
  8008c5:	ff 75 0c             	pushl  0xc(%ebp)
  8008c8:	6a 58                	push   $0x58
  8008ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cd:	ff d0                	call   *%eax
  8008cf:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008d2:	83 ec 08             	sub    $0x8,%esp
  8008d5:	ff 75 0c             	pushl  0xc(%ebp)
  8008d8:	6a 58                	push   $0x58
  8008da:	8b 45 08             	mov    0x8(%ebp),%eax
  8008dd:	ff d0                	call   *%eax
  8008df:	83 c4 10             	add    $0x10,%esp
			break;
  8008e2:	e9 ce 00 00 00       	jmp    8009b5 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008e7:	83 ec 08             	sub    $0x8,%esp
  8008ea:	ff 75 0c             	pushl  0xc(%ebp)
  8008ed:	6a 30                	push   $0x30
  8008ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f2:	ff d0                	call   *%eax
  8008f4:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8008f7:	83 ec 08             	sub    $0x8,%esp
  8008fa:	ff 75 0c             	pushl  0xc(%ebp)
  8008fd:	6a 78                	push   $0x78
  8008ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800902:	ff d0                	call   *%eax
  800904:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800907:	8b 45 14             	mov    0x14(%ebp),%eax
  80090a:	83 c0 04             	add    $0x4,%eax
  80090d:	89 45 14             	mov    %eax,0x14(%ebp)
  800910:	8b 45 14             	mov    0x14(%ebp),%eax
  800913:	83 e8 04             	sub    $0x4,%eax
  800916:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800918:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80091b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800922:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800929:	eb 1f                	jmp    80094a <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80092b:	83 ec 08             	sub    $0x8,%esp
  80092e:	ff 75 e8             	pushl  -0x18(%ebp)
  800931:	8d 45 14             	lea    0x14(%ebp),%eax
  800934:	50                   	push   %eax
  800935:	e8 e7 fb ff ff       	call   800521 <getuint>
  80093a:	83 c4 10             	add    $0x10,%esp
  80093d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800940:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800943:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80094a:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80094e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800951:	83 ec 04             	sub    $0x4,%esp
  800954:	52                   	push   %edx
  800955:	ff 75 e4             	pushl  -0x1c(%ebp)
  800958:	50                   	push   %eax
  800959:	ff 75 f4             	pushl  -0xc(%ebp)
  80095c:	ff 75 f0             	pushl  -0x10(%ebp)
  80095f:	ff 75 0c             	pushl  0xc(%ebp)
  800962:	ff 75 08             	pushl  0x8(%ebp)
  800965:	e8 00 fb ff ff       	call   80046a <printnum>
  80096a:	83 c4 20             	add    $0x20,%esp
			break;
  80096d:	eb 46                	jmp    8009b5 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80096f:	83 ec 08             	sub    $0x8,%esp
  800972:	ff 75 0c             	pushl  0xc(%ebp)
  800975:	53                   	push   %ebx
  800976:	8b 45 08             	mov    0x8(%ebp),%eax
  800979:	ff d0                	call   *%eax
  80097b:	83 c4 10             	add    $0x10,%esp
			break;
  80097e:	eb 35                	jmp    8009b5 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800980:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800987:	eb 2c                	jmp    8009b5 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800989:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800990:	eb 23                	jmp    8009b5 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800992:	83 ec 08             	sub    $0x8,%esp
  800995:	ff 75 0c             	pushl  0xc(%ebp)
  800998:	6a 25                	push   $0x25
  80099a:	8b 45 08             	mov    0x8(%ebp),%eax
  80099d:	ff d0                	call   *%eax
  80099f:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8009a2:	ff 4d 10             	decl   0x10(%ebp)
  8009a5:	eb 03                	jmp    8009aa <vprintfmt+0x3c3>
  8009a7:	ff 4d 10             	decl   0x10(%ebp)
  8009aa:	8b 45 10             	mov    0x10(%ebp),%eax
  8009ad:	48                   	dec    %eax
  8009ae:	8a 00                	mov    (%eax),%al
  8009b0:	3c 25                	cmp    $0x25,%al
  8009b2:	75 f3                	jne    8009a7 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8009b4:	90                   	nop
		}
	}
  8009b5:	e9 35 fc ff ff       	jmp    8005ef <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009ba:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009bb:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009be:	5b                   	pop    %ebx
  8009bf:	5e                   	pop    %esi
  8009c0:	5d                   	pop    %ebp
  8009c1:	c3                   	ret    

008009c2 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8009c2:	55                   	push   %ebp
  8009c3:	89 e5                	mov    %esp,%ebp
  8009c5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8009c8:	8d 45 10             	lea    0x10(%ebp),%eax
  8009cb:	83 c0 04             	add    $0x4,%eax
  8009ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8009d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8009d4:	ff 75 f4             	pushl  -0xc(%ebp)
  8009d7:	50                   	push   %eax
  8009d8:	ff 75 0c             	pushl  0xc(%ebp)
  8009db:	ff 75 08             	pushl  0x8(%ebp)
  8009de:	e8 04 fc ff ff       	call   8005e7 <vprintfmt>
  8009e3:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009e6:	90                   	nop
  8009e7:	c9                   	leave  
  8009e8:	c3                   	ret    

008009e9 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009e9:	55                   	push   %ebp
  8009ea:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8009ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009ef:	8b 40 08             	mov    0x8(%eax),%eax
  8009f2:	8d 50 01             	lea    0x1(%eax),%edx
  8009f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009f8:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8009fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009fe:	8b 10                	mov    (%eax),%edx
  800a00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a03:	8b 40 04             	mov    0x4(%eax),%eax
  800a06:	39 c2                	cmp    %eax,%edx
  800a08:	73 12                	jae    800a1c <sprintputch+0x33>
		*b->buf++ = ch;
  800a0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a0d:	8b 00                	mov    (%eax),%eax
  800a0f:	8d 48 01             	lea    0x1(%eax),%ecx
  800a12:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a15:	89 0a                	mov    %ecx,(%edx)
  800a17:	8b 55 08             	mov    0x8(%ebp),%edx
  800a1a:	88 10                	mov    %dl,(%eax)
}
  800a1c:	90                   	nop
  800a1d:	5d                   	pop    %ebp
  800a1e:	c3                   	ret    

00800a1f <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a1f:	55                   	push   %ebp
  800a20:	89 e5                	mov    %esp,%ebp
  800a22:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a25:	8b 45 08             	mov    0x8(%ebp),%eax
  800a28:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a2e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a31:	8b 45 08             	mov    0x8(%ebp),%eax
  800a34:	01 d0                	add    %edx,%eax
  800a36:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a39:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a40:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a44:	74 06                	je     800a4c <vsnprintf+0x2d>
  800a46:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a4a:	7f 07                	jg     800a53 <vsnprintf+0x34>
		return -E_INVAL;
  800a4c:	b8 03 00 00 00       	mov    $0x3,%eax
  800a51:	eb 20                	jmp    800a73 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a53:	ff 75 14             	pushl  0x14(%ebp)
  800a56:	ff 75 10             	pushl  0x10(%ebp)
  800a59:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a5c:	50                   	push   %eax
  800a5d:	68 e9 09 80 00       	push   $0x8009e9
  800a62:	e8 80 fb ff ff       	call   8005e7 <vprintfmt>
  800a67:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a6a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a6d:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a70:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a73:	c9                   	leave  
  800a74:	c3                   	ret    

00800a75 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a75:	55                   	push   %ebp
  800a76:	89 e5                	mov    %esp,%ebp
  800a78:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a7b:	8d 45 10             	lea    0x10(%ebp),%eax
  800a7e:	83 c0 04             	add    $0x4,%eax
  800a81:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a84:	8b 45 10             	mov    0x10(%ebp),%eax
  800a87:	ff 75 f4             	pushl  -0xc(%ebp)
  800a8a:	50                   	push   %eax
  800a8b:	ff 75 0c             	pushl  0xc(%ebp)
  800a8e:	ff 75 08             	pushl  0x8(%ebp)
  800a91:	e8 89 ff ff ff       	call   800a1f <vsnprintf>
  800a96:	83 c4 10             	add    $0x10,%esp
  800a99:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800a9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800a9f:	c9                   	leave  
  800aa0:	c3                   	ret    

00800aa1 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800aa1:	55                   	push   %ebp
  800aa2:	89 e5                	mov    %esp,%ebp
  800aa4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800aa7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800aae:	eb 06                	jmp    800ab6 <strlen+0x15>
		n++;
  800ab0:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ab3:	ff 45 08             	incl   0x8(%ebp)
  800ab6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab9:	8a 00                	mov    (%eax),%al
  800abb:	84 c0                	test   %al,%al
  800abd:	75 f1                	jne    800ab0 <strlen+0xf>
		n++;
	return n;
  800abf:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ac2:	c9                   	leave  
  800ac3:	c3                   	ret    

00800ac4 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ac4:	55                   	push   %ebp
  800ac5:	89 e5                	mov    %esp,%ebp
  800ac7:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800aca:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ad1:	eb 09                	jmp    800adc <strnlen+0x18>
		n++;
  800ad3:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ad6:	ff 45 08             	incl   0x8(%ebp)
  800ad9:	ff 4d 0c             	decl   0xc(%ebp)
  800adc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ae0:	74 09                	je     800aeb <strnlen+0x27>
  800ae2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae5:	8a 00                	mov    (%eax),%al
  800ae7:	84 c0                	test   %al,%al
  800ae9:	75 e8                	jne    800ad3 <strnlen+0xf>
		n++;
	return n;
  800aeb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800aee:	c9                   	leave  
  800aef:	c3                   	ret    

00800af0 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800af0:	55                   	push   %ebp
  800af1:	89 e5                	mov    %esp,%ebp
  800af3:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800af6:	8b 45 08             	mov    0x8(%ebp),%eax
  800af9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800afc:	90                   	nop
  800afd:	8b 45 08             	mov    0x8(%ebp),%eax
  800b00:	8d 50 01             	lea    0x1(%eax),%edx
  800b03:	89 55 08             	mov    %edx,0x8(%ebp)
  800b06:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b09:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b0c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b0f:	8a 12                	mov    (%edx),%dl
  800b11:	88 10                	mov    %dl,(%eax)
  800b13:	8a 00                	mov    (%eax),%al
  800b15:	84 c0                	test   %al,%al
  800b17:	75 e4                	jne    800afd <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b19:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b1c:	c9                   	leave  
  800b1d:	c3                   	ret    

00800b1e <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b1e:	55                   	push   %ebp
  800b1f:	89 e5                	mov    %esp,%ebp
  800b21:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b24:	8b 45 08             	mov    0x8(%ebp),%eax
  800b27:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b2a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b31:	eb 1f                	jmp    800b52 <strncpy+0x34>
		*dst++ = *src;
  800b33:	8b 45 08             	mov    0x8(%ebp),%eax
  800b36:	8d 50 01             	lea    0x1(%eax),%edx
  800b39:	89 55 08             	mov    %edx,0x8(%ebp)
  800b3c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b3f:	8a 12                	mov    (%edx),%dl
  800b41:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b43:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b46:	8a 00                	mov    (%eax),%al
  800b48:	84 c0                	test   %al,%al
  800b4a:	74 03                	je     800b4f <strncpy+0x31>
			src++;
  800b4c:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b4f:	ff 45 fc             	incl   -0x4(%ebp)
  800b52:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b55:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b58:	72 d9                	jb     800b33 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b5a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b5d:	c9                   	leave  
  800b5e:	c3                   	ret    

00800b5f <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b5f:	55                   	push   %ebp
  800b60:	89 e5                	mov    %esp,%ebp
  800b62:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b65:	8b 45 08             	mov    0x8(%ebp),%eax
  800b68:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b6b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b6f:	74 30                	je     800ba1 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b71:	eb 16                	jmp    800b89 <strlcpy+0x2a>
			*dst++ = *src++;
  800b73:	8b 45 08             	mov    0x8(%ebp),%eax
  800b76:	8d 50 01             	lea    0x1(%eax),%edx
  800b79:	89 55 08             	mov    %edx,0x8(%ebp)
  800b7c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b7f:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b82:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b85:	8a 12                	mov    (%edx),%dl
  800b87:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b89:	ff 4d 10             	decl   0x10(%ebp)
  800b8c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b90:	74 09                	je     800b9b <strlcpy+0x3c>
  800b92:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b95:	8a 00                	mov    (%eax),%al
  800b97:	84 c0                	test   %al,%al
  800b99:	75 d8                	jne    800b73 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800b9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9e:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ba1:	8b 55 08             	mov    0x8(%ebp),%edx
  800ba4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ba7:	29 c2                	sub    %eax,%edx
  800ba9:	89 d0                	mov    %edx,%eax
}
  800bab:	c9                   	leave  
  800bac:	c3                   	ret    

00800bad <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800bad:	55                   	push   %ebp
  800bae:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800bb0:	eb 06                	jmp    800bb8 <strcmp+0xb>
		p++, q++;
  800bb2:	ff 45 08             	incl   0x8(%ebp)
  800bb5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800bb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbb:	8a 00                	mov    (%eax),%al
  800bbd:	84 c0                	test   %al,%al
  800bbf:	74 0e                	je     800bcf <strcmp+0x22>
  800bc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc4:	8a 10                	mov    (%eax),%dl
  800bc6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc9:	8a 00                	mov    (%eax),%al
  800bcb:	38 c2                	cmp    %al,%dl
  800bcd:	74 e3                	je     800bb2 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800bcf:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd2:	8a 00                	mov    (%eax),%al
  800bd4:	0f b6 d0             	movzbl %al,%edx
  800bd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bda:	8a 00                	mov    (%eax),%al
  800bdc:	0f b6 c0             	movzbl %al,%eax
  800bdf:	29 c2                	sub    %eax,%edx
  800be1:	89 d0                	mov    %edx,%eax
}
  800be3:	5d                   	pop    %ebp
  800be4:	c3                   	ret    

00800be5 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800be5:	55                   	push   %ebp
  800be6:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800be8:	eb 09                	jmp    800bf3 <strncmp+0xe>
		n--, p++, q++;
  800bea:	ff 4d 10             	decl   0x10(%ebp)
  800bed:	ff 45 08             	incl   0x8(%ebp)
  800bf0:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800bf3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bf7:	74 17                	je     800c10 <strncmp+0x2b>
  800bf9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfc:	8a 00                	mov    (%eax),%al
  800bfe:	84 c0                	test   %al,%al
  800c00:	74 0e                	je     800c10 <strncmp+0x2b>
  800c02:	8b 45 08             	mov    0x8(%ebp),%eax
  800c05:	8a 10                	mov    (%eax),%dl
  800c07:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0a:	8a 00                	mov    (%eax),%al
  800c0c:	38 c2                	cmp    %al,%dl
  800c0e:	74 da                	je     800bea <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c10:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c14:	75 07                	jne    800c1d <strncmp+0x38>
		return 0;
  800c16:	b8 00 00 00 00       	mov    $0x0,%eax
  800c1b:	eb 14                	jmp    800c31 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c20:	8a 00                	mov    (%eax),%al
  800c22:	0f b6 d0             	movzbl %al,%edx
  800c25:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c28:	8a 00                	mov    (%eax),%al
  800c2a:	0f b6 c0             	movzbl %al,%eax
  800c2d:	29 c2                	sub    %eax,%edx
  800c2f:	89 d0                	mov    %edx,%eax
}
  800c31:	5d                   	pop    %ebp
  800c32:	c3                   	ret    

00800c33 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c33:	55                   	push   %ebp
  800c34:	89 e5                	mov    %esp,%ebp
  800c36:	83 ec 04             	sub    $0x4,%esp
  800c39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c3f:	eb 12                	jmp    800c53 <strchr+0x20>
		if (*s == c)
  800c41:	8b 45 08             	mov    0x8(%ebp),%eax
  800c44:	8a 00                	mov    (%eax),%al
  800c46:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c49:	75 05                	jne    800c50 <strchr+0x1d>
			return (char *) s;
  800c4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4e:	eb 11                	jmp    800c61 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c50:	ff 45 08             	incl   0x8(%ebp)
  800c53:	8b 45 08             	mov    0x8(%ebp),%eax
  800c56:	8a 00                	mov    (%eax),%al
  800c58:	84 c0                	test   %al,%al
  800c5a:	75 e5                	jne    800c41 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c5c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c61:	c9                   	leave  
  800c62:	c3                   	ret    

00800c63 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c63:	55                   	push   %ebp
  800c64:	89 e5                	mov    %esp,%ebp
  800c66:	83 ec 04             	sub    $0x4,%esp
  800c69:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c6f:	eb 0d                	jmp    800c7e <strfind+0x1b>
		if (*s == c)
  800c71:	8b 45 08             	mov    0x8(%ebp),%eax
  800c74:	8a 00                	mov    (%eax),%al
  800c76:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c79:	74 0e                	je     800c89 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c7b:	ff 45 08             	incl   0x8(%ebp)
  800c7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c81:	8a 00                	mov    (%eax),%al
  800c83:	84 c0                	test   %al,%al
  800c85:	75 ea                	jne    800c71 <strfind+0xe>
  800c87:	eb 01                	jmp    800c8a <strfind+0x27>
		if (*s == c)
			break;
  800c89:	90                   	nop
	return (char *) s;
  800c8a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c8d:	c9                   	leave  
  800c8e:	c3                   	ret    

00800c8f <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800c8f:	55                   	push   %ebp
  800c90:	89 e5                	mov    %esp,%ebp
  800c92:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800c95:	8b 45 08             	mov    0x8(%ebp),%eax
  800c98:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800c9b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800c9f:	76 63                	jbe    800d04 <memset+0x75>
		uint64 data_block = c;
  800ca1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca4:	99                   	cltd   
  800ca5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ca8:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800cab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cb1:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800cb5:	c1 e0 08             	shl    $0x8,%eax
  800cb8:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cbb:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800cbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cc1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cc4:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800cc8:	c1 e0 10             	shl    $0x10,%eax
  800ccb:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cce:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800cd1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cd4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cd7:	89 c2                	mov    %eax,%edx
  800cd9:	b8 00 00 00 00       	mov    $0x0,%eax
  800cde:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ce1:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800ce4:	eb 18                	jmp    800cfe <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800ce6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800ce9:	8d 41 08             	lea    0x8(%ecx),%eax
  800cec:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800cef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cf2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cf5:	89 01                	mov    %eax,(%ecx)
  800cf7:	89 51 04             	mov    %edx,0x4(%ecx)
  800cfa:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800cfe:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d02:	77 e2                	ja     800ce6 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d04:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d08:	74 23                	je     800d2d <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d0a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d0d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d10:	eb 0e                	jmp    800d20 <memset+0x91>
			*p8++ = (uint8)c;
  800d12:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d15:	8d 50 01             	lea    0x1(%eax),%edx
  800d18:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d1b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d1e:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d20:	8b 45 10             	mov    0x10(%ebp),%eax
  800d23:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d26:	89 55 10             	mov    %edx,0x10(%ebp)
  800d29:	85 c0                	test   %eax,%eax
  800d2b:	75 e5                	jne    800d12 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d2d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d30:	c9                   	leave  
  800d31:	c3                   	ret    

00800d32 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d32:	55                   	push   %ebp
  800d33:	89 e5                	mov    %esp,%ebp
  800d35:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d3b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d41:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d44:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d48:	76 24                	jbe    800d6e <memcpy+0x3c>
		while(n >= 8){
  800d4a:	eb 1c                	jmp    800d68 <memcpy+0x36>
			*d64 = *s64;
  800d4c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d4f:	8b 50 04             	mov    0x4(%eax),%edx
  800d52:	8b 00                	mov    (%eax),%eax
  800d54:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d57:	89 01                	mov    %eax,(%ecx)
  800d59:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d5c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d60:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d64:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d68:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d6c:	77 de                	ja     800d4c <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d6e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d72:	74 31                	je     800da5 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d74:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d77:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d7a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d7d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d80:	eb 16                	jmp    800d98 <memcpy+0x66>
			*d8++ = *s8++;
  800d82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d85:	8d 50 01             	lea    0x1(%eax),%edx
  800d88:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d8b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d8e:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d91:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800d94:	8a 12                	mov    (%edx),%dl
  800d96:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800d98:	8b 45 10             	mov    0x10(%ebp),%eax
  800d9b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d9e:	89 55 10             	mov    %edx,0x10(%ebp)
  800da1:	85 c0                	test   %eax,%eax
  800da3:	75 dd                	jne    800d82 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800da5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800da8:	c9                   	leave  
  800da9:	c3                   	ret    

00800daa <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800daa:	55                   	push   %ebp
  800dab:	89 e5                	mov    %esp,%ebp
  800dad:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800db0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800db6:	8b 45 08             	mov    0x8(%ebp),%eax
  800db9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800dbc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dbf:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800dc2:	73 50                	jae    800e14 <memmove+0x6a>
  800dc4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800dc7:	8b 45 10             	mov    0x10(%ebp),%eax
  800dca:	01 d0                	add    %edx,%eax
  800dcc:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800dcf:	76 43                	jbe    800e14 <memmove+0x6a>
		s += n;
  800dd1:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd4:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800dd7:	8b 45 10             	mov    0x10(%ebp),%eax
  800dda:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ddd:	eb 10                	jmp    800def <memmove+0x45>
			*--d = *--s;
  800ddf:	ff 4d f8             	decl   -0x8(%ebp)
  800de2:	ff 4d fc             	decl   -0x4(%ebp)
  800de5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800de8:	8a 10                	mov    (%eax),%dl
  800dea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ded:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800def:	8b 45 10             	mov    0x10(%ebp),%eax
  800df2:	8d 50 ff             	lea    -0x1(%eax),%edx
  800df5:	89 55 10             	mov    %edx,0x10(%ebp)
  800df8:	85 c0                	test   %eax,%eax
  800dfa:	75 e3                	jne    800ddf <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800dfc:	eb 23                	jmp    800e21 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800dfe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e01:	8d 50 01             	lea    0x1(%eax),%edx
  800e04:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e07:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e0a:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e0d:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e10:	8a 12                	mov    (%edx),%dl
  800e12:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e14:	8b 45 10             	mov    0x10(%ebp),%eax
  800e17:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e1a:	89 55 10             	mov    %edx,0x10(%ebp)
  800e1d:	85 c0                	test   %eax,%eax
  800e1f:	75 dd                	jne    800dfe <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e21:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e24:	c9                   	leave  
  800e25:	c3                   	ret    

00800e26 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e26:	55                   	push   %ebp
  800e27:	89 e5                	mov    %esp,%ebp
  800e29:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e32:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e35:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e38:	eb 2a                	jmp    800e64 <memcmp+0x3e>
		if (*s1 != *s2)
  800e3a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e3d:	8a 10                	mov    (%eax),%dl
  800e3f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e42:	8a 00                	mov    (%eax),%al
  800e44:	38 c2                	cmp    %al,%dl
  800e46:	74 16                	je     800e5e <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e48:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e4b:	8a 00                	mov    (%eax),%al
  800e4d:	0f b6 d0             	movzbl %al,%edx
  800e50:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e53:	8a 00                	mov    (%eax),%al
  800e55:	0f b6 c0             	movzbl %al,%eax
  800e58:	29 c2                	sub    %eax,%edx
  800e5a:	89 d0                	mov    %edx,%eax
  800e5c:	eb 18                	jmp    800e76 <memcmp+0x50>
		s1++, s2++;
  800e5e:	ff 45 fc             	incl   -0x4(%ebp)
  800e61:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e64:	8b 45 10             	mov    0x10(%ebp),%eax
  800e67:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e6a:	89 55 10             	mov    %edx,0x10(%ebp)
  800e6d:	85 c0                	test   %eax,%eax
  800e6f:	75 c9                	jne    800e3a <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e71:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e76:	c9                   	leave  
  800e77:	c3                   	ret    

00800e78 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e78:	55                   	push   %ebp
  800e79:	89 e5                	mov    %esp,%ebp
  800e7b:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e7e:	8b 55 08             	mov    0x8(%ebp),%edx
  800e81:	8b 45 10             	mov    0x10(%ebp),%eax
  800e84:	01 d0                	add    %edx,%eax
  800e86:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e89:	eb 15                	jmp    800ea0 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8e:	8a 00                	mov    (%eax),%al
  800e90:	0f b6 d0             	movzbl %al,%edx
  800e93:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e96:	0f b6 c0             	movzbl %al,%eax
  800e99:	39 c2                	cmp    %eax,%edx
  800e9b:	74 0d                	je     800eaa <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800e9d:	ff 45 08             	incl   0x8(%ebp)
  800ea0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800ea6:	72 e3                	jb     800e8b <memfind+0x13>
  800ea8:	eb 01                	jmp    800eab <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800eaa:	90                   	nop
	return (void *) s;
  800eab:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800eae:	c9                   	leave  
  800eaf:	c3                   	ret    

00800eb0 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800eb0:	55                   	push   %ebp
  800eb1:	89 e5                	mov    %esp,%ebp
  800eb3:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800eb6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800ebd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800ec4:	eb 03                	jmp    800ec9 <strtol+0x19>
		s++;
  800ec6:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800ec9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecc:	8a 00                	mov    (%eax),%al
  800ece:	3c 20                	cmp    $0x20,%al
  800ed0:	74 f4                	je     800ec6 <strtol+0x16>
  800ed2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed5:	8a 00                	mov    (%eax),%al
  800ed7:	3c 09                	cmp    $0x9,%al
  800ed9:	74 eb                	je     800ec6 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800edb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ede:	8a 00                	mov    (%eax),%al
  800ee0:	3c 2b                	cmp    $0x2b,%al
  800ee2:	75 05                	jne    800ee9 <strtol+0x39>
		s++;
  800ee4:	ff 45 08             	incl   0x8(%ebp)
  800ee7:	eb 13                	jmp    800efc <strtol+0x4c>
	else if (*s == '-')
  800ee9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eec:	8a 00                	mov    (%eax),%al
  800eee:	3c 2d                	cmp    $0x2d,%al
  800ef0:	75 0a                	jne    800efc <strtol+0x4c>
		s++, neg = 1;
  800ef2:	ff 45 08             	incl   0x8(%ebp)
  800ef5:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800efc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f00:	74 06                	je     800f08 <strtol+0x58>
  800f02:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f06:	75 20                	jne    800f28 <strtol+0x78>
  800f08:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0b:	8a 00                	mov    (%eax),%al
  800f0d:	3c 30                	cmp    $0x30,%al
  800f0f:	75 17                	jne    800f28 <strtol+0x78>
  800f11:	8b 45 08             	mov    0x8(%ebp),%eax
  800f14:	40                   	inc    %eax
  800f15:	8a 00                	mov    (%eax),%al
  800f17:	3c 78                	cmp    $0x78,%al
  800f19:	75 0d                	jne    800f28 <strtol+0x78>
		s += 2, base = 16;
  800f1b:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f1f:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f26:	eb 28                	jmp    800f50 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f28:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f2c:	75 15                	jne    800f43 <strtol+0x93>
  800f2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f31:	8a 00                	mov    (%eax),%al
  800f33:	3c 30                	cmp    $0x30,%al
  800f35:	75 0c                	jne    800f43 <strtol+0x93>
		s++, base = 8;
  800f37:	ff 45 08             	incl   0x8(%ebp)
  800f3a:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f41:	eb 0d                	jmp    800f50 <strtol+0xa0>
	else if (base == 0)
  800f43:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f47:	75 07                	jne    800f50 <strtol+0xa0>
		base = 10;
  800f49:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f50:	8b 45 08             	mov    0x8(%ebp),%eax
  800f53:	8a 00                	mov    (%eax),%al
  800f55:	3c 2f                	cmp    $0x2f,%al
  800f57:	7e 19                	jle    800f72 <strtol+0xc2>
  800f59:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5c:	8a 00                	mov    (%eax),%al
  800f5e:	3c 39                	cmp    $0x39,%al
  800f60:	7f 10                	jg     800f72 <strtol+0xc2>
			dig = *s - '0';
  800f62:	8b 45 08             	mov    0x8(%ebp),%eax
  800f65:	8a 00                	mov    (%eax),%al
  800f67:	0f be c0             	movsbl %al,%eax
  800f6a:	83 e8 30             	sub    $0x30,%eax
  800f6d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f70:	eb 42                	jmp    800fb4 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f72:	8b 45 08             	mov    0x8(%ebp),%eax
  800f75:	8a 00                	mov    (%eax),%al
  800f77:	3c 60                	cmp    $0x60,%al
  800f79:	7e 19                	jle    800f94 <strtol+0xe4>
  800f7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7e:	8a 00                	mov    (%eax),%al
  800f80:	3c 7a                	cmp    $0x7a,%al
  800f82:	7f 10                	jg     800f94 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f84:	8b 45 08             	mov    0x8(%ebp),%eax
  800f87:	8a 00                	mov    (%eax),%al
  800f89:	0f be c0             	movsbl %al,%eax
  800f8c:	83 e8 57             	sub    $0x57,%eax
  800f8f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f92:	eb 20                	jmp    800fb4 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800f94:	8b 45 08             	mov    0x8(%ebp),%eax
  800f97:	8a 00                	mov    (%eax),%al
  800f99:	3c 40                	cmp    $0x40,%al
  800f9b:	7e 39                	jle    800fd6 <strtol+0x126>
  800f9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa0:	8a 00                	mov    (%eax),%al
  800fa2:	3c 5a                	cmp    $0x5a,%al
  800fa4:	7f 30                	jg     800fd6 <strtol+0x126>
			dig = *s - 'A' + 10;
  800fa6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa9:	8a 00                	mov    (%eax),%al
  800fab:	0f be c0             	movsbl %al,%eax
  800fae:	83 e8 37             	sub    $0x37,%eax
  800fb1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800fb4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fb7:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fba:	7d 19                	jge    800fd5 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800fbc:	ff 45 08             	incl   0x8(%ebp)
  800fbf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fc2:	0f af 45 10          	imul   0x10(%ebp),%eax
  800fc6:	89 c2                	mov    %eax,%edx
  800fc8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fcb:	01 d0                	add    %edx,%eax
  800fcd:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800fd0:	e9 7b ff ff ff       	jmp    800f50 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800fd5:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fd6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fda:	74 08                	je     800fe4 <strtol+0x134>
		*endptr = (char *) s;
  800fdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fdf:	8b 55 08             	mov    0x8(%ebp),%edx
  800fe2:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800fe4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800fe8:	74 07                	je     800ff1 <strtol+0x141>
  800fea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fed:	f7 d8                	neg    %eax
  800fef:	eb 03                	jmp    800ff4 <strtol+0x144>
  800ff1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800ff4:	c9                   	leave  
  800ff5:	c3                   	ret    

00800ff6 <ltostr>:

void
ltostr(long value, char *str)
{
  800ff6:	55                   	push   %ebp
  800ff7:	89 e5                	mov    %esp,%ebp
  800ff9:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800ffc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801003:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80100a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80100e:	79 13                	jns    801023 <ltostr+0x2d>
	{
		neg = 1;
  801010:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801017:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101a:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80101d:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801020:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801023:	8b 45 08             	mov    0x8(%ebp),%eax
  801026:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80102b:	99                   	cltd   
  80102c:	f7 f9                	idiv   %ecx
  80102e:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801031:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801034:	8d 50 01             	lea    0x1(%eax),%edx
  801037:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80103a:	89 c2                	mov    %eax,%edx
  80103c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80103f:	01 d0                	add    %edx,%eax
  801041:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801044:	83 c2 30             	add    $0x30,%edx
  801047:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801049:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80104c:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801051:	f7 e9                	imul   %ecx
  801053:	c1 fa 02             	sar    $0x2,%edx
  801056:	89 c8                	mov    %ecx,%eax
  801058:	c1 f8 1f             	sar    $0x1f,%eax
  80105b:	29 c2                	sub    %eax,%edx
  80105d:	89 d0                	mov    %edx,%eax
  80105f:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801062:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801066:	75 bb                	jne    801023 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801068:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80106f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801072:	48                   	dec    %eax
  801073:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801076:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80107a:	74 3d                	je     8010b9 <ltostr+0xc3>
		start = 1 ;
  80107c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801083:	eb 34                	jmp    8010b9 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801085:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801088:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108b:	01 d0                	add    %edx,%eax
  80108d:	8a 00                	mov    (%eax),%al
  80108f:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801092:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801095:	8b 45 0c             	mov    0xc(%ebp),%eax
  801098:	01 c2                	add    %eax,%edx
  80109a:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80109d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a0:	01 c8                	add    %ecx,%eax
  8010a2:	8a 00                	mov    (%eax),%al
  8010a4:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8010a6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8010a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ac:	01 c2                	add    %eax,%edx
  8010ae:	8a 45 eb             	mov    -0x15(%ebp),%al
  8010b1:	88 02                	mov    %al,(%edx)
		start++ ;
  8010b3:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8010b6:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010bc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010bf:	7c c4                	jl     801085 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010c1:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8010c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c7:	01 d0                	add    %edx,%eax
  8010c9:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8010cc:	90                   	nop
  8010cd:	c9                   	leave  
  8010ce:	c3                   	ret    

008010cf <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010cf:	55                   	push   %ebp
  8010d0:	89 e5                	mov    %esp,%ebp
  8010d2:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010d5:	ff 75 08             	pushl  0x8(%ebp)
  8010d8:	e8 c4 f9 ff ff       	call   800aa1 <strlen>
  8010dd:	83 c4 04             	add    $0x4,%esp
  8010e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010e3:	ff 75 0c             	pushl  0xc(%ebp)
  8010e6:	e8 b6 f9 ff ff       	call   800aa1 <strlen>
  8010eb:	83 c4 04             	add    $0x4,%esp
  8010ee:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8010f1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8010f8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8010ff:	eb 17                	jmp    801118 <strcconcat+0x49>
		final[s] = str1[s] ;
  801101:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801104:	8b 45 10             	mov    0x10(%ebp),%eax
  801107:	01 c2                	add    %eax,%edx
  801109:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80110c:	8b 45 08             	mov    0x8(%ebp),%eax
  80110f:	01 c8                	add    %ecx,%eax
  801111:	8a 00                	mov    (%eax),%al
  801113:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801115:	ff 45 fc             	incl   -0x4(%ebp)
  801118:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80111b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80111e:	7c e1                	jl     801101 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801120:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801127:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80112e:	eb 1f                	jmp    80114f <strcconcat+0x80>
		final[s++] = str2[i] ;
  801130:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801133:	8d 50 01             	lea    0x1(%eax),%edx
  801136:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801139:	89 c2                	mov    %eax,%edx
  80113b:	8b 45 10             	mov    0x10(%ebp),%eax
  80113e:	01 c2                	add    %eax,%edx
  801140:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801143:	8b 45 0c             	mov    0xc(%ebp),%eax
  801146:	01 c8                	add    %ecx,%eax
  801148:	8a 00                	mov    (%eax),%al
  80114a:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80114c:	ff 45 f8             	incl   -0x8(%ebp)
  80114f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801152:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801155:	7c d9                	jl     801130 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801157:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80115a:	8b 45 10             	mov    0x10(%ebp),%eax
  80115d:	01 d0                	add    %edx,%eax
  80115f:	c6 00 00             	movb   $0x0,(%eax)
}
  801162:	90                   	nop
  801163:	c9                   	leave  
  801164:	c3                   	ret    

00801165 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801165:	55                   	push   %ebp
  801166:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801168:	8b 45 14             	mov    0x14(%ebp),%eax
  80116b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801171:	8b 45 14             	mov    0x14(%ebp),%eax
  801174:	8b 00                	mov    (%eax),%eax
  801176:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80117d:	8b 45 10             	mov    0x10(%ebp),%eax
  801180:	01 d0                	add    %edx,%eax
  801182:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801188:	eb 0c                	jmp    801196 <strsplit+0x31>
			*string++ = 0;
  80118a:	8b 45 08             	mov    0x8(%ebp),%eax
  80118d:	8d 50 01             	lea    0x1(%eax),%edx
  801190:	89 55 08             	mov    %edx,0x8(%ebp)
  801193:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801196:	8b 45 08             	mov    0x8(%ebp),%eax
  801199:	8a 00                	mov    (%eax),%al
  80119b:	84 c0                	test   %al,%al
  80119d:	74 18                	je     8011b7 <strsplit+0x52>
  80119f:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a2:	8a 00                	mov    (%eax),%al
  8011a4:	0f be c0             	movsbl %al,%eax
  8011a7:	50                   	push   %eax
  8011a8:	ff 75 0c             	pushl  0xc(%ebp)
  8011ab:	e8 83 fa ff ff       	call   800c33 <strchr>
  8011b0:	83 c4 08             	add    $0x8,%esp
  8011b3:	85 c0                	test   %eax,%eax
  8011b5:	75 d3                	jne    80118a <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ba:	8a 00                	mov    (%eax),%al
  8011bc:	84 c0                	test   %al,%al
  8011be:	74 5a                	je     80121a <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c3:	8b 00                	mov    (%eax),%eax
  8011c5:	83 f8 0f             	cmp    $0xf,%eax
  8011c8:	75 07                	jne    8011d1 <strsplit+0x6c>
		{
			return 0;
  8011ca:	b8 00 00 00 00       	mov    $0x0,%eax
  8011cf:	eb 66                	jmp    801237 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8011d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d4:	8b 00                	mov    (%eax),%eax
  8011d6:	8d 48 01             	lea    0x1(%eax),%ecx
  8011d9:	8b 55 14             	mov    0x14(%ebp),%edx
  8011dc:	89 0a                	mov    %ecx,(%edx)
  8011de:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e8:	01 c2                	add    %eax,%edx
  8011ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ed:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011ef:	eb 03                	jmp    8011f4 <strsplit+0x8f>
			string++;
  8011f1:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f7:	8a 00                	mov    (%eax),%al
  8011f9:	84 c0                	test   %al,%al
  8011fb:	74 8b                	je     801188 <strsplit+0x23>
  8011fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801200:	8a 00                	mov    (%eax),%al
  801202:	0f be c0             	movsbl %al,%eax
  801205:	50                   	push   %eax
  801206:	ff 75 0c             	pushl  0xc(%ebp)
  801209:	e8 25 fa ff ff       	call   800c33 <strchr>
  80120e:	83 c4 08             	add    $0x8,%esp
  801211:	85 c0                	test   %eax,%eax
  801213:	74 dc                	je     8011f1 <strsplit+0x8c>
			string++;
	}
  801215:	e9 6e ff ff ff       	jmp    801188 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80121a:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80121b:	8b 45 14             	mov    0x14(%ebp),%eax
  80121e:	8b 00                	mov    (%eax),%eax
  801220:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801227:	8b 45 10             	mov    0x10(%ebp),%eax
  80122a:	01 d0                	add    %edx,%eax
  80122c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801232:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801237:	c9                   	leave  
  801238:	c3                   	ret    

00801239 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801239:	55                   	push   %ebp
  80123a:	89 e5                	mov    %esp,%ebp
  80123c:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80123f:	8b 45 08             	mov    0x8(%ebp),%eax
  801242:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801245:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80124c:	eb 4a                	jmp    801298 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80124e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801251:	8b 45 08             	mov    0x8(%ebp),%eax
  801254:	01 c2                	add    %eax,%edx
  801256:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801259:	8b 45 0c             	mov    0xc(%ebp),%eax
  80125c:	01 c8                	add    %ecx,%eax
  80125e:	8a 00                	mov    (%eax),%al
  801260:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801262:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801265:	8b 45 0c             	mov    0xc(%ebp),%eax
  801268:	01 d0                	add    %edx,%eax
  80126a:	8a 00                	mov    (%eax),%al
  80126c:	3c 40                	cmp    $0x40,%al
  80126e:	7e 25                	jle    801295 <str2lower+0x5c>
  801270:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801273:	8b 45 0c             	mov    0xc(%ebp),%eax
  801276:	01 d0                	add    %edx,%eax
  801278:	8a 00                	mov    (%eax),%al
  80127a:	3c 5a                	cmp    $0x5a,%al
  80127c:	7f 17                	jg     801295 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80127e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801281:	8b 45 08             	mov    0x8(%ebp),%eax
  801284:	01 d0                	add    %edx,%eax
  801286:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801289:	8b 55 08             	mov    0x8(%ebp),%edx
  80128c:	01 ca                	add    %ecx,%edx
  80128e:	8a 12                	mov    (%edx),%dl
  801290:	83 c2 20             	add    $0x20,%edx
  801293:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801295:	ff 45 fc             	incl   -0x4(%ebp)
  801298:	ff 75 0c             	pushl  0xc(%ebp)
  80129b:	e8 01 f8 ff ff       	call   800aa1 <strlen>
  8012a0:	83 c4 04             	add    $0x4,%esp
  8012a3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012a6:	7f a6                	jg     80124e <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8012a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012ab:	c9                   	leave  
  8012ac:	c3                   	ret    

008012ad <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8012ad:	55                   	push   %ebp
  8012ae:	89 e5                	mov    %esp,%ebp
  8012b0:	57                   	push   %edi
  8012b1:	56                   	push   %esi
  8012b2:	53                   	push   %ebx
  8012b3:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8012b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012bc:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012bf:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8012c2:	8b 7d 18             	mov    0x18(%ebp),%edi
  8012c5:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8012c8:	cd 30                	int    $0x30
  8012ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8012cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012d0:	83 c4 10             	add    $0x10,%esp
  8012d3:	5b                   	pop    %ebx
  8012d4:	5e                   	pop    %esi
  8012d5:	5f                   	pop    %edi
  8012d6:	5d                   	pop    %ebp
  8012d7:	c3                   	ret    

008012d8 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012d8:	55                   	push   %ebp
  8012d9:	89 e5                	mov    %esp,%ebp
  8012db:	83 ec 04             	sub    $0x4,%esp
  8012de:	8b 45 10             	mov    0x10(%ebp),%eax
  8012e1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012e4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012e7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ee:	6a 00                	push   $0x0
  8012f0:	51                   	push   %ecx
  8012f1:	52                   	push   %edx
  8012f2:	ff 75 0c             	pushl  0xc(%ebp)
  8012f5:	50                   	push   %eax
  8012f6:	6a 00                	push   $0x0
  8012f8:	e8 b0 ff ff ff       	call   8012ad <syscall>
  8012fd:	83 c4 18             	add    $0x18,%esp
}
  801300:	90                   	nop
  801301:	c9                   	leave  
  801302:	c3                   	ret    

00801303 <sys_cgetc>:

int
sys_cgetc(void)
{
  801303:	55                   	push   %ebp
  801304:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801306:	6a 00                	push   $0x0
  801308:	6a 00                	push   $0x0
  80130a:	6a 00                	push   $0x0
  80130c:	6a 00                	push   $0x0
  80130e:	6a 00                	push   $0x0
  801310:	6a 02                	push   $0x2
  801312:	e8 96 ff ff ff       	call   8012ad <syscall>
  801317:	83 c4 18             	add    $0x18,%esp
}
  80131a:	c9                   	leave  
  80131b:	c3                   	ret    

0080131c <sys_lock_cons>:

void sys_lock_cons(void)
{
  80131c:	55                   	push   %ebp
  80131d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80131f:	6a 00                	push   $0x0
  801321:	6a 00                	push   $0x0
  801323:	6a 00                	push   $0x0
  801325:	6a 00                	push   $0x0
  801327:	6a 00                	push   $0x0
  801329:	6a 03                	push   $0x3
  80132b:	e8 7d ff ff ff       	call   8012ad <syscall>
  801330:	83 c4 18             	add    $0x18,%esp
}
  801333:	90                   	nop
  801334:	c9                   	leave  
  801335:	c3                   	ret    

00801336 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801336:	55                   	push   %ebp
  801337:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801339:	6a 00                	push   $0x0
  80133b:	6a 00                	push   $0x0
  80133d:	6a 00                	push   $0x0
  80133f:	6a 00                	push   $0x0
  801341:	6a 00                	push   $0x0
  801343:	6a 04                	push   $0x4
  801345:	e8 63 ff ff ff       	call   8012ad <syscall>
  80134a:	83 c4 18             	add    $0x18,%esp
}
  80134d:	90                   	nop
  80134e:	c9                   	leave  
  80134f:	c3                   	ret    

00801350 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801350:	55                   	push   %ebp
  801351:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801353:	8b 55 0c             	mov    0xc(%ebp),%edx
  801356:	8b 45 08             	mov    0x8(%ebp),%eax
  801359:	6a 00                	push   $0x0
  80135b:	6a 00                	push   $0x0
  80135d:	6a 00                	push   $0x0
  80135f:	52                   	push   %edx
  801360:	50                   	push   %eax
  801361:	6a 08                	push   $0x8
  801363:	e8 45 ff ff ff       	call   8012ad <syscall>
  801368:	83 c4 18             	add    $0x18,%esp
}
  80136b:	c9                   	leave  
  80136c:	c3                   	ret    

0080136d <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80136d:	55                   	push   %ebp
  80136e:	89 e5                	mov    %esp,%ebp
  801370:	56                   	push   %esi
  801371:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801372:	8b 75 18             	mov    0x18(%ebp),%esi
  801375:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801378:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80137b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80137e:	8b 45 08             	mov    0x8(%ebp),%eax
  801381:	56                   	push   %esi
  801382:	53                   	push   %ebx
  801383:	51                   	push   %ecx
  801384:	52                   	push   %edx
  801385:	50                   	push   %eax
  801386:	6a 09                	push   $0x9
  801388:	e8 20 ff ff ff       	call   8012ad <syscall>
  80138d:	83 c4 18             	add    $0x18,%esp
}
  801390:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801393:	5b                   	pop    %ebx
  801394:	5e                   	pop    %esi
  801395:	5d                   	pop    %ebp
  801396:	c3                   	ret    

00801397 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801397:	55                   	push   %ebp
  801398:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80139a:	6a 00                	push   $0x0
  80139c:	6a 00                	push   $0x0
  80139e:	6a 00                	push   $0x0
  8013a0:	6a 00                	push   $0x0
  8013a2:	ff 75 08             	pushl  0x8(%ebp)
  8013a5:	6a 0a                	push   $0xa
  8013a7:	e8 01 ff ff ff       	call   8012ad <syscall>
  8013ac:	83 c4 18             	add    $0x18,%esp
}
  8013af:	c9                   	leave  
  8013b0:	c3                   	ret    

008013b1 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8013b1:	55                   	push   %ebp
  8013b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8013b4:	6a 00                	push   $0x0
  8013b6:	6a 00                	push   $0x0
  8013b8:	6a 00                	push   $0x0
  8013ba:	ff 75 0c             	pushl  0xc(%ebp)
  8013bd:	ff 75 08             	pushl  0x8(%ebp)
  8013c0:	6a 0b                	push   $0xb
  8013c2:	e8 e6 fe ff ff       	call   8012ad <syscall>
  8013c7:	83 c4 18             	add    $0x18,%esp
}
  8013ca:	c9                   	leave  
  8013cb:	c3                   	ret    

008013cc <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8013cc:	55                   	push   %ebp
  8013cd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013cf:	6a 00                	push   $0x0
  8013d1:	6a 00                	push   $0x0
  8013d3:	6a 00                	push   $0x0
  8013d5:	6a 00                	push   $0x0
  8013d7:	6a 00                	push   $0x0
  8013d9:	6a 0c                	push   $0xc
  8013db:	e8 cd fe ff ff       	call   8012ad <syscall>
  8013e0:	83 c4 18             	add    $0x18,%esp
}
  8013e3:	c9                   	leave  
  8013e4:	c3                   	ret    

008013e5 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013e5:	55                   	push   %ebp
  8013e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013e8:	6a 00                	push   $0x0
  8013ea:	6a 00                	push   $0x0
  8013ec:	6a 00                	push   $0x0
  8013ee:	6a 00                	push   $0x0
  8013f0:	6a 00                	push   $0x0
  8013f2:	6a 0d                	push   $0xd
  8013f4:	e8 b4 fe ff ff       	call   8012ad <syscall>
  8013f9:	83 c4 18             	add    $0x18,%esp
}
  8013fc:	c9                   	leave  
  8013fd:	c3                   	ret    

008013fe <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8013fe:	55                   	push   %ebp
  8013ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801401:	6a 00                	push   $0x0
  801403:	6a 00                	push   $0x0
  801405:	6a 00                	push   $0x0
  801407:	6a 00                	push   $0x0
  801409:	6a 00                	push   $0x0
  80140b:	6a 0e                	push   $0xe
  80140d:	e8 9b fe ff ff       	call   8012ad <syscall>
  801412:	83 c4 18             	add    $0x18,%esp
}
  801415:	c9                   	leave  
  801416:	c3                   	ret    

00801417 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801417:	55                   	push   %ebp
  801418:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80141a:	6a 00                	push   $0x0
  80141c:	6a 00                	push   $0x0
  80141e:	6a 00                	push   $0x0
  801420:	6a 00                	push   $0x0
  801422:	6a 00                	push   $0x0
  801424:	6a 0f                	push   $0xf
  801426:	e8 82 fe ff ff       	call   8012ad <syscall>
  80142b:	83 c4 18             	add    $0x18,%esp
}
  80142e:	c9                   	leave  
  80142f:	c3                   	ret    

00801430 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801430:	55                   	push   %ebp
  801431:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801433:	6a 00                	push   $0x0
  801435:	6a 00                	push   $0x0
  801437:	6a 00                	push   $0x0
  801439:	6a 00                	push   $0x0
  80143b:	ff 75 08             	pushl  0x8(%ebp)
  80143e:	6a 10                	push   $0x10
  801440:	e8 68 fe ff ff       	call   8012ad <syscall>
  801445:	83 c4 18             	add    $0x18,%esp
}
  801448:	c9                   	leave  
  801449:	c3                   	ret    

0080144a <sys_scarce_memory>:

void sys_scarce_memory()
{
  80144a:	55                   	push   %ebp
  80144b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80144d:	6a 00                	push   $0x0
  80144f:	6a 00                	push   $0x0
  801451:	6a 00                	push   $0x0
  801453:	6a 00                	push   $0x0
  801455:	6a 00                	push   $0x0
  801457:	6a 11                	push   $0x11
  801459:	e8 4f fe ff ff       	call   8012ad <syscall>
  80145e:	83 c4 18             	add    $0x18,%esp
}
  801461:	90                   	nop
  801462:	c9                   	leave  
  801463:	c3                   	ret    

00801464 <sys_cputc>:

void
sys_cputc(const char c)
{
  801464:	55                   	push   %ebp
  801465:	89 e5                	mov    %esp,%ebp
  801467:	83 ec 04             	sub    $0x4,%esp
  80146a:	8b 45 08             	mov    0x8(%ebp),%eax
  80146d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801470:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801474:	6a 00                	push   $0x0
  801476:	6a 00                	push   $0x0
  801478:	6a 00                	push   $0x0
  80147a:	6a 00                	push   $0x0
  80147c:	50                   	push   %eax
  80147d:	6a 01                	push   $0x1
  80147f:	e8 29 fe ff ff       	call   8012ad <syscall>
  801484:	83 c4 18             	add    $0x18,%esp
}
  801487:	90                   	nop
  801488:	c9                   	leave  
  801489:	c3                   	ret    

0080148a <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80148a:	55                   	push   %ebp
  80148b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80148d:	6a 00                	push   $0x0
  80148f:	6a 00                	push   $0x0
  801491:	6a 00                	push   $0x0
  801493:	6a 00                	push   $0x0
  801495:	6a 00                	push   $0x0
  801497:	6a 14                	push   $0x14
  801499:	e8 0f fe ff ff       	call   8012ad <syscall>
  80149e:	83 c4 18             	add    $0x18,%esp
}
  8014a1:	90                   	nop
  8014a2:	c9                   	leave  
  8014a3:	c3                   	ret    

008014a4 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8014a4:	55                   	push   %ebp
  8014a5:	89 e5                	mov    %esp,%ebp
  8014a7:	83 ec 04             	sub    $0x4,%esp
  8014aa:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ad:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8014b0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014b3:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ba:	6a 00                	push   $0x0
  8014bc:	51                   	push   %ecx
  8014bd:	52                   	push   %edx
  8014be:	ff 75 0c             	pushl  0xc(%ebp)
  8014c1:	50                   	push   %eax
  8014c2:	6a 15                	push   $0x15
  8014c4:	e8 e4 fd ff ff       	call   8012ad <syscall>
  8014c9:	83 c4 18             	add    $0x18,%esp
}
  8014cc:	c9                   	leave  
  8014cd:	c3                   	ret    

008014ce <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014ce:	55                   	push   %ebp
  8014cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8014d1:	8b 55 10             	mov    0x10(%ebp),%edx
  8014d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d7:	6a 00                	push   $0x0
  8014d9:	6a 00                	push   $0x0
  8014db:	52                   	push   %edx
  8014dc:	50                   	push   %eax
  8014dd:	ff 75 08             	pushl  0x8(%ebp)
  8014e0:	6a 16                	push   $0x16
  8014e2:	e8 c6 fd ff ff       	call   8012ad <syscall>
  8014e7:	83 c4 18             	add    $0x18,%esp
}
  8014ea:	c9                   	leave  
  8014eb:	c3                   	ret    

008014ec <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8014ec:	55                   	push   %ebp
  8014ed:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f5:	6a 00                	push   $0x0
  8014f7:	6a 00                	push   $0x0
  8014f9:	6a 00                	push   $0x0
  8014fb:	52                   	push   %edx
  8014fc:	50                   	push   %eax
  8014fd:	6a 17                	push   $0x17
  8014ff:	e8 a9 fd ff ff       	call   8012ad <syscall>
  801504:	83 c4 18             	add    $0x18,%esp
}
  801507:	c9                   	leave  
  801508:	c3                   	ret    

00801509 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801509:	55                   	push   %ebp
  80150a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80150c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80150f:	8b 45 08             	mov    0x8(%ebp),%eax
  801512:	6a 00                	push   $0x0
  801514:	6a 00                	push   $0x0
  801516:	6a 00                	push   $0x0
  801518:	52                   	push   %edx
  801519:	50                   	push   %eax
  80151a:	6a 18                	push   $0x18
  80151c:	e8 8c fd ff ff       	call   8012ad <syscall>
  801521:	83 c4 18             	add    $0x18,%esp
}
  801524:	c9                   	leave  
  801525:	c3                   	ret    

00801526 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801526:	55                   	push   %ebp
  801527:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801529:	8b 45 08             	mov    0x8(%ebp),%eax
  80152c:	6a 00                	push   $0x0
  80152e:	ff 75 14             	pushl  0x14(%ebp)
  801531:	ff 75 10             	pushl  0x10(%ebp)
  801534:	ff 75 0c             	pushl  0xc(%ebp)
  801537:	50                   	push   %eax
  801538:	6a 19                	push   $0x19
  80153a:	e8 6e fd ff ff       	call   8012ad <syscall>
  80153f:	83 c4 18             	add    $0x18,%esp
}
  801542:	c9                   	leave  
  801543:	c3                   	ret    

00801544 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801544:	55                   	push   %ebp
  801545:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801547:	8b 45 08             	mov    0x8(%ebp),%eax
  80154a:	6a 00                	push   $0x0
  80154c:	6a 00                	push   $0x0
  80154e:	6a 00                	push   $0x0
  801550:	6a 00                	push   $0x0
  801552:	50                   	push   %eax
  801553:	6a 1a                	push   $0x1a
  801555:	e8 53 fd ff ff       	call   8012ad <syscall>
  80155a:	83 c4 18             	add    $0x18,%esp
}
  80155d:	90                   	nop
  80155e:	c9                   	leave  
  80155f:	c3                   	ret    

00801560 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801560:	55                   	push   %ebp
  801561:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801563:	8b 45 08             	mov    0x8(%ebp),%eax
  801566:	6a 00                	push   $0x0
  801568:	6a 00                	push   $0x0
  80156a:	6a 00                	push   $0x0
  80156c:	6a 00                	push   $0x0
  80156e:	50                   	push   %eax
  80156f:	6a 1b                	push   $0x1b
  801571:	e8 37 fd ff ff       	call   8012ad <syscall>
  801576:	83 c4 18             	add    $0x18,%esp
}
  801579:	c9                   	leave  
  80157a:	c3                   	ret    

0080157b <sys_getenvid>:

int32 sys_getenvid(void)
{
  80157b:	55                   	push   %ebp
  80157c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80157e:	6a 00                	push   $0x0
  801580:	6a 00                	push   $0x0
  801582:	6a 00                	push   $0x0
  801584:	6a 00                	push   $0x0
  801586:	6a 00                	push   $0x0
  801588:	6a 05                	push   $0x5
  80158a:	e8 1e fd ff ff       	call   8012ad <syscall>
  80158f:	83 c4 18             	add    $0x18,%esp
}
  801592:	c9                   	leave  
  801593:	c3                   	ret    

00801594 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801594:	55                   	push   %ebp
  801595:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801597:	6a 00                	push   $0x0
  801599:	6a 00                	push   $0x0
  80159b:	6a 00                	push   $0x0
  80159d:	6a 00                	push   $0x0
  80159f:	6a 00                	push   $0x0
  8015a1:	6a 06                	push   $0x6
  8015a3:	e8 05 fd ff ff       	call   8012ad <syscall>
  8015a8:	83 c4 18             	add    $0x18,%esp
}
  8015ab:	c9                   	leave  
  8015ac:	c3                   	ret    

008015ad <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8015ad:	55                   	push   %ebp
  8015ae:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8015b0:	6a 00                	push   $0x0
  8015b2:	6a 00                	push   $0x0
  8015b4:	6a 00                	push   $0x0
  8015b6:	6a 00                	push   $0x0
  8015b8:	6a 00                	push   $0x0
  8015ba:	6a 07                	push   $0x7
  8015bc:	e8 ec fc ff ff       	call   8012ad <syscall>
  8015c1:	83 c4 18             	add    $0x18,%esp
}
  8015c4:	c9                   	leave  
  8015c5:	c3                   	ret    

008015c6 <sys_exit_env>:


void sys_exit_env(void)
{
  8015c6:	55                   	push   %ebp
  8015c7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8015c9:	6a 00                	push   $0x0
  8015cb:	6a 00                	push   $0x0
  8015cd:	6a 00                	push   $0x0
  8015cf:	6a 00                	push   $0x0
  8015d1:	6a 00                	push   $0x0
  8015d3:	6a 1c                	push   $0x1c
  8015d5:	e8 d3 fc ff ff       	call   8012ad <syscall>
  8015da:	83 c4 18             	add    $0x18,%esp
}
  8015dd:	90                   	nop
  8015de:	c9                   	leave  
  8015df:	c3                   	ret    

008015e0 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015e0:	55                   	push   %ebp
  8015e1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015e3:	6a 00                	push   $0x0
  8015e5:	6a 00                	push   $0x0
  8015e7:	ff 75 10             	pushl  0x10(%ebp)
  8015ea:	ff 75 0c             	pushl  0xc(%ebp)
  8015ed:	ff 75 08             	pushl  0x8(%ebp)
  8015f0:	6a 13                	push   $0x13
  8015f2:	e8 b6 fc ff ff       	call   8012ad <syscall>
  8015f7:	83 c4 18             	add    $0x18,%esp
	return ;
  8015fa:	90                   	nop
}
  8015fb:	c9                   	leave  
  8015fc:	c3                   	ret    

008015fd <sys_rcr2>:
uint32 sys_rcr2()
{
  8015fd:	55                   	push   %ebp
  8015fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801600:	6a 00                	push   $0x0
  801602:	6a 00                	push   $0x0
  801604:	6a 00                	push   $0x0
  801606:	6a 00                	push   $0x0
  801608:	6a 00                	push   $0x0
  80160a:	6a 1e                	push   $0x1e
  80160c:	e8 9c fc ff ff       	call   8012ad <syscall>
  801611:	83 c4 18             	add    $0x18,%esp
}
  801614:	c9                   	leave  
  801615:	c3                   	ret    

00801616 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801616:	55                   	push   %ebp
  801617:	89 e5                	mov    %esp,%ebp
  801619:	83 ec 04             	sub    $0x4,%esp
  80161c:	8b 45 08             	mov    0x8(%ebp),%eax
  80161f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801622:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801626:	6a 00                	push   $0x0
  801628:	6a 00                	push   $0x0
  80162a:	6a 00                	push   $0x0
  80162c:	6a 00                	push   $0x0
  80162e:	50                   	push   %eax
  80162f:	6a 1f                	push   $0x1f
  801631:	e8 77 fc ff ff       	call   8012ad <syscall>
  801636:	83 c4 18             	add    $0x18,%esp
	return ;
  801639:	90                   	nop
}
  80163a:	c9                   	leave  
  80163b:	c3                   	ret    

0080163c <rsttst>:
void rsttst()
{
  80163c:	55                   	push   %ebp
  80163d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80163f:	6a 00                	push   $0x0
  801641:	6a 00                	push   $0x0
  801643:	6a 00                	push   $0x0
  801645:	6a 00                	push   $0x0
  801647:	6a 00                	push   $0x0
  801649:	6a 21                	push   $0x21
  80164b:	e8 5d fc ff ff       	call   8012ad <syscall>
  801650:	83 c4 18             	add    $0x18,%esp
	return ;
  801653:	90                   	nop
}
  801654:	c9                   	leave  
  801655:	c3                   	ret    

00801656 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801656:	55                   	push   %ebp
  801657:	89 e5                	mov    %esp,%ebp
  801659:	83 ec 04             	sub    $0x4,%esp
  80165c:	8b 45 14             	mov    0x14(%ebp),%eax
  80165f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801662:	8b 55 18             	mov    0x18(%ebp),%edx
  801665:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801669:	52                   	push   %edx
  80166a:	50                   	push   %eax
  80166b:	ff 75 10             	pushl  0x10(%ebp)
  80166e:	ff 75 0c             	pushl  0xc(%ebp)
  801671:	ff 75 08             	pushl  0x8(%ebp)
  801674:	6a 20                	push   $0x20
  801676:	e8 32 fc ff ff       	call   8012ad <syscall>
  80167b:	83 c4 18             	add    $0x18,%esp
	return ;
  80167e:	90                   	nop
}
  80167f:	c9                   	leave  
  801680:	c3                   	ret    

00801681 <chktst>:
void chktst(uint32 n)
{
  801681:	55                   	push   %ebp
  801682:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801684:	6a 00                	push   $0x0
  801686:	6a 00                	push   $0x0
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	ff 75 08             	pushl  0x8(%ebp)
  80168f:	6a 22                	push   $0x22
  801691:	e8 17 fc ff ff       	call   8012ad <syscall>
  801696:	83 c4 18             	add    $0x18,%esp
	return ;
  801699:	90                   	nop
}
  80169a:	c9                   	leave  
  80169b:	c3                   	ret    

0080169c <inctst>:

void inctst()
{
  80169c:	55                   	push   %ebp
  80169d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80169f:	6a 00                	push   $0x0
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 23                	push   $0x23
  8016ab:	e8 fd fb ff ff       	call   8012ad <syscall>
  8016b0:	83 c4 18             	add    $0x18,%esp
	return ;
  8016b3:	90                   	nop
}
  8016b4:	c9                   	leave  
  8016b5:	c3                   	ret    

008016b6 <gettst>:
uint32 gettst()
{
  8016b6:	55                   	push   %ebp
  8016b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016b9:	6a 00                	push   $0x0
  8016bb:	6a 00                	push   $0x0
  8016bd:	6a 00                	push   $0x0
  8016bf:	6a 00                	push   $0x0
  8016c1:	6a 00                	push   $0x0
  8016c3:	6a 24                	push   $0x24
  8016c5:	e8 e3 fb ff ff       	call   8012ad <syscall>
  8016ca:	83 c4 18             	add    $0x18,%esp
}
  8016cd:	c9                   	leave  
  8016ce:	c3                   	ret    

008016cf <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016cf:	55                   	push   %ebp
  8016d0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8016d2:	6a 00                	push   $0x0
  8016d4:	6a 00                	push   $0x0
  8016d6:	6a 00                	push   $0x0
  8016d8:	6a 00                	push   $0x0
  8016da:	6a 00                	push   $0x0
  8016dc:	6a 25                	push   $0x25
  8016de:	e8 ca fb ff ff       	call   8012ad <syscall>
  8016e3:	83 c4 18             	add    $0x18,%esp
  8016e6:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  8016eb:	a1 48 30 80 00       	mov    0x803048,%eax
}
  8016f0:	c9                   	leave  
  8016f1:	c3                   	ret    

008016f2 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8016f2:	55                   	push   %ebp
  8016f3:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8016f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f8:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	6a 00                	push   $0x0
  801703:	6a 00                	push   $0x0
  801705:	ff 75 08             	pushl  0x8(%ebp)
  801708:	6a 26                	push   $0x26
  80170a:	e8 9e fb ff ff       	call   8012ad <syscall>
  80170f:	83 c4 18             	add    $0x18,%esp
	return ;
  801712:	90                   	nop
}
  801713:	c9                   	leave  
  801714:	c3                   	ret    

00801715 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801715:	55                   	push   %ebp
  801716:	89 e5                	mov    %esp,%ebp
  801718:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801719:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80171c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80171f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801722:	8b 45 08             	mov    0x8(%ebp),%eax
  801725:	6a 00                	push   $0x0
  801727:	53                   	push   %ebx
  801728:	51                   	push   %ecx
  801729:	52                   	push   %edx
  80172a:	50                   	push   %eax
  80172b:	6a 27                	push   $0x27
  80172d:	e8 7b fb ff ff       	call   8012ad <syscall>
  801732:	83 c4 18             	add    $0x18,%esp
}
  801735:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801738:	c9                   	leave  
  801739:	c3                   	ret    

0080173a <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80173a:	55                   	push   %ebp
  80173b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80173d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801740:	8b 45 08             	mov    0x8(%ebp),%eax
  801743:	6a 00                	push   $0x0
  801745:	6a 00                	push   $0x0
  801747:	6a 00                	push   $0x0
  801749:	52                   	push   %edx
  80174a:	50                   	push   %eax
  80174b:	6a 28                	push   $0x28
  80174d:	e8 5b fb ff ff       	call   8012ad <syscall>
  801752:	83 c4 18             	add    $0x18,%esp
}
  801755:	c9                   	leave  
  801756:	c3                   	ret    

00801757 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801757:	55                   	push   %ebp
  801758:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80175a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80175d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801760:	8b 45 08             	mov    0x8(%ebp),%eax
  801763:	6a 00                	push   $0x0
  801765:	51                   	push   %ecx
  801766:	ff 75 10             	pushl  0x10(%ebp)
  801769:	52                   	push   %edx
  80176a:	50                   	push   %eax
  80176b:	6a 29                	push   $0x29
  80176d:	e8 3b fb ff ff       	call   8012ad <syscall>
  801772:	83 c4 18             	add    $0x18,%esp
}
  801775:	c9                   	leave  
  801776:	c3                   	ret    

00801777 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801777:	55                   	push   %ebp
  801778:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80177a:	6a 00                	push   $0x0
  80177c:	6a 00                	push   $0x0
  80177e:	ff 75 10             	pushl  0x10(%ebp)
  801781:	ff 75 0c             	pushl  0xc(%ebp)
  801784:	ff 75 08             	pushl  0x8(%ebp)
  801787:	6a 12                	push   $0x12
  801789:	e8 1f fb ff ff       	call   8012ad <syscall>
  80178e:	83 c4 18             	add    $0x18,%esp
	return ;
  801791:	90                   	nop
}
  801792:	c9                   	leave  
  801793:	c3                   	ret    

00801794 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801794:	55                   	push   %ebp
  801795:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801797:	8b 55 0c             	mov    0xc(%ebp),%edx
  80179a:	8b 45 08             	mov    0x8(%ebp),%eax
  80179d:	6a 00                	push   $0x0
  80179f:	6a 00                	push   $0x0
  8017a1:	6a 00                	push   $0x0
  8017a3:	52                   	push   %edx
  8017a4:	50                   	push   %eax
  8017a5:	6a 2a                	push   $0x2a
  8017a7:	e8 01 fb ff ff       	call   8012ad <syscall>
  8017ac:	83 c4 18             	add    $0x18,%esp
	return;
  8017af:	90                   	nop
}
  8017b0:	c9                   	leave  
  8017b1:	c3                   	ret    

008017b2 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8017b2:	55                   	push   %ebp
  8017b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8017b5:	6a 00                	push   $0x0
  8017b7:	6a 00                	push   $0x0
  8017b9:	6a 00                	push   $0x0
  8017bb:	6a 00                	push   $0x0
  8017bd:	6a 00                	push   $0x0
  8017bf:	6a 2b                	push   $0x2b
  8017c1:	e8 e7 fa ff ff       	call   8012ad <syscall>
  8017c6:	83 c4 18             	add    $0x18,%esp
}
  8017c9:	c9                   	leave  
  8017ca:	c3                   	ret    

008017cb <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8017cb:	55                   	push   %ebp
  8017cc:	89 e5                	mov    %esp,%ebp
  8017ce:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8017d1:	83 ec 04             	sub    $0x4,%esp
  8017d4:	68 a8 22 80 00       	push   $0x8022a8
  8017d9:	68 0a 01 00 00       	push   $0x10a
  8017de:	68 b8 22 80 00       	push   $0x8022b8
  8017e3:	e8 38 00 00 00       	call   801820 <_panic>

008017e8 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017e8:	55                   	push   %ebp
  8017e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017eb:	6a 00                	push   $0x0
  8017ed:	6a 00                	push   $0x0
  8017ef:	6a 00                	push   $0x0
  8017f1:	ff 75 0c             	pushl  0xc(%ebp)
  8017f4:	ff 75 08             	pushl  0x8(%ebp)
  8017f7:	6a 33                	push   $0x33
  8017f9:	e8 af fa ff ff       	call   8012ad <syscall>
  8017fe:	83 c4 18             	add    $0x18,%esp
	return;
  801801:	90                   	nop
}
  801802:	c9                   	leave  
  801803:	c3                   	ret    

00801804 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801804:	55                   	push   %ebp
  801805:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801807:	6a 00                	push   $0x0
  801809:	6a 00                	push   $0x0
  80180b:	6a 00                	push   $0x0
  80180d:	ff 75 0c             	pushl  0xc(%ebp)
  801810:	ff 75 08             	pushl  0x8(%ebp)
  801813:	6a 34                	push   $0x34
  801815:	e8 93 fa ff ff       	call   8012ad <syscall>
  80181a:	83 c4 18             	add    $0x18,%esp
	return ;
  80181d:	90                   	nop
}
  80181e:	c9                   	leave  
  80181f:	c3                   	ret    

00801820 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801820:	55                   	push   %ebp
  801821:	89 e5                	mov    %esp,%ebp
  801823:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801826:	8d 45 10             	lea    0x10(%ebp),%eax
  801829:	83 c0 04             	add    $0x4,%eax
  80182c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80182f:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801834:	85 c0                	test   %eax,%eax
  801836:	74 16                	je     80184e <_panic+0x2e>
		cprintf("%s: ", argv0);
  801838:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80183d:	83 ec 08             	sub    $0x8,%esp
  801840:	50                   	push   %eax
  801841:	68 c8 22 80 00       	push   $0x8022c8
  801846:	e8 7d eb ff ff       	call   8003c8 <cprintf>
  80184b:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80184e:	a1 04 30 80 00       	mov    0x803004,%eax
  801853:	83 ec 0c             	sub    $0xc,%esp
  801856:	ff 75 0c             	pushl  0xc(%ebp)
  801859:	ff 75 08             	pushl  0x8(%ebp)
  80185c:	50                   	push   %eax
  80185d:	68 d0 22 80 00       	push   $0x8022d0
  801862:	6a 74                	push   $0x74
  801864:	e8 8c eb ff ff       	call   8003f5 <cprintf_colored>
  801869:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80186c:	8b 45 10             	mov    0x10(%ebp),%eax
  80186f:	83 ec 08             	sub    $0x8,%esp
  801872:	ff 75 f4             	pushl  -0xc(%ebp)
  801875:	50                   	push   %eax
  801876:	e8 de ea ff ff       	call   800359 <vcprintf>
  80187b:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80187e:	83 ec 08             	sub    $0x8,%esp
  801881:	6a 00                	push   $0x0
  801883:	68 f8 22 80 00       	push   $0x8022f8
  801888:	e8 cc ea ff ff       	call   800359 <vcprintf>
  80188d:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801890:	e8 45 ea ff ff       	call   8002da <exit>

	// should not return here
	while (1) ;
  801895:	eb fe                	jmp    801895 <_panic+0x75>

00801897 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801897:	55                   	push   %ebp
  801898:	89 e5                	mov    %esp,%ebp
  80189a:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80189d:	a1 20 30 80 00       	mov    0x803020,%eax
  8018a2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8018a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018ab:	39 c2                	cmp    %eax,%edx
  8018ad:	74 14                	je     8018c3 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8018af:	83 ec 04             	sub    $0x4,%esp
  8018b2:	68 fc 22 80 00       	push   $0x8022fc
  8018b7:	6a 26                	push   $0x26
  8018b9:	68 48 23 80 00       	push   $0x802348
  8018be:	e8 5d ff ff ff       	call   801820 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8018c3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8018ca:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018d1:	e9 c5 00 00 00       	jmp    80199b <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e3:	01 d0                	add    %edx,%eax
  8018e5:	8b 00                	mov    (%eax),%eax
  8018e7:	85 c0                	test   %eax,%eax
  8018e9:	75 08                	jne    8018f3 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018eb:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8018ee:	e9 a5 00 00 00       	jmp    801998 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8018f3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018fa:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801901:	eb 69                	jmp    80196c <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801903:	a1 20 30 80 00       	mov    0x803020,%eax
  801908:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80190e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801911:	89 d0                	mov    %edx,%eax
  801913:	01 c0                	add    %eax,%eax
  801915:	01 d0                	add    %edx,%eax
  801917:	c1 e0 03             	shl    $0x3,%eax
  80191a:	01 c8                	add    %ecx,%eax
  80191c:	8a 40 04             	mov    0x4(%eax),%al
  80191f:	84 c0                	test   %al,%al
  801921:	75 46                	jne    801969 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801923:	a1 20 30 80 00       	mov    0x803020,%eax
  801928:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80192e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801931:	89 d0                	mov    %edx,%eax
  801933:	01 c0                	add    %eax,%eax
  801935:	01 d0                	add    %edx,%eax
  801937:	c1 e0 03             	shl    $0x3,%eax
  80193a:	01 c8                	add    %ecx,%eax
  80193c:	8b 00                	mov    (%eax),%eax
  80193e:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801941:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801944:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801949:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80194b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80194e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801955:	8b 45 08             	mov    0x8(%ebp),%eax
  801958:	01 c8                	add    %ecx,%eax
  80195a:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80195c:	39 c2                	cmp    %eax,%edx
  80195e:	75 09                	jne    801969 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801960:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801967:	eb 15                	jmp    80197e <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801969:	ff 45 e8             	incl   -0x18(%ebp)
  80196c:	a1 20 30 80 00       	mov    0x803020,%eax
  801971:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801977:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80197a:	39 c2                	cmp    %eax,%edx
  80197c:	77 85                	ja     801903 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80197e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801982:	75 14                	jne    801998 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801984:	83 ec 04             	sub    $0x4,%esp
  801987:	68 54 23 80 00       	push   $0x802354
  80198c:	6a 3a                	push   $0x3a
  80198e:	68 48 23 80 00       	push   $0x802348
  801993:	e8 88 fe ff ff       	call   801820 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801998:	ff 45 f0             	incl   -0x10(%ebp)
  80199b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80199e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8019a1:	0f 8c 2f ff ff ff    	jl     8018d6 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8019a7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019ae:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8019b5:	eb 26                	jmp    8019dd <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019b7:	a1 20 30 80 00       	mov    0x803020,%eax
  8019bc:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8019c2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019c5:	89 d0                	mov    %edx,%eax
  8019c7:	01 c0                	add    %eax,%eax
  8019c9:	01 d0                	add    %edx,%eax
  8019cb:	c1 e0 03             	shl    $0x3,%eax
  8019ce:	01 c8                	add    %ecx,%eax
  8019d0:	8a 40 04             	mov    0x4(%eax),%al
  8019d3:	3c 01                	cmp    $0x1,%al
  8019d5:	75 03                	jne    8019da <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019d7:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019da:	ff 45 e0             	incl   -0x20(%ebp)
  8019dd:	a1 20 30 80 00       	mov    0x803020,%eax
  8019e2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8019e8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019eb:	39 c2                	cmp    %eax,%edx
  8019ed:	77 c8                	ja     8019b7 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8019ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019f2:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8019f5:	74 14                	je     801a0b <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8019f7:	83 ec 04             	sub    $0x4,%esp
  8019fa:	68 a8 23 80 00       	push   $0x8023a8
  8019ff:	6a 44                	push   $0x44
  801a01:	68 48 23 80 00       	push   $0x802348
  801a06:	e8 15 fe ff ff       	call   801820 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a0b:	90                   	nop
  801a0c:	c9                   	leave  
  801a0d:	c3                   	ret    
  801a0e:	66 90                	xchg   %ax,%ax

00801a10 <__udivdi3>:
  801a10:	55                   	push   %ebp
  801a11:	57                   	push   %edi
  801a12:	56                   	push   %esi
  801a13:	53                   	push   %ebx
  801a14:	83 ec 1c             	sub    $0x1c,%esp
  801a17:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a1b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a1f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a23:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a27:	89 ca                	mov    %ecx,%edx
  801a29:	89 f8                	mov    %edi,%eax
  801a2b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a2f:	85 f6                	test   %esi,%esi
  801a31:	75 2d                	jne    801a60 <__udivdi3+0x50>
  801a33:	39 cf                	cmp    %ecx,%edi
  801a35:	77 65                	ja     801a9c <__udivdi3+0x8c>
  801a37:	89 fd                	mov    %edi,%ebp
  801a39:	85 ff                	test   %edi,%edi
  801a3b:	75 0b                	jne    801a48 <__udivdi3+0x38>
  801a3d:	b8 01 00 00 00       	mov    $0x1,%eax
  801a42:	31 d2                	xor    %edx,%edx
  801a44:	f7 f7                	div    %edi
  801a46:	89 c5                	mov    %eax,%ebp
  801a48:	31 d2                	xor    %edx,%edx
  801a4a:	89 c8                	mov    %ecx,%eax
  801a4c:	f7 f5                	div    %ebp
  801a4e:	89 c1                	mov    %eax,%ecx
  801a50:	89 d8                	mov    %ebx,%eax
  801a52:	f7 f5                	div    %ebp
  801a54:	89 cf                	mov    %ecx,%edi
  801a56:	89 fa                	mov    %edi,%edx
  801a58:	83 c4 1c             	add    $0x1c,%esp
  801a5b:	5b                   	pop    %ebx
  801a5c:	5e                   	pop    %esi
  801a5d:	5f                   	pop    %edi
  801a5e:	5d                   	pop    %ebp
  801a5f:	c3                   	ret    
  801a60:	39 ce                	cmp    %ecx,%esi
  801a62:	77 28                	ja     801a8c <__udivdi3+0x7c>
  801a64:	0f bd fe             	bsr    %esi,%edi
  801a67:	83 f7 1f             	xor    $0x1f,%edi
  801a6a:	75 40                	jne    801aac <__udivdi3+0x9c>
  801a6c:	39 ce                	cmp    %ecx,%esi
  801a6e:	72 0a                	jb     801a7a <__udivdi3+0x6a>
  801a70:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a74:	0f 87 9e 00 00 00    	ja     801b18 <__udivdi3+0x108>
  801a7a:	b8 01 00 00 00       	mov    $0x1,%eax
  801a7f:	89 fa                	mov    %edi,%edx
  801a81:	83 c4 1c             	add    $0x1c,%esp
  801a84:	5b                   	pop    %ebx
  801a85:	5e                   	pop    %esi
  801a86:	5f                   	pop    %edi
  801a87:	5d                   	pop    %ebp
  801a88:	c3                   	ret    
  801a89:	8d 76 00             	lea    0x0(%esi),%esi
  801a8c:	31 ff                	xor    %edi,%edi
  801a8e:	31 c0                	xor    %eax,%eax
  801a90:	89 fa                	mov    %edi,%edx
  801a92:	83 c4 1c             	add    $0x1c,%esp
  801a95:	5b                   	pop    %ebx
  801a96:	5e                   	pop    %esi
  801a97:	5f                   	pop    %edi
  801a98:	5d                   	pop    %ebp
  801a99:	c3                   	ret    
  801a9a:	66 90                	xchg   %ax,%ax
  801a9c:	89 d8                	mov    %ebx,%eax
  801a9e:	f7 f7                	div    %edi
  801aa0:	31 ff                	xor    %edi,%edi
  801aa2:	89 fa                	mov    %edi,%edx
  801aa4:	83 c4 1c             	add    $0x1c,%esp
  801aa7:	5b                   	pop    %ebx
  801aa8:	5e                   	pop    %esi
  801aa9:	5f                   	pop    %edi
  801aaa:	5d                   	pop    %ebp
  801aab:	c3                   	ret    
  801aac:	bd 20 00 00 00       	mov    $0x20,%ebp
  801ab1:	89 eb                	mov    %ebp,%ebx
  801ab3:	29 fb                	sub    %edi,%ebx
  801ab5:	89 f9                	mov    %edi,%ecx
  801ab7:	d3 e6                	shl    %cl,%esi
  801ab9:	89 c5                	mov    %eax,%ebp
  801abb:	88 d9                	mov    %bl,%cl
  801abd:	d3 ed                	shr    %cl,%ebp
  801abf:	89 e9                	mov    %ebp,%ecx
  801ac1:	09 f1                	or     %esi,%ecx
  801ac3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801ac7:	89 f9                	mov    %edi,%ecx
  801ac9:	d3 e0                	shl    %cl,%eax
  801acb:	89 c5                	mov    %eax,%ebp
  801acd:	89 d6                	mov    %edx,%esi
  801acf:	88 d9                	mov    %bl,%cl
  801ad1:	d3 ee                	shr    %cl,%esi
  801ad3:	89 f9                	mov    %edi,%ecx
  801ad5:	d3 e2                	shl    %cl,%edx
  801ad7:	8b 44 24 08          	mov    0x8(%esp),%eax
  801adb:	88 d9                	mov    %bl,%cl
  801add:	d3 e8                	shr    %cl,%eax
  801adf:	09 c2                	or     %eax,%edx
  801ae1:	89 d0                	mov    %edx,%eax
  801ae3:	89 f2                	mov    %esi,%edx
  801ae5:	f7 74 24 0c          	divl   0xc(%esp)
  801ae9:	89 d6                	mov    %edx,%esi
  801aeb:	89 c3                	mov    %eax,%ebx
  801aed:	f7 e5                	mul    %ebp
  801aef:	39 d6                	cmp    %edx,%esi
  801af1:	72 19                	jb     801b0c <__udivdi3+0xfc>
  801af3:	74 0b                	je     801b00 <__udivdi3+0xf0>
  801af5:	89 d8                	mov    %ebx,%eax
  801af7:	31 ff                	xor    %edi,%edi
  801af9:	e9 58 ff ff ff       	jmp    801a56 <__udivdi3+0x46>
  801afe:	66 90                	xchg   %ax,%ax
  801b00:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b04:	89 f9                	mov    %edi,%ecx
  801b06:	d3 e2                	shl    %cl,%edx
  801b08:	39 c2                	cmp    %eax,%edx
  801b0a:	73 e9                	jae    801af5 <__udivdi3+0xe5>
  801b0c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b0f:	31 ff                	xor    %edi,%edi
  801b11:	e9 40 ff ff ff       	jmp    801a56 <__udivdi3+0x46>
  801b16:	66 90                	xchg   %ax,%ax
  801b18:	31 c0                	xor    %eax,%eax
  801b1a:	e9 37 ff ff ff       	jmp    801a56 <__udivdi3+0x46>
  801b1f:	90                   	nop

00801b20 <__umoddi3>:
  801b20:	55                   	push   %ebp
  801b21:	57                   	push   %edi
  801b22:	56                   	push   %esi
  801b23:	53                   	push   %ebx
  801b24:	83 ec 1c             	sub    $0x1c,%esp
  801b27:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b2b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b2f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b33:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b37:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b3b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b3f:	89 f3                	mov    %esi,%ebx
  801b41:	89 fa                	mov    %edi,%edx
  801b43:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b47:	89 34 24             	mov    %esi,(%esp)
  801b4a:	85 c0                	test   %eax,%eax
  801b4c:	75 1a                	jne    801b68 <__umoddi3+0x48>
  801b4e:	39 f7                	cmp    %esi,%edi
  801b50:	0f 86 a2 00 00 00    	jbe    801bf8 <__umoddi3+0xd8>
  801b56:	89 c8                	mov    %ecx,%eax
  801b58:	89 f2                	mov    %esi,%edx
  801b5a:	f7 f7                	div    %edi
  801b5c:	89 d0                	mov    %edx,%eax
  801b5e:	31 d2                	xor    %edx,%edx
  801b60:	83 c4 1c             	add    $0x1c,%esp
  801b63:	5b                   	pop    %ebx
  801b64:	5e                   	pop    %esi
  801b65:	5f                   	pop    %edi
  801b66:	5d                   	pop    %ebp
  801b67:	c3                   	ret    
  801b68:	39 f0                	cmp    %esi,%eax
  801b6a:	0f 87 ac 00 00 00    	ja     801c1c <__umoddi3+0xfc>
  801b70:	0f bd e8             	bsr    %eax,%ebp
  801b73:	83 f5 1f             	xor    $0x1f,%ebp
  801b76:	0f 84 ac 00 00 00    	je     801c28 <__umoddi3+0x108>
  801b7c:	bf 20 00 00 00       	mov    $0x20,%edi
  801b81:	29 ef                	sub    %ebp,%edi
  801b83:	89 fe                	mov    %edi,%esi
  801b85:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b89:	89 e9                	mov    %ebp,%ecx
  801b8b:	d3 e0                	shl    %cl,%eax
  801b8d:	89 d7                	mov    %edx,%edi
  801b8f:	89 f1                	mov    %esi,%ecx
  801b91:	d3 ef                	shr    %cl,%edi
  801b93:	09 c7                	or     %eax,%edi
  801b95:	89 e9                	mov    %ebp,%ecx
  801b97:	d3 e2                	shl    %cl,%edx
  801b99:	89 14 24             	mov    %edx,(%esp)
  801b9c:	89 d8                	mov    %ebx,%eax
  801b9e:	d3 e0                	shl    %cl,%eax
  801ba0:	89 c2                	mov    %eax,%edx
  801ba2:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ba6:	d3 e0                	shl    %cl,%eax
  801ba8:	89 44 24 04          	mov    %eax,0x4(%esp)
  801bac:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bb0:	89 f1                	mov    %esi,%ecx
  801bb2:	d3 e8                	shr    %cl,%eax
  801bb4:	09 d0                	or     %edx,%eax
  801bb6:	d3 eb                	shr    %cl,%ebx
  801bb8:	89 da                	mov    %ebx,%edx
  801bba:	f7 f7                	div    %edi
  801bbc:	89 d3                	mov    %edx,%ebx
  801bbe:	f7 24 24             	mull   (%esp)
  801bc1:	89 c6                	mov    %eax,%esi
  801bc3:	89 d1                	mov    %edx,%ecx
  801bc5:	39 d3                	cmp    %edx,%ebx
  801bc7:	0f 82 87 00 00 00    	jb     801c54 <__umoddi3+0x134>
  801bcd:	0f 84 91 00 00 00    	je     801c64 <__umoddi3+0x144>
  801bd3:	8b 54 24 04          	mov    0x4(%esp),%edx
  801bd7:	29 f2                	sub    %esi,%edx
  801bd9:	19 cb                	sbb    %ecx,%ebx
  801bdb:	89 d8                	mov    %ebx,%eax
  801bdd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801be1:	d3 e0                	shl    %cl,%eax
  801be3:	89 e9                	mov    %ebp,%ecx
  801be5:	d3 ea                	shr    %cl,%edx
  801be7:	09 d0                	or     %edx,%eax
  801be9:	89 e9                	mov    %ebp,%ecx
  801beb:	d3 eb                	shr    %cl,%ebx
  801bed:	89 da                	mov    %ebx,%edx
  801bef:	83 c4 1c             	add    $0x1c,%esp
  801bf2:	5b                   	pop    %ebx
  801bf3:	5e                   	pop    %esi
  801bf4:	5f                   	pop    %edi
  801bf5:	5d                   	pop    %ebp
  801bf6:	c3                   	ret    
  801bf7:	90                   	nop
  801bf8:	89 fd                	mov    %edi,%ebp
  801bfa:	85 ff                	test   %edi,%edi
  801bfc:	75 0b                	jne    801c09 <__umoddi3+0xe9>
  801bfe:	b8 01 00 00 00       	mov    $0x1,%eax
  801c03:	31 d2                	xor    %edx,%edx
  801c05:	f7 f7                	div    %edi
  801c07:	89 c5                	mov    %eax,%ebp
  801c09:	89 f0                	mov    %esi,%eax
  801c0b:	31 d2                	xor    %edx,%edx
  801c0d:	f7 f5                	div    %ebp
  801c0f:	89 c8                	mov    %ecx,%eax
  801c11:	f7 f5                	div    %ebp
  801c13:	89 d0                	mov    %edx,%eax
  801c15:	e9 44 ff ff ff       	jmp    801b5e <__umoddi3+0x3e>
  801c1a:	66 90                	xchg   %ax,%ax
  801c1c:	89 c8                	mov    %ecx,%eax
  801c1e:	89 f2                	mov    %esi,%edx
  801c20:	83 c4 1c             	add    $0x1c,%esp
  801c23:	5b                   	pop    %ebx
  801c24:	5e                   	pop    %esi
  801c25:	5f                   	pop    %edi
  801c26:	5d                   	pop    %ebp
  801c27:	c3                   	ret    
  801c28:	3b 04 24             	cmp    (%esp),%eax
  801c2b:	72 06                	jb     801c33 <__umoddi3+0x113>
  801c2d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c31:	77 0f                	ja     801c42 <__umoddi3+0x122>
  801c33:	89 f2                	mov    %esi,%edx
  801c35:	29 f9                	sub    %edi,%ecx
  801c37:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c3b:	89 14 24             	mov    %edx,(%esp)
  801c3e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c42:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c46:	8b 14 24             	mov    (%esp),%edx
  801c49:	83 c4 1c             	add    $0x1c,%esp
  801c4c:	5b                   	pop    %ebx
  801c4d:	5e                   	pop    %esi
  801c4e:	5f                   	pop    %edi
  801c4f:	5d                   	pop    %ebp
  801c50:	c3                   	ret    
  801c51:	8d 76 00             	lea    0x0(%esi),%esi
  801c54:	2b 04 24             	sub    (%esp),%eax
  801c57:	19 fa                	sbb    %edi,%edx
  801c59:	89 d1                	mov    %edx,%ecx
  801c5b:	89 c6                	mov    %eax,%esi
  801c5d:	e9 71 ff ff ff       	jmp    801bd3 <__umoddi3+0xb3>
  801c62:	66 90                	xchg   %ax,%ax
  801c64:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c68:	72 ea                	jb     801c54 <__umoddi3+0x134>
  801c6a:	89 d9                	mov    %ebx,%ecx
  801c6c:	e9 62 ff ff ff       	jmp    801bd3 <__umoddi3+0xb3>
