
obj/user/tst_chan_all_slave:     file format elf32-i386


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
  800031:	e8 74 00 00 00       	call   8000aa <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>
extern volatile bool printStats ;

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	83 ec 5c             	sub    $0x5c,%esp
	int envID = sys_getenvid();
  800041:	e8 73 15 00 00       	call   8015b9 <sys_getenvid>
  800046:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Sleep on the channel
	char cmd[64] = "__Sleep__";
  800049:	8d 45 a4             	lea    -0x5c(%ebp),%eax
  80004c:	bb da 1c 80 00       	mov    $0x801cda,%ebx
  800051:	ba 0a 00 00 00       	mov    $0xa,%edx
  800056:	89 c7                	mov    %eax,%edi
  800058:	89 de                	mov    %ebx,%esi
  80005a:	89 d1                	mov    %edx,%ecx
  80005c:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80005e:	8d 55 ae             	lea    -0x52(%ebp),%edx
  800061:	b9 36 00 00 00       	mov    $0x36,%ecx
  800066:	b0 00                	mov    $0x0,%al
  800068:	89 d7                	mov    %edx,%edi
  80006a:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd, 0);
  80006c:	83 ec 08             	sub    $0x8,%esp
  80006f:	6a 00                	push   $0x0
  800071:	8d 45 a4             	lea    -0x5c(%ebp),%eax
  800074:	50                   	push   %eax
  800075:	e8 58 17 00 00       	call   8017d2 <sys_utilities>
  80007a:	83 c4 10             	add    $0x10,%esp

	//indicates wakenup
	inctst();
  80007d:	e8 58 16 00 00       	call   8016da <inctst>

	cprintf_colored(TEXT_light_magenta, ">>> Slave %d is Finished\n", envID);
  800082:	83 ec 04             	sub    $0x4,%esp
  800085:	ff 75 e4             	pushl  -0x1c(%ebp)
  800088:	68 c0 1c 80 00       	push   $0x801cc0
  80008d:	6a 0d                	push   $0xd
  80008f:	e8 9f 03 00 00       	call   800433 <cprintf_colored>
  800094:	83 c4 10             	add    $0x10,%esp
	printStats = 0;
  800097:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  80009e:	00 00 00 

	return;
  8000a1:	90                   	nop
}
  8000a2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000a5:	5b                   	pop    %ebx
  8000a6:	5e                   	pop    %esi
  8000a7:	5f                   	pop    %edi
  8000a8:	5d                   	pop    %ebp
  8000a9:	c3                   	ret    

008000aa <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000aa:	55                   	push   %ebp
  8000ab:	89 e5                	mov    %esp,%ebp
  8000ad:	57                   	push   %edi
  8000ae:	56                   	push   %esi
  8000af:	53                   	push   %ebx
  8000b0:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000b6:	e8 17 15 00 00       	call   8015d2 <sys_getenvindex>
  8000bb:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000be:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000c1:	89 d0                	mov    %edx,%eax
  8000c3:	c1 e0 03             	shl    $0x3,%eax
  8000c6:	01 d0                	add    %edx,%eax
  8000c8:	c1 e0 05             	shl    $0x5,%eax
  8000cb:	01 d0                	add    %edx,%eax
  8000cd:	c1 e0 04             	shl    $0x4,%eax
  8000d0:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000d5:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8000da:	a1 20 30 80 00       	mov    0x803020,%eax
  8000df:	8a 40 10             	mov    0x10(%eax),%al
  8000e2:	84 c0                	test   %al,%al
  8000e4:	74 0d                	je     8000f3 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8000e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8000eb:	83 c0 10             	add    $0x10,%eax
  8000ee:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8000f3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000f7:	7e 0a                	jle    800103 <libmain+0x59>
		binaryname = argv[0];
  8000f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000fc:	8b 00                	mov    (%eax),%eax
  8000fe:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	ff 75 0c             	pushl  0xc(%ebp)
  800109:	ff 75 08             	pushl  0x8(%ebp)
  80010c:	e8 27 ff ff ff       	call   800038 <_main>
  800111:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800114:	a1 00 30 80 00       	mov    0x803000,%eax
  800119:	85 c0                	test   %eax,%eax
  80011b:	0f 84 d3 01 00 00    	je     8002f4 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800121:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800127:	bb 97 1e 80 00       	mov    $0x801e97,%ebx
  80012c:	ba 0e 00 00 00       	mov    $0xe,%edx
  800131:	89 c7                	mov    %eax,%edi
  800133:	89 de                	mov    %ebx,%esi
  800135:	89 d1                	mov    %edx,%ecx
  800137:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800139:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80013f:	b9 56 00 00 00       	mov    $0x56,%ecx
  800144:	b0 00                	mov    $0x0,%al
  800146:	89 d7                	mov    %edx,%edi
  800148:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80014a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800151:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800154:	83 ec 08             	sub    $0x8,%esp
  800157:	50                   	push   %eax
  800158:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80015e:	50                   	push   %eax
  80015f:	e8 6e 16 00 00       	call   8017d2 <sys_utilities>
  800164:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800167:	e8 ee 11 00 00       	call   80135a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80016c:	83 ec 0c             	sub    $0xc,%esp
  80016f:	68 34 1d 80 00       	push   $0x801d34
  800174:	e8 8d 02 00 00       	call   800406 <cprintf>
  800179:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80017c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80017f:	85 c0                	test   %eax,%eax
  800181:	74 58                	je     8001db <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800183:	e8 68 16 00 00       	call   8017f0 <sys_get_optimal_num_faults>
  800188:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80018b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800191:	bb fb 1e 80 00       	mov    $0x801efb,%ebx
  800196:	ba 11 00 00 00       	mov    $0x11,%edx
  80019b:	89 c7                	mov    %eax,%edi
  80019d:	89 de                	mov    %ebx,%esi
  80019f:	89 d1                	mov    %edx,%ecx
  8001a1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001a3:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001a6:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001ab:	b0 00                	mov    $0x0,%al
  8001ad:	89 d7                	mov    %edx,%edi
  8001af:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001b1:	83 ec 08             	sub    $0x8,%esp
  8001b4:	ff 75 dc             	pushl  -0x24(%ebp)
  8001b7:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001bd:	50                   	push   %eax
  8001be:	e8 0f 16 00 00       	call   8017d2 <sys_utilities>
  8001c3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001c6:	83 ec 08             	sub    $0x8,%esp
  8001c9:	ff 75 dc             	pushl  -0x24(%ebp)
  8001cc:	68 5c 1d 80 00       	push   $0x801d5c
  8001d1:	e8 30 02 00 00       	call   800406 <cprintf>
  8001d6:	83 c4 10             	add    $0x10,%esp
  8001d9:	eb 59                	jmp    800234 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001db:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e0:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8001e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8001eb:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001f1:	83 ec 04             	sub    $0x4,%esp
  8001f4:	52                   	push   %edx
  8001f5:	50                   	push   %eax
  8001f6:	68 80 1d 80 00       	push   $0x801d80
  8001fb:	e8 06 02 00 00       	call   800406 <cprintf>
  800200:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800203:	a1 20 30 80 00       	mov    0x803020,%eax
  800208:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80020e:	a1 20 30 80 00       	mov    0x803020,%eax
  800213:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800219:	a1 20 30 80 00       	mov    0x803020,%eax
  80021e:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800224:	51                   	push   %ecx
  800225:	52                   	push   %edx
  800226:	50                   	push   %eax
  800227:	68 ac 1d 80 00       	push   $0x801dac
  80022c:	e8 d5 01 00 00       	call   800406 <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800234:	a1 20 30 80 00       	mov    0x803020,%eax
  800239:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80023f:	83 ec 08             	sub    $0x8,%esp
  800242:	50                   	push   %eax
  800243:	68 09 1e 80 00       	push   $0x801e09
  800248:	e8 b9 01 00 00       	call   800406 <cprintf>
  80024d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800250:	83 ec 0c             	sub    $0xc,%esp
  800253:	68 22 1e 80 00       	push   $0x801e22
  800258:	e8 a9 01 00 00       	call   800406 <cprintf>
  80025d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800260:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800267:	eb 28                	jmp    800291 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800269:	a1 20 30 80 00       	mov    0x803020,%eax
  80026e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800271:	81 c2 74 04 00 00    	add    $0x474,%edx
  800277:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80027a:	83 ec 04             	sub    $0x4,%esp
  80027d:	50                   	push   %eax
  80027e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800281:	68 3e 1e 80 00       	push   $0x801e3e
  800286:	e8 7b 01 00 00       	call   800406 <cprintf>
  80028b:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80028e:	ff 45 e4             	incl   -0x1c(%ebp)
  800291:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800295:	7e d2                	jle    800269 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800297:	83 ec 0c             	sub    $0xc,%esp
  80029a:	68 4d 1e 80 00       	push   $0x801e4d
  80029f:	e8 62 01 00 00       	call   800406 <cprintf>
  8002a4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002a7:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ac:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002b2:	83 ec 08             	sub    $0x8,%esp
  8002b5:	50                   	push   %eax
  8002b6:	68 54 1e 80 00       	push   $0x801e54
  8002bb:	e8 46 01 00 00       	call   800406 <cprintf>
  8002c0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002c3:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c8:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8002ce:	83 ec 08             	sub    $0x8,%esp
  8002d1:	50                   	push   %eax
  8002d2:	68 74 1e 80 00       	push   $0x801e74
  8002d7:	e8 2a 01 00 00       	call   800406 <cprintf>
  8002dc:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002df:	83 ec 0c             	sub    $0xc,%esp
  8002e2:	68 34 1d 80 00       	push   $0x801d34
  8002e7:	e8 1a 01 00 00       	call   800406 <cprintf>
  8002ec:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002ef:	e8 80 10 00 00       	call   801374 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002f4:	e8 1f 00 00 00       	call   800318 <exit>
}
  8002f9:	90                   	nop
  8002fa:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002fd:	5b                   	pop    %ebx
  8002fe:	5e                   	pop    %esi
  8002ff:	5f                   	pop    %edi
  800300:	5d                   	pop    %ebp
  800301:	c3                   	ret    

00800302 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800302:	55                   	push   %ebp
  800303:	89 e5                	mov    %esp,%ebp
  800305:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800308:	83 ec 0c             	sub    $0xc,%esp
  80030b:	6a 00                	push   $0x0
  80030d:	e8 8c 12 00 00       	call   80159e <sys_destroy_env>
  800312:	83 c4 10             	add    $0x10,%esp
}
  800315:	90                   	nop
  800316:	c9                   	leave  
  800317:	c3                   	ret    

00800318 <exit>:

void
exit(void)
{
  800318:	55                   	push   %ebp
  800319:	89 e5                	mov    %esp,%ebp
  80031b:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80031e:	e8 e1 12 00 00       	call   801604 <sys_exit_env>
}
  800323:	90                   	nop
  800324:	c9                   	leave  
  800325:	c3                   	ret    

00800326 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800326:	55                   	push   %ebp
  800327:	89 e5                	mov    %esp,%ebp
  800329:	53                   	push   %ebx
  80032a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80032d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800330:	8b 00                	mov    (%eax),%eax
  800332:	8d 48 01             	lea    0x1(%eax),%ecx
  800335:	8b 55 0c             	mov    0xc(%ebp),%edx
  800338:	89 0a                	mov    %ecx,(%edx)
  80033a:	8b 55 08             	mov    0x8(%ebp),%edx
  80033d:	88 d1                	mov    %dl,%cl
  80033f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800342:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800346:	8b 45 0c             	mov    0xc(%ebp),%eax
  800349:	8b 00                	mov    (%eax),%eax
  80034b:	3d ff 00 00 00       	cmp    $0xff,%eax
  800350:	75 30                	jne    800382 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800352:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800358:	a0 40 30 80 00       	mov    0x803040,%al
  80035d:	0f b6 c0             	movzbl %al,%eax
  800360:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800363:	8b 09                	mov    (%ecx),%ecx
  800365:	89 cb                	mov    %ecx,%ebx
  800367:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80036a:	83 c1 08             	add    $0x8,%ecx
  80036d:	52                   	push   %edx
  80036e:	50                   	push   %eax
  80036f:	53                   	push   %ebx
  800370:	51                   	push   %ecx
  800371:	e8 a0 0f 00 00       	call   801316 <sys_cputs>
  800376:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800379:	8b 45 0c             	mov    0xc(%ebp),%eax
  80037c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800382:	8b 45 0c             	mov    0xc(%ebp),%eax
  800385:	8b 40 04             	mov    0x4(%eax),%eax
  800388:	8d 50 01             	lea    0x1(%eax),%edx
  80038b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80038e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800391:	90                   	nop
  800392:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800395:	c9                   	leave  
  800396:	c3                   	ret    

00800397 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800397:	55                   	push   %ebp
  800398:	89 e5                	mov    %esp,%ebp
  80039a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003a0:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003a7:	00 00 00 
	b.cnt = 0;
  8003aa:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003b1:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003b4:	ff 75 0c             	pushl  0xc(%ebp)
  8003b7:	ff 75 08             	pushl  0x8(%ebp)
  8003ba:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003c0:	50                   	push   %eax
  8003c1:	68 26 03 80 00       	push   $0x800326
  8003c6:	e8 5a 02 00 00       	call   800625 <vprintfmt>
  8003cb:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003ce:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8003d4:	a0 40 30 80 00       	mov    0x803040,%al
  8003d9:	0f b6 c0             	movzbl %al,%eax
  8003dc:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8003e2:	52                   	push   %edx
  8003e3:	50                   	push   %eax
  8003e4:	51                   	push   %ecx
  8003e5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003eb:	83 c0 08             	add    $0x8,%eax
  8003ee:	50                   	push   %eax
  8003ef:	e8 22 0f 00 00       	call   801316 <sys_cputs>
  8003f4:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003f7:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8003fe:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800404:	c9                   	leave  
  800405:	c3                   	ret    

00800406 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800406:	55                   	push   %ebp
  800407:	89 e5                	mov    %esp,%ebp
  800409:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80040c:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800413:	8d 45 0c             	lea    0xc(%ebp),%eax
  800416:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800419:	8b 45 08             	mov    0x8(%ebp),%eax
  80041c:	83 ec 08             	sub    $0x8,%esp
  80041f:	ff 75 f4             	pushl  -0xc(%ebp)
  800422:	50                   	push   %eax
  800423:	e8 6f ff ff ff       	call   800397 <vcprintf>
  800428:	83 c4 10             	add    $0x10,%esp
  80042b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80042e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800431:	c9                   	leave  
  800432:	c3                   	ret    

00800433 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800433:	55                   	push   %ebp
  800434:	89 e5                	mov    %esp,%ebp
  800436:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800439:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800440:	8b 45 08             	mov    0x8(%ebp),%eax
  800443:	c1 e0 08             	shl    $0x8,%eax
  800446:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80044b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80044e:	83 c0 04             	add    $0x4,%eax
  800451:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800454:	8b 45 0c             	mov    0xc(%ebp),%eax
  800457:	83 ec 08             	sub    $0x8,%esp
  80045a:	ff 75 f4             	pushl  -0xc(%ebp)
  80045d:	50                   	push   %eax
  80045e:	e8 34 ff ff ff       	call   800397 <vcprintf>
  800463:	83 c4 10             	add    $0x10,%esp
  800466:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800469:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  800470:	07 00 00 

	return cnt;
  800473:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800476:	c9                   	leave  
  800477:	c3                   	ret    

00800478 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800478:	55                   	push   %ebp
  800479:	89 e5                	mov    %esp,%ebp
  80047b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80047e:	e8 d7 0e 00 00       	call   80135a <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800483:	8d 45 0c             	lea    0xc(%ebp),%eax
  800486:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800489:	8b 45 08             	mov    0x8(%ebp),%eax
  80048c:	83 ec 08             	sub    $0x8,%esp
  80048f:	ff 75 f4             	pushl  -0xc(%ebp)
  800492:	50                   	push   %eax
  800493:	e8 ff fe ff ff       	call   800397 <vcprintf>
  800498:	83 c4 10             	add    $0x10,%esp
  80049b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80049e:	e8 d1 0e 00 00       	call   801374 <sys_unlock_cons>
	return cnt;
  8004a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004a6:	c9                   	leave  
  8004a7:	c3                   	ret    

008004a8 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004a8:	55                   	push   %ebp
  8004a9:	89 e5                	mov    %esp,%ebp
  8004ab:	53                   	push   %ebx
  8004ac:	83 ec 14             	sub    $0x14,%esp
  8004af:	8b 45 10             	mov    0x10(%ebp),%eax
  8004b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004b5:	8b 45 14             	mov    0x14(%ebp),%eax
  8004b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004bb:	8b 45 18             	mov    0x18(%ebp),%eax
  8004be:	ba 00 00 00 00       	mov    $0x0,%edx
  8004c3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004c6:	77 55                	ja     80051d <printnum+0x75>
  8004c8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004cb:	72 05                	jb     8004d2 <printnum+0x2a>
  8004cd:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004d0:	77 4b                	ja     80051d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004d2:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004d5:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004d8:	8b 45 18             	mov    0x18(%ebp),%eax
  8004db:	ba 00 00 00 00       	mov    $0x0,%edx
  8004e0:	52                   	push   %edx
  8004e1:	50                   	push   %eax
  8004e2:	ff 75 f4             	pushl  -0xc(%ebp)
  8004e5:	ff 75 f0             	pushl  -0x10(%ebp)
  8004e8:	e8 5f 15 00 00       	call   801a4c <__udivdi3>
  8004ed:	83 c4 10             	add    $0x10,%esp
  8004f0:	83 ec 04             	sub    $0x4,%esp
  8004f3:	ff 75 20             	pushl  0x20(%ebp)
  8004f6:	53                   	push   %ebx
  8004f7:	ff 75 18             	pushl  0x18(%ebp)
  8004fa:	52                   	push   %edx
  8004fb:	50                   	push   %eax
  8004fc:	ff 75 0c             	pushl  0xc(%ebp)
  8004ff:	ff 75 08             	pushl  0x8(%ebp)
  800502:	e8 a1 ff ff ff       	call   8004a8 <printnum>
  800507:	83 c4 20             	add    $0x20,%esp
  80050a:	eb 1a                	jmp    800526 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80050c:	83 ec 08             	sub    $0x8,%esp
  80050f:	ff 75 0c             	pushl  0xc(%ebp)
  800512:	ff 75 20             	pushl  0x20(%ebp)
  800515:	8b 45 08             	mov    0x8(%ebp),%eax
  800518:	ff d0                	call   *%eax
  80051a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80051d:	ff 4d 1c             	decl   0x1c(%ebp)
  800520:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800524:	7f e6                	jg     80050c <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800526:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800529:	bb 00 00 00 00       	mov    $0x0,%ebx
  80052e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800531:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800534:	53                   	push   %ebx
  800535:	51                   	push   %ecx
  800536:	52                   	push   %edx
  800537:	50                   	push   %eax
  800538:	e8 1f 16 00 00       	call   801b5c <__umoddi3>
  80053d:	83 c4 10             	add    $0x10,%esp
  800540:	05 74 21 80 00       	add    $0x802174,%eax
  800545:	8a 00                	mov    (%eax),%al
  800547:	0f be c0             	movsbl %al,%eax
  80054a:	83 ec 08             	sub    $0x8,%esp
  80054d:	ff 75 0c             	pushl  0xc(%ebp)
  800550:	50                   	push   %eax
  800551:	8b 45 08             	mov    0x8(%ebp),%eax
  800554:	ff d0                	call   *%eax
  800556:	83 c4 10             	add    $0x10,%esp
}
  800559:	90                   	nop
  80055a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80055d:	c9                   	leave  
  80055e:	c3                   	ret    

0080055f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80055f:	55                   	push   %ebp
  800560:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800562:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800566:	7e 1c                	jle    800584 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800568:	8b 45 08             	mov    0x8(%ebp),%eax
  80056b:	8b 00                	mov    (%eax),%eax
  80056d:	8d 50 08             	lea    0x8(%eax),%edx
  800570:	8b 45 08             	mov    0x8(%ebp),%eax
  800573:	89 10                	mov    %edx,(%eax)
  800575:	8b 45 08             	mov    0x8(%ebp),%eax
  800578:	8b 00                	mov    (%eax),%eax
  80057a:	83 e8 08             	sub    $0x8,%eax
  80057d:	8b 50 04             	mov    0x4(%eax),%edx
  800580:	8b 00                	mov    (%eax),%eax
  800582:	eb 40                	jmp    8005c4 <getuint+0x65>
	else if (lflag)
  800584:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800588:	74 1e                	je     8005a8 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80058a:	8b 45 08             	mov    0x8(%ebp),%eax
  80058d:	8b 00                	mov    (%eax),%eax
  80058f:	8d 50 04             	lea    0x4(%eax),%edx
  800592:	8b 45 08             	mov    0x8(%ebp),%eax
  800595:	89 10                	mov    %edx,(%eax)
  800597:	8b 45 08             	mov    0x8(%ebp),%eax
  80059a:	8b 00                	mov    (%eax),%eax
  80059c:	83 e8 04             	sub    $0x4,%eax
  80059f:	8b 00                	mov    (%eax),%eax
  8005a1:	ba 00 00 00 00       	mov    $0x0,%edx
  8005a6:	eb 1c                	jmp    8005c4 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ab:	8b 00                	mov    (%eax),%eax
  8005ad:	8d 50 04             	lea    0x4(%eax),%edx
  8005b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b3:	89 10                	mov    %edx,(%eax)
  8005b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b8:	8b 00                	mov    (%eax),%eax
  8005ba:	83 e8 04             	sub    $0x4,%eax
  8005bd:	8b 00                	mov    (%eax),%eax
  8005bf:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005c4:	5d                   	pop    %ebp
  8005c5:	c3                   	ret    

008005c6 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005c6:	55                   	push   %ebp
  8005c7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005c9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005cd:	7e 1c                	jle    8005eb <getint+0x25>
		return va_arg(*ap, long long);
  8005cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d2:	8b 00                	mov    (%eax),%eax
  8005d4:	8d 50 08             	lea    0x8(%eax),%edx
  8005d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005da:	89 10                	mov    %edx,(%eax)
  8005dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005df:	8b 00                	mov    (%eax),%eax
  8005e1:	83 e8 08             	sub    $0x8,%eax
  8005e4:	8b 50 04             	mov    0x4(%eax),%edx
  8005e7:	8b 00                	mov    (%eax),%eax
  8005e9:	eb 38                	jmp    800623 <getint+0x5d>
	else if (lflag)
  8005eb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005ef:	74 1a                	je     80060b <getint+0x45>
		return va_arg(*ap, long);
  8005f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f4:	8b 00                	mov    (%eax),%eax
  8005f6:	8d 50 04             	lea    0x4(%eax),%edx
  8005f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fc:	89 10                	mov    %edx,(%eax)
  8005fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800601:	8b 00                	mov    (%eax),%eax
  800603:	83 e8 04             	sub    $0x4,%eax
  800606:	8b 00                	mov    (%eax),%eax
  800608:	99                   	cltd   
  800609:	eb 18                	jmp    800623 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80060b:	8b 45 08             	mov    0x8(%ebp),%eax
  80060e:	8b 00                	mov    (%eax),%eax
  800610:	8d 50 04             	lea    0x4(%eax),%edx
  800613:	8b 45 08             	mov    0x8(%ebp),%eax
  800616:	89 10                	mov    %edx,(%eax)
  800618:	8b 45 08             	mov    0x8(%ebp),%eax
  80061b:	8b 00                	mov    (%eax),%eax
  80061d:	83 e8 04             	sub    $0x4,%eax
  800620:	8b 00                	mov    (%eax),%eax
  800622:	99                   	cltd   
}
  800623:	5d                   	pop    %ebp
  800624:	c3                   	ret    

00800625 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800625:	55                   	push   %ebp
  800626:	89 e5                	mov    %esp,%ebp
  800628:	56                   	push   %esi
  800629:	53                   	push   %ebx
  80062a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80062d:	eb 17                	jmp    800646 <vprintfmt+0x21>
			if (ch == '\0')
  80062f:	85 db                	test   %ebx,%ebx
  800631:	0f 84 c1 03 00 00    	je     8009f8 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800637:	83 ec 08             	sub    $0x8,%esp
  80063a:	ff 75 0c             	pushl  0xc(%ebp)
  80063d:	53                   	push   %ebx
  80063e:	8b 45 08             	mov    0x8(%ebp),%eax
  800641:	ff d0                	call   *%eax
  800643:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800646:	8b 45 10             	mov    0x10(%ebp),%eax
  800649:	8d 50 01             	lea    0x1(%eax),%edx
  80064c:	89 55 10             	mov    %edx,0x10(%ebp)
  80064f:	8a 00                	mov    (%eax),%al
  800651:	0f b6 d8             	movzbl %al,%ebx
  800654:	83 fb 25             	cmp    $0x25,%ebx
  800657:	75 d6                	jne    80062f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800659:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80065d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800664:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80066b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800672:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800679:	8b 45 10             	mov    0x10(%ebp),%eax
  80067c:	8d 50 01             	lea    0x1(%eax),%edx
  80067f:	89 55 10             	mov    %edx,0x10(%ebp)
  800682:	8a 00                	mov    (%eax),%al
  800684:	0f b6 d8             	movzbl %al,%ebx
  800687:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80068a:	83 f8 5b             	cmp    $0x5b,%eax
  80068d:	0f 87 3d 03 00 00    	ja     8009d0 <vprintfmt+0x3ab>
  800693:	8b 04 85 98 21 80 00 	mov    0x802198(,%eax,4),%eax
  80069a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80069c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006a0:	eb d7                	jmp    800679 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006a2:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006a6:	eb d1                	jmp    800679 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006a8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006af:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006b2:	89 d0                	mov    %edx,%eax
  8006b4:	c1 e0 02             	shl    $0x2,%eax
  8006b7:	01 d0                	add    %edx,%eax
  8006b9:	01 c0                	add    %eax,%eax
  8006bb:	01 d8                	add    %ebx,%eax
  8006bd:	83 e8 30             	sub    $0x30,%eax
  8006c0:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8006c6:	8a 00                	mov    (%eax),%al
  8006c8:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006cb:	83 fb 2f             	cmp    $0x2f,%ebx
  8006ce:	7e 3e                	jle    80070e <vprintfmt+0xe9>
  8006d0:	83 fb 39             	cmp    $0x39,%ebx
  8006d3:	7f 39                	jg     80070e <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006d5:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006d8:	eb d5                	jmp    8006af <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006da:	8b 45 14             	mov    0x14(%ebp),%eax
  8006dd:	83 c0 04             	add    $0x4,%eax
  8006e0:	89 45 14             	mov    %eax,0x14(%ebp)
  8006e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e6:	83 e8 04             	sub    $0x4,%eax
  8006e9:	8b 00                	mov    (%eax),%eax
  8006eb:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8006ee:	eb 1f                	jmp    80070f <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8006f0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006f4:	79 83                	jns    800679 <vprintfmt+0x54>
				width = 0;
  8006f6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006fd:	e9 77 ff ff ff       	jmp    800679 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800702:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800709:	e9 6b ff ff ff       	jmp    800679 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80070e:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80070f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800713:	0f 89 60 ff ff ff    	jns    800679 <vprintfmt+0x54>
				width = precision, precision = -1;
  800719:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80071c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80071f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800726:	e9 4e ff ff ff       	jmp    800679 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80072b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80072e:	e9 46 ff ff ff       	jmp    800679 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800733:	8b 45 14             	mov    0x14(%ebp),%eax
  800736:	83 c0 04             	add    $0x4,%eax
  800739:	89 45 14             	mov    %eax,0x14(%ebp)
  80073c:	8b 45 14             	mov    0x14(%ebp),%eax
  80073f:	83 e8 04             	sub    $0x4,%eax
  800742:	8b 00                	mov    (%eax),%eax
  800744:	83 ec 08             	sub    $0x8,%esp
  800747:	ff 75 0c             	pushl  0xc(%ebp)
  80074a:	50                   	push   %eax
  80074b:	8b 45 08             	mov    0x8(%ebp),%eax
  80074e:	ff d0                	call   *%eax
  800750:	83 c4 10             	add    $0x10,%esp
			break;
  800753:	e9 9b 02 00 00       	jmp    8009f3 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800758:	8b 45 14             	mov    0x14(%ebp),%eax
  80075b:	83 c0 04             	add    $0x4,%eax
  80075e:	89 45 14             	mov    %eax,0x14(%ebp)
  800761:	8b 45 14             	mov    0x14(%ebp),%eax
  800764:	83 e8 04             	sub    $0x4,%eax
  800767:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800769:	85 db                	test   %ebx,%ebx
  80076b:	79 02                	jns    80076f <vprintfmt+0x14a>
				err = -err;
  80076d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80076f:	83 fb 64             	cmp    $0x64,%ebx
  800772:	7f 0b                	jg     80077f <vprintfmt+0x15a>
  800774:	8b 34 9d e0 1f 80 00 	mov    0x801fe0(,%ebx,4),%esi
  80077b:	85 f6                	test   %esi,%esi
  80077d:	75 19                	jne    800798 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80077f:	53                   	push   %ebx
  800780:	68 85 21 80 00       	push   $0x802185
  800785:	ff 75 0c             	pushl  0xc(%ebp)
  800788:	ff 75 08             	pushl  0x8(%ebp)
  80078b:	e8 70 02 00 00       	call   800a00 <printfmt>
  800790:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800793:	e9 5b 02 00 00       	jmp    8009f3 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800798:	56                   	push   %esi
  800799:	68 8e 21 80 00       	push   $0x80218e
  80079e:	ff 75 0c             	pushl  0xc(%ebp)
  8007a1:	ff 75 08             	pushl  0x8(%ebp)
  8007a4:	e8 57 02 00 00       	call   800a00 <printfmt>
  8007a9:	83 c4 10             	add    $0x10,%esp
			break;
  8007ac:	e9 42 02 00 00       	jmp    8009f3 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8007b4:	83 c0 04             	add    $0x4,%eax
  8007b7:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8007bd:	83 e8 04             	sub    $0x4,%eax
  8007c0:	8b 30                	mov    (%eax),%esi
  8007c2:	85 f6                	test   %esi,%esi
  8007c4:	75 05                	jne    8007cb <vprintfmt+0x1a6>
				p = "(null)";
  8007c6:	be 91 21 80 00       	mov    $0x802191,%esi
			if (width > 0 && padc != '-')
  8007cb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007cf:	7e 6d                	jle    80083e <vprintfmt+0x219>
  8007d1:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007d5:	74 67                	je     80083e <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007d7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007da:	83 ec 08             	sub    $0x8,%esp
  8007dd:	50                   	push   %eax
  8007de:	56                   	push   %esi
  8007df:	e8 1e 03 00 00       	call   800b02 <strnlen>
  8007e4:	83 c4 10             	add    $0x10,%esp
  8007e7:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8007ea:	eb 16                	jmp    800802 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8007ec:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8007f0:	83 ec 08             	sub    $0x8,%esp
  8007f3:	ff 75 0c             	pushl  0xc(%ebp)
  8007f6:	50                   	push   %eax
  8007f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fa:	ff d0                	call   *%eax
  8007fc:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007ff:	ff 4d e4             	decl   -0x1c(%ebp)
  800802:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800806:	7f e4                	jg     8007ec <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800808:	eb 34                	jmp    80083e <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80080a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80080e:	74 1c                	je     80082c <vprintfmt+0x207>
  800810:	83 fb 1f             	cmp    $0x1f,%ebx
  800813:	7e 05                	jle    80081a <vprintfmt+0x1f5>
  800815:	83 fb 7e             	cmp    $0x7e,%ebx
  800818:	7e 12                	jle    80082c <vprintfmt+0x207>
					putch('?', putdat);
  80081a:	83 ec 08             	sub    $0x8,%esp
  80081d:	ff 75 0c             	pushl  0xc(%ebp)
  800820:	6a 3f                	push   $0x3f
  800822:	8b 45 08             	mov    0x8(%ebp),%eax
  800825:	ff d0                	call   *%eax
  800827:	83 c4 10             	add    $0x10,%esp
  80082a:	eb 0f                	jmp    80083b <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80082c:	83 ec 08             	sub    $0x8,%esp
  80082f:	ff 75 0c             	pushl  0xc(%ebp)
  800832:	53                   	push   %ebx
  800833:	8b 45 08             	mov    0x8(%ebp),%eax
  800836:	ff d0                	call   *%eax
  800838:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80083b:	ff 4d e4             	decl   -0x1c(%ebp)
  80083e:	89 f0                	mov    %esi,%eax
  800840:	8d 70 01             	lea    0x1(%eax),%esi
  800843:	8a 00                	mov    (%eax),%al
  800845:	0f be d8             	movsbl %al,%ebx
  800848:	85 db                	test   %ebx,%ebx
  80084a:	74 24                	je     800870 <vprintfmt+0x24b>
  80084c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800850:	78 b8                	js     80080a <vprintfmt+0x1e5>
  800852:	ff 4d e0             	decl   -0x20(%ebp)
  800855:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800859:	79 af                	jns    80080a <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80085b:	eb 13                	jmp    800870 <vprintfmt+0x24b>
				putch(' ', putdat);
  80085d:	83 ec 08             	sub    $0x8,%esp
  800860:	ff 75 0c             	pushl  0xc(%ebp)
  800863:	6a 20                	push   $0x20
  800865:	8b 45 08             	mov    0x8(%ebp),%eax
  800868:	ff d0                	call   *%eax
  80086a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80086d:	ff 4d e4             	decl   -0x1c(%ebp)
  800870:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800874:	7f e7                	jg     80085d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800876:	e9 78 01 00 00       	jmp    8009f3 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80087b:	83 ec 08             	sub    $0x8,%esp
  80087e:	ff 75 e8             	pushl  -0x18(%ebp)
  800881:	8d 45 14             	lea    0x14(%ebp),%eax
  800884:	50                   	push   %eax
  800885:	e8 3c fd ff ff       	call   8005c6 <getint>
  80088a:	83 c4 10             	add    $0x10,%esp
  80088d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800890:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800893:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800896:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800899:	85 d2                	test   %edx,%edx
  80089b:	79 23                	jns    8008c0 <vprintfmt+0x29b>
				putch('-', putdat);
  80089d:	83 ec 08             	sub    $0x8,%esp
  8008a0:	ff 75 0c             	pushl  0xc(%ebp)
  8008a3:	6a 2d                	push   $0x2d
  8008a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a8:	ff d0                	call   *%eax
  8008aa:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008b0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008b3:	f7 d8                	neg    %eax
  8008b5:	83 d2 00             	adc    $0x0,%edx
  8008b8:	f7 da                	neg    %edx
  8008ba:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008bd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008c0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008c7:	e9 bc 00 00 00       	jmp    800988 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008cc:	83 ec 08             	sub    $0x8,%esp
  8008cf:	ff 75 e8             	pushl  -0x18(%ebp)
  8008d2:	8d 45 14             	lea    0x14(%ebp),%eax
  8008d5:	50                   	push   %eax
  8008d6:	e8 84 fc ff ff       	call   80055f <getuint>
  8008db:	83 c4 10             	add    $0x10,%esp
  8008de:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008e1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8008e4:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008eb:	e9 98 00 00 00       	jmp    800988 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8008f0:	83 ec 08             	sub    $0x8,%esp
  8008f3:	ff 75 0c             	pushl  0xc(%ebp)
  8008f6:	6a 58                	push   $0x58
  8008f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008fb:	ff d0                	call   *%eax
  8008fd:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800900:	83 ec 08             	sub    $0x8,%esp
  800903:	ff 75 0c             	pushl  0xc(%ebp)
  800906:	6a 58                	push   $0x58
  800908:	8b 45 08             	mov    0x8(%ebp),%eax
  80090b:	ff d0                	call   *%eax
  80090d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800910:	83 ec 08             	sub    $0x8,%esp
  800913:	ff 75 0c             	pushl  0xc(%ebp)
  800916:	6a 58                	push   $0x58
  800918:	8b 45 08             	mov    0x8(%ebp),%eax
  80091b:	ff d0                	call   *%eax
  80091d:	83 c4 10             	add    $0x10,%esp
			break;
  800920:	e9 ce 00 00 00       	jmp    8009f3 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800925:	83 ec 08             	sub    $0x8,%esp
  800928:	ff 75 0c             	pushl  0xc(%ebp)
  80092b:	6a 30                	push   $0x30
  80092d:	8b 45 08             	mov    0x8(%ebp),%eax
  800930:	ff d0                	call   *%eax
  800932:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800935:	83 ec 08             	sub    $0x8,%esp
  800938:	ff 75 0c             	pushl  0xc(%ebp)
  80093b:	6a 78                	push   $0x78
  80093d:	8b 45 08             	mov    0x8(%ebp),%eax
  800940:	ff d0                	call   *%eax
  800942:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800945:	8b 45 14             	mov    0x14(%ebp),%eax
  800948:	83 c0 04             	add    $0x4,%eax
  80094b:	89 45 14             	mov    %eax,0x14(%ebp)
  80094e:	8b 45 14             	mov    0x14(%ebp),%eax
  800951:	83 e8 04             	sub    $0x4,%eax
  800954:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800956:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800959:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800960:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800967:	eb 1f                	jmp    800988 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800969:	83 ec 08             	sub    $0x8,%esp
  80096c:	ff 75 e8             	pushl  -0x18(%ebp)
  80096f:	8d 45 14             	lea    0x14(%ebp),%eax
  800972:	50                   	push   %eax
  800973:	e8 e7 fb ff ff       	call   80055f <getuint>
  800978:	83 c4 10             	add    $0x10,%esp
  80097b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80097e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800981:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800988:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80098c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80098f:	83 ec 04             	sub    $0x4,%esp
  800992:	52                   	push   %edx
  800993:	ff 75 e4             	pushl  -0x1c(%ebp)
  800996:	50                   	push   %eax
  800997:	ff 75 f4             	pushl  -0xc(%ebp)
  80099a:	ff 75 f0             	pushl  -0x10(%ebp)
  80099d:	ff 75 0c             	pushl  0xc(%ebp)
  8009a0:	ff 75 08             	pushl  0x8(%ebp)
  8009a3:	e8 00 fb ff ff       	call   8004a8 <printnum>
  8009a8:	83 c4 20             	add    $0x20,%esp
			break;
  8009ab:	eb 46                	jmp    8009f3 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009ad:	83 ec 08             	sub    $0x8,%esp
  8009b0:	ff 75 0c             	pushl  0xc(%ebp)
  8009b3:	53                   	push   %ebx
  8009b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b7:	ff d0                	call   *%eax
  8009b9:	83 c4 10             	add    $0x10,%esp
			break;
  8009bc:	eb 35                	jmp    8009f3 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009be:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009c5:	eb 2c                	jmp    8009f3 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009c7:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009ce:	eb 23                	jmp    8009f3 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009d0:	83 ec 08             	sub    $0x8,%esp
  8009d3:	ff 75 0c             	pushl  0xc(%ebp)
  8009d6:	6a 25                	push   $0x25
  8009d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009db:	ff d0                	call   *%eax
  8009dd:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8009e0:	ff 4d 10             	decl   0x10(%ebp)
  8009e3:	eb 03                	jmp    8009e8 <vprintfmt+0x3c3>
  8009e5:	ff 4d 10             	decl   0x10(%ebp)
  8009e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8009eb:	48                   	dec    %eax
  8009ec:	8a 00                	mov    (%eax),%al
  8009ee:	3c 25                	cmp    $0x25,%al
  8009f0:	75 f3                	jne    8009e5 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8009f2:	90                   	nop
		}
	}
  8009f3:	e9 35 fc ff ff       	jmp    80062d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009f8:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009f9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009fc:	5b                   	pop    %ebx
  8009fd:	5e                   	pop    %esi
  8009fe:	5d                   	pop    %ebp
  8009ff:	c3                   	ret    

00800a00 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a00:	55                   	push   %ebp
  800a01:	89 e5                	mov    %esp,%ebp
  800a03:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a06:	8d 45 10             	lea    0x10(%ebp),%eax
  800a09:	83 c0 04             	add    $0x4,%eax
  800a0c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a0f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a12:	ff 75 f4             	pushl  -0xc(%ebp)
  800a15:	50                   	push   %eax
  800a16:	ff 75 0c             	pushl  0xc(%ebp)
  800a19:	ff 75 08             	pushl  0x8(%ebp)
  800a1c:	e8 04 fc ff ff       	call   800625 <vprintfmt>
  800a21:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a24:	90                   	nop
  800a25:	c9                   	leave  
  800a26:	c3                   	ret    

00800a27 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a27:	55                   	push   %ebp
  800a28:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a2d:	8b 40 08             	mov    0x8(%eax),%eax
  800a30:	8d 50 01             	lea    0x1(%eax),%edx
  800a33:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a36:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a3c:	8b 10                	mov    (%eax),%edx
  800a3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a41:	8b 40 04             	mov    0x4(%eax),%eax
  800a44:	39 c2                	cmp    %eax,%edx
  800a46:	73 12                	jae    800a5a <sprintputch+0x33>
		*b->buf++ = ch;
  800a48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4b:	8b 00                	mov    (%eax),%eax
  800a4d:	8d 48 01             	lea    0x1(%eax),%ecx
  800a50:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a53:	89 0a                	mov    %ecx,(%edx)
  800a55:	8b 55 08             	mov    0x8(%ebp),%edx
  800a58:	88 10                	mov    %dl,(%eax)
}
  800a5a:	90                   	nop
  800a5b:	5d                   	pop    %ebp
  800a5c:	c3                   	ret    

00800a5d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a5d:	55                   	push   %ebp
  800a5e:	89 e5                	mov    %esp,%ebp
  800a60:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a63:	8b 45 08             	mov    0x8(%ebp),%eax
  800a66:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a69:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a72:	01 d0                	add    %edx,%eax
  800a74:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a77:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a7e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a82:	74 06                	je     800a8a <vsnprintf+0x2d>
  800a84:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a88:	7f 07                	jg     800a91 <vsnprintf+0x34>
		return -E_INVAL;
  800a8a:	b8 03 00 00 00       	mov    $0x3,%eax
  800a8f:	eb 20                	jmp    800ab1 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a91:	ff 75 14             	pushl  0x14(%ebp)
  800a94:	ff 75 10             	pushl  0x10(%ebp)
  800a97:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a9a:	50                   	push   %eax
  800a9b:	68 27 0a 80 00       	push   $0x800a27
  800aa0:	e8 80 fb ff ff       	call   800625 <vprintfmt>
  800aa5:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800aa8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800aab:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800aae:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ab1:	c9                   	leave  
  800ab2:	c3                   	ret    

00800ab3 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ab3:	55                   	push   %ebp
  800ab4:	89 e5                	mov    %esp,%ebp
  800ab6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ab9:	8d 45 10             	lea    0x10(%ebp),%eax
  800abc:	83 c0 04             	add    $0x4,%eax
  800abf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ac2:	8b 45 10             	mov    0x10(%ebp),%eax
  800ac5:	ff 75 f4             	pushl  -0xc(%ebp)
  800ac8:	50                   	push   %eax
  800ac9:	ff 75 0c             	pushl  0xc(%ebp)
  800acc:	ff 75 08             	pushl  0x8(%ebp)
  800acf:	e8 89 ff ff ff       	call   800a5d <vsnprintf>
  800ad4:	83 c4 10             	add    $0x10,%esp
  800ad7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ada:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800add:	c9                   	leave  
  800ade:	c3                   	ret    

00800adf <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800adf:	55                   	push   %ebp
  800ae0:	89 e5                	mov    %esp,%ebp
  800ae2:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ae5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800aec:	eb 06                	jmp    800af4 <strlen+0x15>
		n++;
  800aee:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800af1:	ff 45 08             	incl   0x8(%ebp)
  800af4:	8b 45 08             	mov    0x8(%ebp),%eax
  800af7:	8a 00                	mov    (%eax),%al
  800af9:	84 c0                	test   %al,%al
  800afb:	75 f1                	jne    800aee <strlen+0xf>
		n++;
	return n;
  800afd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b00:	c9                   	leave  
  800b01:	c3                   	ret    

00800b02 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b02:	55                   	push   %ebp
  800b03:	89 e5                	mov    %esp,%ebp
  800b05:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b08:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b0f:	eb 09                	jmp    800b1a <strnlen+0x18>
		n++;
  800b11:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b14:	ff 45 08             	incl   0x8(%ebp)
  800b17:	ff 4d 0c             	decl   0xc(%ebp)
  800b1a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b1e:	74 09                	je     800b29 <strnlen+0x27>
  800b20:	8b 45 08             	mov    0x8(%ebp),%eax
  800b23:	8a 00                	mov    (%eax),%al
  800b25:	84 c0                	test   %al,%al
  800b27:	75 e8                	jne    800b11 <strnlen+0xf>
		n++;
	return n;
  800b29:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b2c:	c9                   	leave  
  800b2d:	c3                   	ret    

00800b2e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b2e:	55                   	push   %ebp
  800b2f:	89 e5                	mov    %esp,%ebp
  800b31:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b34:	8b 45 08             	mov    0x8(%ebp),%eax
  800b37:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b3a:	90                   	nop
  800b3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3e:	8d 50 01             	lea    0x1(%eax),%edx
  800b41:	89 55 08             	mov    %edx,0x8(%ebp)
  800b44:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b47:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b4a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b4d:	8a 12                	mov    (%edx),%dl
  800b4f:	88 10                	mov    %dl,(%eax)
  800b51:	8a 00                	mov    (%eax),%al
  800b53:	84 c0                	test   %al,%al
  800b55:	75 e4                	jne    800b3b <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b57:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b5a:	c9                   	leave  
  800b5b:	c3                   	ret    

00800b5c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b5c:	55                   	push   %ebp
  800b5d:	89 e5                	mov    %esp,%ebp
  800b5f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b62:	8b 45 08             	mov    0x8(%ebp),%eax
  800b65:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b68:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b6f:	eb 1f                	jmp    800b90 <strncpy+0x34>
		*dst++ = *src;
  800b71:	8b 45 08             	mov    0x8(%ebp),%eax
  800b74:	8d 50 01             	lea    0x1(%eax),%edx
  800b77:	89 55 08             	mov    %edx,0x8(%ebp)
  800b7a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b7d:	8a 12                	mov    (%edx),%dl
  800b7f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b81:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b84:	8a 00                	mov    (%eax),%al
  800b86:	84 c0                	test   %al,%al
  800b88:	74 03                	je     800b8d <strncpy+0x31>
			src++;
  800b8a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b8d:	ff 45 fc             	incl   -0x4(%ebp)
  800b90:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b93:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b96:	72 d9                	jb     800b71 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b98:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b9b:	c9                   	leave  
  800b9c:	c3                   	ret    

00800b9d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b9d:	55                   	push   %ebp
  800b9e:	89 e5                	mov    %esp,%ebp
  800ba0:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800ba3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800ba9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bad:	74 30                	je     800bdf <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800baf:	eb 16                	jmp    800bc7 <strlcpy+0x2a>
			*dst++ = *src++;
  800bb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb4:	8d 50 01             	lea    0x1(%eax),%edx
  800bb7:	89 55 08             	mov    %edx,0x8(%ebp)
  800bba:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bbd:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bc0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bc3:	8a 12                	mov    (%edx),%dl
  800bc5:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800bc7:	ff 4d 10             	decl   0x10(%ebp)
  800bca:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bce:	74 09                	je     800bd9 <strlcpy+0x3c>
  800bd0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd3:	8a 00                	mov    (%eax),%al
  800bd5:	84 c0                	test   %al,%al
  800bd7:	75 d8                	jne    800bb1 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800bd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bdc:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800bdf:	8b 55 08             	mov    0x8(%ebp),%edx
  800be2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800be5:	29 c2                	sub    %eax,%edx
  800be7:	89 d0                	mov    %edx,%eax
}
  800be9:	c9                   	leave  
  800bea:	c3                   	ret    

00800beb <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800beb:	55                   	push   %ebp
  800bec:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800bee:	eb 06                	jmp    800bf6 <strcmp+0xb>
		p++, q++;
  800bf0:	ff 45 08             	incl   0x8(%ebp)
  800bf3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800bf6:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf9:	8a 00                	mov    (%eax),%al
  800bfb:	84 c0                	test   %al,%al
  800bfd:	74 0e                	je     800c0d <strcmp+0x22>
  800bff:	8b 45 08             	mov    0x8(%ebp),%eax
  800c02:	8a 10                	mov    (%eax),%dl
  800c04:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c07:	8a 00                	mov    (%eax),%al
  800c09:	38 c2                	cmp    %al,%dl
  800c0b:	74 e3                	je     800bf0 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c10:	8a 00                	mov    (%eax),%al
  800c12:	0f b6 d0             	movzbl %al,%edx
  800c15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c18:	8a 00                	mov    (%eax),%al
  800c1a:	0f b6 c0             	movzbl %al,%eax
  800c1d:	29 c2                	sub    %eax,%edx
  800c1f:	89 d0                	mov    %edx,%eax
}
  800c21:	5d                   	pop    %ebp
  800c22:	c3                   	ret    

00800c23 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c23:	55                   	push   %ebp
  800c24:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c26:	eb 09                	jmp    800c31 <strncmp+0xe>
		n--, p++, q++;
  800c28:	ff 4d 10             	decl   0x10(%ebp)
  800c2b:	ff 45 08             	incl   0x8(%ebp)
  800c2e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c31:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c35:	74 17                	je     800c4e <strncmp+0x2b>
  800c37:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3a:	8a 00                	mov    (%eax),%al
  800c3c:	84 c0                	test   %al,%al
  800c3e:	74 0e                	je     800c4e <strncmp+0x2b>
  800c40:	8b 45 08             	mov    0x8(%ebp),%eax
  800c43:	8a 10                	mov    (%eax),%dl
  800c45:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c48:	8a 00                	mov    (%eax),%al
  800c4a:	38 c2                	cmp    %al,%dl
  800c4c:	74 da                	je     800c28 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c4e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c52:	75 07                	jne    800c5b <strncmp+0x38>
		return 0;
  800c54:	b8 00 00 00 00       	mov    $0x0,%eax
  800c59:	eb 14                	jmp    800c6f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5e:	8a 00                	mov    (%eax),%al
  800c60:	0f b6 d0             	movzbl %al,%edx
  800c63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c66:	8a 00                	mov    (%eax),%al
  800c68:	0f b6 c0             	movzbl %al,%eax
  800c6b:	29 c2                	sub    %eax,%edx
  800c6d:	89 d0                	mov    %edx,%eax
}
  800c6f:	5d                   	pop    %ebp
  800c70:	c3                   	ret    

00800c71 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c71:	55                   	push   %ebp
  800c72:	89 e5                	mov    %esp,%ebp
  800c74:	83 ec 04             	sub    $0x4,%esp
  800c77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c7a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c7d:	eb 12                	jmp    800c91 <strchr+0x20>
		if (*s == c)
  800c7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c82:	8a 00                	mov    (%eax),%al
  800c84:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c87:	75 05                	jne    800c8e <strchr+0x1d>
			return (char *) s;
  800c89:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8c:	eb 11                	jmp    800c9f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c8e:	ff 45 08             	incl   0x8(%ebp)
  800c91:	8b 45 08             	mov    0x8(%ebp),%eax
  800c94:	8a 00                	mov    (%eax),%al
  800c96:	84 c0                	test   %al,%al
  800c98:	75 e5                	jne    800c7f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c9a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c9f:	c9                   	leave  
  800ca0:	c3                   	ret    

00800ca1 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ca1:	55                   	push   %ebp
  800ca2:	89 e5                	mov    %esp,%ebp
  800ca4:	83 ec 04             	sub    $0x4,%esp
  800ca7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800caa:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cad:	eb 0d                	jmp    800cbc <strfind+0x1b>
		if (*s == c)
  800caf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb2:	8a 00                	mov    (%eax),%al
  800cb4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cb7:	74 0e                	je     800cc7 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800cb9:	ff 45 08             	incl   0x8(%ebp)
  800cbc:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbf:	8a 00                	mov    (%eax),%al
  800cc1:	84 c0                	test   %al,%al
  800cc3:	75 ea                	jne    800caf <strfind+0xe>
  800cc5:	eb 01                	jmp    800cc8 <strfind+0x27>
		if (*s == c)
			break;
  800cc7:	90                   	nop
	return (char *) s;
  800cc8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ccb:	c9                   	leave  
  800ccc:	c3                   	ret    

00800ccd <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ccd:	55                   	push   %ebp
  800cce:	89 e5                	mov    %esp,%ebp
  800cd0:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800cd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800cd9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800cdd:	76 63                	jbe    800d42 <memset+0x75>
		uint64 data_block = c;
  800cdf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce2:	99                   	cltd   
  800ce3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ce6:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ce9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cec:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cef:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800cf3:	c1 e0 08             	shl    $0x8,%eax
  800cf6:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cf9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800cfc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cff:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d02:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d06:	c1 e0 10             	shl    $0x10,%eax
  800d09:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d0c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d12:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d15:	89 c2                	mov    %eax,%edx
  800d17:	b8 00 00 00 00       	mov    $0x0,%eax
  800d1c:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d1f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d22:	eb 18                	jmp    800d3c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d24:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d27:	8d 41 08             	lea    0x8(%ecx),%eax
  800d2a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d30:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d33:	89 01                	mov    %eax,(%ecx)
  800d35:	89 51 04             	mov    %edx,0x4(%ecx)
  800d38:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d3c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d40:	77 e2                	ja     800d24 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d42:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d46:	74 23                	je     800d6b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d48:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d4b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d4e:	eb 0e                	jmp    800d5e <memset+0x91>
			*p8++ = (uint8)c;
  800d50:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d53:	8d 50 01             	lea    0x1(%eax),%edx
  800d56:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d59:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d5c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d5e:	8b 45 10             	mov    0x10(%ebp),%eax
  800d61:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d64:	89 55 10             	mov    %edx,0x10(%ebp)
  800d67:	85 c0                	test   %eax,%eax
  800d69:	75 e5                	jne    800d50 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d6b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d6e:	c9                   	leave  
  800d6f:	c3                   	ret    

00800d70 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d70:	55                   	push   %ebp
  800d71:	89 e5                	mov    %esp,%ebp
  800d73:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d79:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d82:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d86:	76 24                	jbe    800dac <memcpy+0x3c>
		while(n >= 8){
  800d88:	eb 1c                	jmp    800da6 <memcpy+0x36>
			*d64 = *s64;
  800d8a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d8d:	8b 50 04             	mov    0x4(%eax),%edx
  800d90:	8b 00                	mov    (%eax),%eax
  800d92:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d95:	89 01                	mov    %eax,(%ecx)
  800d97:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d9a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d9e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800da2:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800da6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800daa:	77 de                	ja     800d8a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800dac:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800db0:	74 31                	je     800de3 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800db2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800db5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800db8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dbb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800dbe:	eb 16                	jmp    800dd6 <memcpy+0x66>
			*d8++ = *s8++;
  800dc0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dc3:	8d 50 01             	lea    0x1(%eax),%edx
  800dc6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800dc9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dcc:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dcf:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800dd2:	8a 12                	mov    (%edx),%dl
  800dd4:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800dd6:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd9:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ddc:	89 55 10             	mov    %edx,0x10(%ebp)
  800ddf:	85 c0                	test   %eax,%eax
  800de1:	75 dd                	jne    800dc0 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800de3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800de6:	c9                   	leave  
  800de7:	c3                   	ret    

00800de8 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800de8:	55                   	push   %ebp
  800de9:	89 e5                	mov    %esp,%ebp
  800deb:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800dee:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800df4:	8b 45 08             	mov    0x8(%ebp),%eax
  800df7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800dfa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dfd:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e00:	73 50                	jae    800e52 <memmove+0x6a>
  800e02:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e05:	8b 45 10             	mov    0x10(%ebp),%eax
  800e08:	01 d0                	add    %edx,%eax
  800e0a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e0d:	76 43                	jbe    800e52 <memmove+0x6a>
		s += n;
  800e0f:	8b 45 10             	mov    0x10(%ebp),%eax
  800e12:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e15:	8b 45 10             	mov    0x10(%ebp),%eax
  800e18:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e1b:	eb 10                	jmp    800e2d <memmove+0x45>
			*--d = *--s;
  800e1d:	ff 4d f8             	decl   -0x8(%ebp)
  800e20:	ff 4d fc             	decl   -0x4(%ebp)
  800e23:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e26:	8a 10                	mov    (%eax),%dl
  800e28:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e2b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e2d:	8b 45 10             	mov    0x10(%ebp),%eax
  800e30:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e33:	89 55 10             	mov    %edx,0x10(%ebp)
  800e36:	85 c0                	test   %eax,%eax
  800e38:	75 e3                	jne    800e1d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e3a:	eb 23                	jmp    800e5f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e3c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e3f:	8d 50 01             	lea    0x1(%eax),%edx
  800e42:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e45:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e48:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e4b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e4e:	8a 12                	mov    (%edx),%dl
  800e50:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e52:	8b 45 10             	mov    0x10(%ebp),%eax
  800e55:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e58:	89 55 10             	mov    %edx,0x10(%ebp)
  800e5b:	85 c0                	test   %eax,%eax
  800e5d:	75 dd                	jne    800e3c <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e5f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e62:	c9                   	leave  
  800e63:	c3                   	ret    

00800e64 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e64:	55                   	push   %ebp
  800e65:	89 e5                	mov    %esp,%ebp
  800e67:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e70:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e73:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e76:	eb 2a                	jmp    800ea2 <memcmp+0x3e>
		if (*s1 != *s2)
  800e78:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e7b:	8a 10                	mov    (%eax),%dl
  800e7d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e80:	8a 00                	mov    (%eax),%al
  800e82:	38 c2                	cmp    %al,%dl
  800e84:	74 16                	je     800e9c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e86:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e89:	8a 00                	mov    (%eax),%al
  800e8b:	0f b6 d0             	movzbl %al,%edx
  800e8e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e91:	8a 00                	mov    (%eax),%al
  800e93:	0f b6 c0             	movzbl %al,%eax
  800e96:	29 c2                	sub    %eax,%edx
  800e98:	89 d0                	mov    %edx,%eax
  800e9a:	eb 18                	jmp    800eb4 <memcmp+0x50>
		s1++, s2++;
  800e9c:	ff 45 fc             	incl   -0x4(%ebp)
  800e9f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800ea2:	8b 45 10             	mov    0x10(%ebp),%eax
  800ea5:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ea8:	89 55 10             	mov    %edx,0x10(%ebp)
  800eab:	85 c0                	test   %eax,%eax
  800ead:	75 c9                	jne    800e78 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800eaf:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800eb4:	c9                   	leave  
  800eb5:	c3                   	ret    

00800eb6 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800eb6:	55                   	push   %ebp
  800eb7:	89 e5                	mov    %esp,%ebp
  800eb9:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800ebc:	8b 55 08             	mov    0x8(%ebp),%edx
  800ebf:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec2:	01 d0                	add    %edx,%eax
  800ec4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800ec7:	eb 15                	jmp    800ede <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800ec9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecc:	8a 00                	mov    (%eax),%al
  800ece:	0f b6 d0             	movzbl %al,%edx
  800ed1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed4:	0f b6 c0             	movzbl %al,%eax
  800ed7:	39 c2                	cmp    %eax,%edx
  800ed9:	74 0d                	je     800ee8 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800edb:	ff 45 08             	incl   0x8(%ebp)
  800ede:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800ee4:	72 e3                	jb     800ec9 <memfind+0x13>
  800ee6:	eb 01                	jmp    800ee9 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800ee8:	90                   	nop
	return (void *) s;
  800ee9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800eec:	c9                   	leave  
  800eed:	c3                   	ret    

00800eee <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800eee:	55                   	push   %ebp
  800eef:	89 e5                	mov    %esp,%ebp
  800ef1:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800ef4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800efb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f02:	eb 03                	jmp    800f07 <strtol+0x19>
		s++;
  800f04:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f07:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0a:	8a 00                	mov    (%eax),%al
  800f0c:	3c 20                	cmp    $0x20,%al
  800f0e:	74 f4                	je     800f04 <strtol+0x16>
  800f10:	8b 45 08             	mov    0x8(%ebp),%eax
  800f13:	8a 00                	mov    (%eax),%al
  800f15:	3c 09                	cmp    $0x9,%al
  800f17:	74 eb                	je     800f04 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f19:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1c:	8a 00                	mov    (%eax),%al
  800f1e:	3c 2b                	cmp    $0x2b,%al
  800f20:	75 05                	jne    800f27 <strtol+0x39>
		s++;
  800f22:	ff 45 08             	incl   0x8(%ebp)
  800f25:	eb 13                	jmp    800f3a <strtol+0x4c>
	else if (*s == '-')
  800f27:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2a:	8a 00                	mov    (%eax),%al
  800f2c:	3c 2d                	cmp    $0x2d,%al
  800f2e:	75 0a                	jne    800f3a <strtol+0x4c>
		s++, neg = 1;
  800f30:	ff 45 08             	incl   0x8(%ebp)
  800f33:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f3a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f3e:	74 06                	je     800f46 <strtol+0x58>
  800f40:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f44:	75 20                	jne    800f66 <strtol+0x78>
  800f46:	8b 45 08             	mov    0x8(%ebp),%eax
  800f49:	8a 00                	mov    (%eax),%al
  800f4b:	3c 30                	cmp    $0x30,%al
  800f4d:	75 17                	jne    800f66 <strtol+0x78>
  800f4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f52:	40                   	inc    %eax
  800f53:	8a 00                	mov    (%eax),%al
  800f55:	3c 78                	cmp    $0x78,%al
  800f57:	75 0d                	jne    800f66 <strtol+0x78>
		s += 2, base = 16;
  800f59:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f5d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f64:	eb 28                	jmp    800f8e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f66:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f6a:	75 15                	jne    800f81 <strtol+0x93>
  800f6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6f:	8a 00                	mov    (%eax),%al
  800f71:	3c 30                	cmp    $0x30,%al
  800f73:	75 0c                	jne    800f81 <strtol+0x93>
		s++, base = 8;
  800f75:	ff 45 08             	incl   0x8(%ebp)
  800f78:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f7f:	eb 0d                	jmp    800f8e <strtol+0xa0>
	else if (base == 0)
  800f81:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f85:	75 07                	jne    800f8e <strtol+0xa0>
		base = 10;
  800f87:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f91:	8a 00                	mov    (%eax),%al
  800f93:	3c 2f                	cmp    $0x2f,%al
  800f95:	7e 19                	jle    800fb0 <strtol+0xc2>
  800f97:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9a:	8a 00                	mov    (%eax),%al
  800f9c:	3c 39                	cmp    $0x39,%al
  800f9e:	7f 10                	jg     800fb0 <strtol+0xc2>
			dig = *s - '0';
  800fa0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa3:	8a 00                	mov    (%eax),%al
  800fa5:	0f be c0             	movsbl %al,%eax
  800fa8:	83 e8 30             	sub    $0x30,%eax
  800fab:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fae:	eb 42                	jmp    800ff2 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800fb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb3:	8a 00                	mov    (%eax),%al
  800fb5:	3c 60                	cmp    $0x60,%al
  800fb7:	7e 19                	jle    800fd2 <strtol+0xe4>
  800fb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbc:	8a 00                	mov    (%eax),%al
  800fbe:	3c 7a                	cmp    $0x7a,%al
  800fc0:	7f 10                	jg     800fd2 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800fc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc5:	8a 00                	mov    (%eax),%al
  800fc7:	0f be c0             	movsbl %al,%eax
  800fca:	83 e8 57             	sub    $0x57,%eax
  800fcd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fd0:	eb 20                	jmp    800ff2 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800fd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd5:	8a 00                	mov    (%eax),%al
  800fd7:	3c 40                	cmp    $0x40,%al
  800fd9:	7e 39                	jle    801014 <strtol+0x126>
  800fdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fde:	8a 00                	mov    (%eax),%al
  800fe0:	3c 5a                	cmp    $0x5a,%al
  800fe2:	7f 30                	jg     801014 <strtol+0x126>
			dig = *s - 'A' + 10;
  800fe4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe7:	8a 00                	mov    (%eax),%al
  800fe9:	0f be c0             	movsbl %al,%eax
  800fec:	83 e8 37             	sub    $0x37,%eax
  800fef:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800ff2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800ff5:	3b 45 10             	cmp    0x10(%ebp),%eax
  800ff8:	7d 19                	jge    801013 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800ffa:	ff 45 08             	incl   0x8(%ebp)
  800ffd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801000:	0f af 45 10          	imul   0x10(%ebp),%eax
  801004:	89 c2                	mov    %eax,%edx
  801006:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801009:	01 d0                	add    %edx,%eax
  80100b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80100e:	e9 7b ff ff ff       	jmp    800f8e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801013:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801014:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801018:	74 08                	je     801022 <strtol+0x134>
		*endptr = (char *) s;
  80101a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101d:	8b 55 08             	mov    0x8(%ebp),%edx
  801020:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801022:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801026:	74 07                	je     80102f <strtol+0x141>
  801028:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80102b:	f7 d8                	neg    %eax
  80102d:	eb 03                	jmp    801032 <strtol+0x144>
  80102f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801032:	c9                   	leave  
  801033:	c3                   	ret    

00801034 <ltostr>:

void
ltostr(long value, char *str)
{
  801034:	55                   	push   %ebp
  801035:	89 e5                	mov    %esp,%ebp
  801037:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80103a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801041:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801048:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80104c:	79 13                	jns    801061 <ltostr+0x2d>
	{
		neg = 1;
  80104e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801055:	8b 45 0c             	mov    0xc(%ebp),%eax
  801058:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80105b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80105e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801061:	8b 45 08             	mov    0x8(%ebp),%eax
  801064:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801069:	99                   	cltd   
  80106a:	f7 f9                	idiv   %ecx
  80106c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80106f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801072:	8d 50 01             	lea    0x1(%eax),%edx
  801075:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801078:	89 c2                	mov    %eax,%edx
  80107a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107d:	01 d0                	add    %edx,%eax
  80107f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801082:	83 c2 30             	add    $0x30,%edx
  801085:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801087:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80108a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80108f:	f7 e9                	imul   %ecx
  801091:	c1 fa 02             	sar    $0x2,%edx
  801094:	89 c8                	mov    %ecx,%eax
  801096:	c1 f8 1f             	sar    $0x1f,%eax
  801099:	29 c2                	sub    %eax,%edx
  80109b:	89 d0                	mov    %edx,%eax
  80109d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8010a0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010a4:	75 bb                	jne    801061 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8010a6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8010ad:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b0:	48                   	dec    %eax
  8010b1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010b4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010b8:	74 3d                	je     8010f7 <ltostr+0xc3>
		start = 1 ;
  8010ba:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010c1:	eb 34                	jmp    8010f7 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010c3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c9:	01 d0                	add    %edx,%eax
  8010cb:	8a 00                	mov    (%eax),%al
  8010cd:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8010d0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010d6:	01 c2                	add    %eax,%edx
  8010d8:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8010db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010de:	01 c8                	add    %ecx,%eax
  8010e0:	8a 00                	mov    (%eax),%al
  8010e2:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8010e4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8010e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ea:	01 c2                	add    %eax,%edx
  8010ec:	8a 45 eb             	mov    -0x15(%ebp),%al
  8010ef:	88 02                	mov    %al,(%edx)
		start++ ;
  8010f1:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8010f4:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010fa:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010fd:	7c c4                	jl     8010c3 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010ff:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801102:	8b 45 0c             	mov    0xc(%ebp),%eax
  801105:	01 d0                	add    %edx,%eax
  801107:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80110a:	90                   	nop
  80110b:	c9                   	leave  
  80110c:	c3                   	ret    

0080110d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80110d:	55                   	push   %ebp
  80110e:	89 e5                	mov    %esp,%ebp
  801110:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801113:	ff 75 08             	pushl  0x8(%ebp)
  801116:	e8 c4 f9 ff ff       	call   800adf <strlen>
  80111b:	83 c4 04             	add    $0x4,%esp
  80111e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801121:	ff 75 0c             	pushl  0xc(%ebp)
  801124:	e8 b6 f9 ff ff       	call   800adf <strlen>
  801129:	83 c4 04             	add    $0x4,%esp
  80112c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80112f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801136:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80113d:	eb 17                	jmp    801156 <strcconcat+0x49>
		final[s] = str1[s] ;
  80113f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801142:	8b 45 10             	mov    0x10(%ebp),%eax
  801145:	01 c2                	add    %eax,%edx
  801147:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80114a:	8b 45 08             	mov    0x8(%ebp),%eax
  80114d:	01 c8                	add    %ecx,%eax
  80114f:	8a 00                	mov    (%eax),%al
  801151:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801153:	ff 45 fc             	incl   -0x4(%ebp)
  801156:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801159:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80115c:	7c e1                	jl     80113f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80115e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801165:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80116c:	eb 1f                	jmp    80118d <strcconcat+0x80>
		final[s++] = str2[i] ;
  80116e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801171:	8d 50 01             	lea    0x1(%eax),%edx
  801174:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801177:	89 c2                	mov    %eax,%edx
  801179:	8b 45 10             	mov    0x10(%ebp),%eax
  80117c:	01 c2                	add    %eax,%edx
  80117e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801181:	8b 45 0c             	mov    0xc(%ebp),%eax
  801184:	01 c8                	add    %ecx,%eax
  801186:	8a 00                	mov    (%eax),%al
  801188:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80118a:	ff 45 f8             	incl   -0x8(%ebp)
  80118d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801190:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801193:	7c d9                	jl     80116e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801195:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801198:	8b 45 10             	mov    0x10(%ebp),%eax
  80119b:	01 d0                	add    %edx,%eax
  80119d:	c6 00 00             	movb   $0x0,(%eax)
}
  8011a0:	90                   	nop
  8011a1:	c9                   	leave  
  8011a2:	c3                   	ret    

008011a3 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8011a3:	55                   	push   %ebp
  8011a4:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8011a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8011a9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011af:	8b 45 14             	mov    0x14(%ebp),%eax
  8011b2:	8b 00                	mov    (%eax),%eax
  8011b4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8011be:	01 d0                	add    %edx,%eax
  8011c0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011c6:	eb 0c                	jmp    8011d4 <strsplit+0x31>
			*string++ = 0;
  8011c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cb:	8d 50 01             	lea    0x1(%eax),%edx
  8011ce:	89 55 08             	mov    %edx,0x8(%ebp)
  8011d1:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d7:	8a 00                	mov    (%eax),%al
  8011d9:	84 c0                	test   %al,%al
  8011db:	74 18                	je     8011f5 <strsplit+0x52>
  8011dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e0:	8a 00                	mov    (%eax),%al
  8011e2:	0f be c0             	movsbl %al,%eax
  8011e5:	50                   	push   %eax
  8011e6:	ff 75 0c             	pushl  0xc(%ebp)
  8011e9:	e8 83 fa ff ff       	call   800c71 <strchr>
  8011ee:	83 c4 08             	add    $0x8,%esp
  8011f1:	85 c0                	test   %eax,%eax
  8011f3:	75 d3                	jne    8011c8 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f8:	8a 00                	mov    (%eax),%al
  8011fa:	84 c0                	test   %al,%al
  8011fc:	74 5a                	je     801258 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011fe:	8b 45 14             	mov    0x14(%ebp),%eax
  801201:	8b 00                	mov    (%eax),%eax
  801203:	83 f8 0f             	cmp    $0xf,%eax
  801206:	75 07                	jne    80120f <strsplit+0x6c>
		{
			return 0;
  801208:	b8 00 00 00 00       	mov    $0x0,%eax
  80120d:	eb 66                	jmp    801275 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80120f:	8b 45 14             	mov    0x14(%ebp),%eax
  801212:	8b 00                	mov    (%eax),%eax
  801214:	8d 48 01             	lea    0x1(%eax),%ecx
  801217:	8b 55 14             	mov    0x14(%ebp),%edx
  80121a:	89 0a                	mov    %ecx,(%edx)
  80121c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801223:	8b 45 10             	mov    0x10(%ebp),%eax
  801226:	01 c2                	add    %eax,%edx
  801228:	8b 45 08             	mov    0x8(%ebp),%eax
  80122b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80122d:	eb 03                	jmp    801232 <strsplit+0x8f>
			string++;
  80122f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801232:	8b 45 08             	mov    0x8(%ebp),%eax
  801235:	8a 00                	mov    (%eax),%al
  801237:	84 c0                	test   %al,%al
  801239:	74 8b                	je     8011c6 <strsplit+0x23>
  80123b:	8b 45 08             	mov    0x8(%ebp),%eax
  80123e:	8a 00                	mov    (%eax),%al
  801240:	0f be c0             	movsbl %al,%eax
  801243:	50                   	push   %eax
  801244:	ff 75 0c             	pushl  0xc(%ebp)
  801247:	e8 25 fa ff ff       	call   800c71 <strchr>
  80124c:	83 c4 08             	add    $0x8,%esp
  80124f:	85 c0                	test   %eax,%eax
  801251:	74 dc                	je     80122f <strsplit+0x8c>
			string++;
	}
  801253:	e9 6e ff ff ff       	jmp    8011c6 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801258:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801259:	8b 45 14             	mov    0x14(%ebp),%eax
  80125c:	8b 00                	mov    (%eax),%eax
  80125e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801265:	8b 45 10             	mov    0x10(%ebp),%eax
  801268:	01 d0                	add    %edx,%eax
  80126a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801270:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801275:	c9                   	leave  
  801276:	c3                   	ret    

00801277 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801277:	55                   	push   %ebp
  801278:	89 e5                	mov    %esp,%ebp
  80127a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80127d:	8b 45 08             	mov    0x8(%ebp),%eax
  801280:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801283:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80128a:	eb 4a                	jmp    8012d6 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80128c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80128f:	8b 45 08             	mov    0x8(%ebp),%eax
  801292:	01 c2                	add    %eax,%edx
  801294:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801297:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129a:	01 c8                	add    %ecx,%eax
  80129c:	8a 00                	mov    (%eax),%al
  80129e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8012a0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a6:	01 d0                	add    %edx,%eax
  8012a8:	8a 00                	mov    (%eax),%al
  8012aa:	3c 40                	cmp    $0x40,%al
  8012ac:	7e 25                	jle    8012d3 <str2lower+0x5c>
  8012ae:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b4:	01 d0                	add    %edx,%eax
  8012b6:	8a 00                	mov    (%eax),%al
  8012b8:	3c 5a                	cmp    $0x5a,%al
  8012ba:	7f 17                	jg     8012d3 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012bc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c2:	01 d0                	add    %edx,%eax
  8012c4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012c7:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ca:	01 ca                	add    %ecx,%edx
  8012cc:	8a 12                	mov    (%edx),%dl
  8012ce:	83 c2 20             	add    $0x20,%edx
  8012d1:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8012d3:	ff 45 fc             	incl   -0x4(%ebp)
  8012d6:	ff 75 0c             	pushl  0xc(%ebp)
  8012d9:	e8 01 f8 ff ff       	call   800adf <strlen>
  8012de:	83 c4 04             	add    $0x4,%esp
  8012e1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012e4:	7f a6                	jg     80128c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8012e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012e9:	c9                   	leave  
  8012ea:	c3                   	ret    

008012eb <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8012eb:	55                   	push   %ebp
  8012ec:	89 e5                	mov    %esp,%ebp
  8012ee:	57                   	push   %edi
  8012ef:	56                   	push   %esi
  8012f0:	53                   	push   %ebx
  8012f1:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8012f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012fa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012fd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801300:	8b 7d 18             	mov    0x18(%ebp),%edi
  801303:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801306:	cd 30                	int    $0x30
  801308:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80130b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80130e:	83 c4 10             	add    $0x10,%esp
  801311:	5b                   	pop    %ebx
  801312:	5e                   	pop    %esi
  801313:	5f                   	pop    %edi
  801314:	5d                   	pop    %ebp
  801315:	c3                   	ret    

00801316 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801316:	55                   	push   %ebp
  801317:	89 e5                	mov    %esp,%ebp
  801319:	83 ec 04             	sub    $0x4,%esp
  80131c:	8b 45 10             	mov    0x10(%ebp),%eax
  80131f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801322:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801325:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801329:	8b 45 08             	mov    0x8(%ebp),%eax
  80132c:	6a 00                	push   $0x0
  80132e:	51                   	push   %ecx
  80132f:	52                   	push   %edx
  801330:	ff 75 0c             	pushl  0xc(%ebp)
  801333:	50                   	push   %eax
  801334:	6a 00                	push   $0x0
  801336:	e8 b0 ff ff ff       	call   8012eb <syscall>
  80133b:	83 c4 18             	add    $0x18,%esp
}
  80133e:	90                   	nop
  80133f:	c9                   	leave  
  801340:	c3                   	ret    

00801341 <sys_cgetc>:

int
sys_cgetc(void)
{
  801341:	55                   	push   %ebp
  801342:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801344:	6a 00                	push   $0x0
  801346:	6a 00                	push   $0x0
  801348:	6a 00                	push   $0x0
  80134a:	6a 00                	push   $0x0
  80134c:	6a 00                	push   $0x0
  80134e:	6a 02                	push   $0x2
  801350:	e8 96 ff ff ff       	call   8012eb <syscall>
  801355:	83 c4 18             	add    $0x18,%esp
}
  801358:	c9                   	leave  
  801359:	c3                   	ret    

0080135a <sys_lock_cons>:

void sys_lock_cons(void)
{
  80135a:	55                   	push   %ebp
  80135b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80135d:	6a 00                	push   $0x0
  80135f:	6a 00                	push   $0x0
  801361:	6a 00                	push   $0x0
  801363:	6a 00                	push   $0x0
  801365:	6a 00                	push   $0x0
  801367:	6a 03                	push   $0x3
  801369:	e8 7d ff ff ff       	call   8012eb <syscall>
  80136e:	83 c4 18             	add    $0x18,%esp
}
  801371:	90                   	nop
  801372:	c9                   	leave  
  801373:	c3                   	ret    

00801374 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801374:	55                   	push   %ebp
  801375:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801377:	6a 00                	push   $0x0
  801379:	6a 00                	push   $0x0
  80137b:	6a 00                	push   $0x0
  80137d:	6a 00                	push   $0x0
  80137f:	6a 00                	push   $0x0
  801381:	6a 04                	push   $0x4
  801383:	e8 63 ff ff ff       	call   8012eb <syscall>
  801388:	83 c4 18             	add    $0x18,%esp
}
  80138b:	90                   	nop
  80138c:	c9                   	leave  
  80138d:	c3                   	ret    

0080138e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80138e:	55                   	push   %ebp
  80138f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801391:	8b 55 0c             	mov    0xc(%ebp),%edx
  801394:	8b 45 08             	mov    0x8(%ebp),%eax
  801397:	6a 00                	push   $0x0
  801399:	6a 00                	push   $0x0
  80139b:	6a 00                	push   $0x0
  80139d:	52                   	push   %edx
  80139e:	50                   	push   %eax
  80139f:	6a 08                	push   $0x8
  8013a1:	e8 45 ff ff ff       	call   8012eb <syscall>
  8013a6:	83 c4 18             	add    $0x18,%esp
}
  8013a9:	c9                   	leave  
  8013aa:	c3                   	ret    

008013ab <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8013ab:	55                   	push   %ebp
  8013ac:	89 e5                	mov    %esp,%ebp
  8013ae:	56                   	push   %esi
  8013af:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013b0:	8b 75 18             	mov    0x18(%ebp),%esi
  8013b3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013b6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bf:	56                   	push   %esi
  8013c0:	53                   	push   %ebx
  8013c1:	51                   	push   %ecx
  8013c2:	52                   	push   %edx
  8013c3:	50                   	push   %eax
  8013c4:	6a 09                	push   $0x9
  8013c6:	e8 20 ff ff ff       	call   8012eb <syscall>
  8013cb:	83 c4 18             	add    $0x18,%esp
}
  8013ce:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8013d1:	5b                   	pop    %ebx
  8013d2:	5e                   	pop    %esi
  8013d3:	5d                   	pop    %ebp
  8013d4:	c3                   	ret    

008013d5 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8013d5:	55                   	push   %ebp
  8013d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8013d8:	6a 00                	push   $0x0
  8013da:	6a 00                	push   $0x0
  8013dc:	6a 00                	push   $0x0
  8013de:	6a 00                	push   $0x0
  8013e0:	ff 75 08             	pushl  0x8(%ebp)
  8013e3:	6a 0a                	push   $0xa
  8013e5:	e8 01 ff ff ff       	call   8012eb <syscall>
  8013ea:	83 c4 18             	add    $0x18,%esp
}
  8013ed:	c9                   	leave  
  8013ee:	c3                   	ret    

008013ef <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8013ef:	55                   	push   %ebp
  8013f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8013f2:	6a 00                	push   $0x0
  8013f4:	6a 00                	push   $0x0
  8013f6:	6a 00                	push   $0x0
  8013f8:	ff 75 0c             	pushl  0xc(%ebp)
  8013fb:	ff 75 08             	pushl  0x8(%ebp)
  8013fe:	6a 0b                	push   $0xb
  801400:	e8 e6 fe ff ff       	call   8012eb <syscall>
  801405:	83 c4 18             	add    $0x18,%esp
}
  801408:	c9                   	leave  
  801409:	c3                   	ret    

0080140a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80140a:	55                   	push   %ebp
  80140b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80140d:	6a 00                	push   $0x0
  80140f:	6a 00                	push   $0x0
  801411:	6a 00                	push   $0x0
  801413:	6a 00                	push   $0x0
  801415:	6a 00                	push   $0x0
  801417:	6a 0c                	push   $0xc
  801419:	e8 cd fe ff ff       	call   8012eb <syscall>
  80141e:	83 c4 18             	add    $0x18,%esp
}
  801421:	c9                   	leave  
  801422:	c3                   	ret    

00801423 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801423:	55                   	push   %ebp
  801424:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801426:	6a 00                	push   $0x0
  801428:	6a 00                	push   $0x0
  80142a:	6a 00                	push   $0x0
  80142c:	6a 00                	push   $0x0
  80142e:	6a 00                	push   $0x0
  801430:	6a 0d                	push   $0xd
  801432:	e8 b4 fe ff ff       	call   8012eb <syscall>
  801437:	83 c4 18             	add    $0x18,%esp
}
  80143a:	c9                   	leave  
  80143b:	c3                   	ret    

0080143c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80143c:	55                   	push   %ebp
  80143d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80143f:	6a 00                	push   $0x0
  801441:	6a 00                	push   $0x0
  801443:	6a 00                	push   $0x0
  801445:	6a 00                	push   $0x0
  801447:	6a 00                	push   $0x0
  801449:	6a 0e                	push   $0xe
  80144b:	e8 9b fe ff ff       	call   8012eb <syscall>
  801450:	83 c4 18             	add    $0x18,%esp
}
  801453:	c9                   	leave  
  801454:	c3                   	ret    

00801455 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801455:	55                   	push   %ebp
  801456:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801458:	6a 00                	push   $0x0
  80145a:	6a 00                	push   $0x0
  80145c:	6a 00                	push   $0x0
  80145e:	6a 00                	push   $0x0
  801460:	6a 00                	push   $0x0
  801462:	6a 0f                	push   $0xf
  801464:	e8 82 fe ff ff       	call   8012eb <syscall>
  801469:	83 c4 18             	add    $0x18,%esp
}
  80146c:	c9                   	leave  
  80146d:	c3                   	ret    

0080146e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80146e:	55                   	push   %ebp
  80146f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801471:	6a 00                	push   $0x0
  801473:	6a 00                	push   $0x0
  801475:	6a 00                	push   $0x0
  801477:	6a 00                	push   $0x0
  801479:	ff 75 08             	pushl  0x8(%ebp)
  80147c:	6a 10                	push   $0x10
  80147e:	e8 68 fe ff ff       	call   8012eb <syscall>
  801483:	83 c4 18             	add    $0x18,%esp
}
  801486:	c9                   	leave  
  801487:	c3                   	ret    

00801488 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801488:	55                   	push   %ebp
  801489:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80148b:	6a 00                	push   $0x0
  80148d:	6a 00                	push   $0x0
  80148f:	6a 00                	push   $0x0
  801491:	6a 00                	push   $0x0
  801493:	6a 00                	push   $0x0
  801495:	6a 11                	push   $0x11
  801497:	e8 4f fe ff ff       	call   8012eb <syscall>
  80149c:	83 c4 18             	add    $0x18,%esp
}
  80149f:	90                   	nop
  8014a0:	c9                   	leave  
  8014a1:	c3                   	ret    

008014a2 <sys_cputc>:

void
sys_cputc(const char c)
{
  8014a2:	55                   	push   %ebp
  8014a3:	89 e5                	mov    %esp,%ebp
  8014a5:	83 ec 04             	sub    $0x4,%esp
  8014a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ab:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8014ae:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014b2:	6a 00                	push   $0x0
  8014b4:	6a 00                	push   $0x0
  8014b6:	6a 00                	push   $0x0
  8014b8:	6a 00                	push   $0x0
  8014ba:	50                   	push   %eax
  8014bb:	6a 01                	push   $0x1
  8014bd:	e8 29 fe ff ff       	call   8012eb <syscall>
  8014c2:	83 c4 18             	add    $0x18,%esp
}
  8014c5:	90                   	nop
  8014c6:	c9                   	leave  
  8014c7:	c3                   	ret    

008014c8 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8014c8:	55                   	push   %ebp
  8014c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8014cb:	6a 00                	push   $0x0
  8014cd:	6a 00                	push   $0x0
  8014cf:	6a 00                	push   $0x0
  8014d1:	6a 00                	push   $0x0
  8014d3:	6a 00                	push   $0x0
  8014d5:	6a 14                	push   $0x14
  8014d7:	e8 0f fe ff ff       	call   8012eb <syscall>
  8014dc:	83 c4 18             	add    $0x18,%esp
}
  8014df:	90                   	nop
  8014e0:	c9                   	leave  
  8014e1:	c3                   	ret    

008014e2 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8014e2:	55                   	push   %ebp
  8014e3:	89 e5                	mov    %esp,%ebp
  8014e5:	83 ec 04             	sub    $0x4,%esp
  8014e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8014eb:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8014ee:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014f1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f8:	6a 00                	push   $0x0
  8014fa:	51                   	push   %ecx
  8014fb:	52                   	push   %edx
  8014fc:	ff 75 0c             	pushl  0xc(%ebp)
  8014ff:	50                   	push   %eax
  801500:	6a 15                	push   $0x15
  801502:	e8 e4 fd ff ff       	call   8012eb <syscall>
  801507:	83 c4 18             	add    $0x18,%esp
}
  80150a:	c9                   	leave  
  80150b:	c3                   	ret    

0080150c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80150c:	55                   	push   %ebp
  80150d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80150f:	8b 55 10             	mov    0x10(%ebp),%edx
  801512:	8b 45 0c             	mov    0xc(%ebp),%eax
  801515:	6a 00                	push   $0x0
  801517:	6a 00                	push   $0x0
  801519:	52                   	push   %edx
  80151a:	50                   	push   %eax
  80151b:	ff 75 08             	pushl  0x8(%ebp)
  80151e:	6a 16                	push   $0x16
  801520:	e8 c6 fd ff ff       	call   8012eb <syscall>
  801525:	83 c4 18             	add    $0x18,%esp
}
  801528:	c9                   	leave  
  801529:	c3                   	ret    

0080152a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80152a:	55                   	push   %ebp
  80152b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80152d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801530:	8b 45 08             	mov    0x8(%ebp),%eax
  801533:	6a 00                	push   $0x0
  801535:	6a 00                	push   $0x0
  801537:	6a 00                	push   $0x0
  801539:	52                   	push   %edx
  80153a:	50                   	push   %eax
  80153b:	6a 17                	push   $0x17
  80153d:	e8 a9 fd ff ff       	call   8012eb <syscall>
  801542:	83 c4 18             	add    $0x18,%esp
}
  801545:	c9                   	leave  
  801546:	c3                   	ret    

00801547 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801547:	55                   	push   %ebp
  801548:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80154a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80154d:	8b 45 08             	mov    0x8(%ebp),%eax
  801550:	6a 00                	push   $0x0
  801552:	6a 00                	push   $0x0
  801554:	6a 00                	push   $0x0
  801556:	52                   	push   %edx
  801557:	50                   	push   %eax
  801558:	6a 18                	push   $0x18
  80155a:	e8 8c fd ff ff       	call   8012eb <syscall>
  80155f:	83 c4 18             	add    $0x18,%esp
}
  801562:	c9                   	leave  
  801563:	c3                   	ret    

00801564 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801564:	55                   	push   %ebp
  801565:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801567:	8b 45 08             	mov    0x8(%ebp),%eax
  80156a:	6a 00                	push   $0x0
  80156c:	ff 75 14             	pushl  0x14(%ebp)
  80156f:	ff 75 10             	pushl  0x10(%ebp)
  801572:	ff 75 0c             	pushl  0xc(%ebp)
  801575:	50                   	push   %eax
  801576:	6a 19                	push   $0x19
  801578:	e8 6e fd ff ff       	call   8012eb <syscall>
  80157d:	83 c4 18             	add    $0x18,%esp
}
  801580:	c9                   	leave  
  801581:	c3                   	ret    

00801582 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801582:	55                   	push   %ebp
  801583:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801585:	8b 45 08             	mov    0x8(%ebp),%eax
  801588:	6a 00                	push   $0x0
  80158a:	6a 00                	push   $0x0
  80158c:	6a 00                	push   $0x0
  80158e:	6a 00                	push   $0x0
  801590:	50                   	push   %eax
  801591:	6a 1a                	push   $0x1a
  801593:	e8 53 fd ff ff       	call   8012eb <syscall>
  801598:	83 c4 18             	add    $0x18,%esp
}
  80159b:	90                   	nop
  80159c:	c9                   	leave  
  80159d:	c3                   	ret    

0080159e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80159e:	55                   	push   %ebp
  80159f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8015a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a4:	6a 00                	push   $0x0
  8015a6:	6a 00                	push   $0x0
  8015a8:	6a 00                	push   $0x0
  8015aa:	6a 00                	push   $0x0
  8015ac:	50                   	push   %eax
  8015ad:	6a 1b                	push   $0x1b
  8015af:	e8 37 fd ff ff       	call   8012eb <syscall>
  8015b4:	83 c4 18             	add    $0x18,%esp
}
  8015b7:	c9                   	leave  
  8015b8:	c3                   	ret    

008015b9 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015b9:	55                   	push   %ebp
  8015ba:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015bc:	6a 00                	push   $0x0
  8015be:	6a 00                	push   $0x0
  8015c0:	6a 00                	push   $0x0
  8015c2:	6a 00                	push   $0x0
  8015c4:	6a 00                	push   $0x0
  8015c6:	6a 05                	push   $0x5
  8015c8:	e8 1e fd ff ff       	call   8012eb <syscall>
  8015cd:	83 c4 18             	add    $0x18,%esp
}
  8015d0:	c9                   	leave  
  8015d1:	c3                   	ret    

008015d2 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8015d2:	55                   	push   %ebp
  8015d3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8015d5:	6a 00                	push   $0x0
  8015d7:	6a 00                	push   $0x0
  8015d9:	6a 00                	push   $0x0
  8015db:	6a 00                	push   $0x0
  8015dd:	6a 00                	push   $0x0
  8015df:	6a 06                	push   $0x6
  8015e1:	e8 05 fd ff ff       	call   8012eb <syscall>
  8015e6:	83 c4 18             	add    $0x18,%esp
}
  8015e9:	c9                   	leave  
  8015ea:	c3                   	ret    

008015eb <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8015eb:	55                   	push   %ebp
  8015ec:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8015ee:	6a 00                	push   $0x0
  8015f0:	6a 00                	push   $0x0
  8015f2:	6a 00                	push   $0x0
  8015f4:	6a 00                	push   $0x0
  8015f6:	6a 00                	push   $0x0
  8015f8:	6a 07                	push   $0x7
  8015fa:	e8 ec fc ff ff       	call   8012eb <syscall>
  8015ff:	83 c4 18             	add    $0x18,%esp
}
  801602:	c9                   	leave  
  801603:	c3                   	ret    

00801604 <sys_exit_env>:


void sys_exit_env(void)
{
  801604:	55                   	push   %ebp
  801605:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801607:	6a 00                	push   $0x0
  801609:	6a 00                	push   $0x0
  80160b:	6a 00                	push   $0x0
  80160d:	6a 00                	push   $0x0
  80160f:	6a 00                	push   $0x0
  801611:	6a 1c                	push   $0x1c
  801613:	e8 d3 fc ff ff       	call   8012eb <syscall>
  801618:	83 c4 18             	add    $0x18,%esp
}
  80161b:	90                   	nop
  80161c:	c9                   	leave  
  80161d:	c3                   	ret    

0080161e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80161e:	55                   	push   %ebp
  80161f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801621:	6a 00                	push   $0x0
  801623:	6a 00                	push   $0x0
  801625:	ff 75 10             	pushl  0x10(%ebp)
  801628:	ff 75 0c             	pushl  0xc(%ebp)
  80162b:	ff 75 08             	pushl  0x8(%ebp)
  80162e:	6a 13                	push   $0x13
  801630:	e8 b6 fc ff ff       	call   8012eb <syscall>
  801635:	83 c4 18             	add    $0x18,%esp
	return ;
  801638:	90                   	nop
}
  801639:	c9                   	leave  
  80163a:	c3                   	ret    

0080163b <sys_rcr2>:
uint32 sys_rcr2()
{
  80163b:	55                   	push   %ebp
  80163c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80163e:	6a 00                	push   $0x0
  801640:	6a 00                	push   $0x0
  801642:	6a 00                	push   $0x0
  801644:	6a 00                	push   $0x0
  801646:	6a 00                	push   $0x0
  801648:	6a 1e                	push   $0x1e
  80164a:	e8 9c fc ff ff       	call   8012eb <syscall>
  80164f:	83 c4 18             	add    $0x18,%esp
}
  801652:	c9                   	leave  
  801653:	c3                   	ret    

00801654 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801654:	55                   	push   %ebp
  801655:	89 e5                	mov    %esp,%ebp
  801657:	83 ec 04             	sub    $0x4,%esp
  80165a:	8b 45 08             	mov    0x8(%ebp),%eax
  80165d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801660:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801664:	6a 00                	push   $0x0
  801666:	6a 00                	push   $0x0
  801668:	6a 00                	push   $0x0
  80166a:	6a 00                	push   $0x0
  80166c:	50                   	push   %eax
  80166d:	6a 1f                	push   $0x1f
  80166f:	e8 77 fc ff ff       	call   8012eb <syscall>
  801674:	83 c4 18             	add    $0x18,%esp
	return ;
  801677:	90                   	nop
}
  801678:	c9                   	leave  
  801679:	c3                   	ret    

0080167a <rsttst>:
void rsttst()
{
  80167a:	55                   	push   %ebp
  80167b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80167d:	6a 00                	push   $0x0
  80167f:	6a 00                	push   $0x0
  801681:	6a 00                	push   $0x0
  801683:	6a 00                	push   $0x0
  801685:	6a 00                	push   $0x0
  801687:	6a 21                	push   $0x21
  801689:	e8 5d fc ff ff       	call   8012eb <syscall>
  80168e:	83 c4 18             	add    $0x18,%esp
	return ;
  801691:	90                   	nop
}
  801692:	c9                   	leave  
  801693:	c3                   	ret    

00801694 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801694:	55                   	push   %ebp
  801695:	89 e5                	mov    %esp,%ebp
  801697:	83 ec 04             	sub    $0x4,%esp
  80169a:	8b 45 14             	mov    0x14(%ebp),%eax
  80169d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8016a0:	8b 55 18             	mov    0x18(%ebp),%edx
  8016a3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016a7:	52                   	push   %edx
  8016a8:	50                   	push   %eax
  8016a9:	ff 75 10             	pushl  0x10(%ebp)
  8016ac:	ff 75 0c             	pushl  0xc(%ebp)
  8016af:	ff 75 08             	pushl  0x8(%ebp)
  8016b2:	6a 20                	push   $0x20
  8016b4:	e8 32 fc ff ff       	call   8012eb <syscall>
  8016b9:	83 c4 18             	add    $0x18,%esp
	return ;
  8016bc:	90                   	nop
}
  8016bd:	c9                   	leave  
  8016be:	c3                   	ret    

008016bf <chktst>:
void chktst(uint32 n)
{
  8016bf:	55                   	push   %ebp
  8016c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016c2:	6a 00                	push   $0x0
  8016c4:	6a 00                	push   $0x0
  8016c6:	6a 00                	push   $0x0
  8016c8:	6a 00                	push   $0x0
  8016ca:	ff 75 08             	pushl  0x8(%ebp)
  8016cd:	6a 22                	push   $0x22
  8016cf:	e8 17 fc ff ff       	call   8012eb <syscall>
  8016d4:	83 c4 18             	add    $0x18,%esp
	return ;
  8016d7:	90                   	nop
}
  8016d8:	c9                   	leave  
  8016d9:	c3                   	ret    

008016da <inctst>:

void inctst()
{
  8016da:	55                   	push   %ebp
  8016db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8016dd:	6a 00                	push   $0x0
  8016df:	6a 00                	push   $0x0
  8016e1:	6a 00                	push   $0x0
  8016e3:	6a 00                	push   $0x0
  8016e5:	6a 00                	push   $0x0
  8016e7:	6a 23                	push   $0x23
  8016e9:	e8 fd fb ff ff       	call   8012eb <syscall>
  8016ee:	83 c4 18             	add    $0x18,%esp
	return ;
  8016f1:	90                   	nop
}
  8016f2:	c9                   	leave  
  8016f3:	c3                   	ret    

008016f4 <gettst>:
uint32 gettst()
{
  8016f4:	55                   	push   %ebp
  8016f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016f7:	6a 00                	push   $0x0
  8016f9:	6a 00                	push   $0x0
  8016fb:	6a 00                	push   $0x0
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	6a 24                	push   $0x24
  801703:	e8 e3 fb ff ff       	call   8012eb <syscall>
  801708:	83 c4 18             	add    $0x18,%esp
}
  80170b:	c9                   	leave  
  80170c:	c3                   	ret    

0080170d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80170d:	55                   	push   %ebp
  80170e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801710:	6a 00                	push   $0x0
  801712:	6a 00                	push   $0x0
  801714:	6a 00                	push   $0x0
  801716:	6a 00                	push   $0x0
  801718:	6a 00                	push   $0x0
  80171a:	6a 25                	push   $0x25
  80171c:	e8 ca fb ff ff       	call   8012eb <syscall>
  801721:	83 c4 18             	add    $0x18,%esp
  801724:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801729:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80172e:	c9                   	leave  
  80172f:	c3                   	ret    

00801730 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801730:	55                   	push   %ebp
  801731:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801733:	8b 45 08             	mov    0x8(%ebp),%eax
  801736:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80173b:	6a 00                	push   $0x0
  80173d:	6a 00                	push   $0x0
  80173f:	6a 00                	push   $0x0
  801741:	6a 00                	push   $0x0
  801743:	ff 75 08             	pushl  0x8(%ebp)
  801746:	6a 26                	push   $0x26
  801748:	e8 9e fb ff ff       	call   8012eb <syscall>
  80174d:	83 c4 18             	add    $0x18,%esp
	return ;
  801750:	90                   	nop
}
  801751:	c9                   	leave  
  801752:	c3                   	ret    

00801753 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801753:	55                   	push   %ebp
  801754:	89 e5                	mov    %esp,%ebp
  801756:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801757:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80175a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80175d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801760:	8b 45 08             	mov    0x8(%ebp),%eax
  801763:	6a 00                	push   $0x0
  801765:	53                   	push   %ebx
  801766:	51                   	push   %ecx
  801767:	52                   	push   %edx
  801768:	50                   	push   %eax
  801769:	6a 27                	push   $0x27
  80176b:	e8 7b fb ff ff       	call   8012eb <syscall>
  801770:	83 c4 18             	add    $0x18,%esp
}
  801773:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801776:	c9                   	leave  
  801777:	c3                   	ret    

00801778 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801778:	55                   	push   %ebp
  801779:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80177b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80177e:	8b 45 08             	mov    0x8(%ebp),%eax
  801781:	6a 00                	push   $0x0
  801783:	6a 00                	push   $0x0
  801785:	6a 00                	push   $0x0
  801787:	52                   	push   %edx
  801788:	50                   	push   %eax
  801789:	6a 28                	push   $0x28
  80178b:	e8 5b fb ff ff       	call   8012eb <syscall>
  801790:	83 c4 18             	add    $0x18,%esp
}
  801793:	c9                   	leave  
  801794:	c3                   	ret    

00801795 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801795:	55                   	push   %ebp
  801796:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801798:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80179b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80179e:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a1:	6a 00                	push   $0x0
  8017a3:	51                   	push   %ecx
  8017a4:	ff 75 10             	pushl  0x10(%ebp)
  8017a7:	52                   	push   %edx
  8017a8:	50                   	push   %eax
  8017a9:	6a 29                	push   $0x29
  8017ab:	e8 3b fb ff ff       	call   8012eb <syscall>
  8017b0:	83 c4 18             	add    $0x18,%esp
}
  8017b3:	c9                   	leave  
  8017b4:	c3                   	ret    

008017b5 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017b5:	55                   	push   %ebp
  8017b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017b8:	6a 00                	push   $0x0
  8017ba:	6a 00                	push   $0x0
  8017bc:	ff 75 10             	pushl  0x10(%ebp)
  8017bf:	ff 75 0c             	pushl  0xc(%ebp)
  8017c2:	ff 75 08             	pushl  0x8(%ebp)
  8017c5:	6a 12                	push   $0x12
  8017c7:	e8 1f fb ff ff       	call   8012eb <syscall>
  8017cc:	83 c4 18             	add    $0x18,%esp
	return ;
  8017cf:	90                   	nop
}
  8017d0:	c9                   	leave  
  8017d1:	c3                   	ret    

008017d2 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8017d2:	55                   	push   %ebp
  8017d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8017d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 00                	push   $0x0
  8017e1:	52                   	push   %edx
  8017e2:	50                   	push   %eax
  8017e3:	6a 2a                	push   $0x2a
  8017e5:	e8 01 fb ff ff       	call   8012eb <syscall>
  8017ea:	83 c4 18             	add    $0x18,%esp
	return;
  8017ed:	90                   	nop
}
  8017ee:	c9                   	leave  
  8017ef:	c3                   	ret    

008017f0 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8017f0:	55                   	push   %ebp
  8017f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 2b                	push   $0x2b
  8017ff:	e8 e7 fa ff ff       	call   8012eb <syscall>
  801804:	83 c4 18             	add    $0x18,%esp
}
  801807:	c9                   	leave  
  801808:	c3                   	ret    

00801809 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801809:	55                   	push   %ebp
  80180a:	89 e5                	mov    %esp,%ebp
  80180c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80180f:	83 ec 04             	sub    $0x4,%esp
  801812:	68 08 23 80 00       	push   $0x802308
  801817:	68 0a 01 00 00       	push   $0x10a
  80181c:	68 18 23 80 00       	push   $0x802318
  801821:	e8 38 00 00 00       	call   80185e <_panic>

00801826 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801826:	55                   	push   %ebp
  801827:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	ff 75 0c             	pushl  0xc(%ebp)
  801832:	ff 75 08             	pushl  0x8(%ebp)
  801835:	6a 33                	push   $0x33
  801837:	e8 af fa ff ff       	call   8012eb <syscall>
  80183c:	83 c4 18             	add    $0x18,%esp
	return;
  80183f:	90                   	nop
}
  801840:	c9                   	leave  
  801841:	c3                   	ret    

00801842 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801842:	55                   	push   %ebp
  801843:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801845:	6a 00                	push   $0x0
  801847:	6a 00                	push   $0x0
  801849:	6a 00                	push   $0x0
  80184b:	ff 75 0c             	pushl  0xc(%ebp)
  80184e:	ff 75 08             	pushl  0x8(%ebp)
  801851:	6a 34                	push   $0x34
  801853:	e8 93 fa ff ff       	call   8012eb <syscall>
  801858:	83 c4 18             	add    $0x18,%esp
	return ;
  80185b:	90                   	nop
}
  80185c:	c9                   	leave  
  80185d:	c3                   	ret    

0080185e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80185e:	55                   	push   %ebp
  80185f:	89 e5                	mov    %esp,%ebp
  801861:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801864:	8d 45 10             	lea    0x10(%ebp),%eax
  801867:	83 c0 04             	add    $0x4,%eax
  80186a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80186d:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801872:	85 c0                	test   %eax,%eax
  801874:	74 16                	je     80188c <_panic+0x2e>
		cprintf("%s: ", argv0);
  801876:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80187b:	83 ec 08             	sub    $0x8,%esp
  80187e:	50                   	push   %eax
  80187f:	68 28 23 80 00       	push   $0x802328
  801884:	e8 7d eb ff ff       	call   800406 <cprintf>
  801889:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80188c:	a1 04 30 80 00       	mov    0x803004,%eax
  801891:	83 ec 0c             	sub    $0xc,%esp
  801894:	ff 75 0c             	pushl  0xc(%ebp)
  801897:	ff 75 08             	pushl  0x8(%ebp)
  80189a:	50                   	push   %eax
  80189b:	68 30 23 80 00       	push   $0x802330
  8018a0:	6a 74                	push   $0x74
  8018a2:	e8 8c eb ff ff       	call   800433 <cprintf_colored>
  8018a7:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8018aa:	8b 45 10             	mov    0x10(%ebp),%eax
  8018ad:	83 ec 08             	sub    $0x8,%esp
  8018b0:	ff 75 f4             	pushl  -0xc(%ebp)
  8018b3:	50                   	push   %eax
  8018b4:	e8 de ea ff ff       	call   800397 <vcprintf>
  8018b9:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018bc:	83 ec 08             	sub    $0x8,%esp
  8018bf:	6a 00                	push   $0x0
  8018c1:	68 58 23 80 00       	push   $0x802358
  8018c6:	e8 cc ea ff ff       	call   800397 <vcprintf>
  8018cb:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8018ce:	e8 45 ea ff ff       	call   800318 <exit>

	// should not return here
	while (1) ;
  8018d3:	eb fe                	jmp    8018d3 <_panic+0x75>

008018d5 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8018d5:	55                   	push   %ebp
  8018d6:	89 e5                	mov    %esp,%ebp
  8018d8:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8018db:	a1 20 30 80 00       	mov    0x803020,%eax
  8018e0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8018e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018e9:	39 c2                	cmp    %eax,%edx
  8018eb:	74 14                	je     801901 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8018ed:	83 ec 04             	sub    $0x4,%esp
  8018f0:	68 5c 23 80 00       	push   $0x80235c
  8018f5:	6a 26                	push   $0x26
  8018f7:	68 a8 23 80 00       	push   $0x8023a8
  8018fc:	e8 5d ff ff ff       	call   80185e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801901:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801908:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80190f:	e9 c5 00 00 00       	jmp    8019d9 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801914:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801917:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80191e:	8b 45 08             	mov    0x8(%ebp),%eax
  801921:	01 d0                	add    %edx,%eax
  801923:	8b 00                	mov    (%eax),%eax
  801925:	85 c0                	test   %eax,%eax
  801927:	75 08                	jne    801931 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801929:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80192c:	e9 a5 00 00 00       	jmp    8019d6 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801931:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801938:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80193f:	eb 69                	jmp    8019aa <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801941:	a1 20 30 80 00       	mov    0x803020,%eax
  801946:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80194c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80194f:	89 d0                	mov    %edx,%eax
  801951:	01 c0                	add    %eax,%eax
  801953:	01 d0                	add    %edx,%eax
  801955:	c1 e0 03             	shl    $0x3,%eax
  801958:	01 c8                	add    %ecx,%eax
  80195a:	8a 40 04             	mov    0x4(%eax),%al
  80195d:	84 c0                	test   %al,%al
  80195f:	75 46                	jne    8019a7 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801961:	a1 20 30 80 00       	mov    0x803020,%eax
  801966:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80196c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80196f:	89 d0                	mov    %edx,%eax
  801971:	01 c0                	add    %eax,%eax
  801973:	01 d0                	add    %edx,%eax
  801975:	c1 e0 03             	shl    $0x3,%eax
  801978:	01 c8                	add    %ecx,%eax
  80197a:	8b 00                	mov    (%eax),%eax
  80197c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80197f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801982:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801987:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801989:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80198c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801993:	8b 45 08             	mov    0x8(%ebp),%eax
  801996:	01 c8                	add    %ecx,%eax
  801998:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80199a:	39 c2                	cmp    %eax,%edx
  80199c:	75 09                	jne    8019a7 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80199e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8019a5:	eb 15                	jmp    8019bc <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019a7:	ff 45 e8             	incl   -0x18(%ebp)
  8019aa:	a1 20 30 80 00       	mov    0x803020,%eax
  8019af:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8019b5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019b8:	39 c2                	cmp    %eax,%edx
  8019ba:	77 85                	ja     801941 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019bc:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019c0:	75 14                	jne    8019d6 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019c2:	83 ec 04             	sub    $0x4,%esp
  8019c5:	68 b4 23 80 00       	push   $0x8023b4
  8019ca:	6a 3a                	push   $0x3a
  8019cc:	68 a8 23 80 00       	push   $0x8023a8
  8019d1:	e8 88 fe ff ff       	call   80185e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8019d6:	ff 45 f0             	incl   -0x10(%ebp)
  8019d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019dc:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8019df:	0f 8c 2f ff ff ff    	jl     801914 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8019e5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019ec:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8019f3:	eb 26                	jmp    801a1b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019f5:	a1 20 30 80 00       	mov    0x803020,%eax
  8019fa:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801a00:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a03:	89 d0                	mov    %edx,%eax
  801a05:	01 c0                	add    %eax,%eax
  801a07:	01 d0                	add    %edx,%eax
  801a09:	c1 e0 03             	shl    $0x3,%eax
  801a0c:	01 c8                	add    %ecx,%eax
  801a0e:	8a 40 04             	mov    0x4(%eax),%al
  801a11:	3c 01                	cmp    $0x1,%al
  801a13:	75 03                	jne    801a18 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a15:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a18:	ff 45 e0             	incl   -0x20(%ebp)
  801a1b:	a1 20 30 80 00       	mov    0x803020,%eax
  801a20:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801a26:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a29:	39 c2                	cmp    %eax,%edx
  801a2b:	77 c8                	ja     8019f5 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a2d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a30:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a33:	74 14                	je     801a49 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a35:	83 ec 04             	sub    $0x4,%esp
  801a38:	68 08 24 80 00       	push   $0x802408
  801a3d:	6a 44                	push   $0x44
  801a3f:	68 a8 23 80 00       	push   $0x8023a8
  801a44:	e8 15 fe ff ff       	call   80185e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a49:	90                   	nop
  801a4a:	c9                   	leave  
  801a4b:	c3                   	ret    

00801a4c <__udivdi3>:
  801a4c:	55                   	push   %ebp
  801a4d:	57                   	push   %edi
  801a4e:	56                   	push   %esi
  801a4f:	53                   	push   %ebx
  801a50:	83 ec 1c             	sub    $0x1c,%esp
  801a53:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a57:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a5b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a5f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a63:	89 ca                	mov    %ecx,%edx
  801a65:	89 f8                	mov    %edi,%eax
  801a67:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a6b:	85 f6                	test   %esi,%esi
  801a6d:	75 2d                	jne    801a9c <__udivdi3+0x50>
  801a6f:	39 cf                	cmp    %ecx,%edi
  801a71:	77 65                	ja     801ad8 <__udivdi3+0x8c>
  801a73:	89 fd                	mov    %edi,%ebp
  801a75:	85 ff                	test   %edi,%edi
  801a77:	75 0b                	jne    801a84 <__udivdi3+0x38>
  801a79:	b8 01 00 00 00       	mov    $0x1,%eax
  801a7e:	31 d2                	xor    %edx,%edx
  801a80:	f7 f7                	div    %edi
  801a82:	89 c5                	mov    %eax,%ebp
  801a84:	31 d2                	xor    %edx,%edx
  801a86:	89 c8                	mov    %ecx,%eax
  801a88:	f7 f5                	div    %ebp
  801a8a:	89 c1                	mov    %eax,%ecx
  801a8c:	89 d8                	mov    %ebx,%eax
  801a8e:	f7 f5                	div    %ebp
  801a90:	89 cf                	mov    %ecx,%edi
  801a92:	89 fa                	mov    %edi,%edx
  801a94:	83 c4 1c             	add    $0x1c,%esp
  801a97:	5b                   	pop    %ebx
  801a98:	5e                   	pop    %esi
  801a99:	5f                   	pop    %edi
  801a9a:	5d                   	pop    %ebp
  801a9b:	c3                   	ret    
  801a9c:	39 ce                	cmp    %ecx,%esi
  801a9e:	77 28                	ja     801ac8 <__udivdi3+0x7c>
  801aa0:	0f bd fe             	bsr    %esi,%edi
  801aa3:	83 f7 1f             	xor    $0x1f,%edi
  801aa6:	75 40                	jne    801ae8 <__udivdi3+0x9c>
  801aa8:	39 ce                	cmp    %ecx,%esi
  801aaa:	72 0a                	jb     801ab6 <__udivdi3+0x6a>
  801aac:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801ab0:	0f 87 9e 00 00 00    	ja     801b54 <__udivdi3+0x108>
  801ab6:	b8 01 00 00 00       	mov    $0x1,%eax
  801abb:	89 fa                	mov    %edi,%edx
  801abd:	83 c4 1c             	add    $0x1c,%esp
  801ac0:	5b                   	pop    %ebx
  801ac1:	5e                   	pop    %esi
  801ac2:	5f                   	pop    %edi
  801ac3:	5d                   	pop    %ebp
  801ac4:	c3                   	ret    
  801ac5:	8d 76 00             	lea    0x0(%esi),%esi
  801ac8:	31 ff                	xor    %edi,%edi
  801aca:	31 c0                	xor    %eax,%eax
  801acc:	89 fa                	mov    %edi,%edx
  801ace:	83 c4 1c             	add    $0x1c,%esp
  801ad1:	5b                   	pop    %ebx
  801ad2:	5e                   	pop    %esi
  801ad3:	5f                   	pop    %edi
  801ad4:	5d                   	pop    %ebp
  801ad5:	c3                   	ret    
  801ad6:	66 90                	xchg   %ax,%ax
  801ad8:	89 d8                	mov    %ebx,%eax
  801ada:	f7 f7                	div    %edi
  801adc:	31 ff                	xor    %edi,%edi
  801ade:	89 fa                	mov    %edi,%edx
  801ae0:	83 c4 1c             	add    $0x1c,%esp
  801ae3:	5b                   	pop    %ebx
  801ae4:	5e                   	pop    %esi
  801ae5:	5f                   	pop    %edi
  801ae6:	5d                   	pop    %ebp
  801ae7:	c3                   	ret    
  801ae8:	bd 20 00 00 00       	mov    $0x20,%ebp
  801aed:	89 eb                	mov    %ebp,%ebx
  801aef:	29 fb                	sub    %edi,%ebx
  801af1:	89 f9                	mov    %edi,%ecx
  801af3:	d3 e6                	shl    %cl,%esi
  801af5:	89 c5                	mov    %eax,%ebp
  801af7:	88 d9                	mov    %bl,%cl
  801af9:	d3 ed                	shr    %cl,%ebp
  801afb:	89 e9                	mov    %ebp,%ecx
  801afd:	09 f1                	or     %esi,%ecx
  801aff:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b03:	89 f9                	mov    %edi,%ecx
  801b05:	d3 e0                	shl    %cl,%eax
  801b07:	89 c5                	mov    %eax,%ebp
  801b09:	89 d6                	mov    %edx,%esi
  801b0b:	88 d9                	mov    %bl,%cl
  801b0d:	d3 ee                	shr    %cl,%esi
  801b0f:	89 f9                	mov    %edi,%ecx
  801b11:	d3 e2                	shl    %cl,%edx
  801b13:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b17:	88 d9                	mov    %bl,%cl
  801b19:	d3 e8                	shr    %cl,%eax
  801b1b:	09 c2                	or     %eax,%edx
  801b1d:	89 d0                	mov    %edx,%eax
  801b1f:	89 f2                	mov    %esi,%edx
  801b21:	f7 74 24 0c          	divl   0xc(%esp)
  801b25:	89 d6                	mov    %edx,%esi
  801b27:	89 c3                	mov    %eax,%ebx
  801b29:	f7 e5                	mul    %ebp
  801b2b:	39 d6                	cmp    %edx,%esi
  801b2d:	72 19                	jb     801b48 <__udivdi3+0xfc>
  801b2f:	74 0b                	je     801b3c <__udivdi3+0xf0>
  801b31:	89 d8                	mov    %ebx,%eax
  801b33:	31 ff                	xor    %edi,%edi
  801b35:	e9 58 ff ff ff       	jmp    801a92 <__udivdi3+0x46>
  801b3a:	66 90                	xchg   %ax,%ax
  801b3c:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b40:	89 f9                	mov    %edi,%ecx
  801b42:	d3 e2                	shl    %cl,%edx
  801b44:	39 c2                	cmp    %eax,%edx
  801b46:	73 e9                	jae    801b31 <__udivdi3+0xe5>
  801b48:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b4b:	31 ff                	xor    %edi,%edi
  801b4d:	e9 40 ff ff ff       	jmp    801a92 <__udivdi3+0x46>
  801b52:	66 90                	xchg   %ax,%ax
  801b54:	31 c0                	xor    %eax,%eax
  801b56:	e9 37 ff ff ff       	jmp    801a92 <__udivdi3+0x46>
  801b5b:	90                   	nop

00801b5c <__umoddi3>:
  801b5c:	55                   	push   %ebp
  801b5d:	57                   	push   %edi
  801b5e:	56                   	push   %esi
  801b5f:	53                   	push   %ebx
  801b60:	83 ec 1c             	sub    $0x1c,%esp
  801b63:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b67:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b6b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b6f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b73:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b77:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b7b:	89 f3                	mov    %esi,%ebx
  801b7d:	89 fa                	mov    %edi,%edx
  801b7f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b83:	89 34 24             	mov    %esi,(%esp)
  801b86:	85 c0                	test   %eax,%eax
  801b88:	75 1a                	jne    801ba4 <__umoddi3+0x48>
  801b8a:	39 f7                	cmp    %esi,%edi
  801b8c:	0f 86 a2 00 00 00    	jbe    801c34 <__umoddi3+0xd8>
  801b92:	89 c8                	mov    %ecx,%eax
  801b94:	89 f2                	mov    %esi,%edx
  801b96:	f7 f7                	div    %edi
  801b98:	89 d0                	mov    %edx,%eax
  801b9a:	31 d2                	xor    %edx,%edx
  801b9c:	83 c4 1c             	add    $0x1c,%esp
  801b9f:	5b                   	pop    %ebx
  801ba0:	5e                   	pop    %esi
  801ba1:	5f                   	pop    %edi
  801ba2:	5d                   	pop    %ebp
  801ba3:	c3                   	ret    
  801ba4:	39 f0                	cmp    %esi,%eax
  801ba6:	0f 87 ac 00 00 00    	ja     801c58 <__umoddi3+0xfc>
  801bac:	0f bd e8             	bsr    %eax,%ebp
  801baf:	83 f5 1f             	xor    $0x1f,%ebp
  801bb2:	0f 84 ac 00 00 00    	je     801c64 <__umoddi3+0x108>
  801bb8:	bf 20 00 00 00       	mov    $0x20,%edi
  801bbd:	29 ef                	sub    %ebp,%edi
  801bbf:	89 fe                	mov    %edi,%esi
  801bc1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801bc5:	89 e9                	mov    %ebp,%ecx
  801bc7:	d3 e0                	shl    %cl,%eax
  801bc9:	89 d7                	mov    %edx,%edi
  801bcb:	89 f1                	mov    %esi,%ecx
  801bcd:	d3 ef                	shr    %cl,%edi
  801bcf:	09 c7                	or     %eax,%edi
  801bd1:	89 e9                	mov    %ebp,%ecx
  801bd3:	d3 e2                	shl    %cl,%edx
  801bd5:	89 14 24             	mov    %edx,(%esp)
  801bd8:	89 d8                	mov    %ebx,%eax
  801bda:	d3 e0                	shl    %cl,%eax
  801bdc:	89 c2                	mov    %eax,%edx
  801bde:	8b 44 24 08          	mov    0x8(%esp),%eax
  801be2:	d3 e0                	shl    %cl,%eax
  801be4:	89 44 24 04          	mov    %eax,0x4(%esp)
  801be8:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bec:	89 f1                	mov    %esi,%ecx
  801bee:	d3 e8                	shr    %cl,%eax
  801bf0:	09 d0                	or     %edx,%eax
  801bf2:	d3 eb                	shr    %cl,%ebx
  801bf4:	89 da                	mov    %ebx,%edx
  801bf6:	f7 f7                	div    %edi
  801bf8:	89 d3                	mov    %edx,%ebx
  801bfa:	f7 24 24             	mull   (%esp)
  801bfd:	89 c6                	mov    %eax,%esi
  801bff:	89 d1                	mov    %edx,%ecx
  801c01:	39 d3                	cmp    %edx,%ebx
  801c03:	0f 82 87 00 00 00    	jb     801c90 <__umoddi3+0x134>
  801c09:	0f 84 91 00 00 00    	je     801ca0 <__umoddi3+0x144>
  801c0f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c13:	29 f2                	sub    %esi,%edx
  801c15:	19 cb                	sbb    %ecx,%ebx
  801c17:	89 d8                	mov    %ebx,%eax
  801c19:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c1d:	d3 e0                	shl    %cl,%eax
  801c1f:	89 e9                	mov    %ebp,%ecx
  801c21:	d3 ea                	shr    %cl,%edx
  801c23:	09 d0                	or     %edx,%eax
  801c25:	89 e9                	mov    %ebp,%ecx
  801c27:	d3 eb                	shr    %cl,%ebx
  801c29:	89 da                	mov    %ebx,%edx
  801c2b:	83 c4 1c             	add    $0x1c,%esp
  801c2e:	5b                   	pop    %ebx
  801c2f:	5e                   	pop    %esi
  801c30:	5f                   	pop    %edi
  801c31:	5d                   	pop    %ebp
  801c32:	c3                   	ret    
  801c33:	90                   	nop
  801c34:	89 fd                	mov    %edi,%ebp
  801c36:	85 ff                	test   %edi,%edi
  801c38:	75 0b                	jne    801c45 <__umoddi3+0xe9>
  801c3a:	b8 01 00 00 00       	mov    $0x1,%eax
  801c3f:	31 d2                	xor    %edx,%edx
  801c41:	f7 f7                	div    %edi
  801c43:	89 c5                	mov    %eax,%ebp
  801c45:	89 f0                	mov    %esi,%eax
  801c47:	31 d2                	xor    %edx,%edx
  801c49:	f7 f5                	div    %ebp
  801c4b:	89 c8                	mov    %ecx,%eax
  801c4d:	f7 f5                	div    %ebp
  801c4f:	89 d0                	mov    %edx,%eax
  801c51:	e9 44 ff ff ff       	jmp    801b9a <__umoddi3+0x3e>
  801c56:	66 90                	xchg   %ax,%ax
  801c58:	89 c8                	mov    %ecx,%eax
  801c5a:	89 f2                	mov    %esi,%edx
  801c5c:	83 c4 1c             	add    $0x1c,%esp
  801c5f:	5b                   	pop    %ebx
  801c60:	5e                   	pop    %esi
  801c61:	5f                   	pop    %edi
  801c62:	5d                   	pop    %ebp
  801c63:	c3                   	ret    
  801c64:	3b 04 24             	cmp    (%esp),%eax
  801c67:	72 06                	jb     801c6f <__umoddi3+0x113>
  801c69:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c6d:	77 0f                	ja     801c7e <__umoddi3+0x122>
  801c6f:	89 f2                	mov    %esi,%edx
  801c71:	29 f9                	sub    %edi,%ecx
  801c73:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c77:	89 14 24             	mov    %edx,(%esp)
  801c7a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c7e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c82:	8b 14 24             	mov    (%esp),%edx
  801c85:	83 c4 1c             	add    $0x1c,%esp
  801c88:	5b                   	pop    %ebx
  801c89:	5e                   	pop    %esi
  801c8a:	5f                   	pop    %edi
  801c8b:	5d                   	pop    %ebp
  801c8c:	c3                   	ret    
  801c8d:	8d 76 00             	lea    0x0(%esi),%esi
  801c90:	2b 04 24             	sub    (%esp),%eax
  801c93:	19 fa                	sbb    %edi,%edx
  801c95:	89 d1                	mov    %edx,%ecx
  801c97:	89 c6                	mov    %eax,%esi
  801c99:	e9 71 ff ff ff       	jmp    801c0f <__umoddi3+0xb3>
  801c9e:	66 90                	xchg   %ax,%ax
  801ca0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801ca4:	72 ea                	jb     801c90 <__umoddi3+0x134>
  801ca6:	89 d9                	mov    %ebx,%ecx
  801ca8:	e9 62 ff ff ff       	jmp    801c0f <__umoddi3+0xb3>
