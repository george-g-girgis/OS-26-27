
obj/user/ipc2_sender0:     file format elf32-i386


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
  800031:	e8 6e 00 00 00       	call   8000a4 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 58             	sub    $0x58,%esp
	printStats = 0;
  80003e:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800045:	00 00 00 

	int ret, expected;
	//Env ID
	int envID = myEnv->env_id;
  800048:	a1 20 30 80 00       	mov    0x803020,%eax
  80004d:	8b 00                	mov    (%eax),%eax
  80004f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	char myID[NAMELEN];
	ltostr(envID, myID);
  800052:	83 ec 08             	sub    $0x8,%esp
  800055:	8d 45 b0             	lea    -0x50(%ebp),%eax
  800058:	50                   	push   %eax
  800059:	ff 75 f4             	pushl  -0xc(%ebp)
  80005c:	e8 bb 11 00 00       	call   80121c <ltostr>
  800061:	83 c4 10             	add    $0x10,%esp

	//Connect to MainMB2 from the parent
	int handleMainMB2 = ipc_connect(myEnv->env_parent_id, "MainMB2", MB_SENDER);
  800064:	a1 20 30 80 00       	mov    0x803020,%eax
  800069:	8b 40 04             	mov    0x4(%eax),%eax
  80006c:	83 ec 04             	sub    $0x4,%esp
  80006f:	6a 02                	push   $0x2
  800071:	68 00 21 80 00       	push   $0x802100
  800076:	50                   	push   %eax
  800077:	e8 57 1c 00 00       	call   801cd3 <ipc_connect>
  80007c:	83 c4 10             	add    $0x10,%esp
  80007f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (handleMainMB2 < 0) panic ("Failed to connect to MainMB2") ;
  800082:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800086:	79 14                	jns    80009c <_main+0x64>
  800088:	83 ec 04             	sub    $0x4,%esp
  80008b:	68 08 21 80 00       	push   $0x802108
  800090:	6a 17                	push   $0x17
  800092:	68 25 21 80 00       	push   $0x802125
  800097:	e8 84 02 00 00       	call   800320 <_panic>

	//Acknowledge the parent
	inctst();
  80009c:	e8 21 18 00 00       	call   8018c2 <inctst>
}
  8000a1:	90                   	nop
  8000a2:	c9                   	leave  
  8000a3:	c3                   	ret    

008000a4 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000a4:	55                   	push   %ebp
  8000a5:	89 e5                	mov    %esp,%ebp
  8000a7:	57                   	push   %edi
  8000a8:	56                   	push   %esi
  8000a9:	53                   	push   %ebx
  8000aa:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000b0:	e8 05 17 00 00       	call   8017ba <sys_getenvindex>
  8000b5:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000b8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000bb:	89 d0                	mov    %edx,%eax
  8000bd:	c1 e0 03             	shl    $0x3,%eax
  8000c0:	01 d0                	add    %edx,%eax
  8000c2:	c1 e0 05             	shl    $0x5,%eax
  8000c5:	01 d0                	add    %edx,%eax
  8000c7:	c1 e0 04             	shl    $0x4,%eax
  8000ca:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000cf:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8000d4:	a1 20 30 80 00       	mov    0x803020,%eax
  8000d9:	8a 40 10             	mov    0x10(%eax),%al
  8000dc:	84 c0                	test   %al,%al
  8000de:	74 0d                	je     8000ed <libmain+0x49>
		binaryname = myEnv->prog_name;
  8000e0:	a1 20 30 80 00       	mov    0x803020,%eax
  8000e5:	83 c0 10             	add    $0x10,%eax
  8000e8:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8000ed:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000f1:	7e 0a                	jle    8000fd <libmain+0x59>
		binaryname = argv[0];
  8000f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000f6:	8b 00                	mov    (%eax),%eax
  8000f8:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000fd:	83 ec 08             	sub    $0x8,%esp
  800100:	ff 75 0c             	pushl  0xc(%ebp)
  800103:	ff 75 08             	pushl  0x8(%ebp)
  800106:	e8 2d ff ff ff       	call   800038 <_main>
  80010b:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80010e:	a1 00 30 80 00       	mov    0x803000,%eax
  800113:	85 c0                	test   %eax,%eax
  800115:	0f 84 d3 01 00 00    	je     8002ee <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80011b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800121:	bb b7 22 80 00       	mov    $0x8022b7,%ebx
  800126:	ba 0e 00 00 00       	mov    $0xe,%edx
  80012b:	89 c7                	mov    %eax,%edi
  80012d:	89 de                	mov    %ebx,%esi
  80012f:	89 d1                	mov    %edx,%ecx
  800131:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800133:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800139:	b9 56 00 00 00       	mov    $0x56,%ecx
  80013e:	b0 00                	mov    $0x0,%al
  800140:	89 d7                	mov    %edx,%edi
  800142:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800144:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80014b:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80014e:	83 ec 08             	sub    $0x8,%esp
  800151:	50                   	push   %eax
  800152:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800158:	50                   	push   %eax
  800159:	e8 5c 18 00 00       	call   8019ba <sys_utilities>
  80015e:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800161:	e8 dc 13 00 00       	call   801542 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800166:	83 ec 0c             	sub    $0xc,%esp
  800169:	68 54 21 80 00       	push   $0x802154
  80016e:	e8 7b 04 00 00       	call   8005ee <cprintf>
  800173:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800176:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800179:	85 c0                	test   %eax,%eax
  80017b:	74 58                	je     8001d5 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80017d:	e8 56 18 00 00       	call   8019d8 <sys_get_optimal_num_faults>
  800182:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800185:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80018b:	bb 1b 23 80 00       	mov    $0x80231b,%ebx
  800190:	ba 11 00 00 00       	mov    $0x11,%edx
  800195:	89 c7                	mov    %eax,%edi
  800197:	89 de                	mov    %ebx,%esi
  800199:	89 d1                	mov    %edx,%ecx
  80019b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80019d:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001a0:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001a5:	b0 00                	mov    $0x0,%al
  8001a7:	89 d7                	mov    %edx,%edi
  8001a9:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001ab:	83 ec 08             	sub    $0x8,%esp
  8001ae:	ff 75 dc             	pushl  -0x24(%ebp)
  8001b1:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001b7:	50                   	push   %eax
  8001b8:	e8 fd 17 00 00       	call   8019ba <sys_utilities>
  8001bd:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001c0:	83 ec 08             	sub    $0x8,%esp
  8001c3:	ff 75 dc             	pushl  -0x24(%ebp)
  8001c6:	68 7c 21 80 00       	push   $0x80217c
  8001cb:	e8 1e 04 00 00       	call   8005ee <cprintf>
  8001d0:	83 c4 10             	add    $0x10,%esp
  8001d3:	eb 59                	jmp    80022e <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001d5:	a1 20 30 80 00       	mov    0x803020,%eax
  8001da:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8001e0:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e5:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001eb:	83 ec 04             	sub    $0x4,%esp
  8001ee:	52                   	push   %edx
  8001ef:	50                   	push   %eax
  8001f0:	68 a0 21 80 00       	push   $0x8021a0
  8001f5:	e8 f4 03 00 00       	call   8005ee <cprintf>
  8001fa:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001fd:	a1 20 30 80 00       	mov    0x803020,%eax
  800202:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800208:	a1 20 30 80 00       	mov    0x803020,%eax
  80020d:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800213:	a1 20 30 80 00       	mov    0x803020,%eax
  800218:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80021e:	51                   	push   %ecx
  80021f:	52                   	push   %edx
  800220:	50                   	push   %eax
  800221:	68 cc 21 80 00       	push   $0x8021cc
  800226:	e8 c3 03 00 00       	call   8005ee <cprintf>
  80022b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80022e:	a1 20 30 80 00       	mov    0x803020,%eax
  800233:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800239:	83 ec 08             	sub    $0x8,%esp
  80023c:	50                   	push   %eax
  80023d:	68 29 22 80 00       	push   $0x802229
  800242:	e8 a7 03 00 00       	call   8005ee <cprintf>
  800247:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80024a:	83 ec 0c             	sub    $0xc,%esp
  80024d:	68 42 22 80 00       	push   $0x802242
  800252:	e8 97 03 00 00       	call   8005ee <cprintf>
  800257:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80025a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800261:	eb 28                	jmp    80028b <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800263:	a1 20 30 80 00       	mov    0x803020,%eax
  800268:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80026b:	81 c2 74 04 00 00    	add    $0x474,%edx
  800271:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800274:	83 ec 04             	sub    $0x4,%esp
  800277:	50                   	push   %eax
  800278:	ff 75 e4             	pushl  -0x1c(%ebp)
  80027b:	68 5e 22 80 00       	push   $0x80225e
  800280:	e8 69 03 00 00       	call   8005ee <cprintf>
  800285:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800288:	ff 45 e4             	incl   -0x1c(%ebp)
  80028b:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80028f:	7e d2                	jle    800263 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800291:	83 ec 0c             	sub    $0xc,%esp
  800294:	68 6d 22 80 00       	push   $0x80226d
  800299:	e8 50 03 00 00       	call   8005ee <cprintf>
  80029e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002a1:	a1 20 30 80 00       	mov    0x803020,%eax
  8002a6:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002ac:	83 ec 08             	sub    $0x8,%esp
  8002af:	50                   	push   %eax
  8002b0:	68 74 22 80 00       	push   $0x802274
  8002b5:	e8 34 03 00 00       	call   8005ee <cprintf>
  8002ba:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002bd:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c2:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8002c8:	83 ec 08             	sub    $0x8,%esp
  8002cb:	50                   	push   %eax
  8002cc:	68 94 22 80 00       	push   $0x802294
  8002d1:	e8 18 03 00 00       	call   8005ee <cprintf>
  8002d6:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002d9:	83 ec 0c             	sub    $0xc,%esp
  8002dc:	68 54 21 80 00       	push   $0x802154
  8002e1:	e8 08 03 00 00       	call   8005ee <cprintf>
  8002e6:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002e9:	e8 6e 12 00 00       	call   80155c <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002ee:	e8 1f 00 00 00       	call   800312 <exit>
}
  8002f3:	90                   	nop
  8002f4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002f7:	5b                   	pop    %ebx
  8002f8:	5e                   	pop    %esi
  8002f9:	5f                   	pop    %edi
  8002fa:	5d                   	pop    %ebp
  8002fb:	c3                   	ret    

008002fc <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002fc:	55                   	push   %ebp
  8002fd:	89 e5                	mov    %esp,%ebp
  8002ff:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800302:	83 ec 0c             	sub    $0xc,%esp
  800305:	6a 00                	push   $0x0
  800307:	e8 7a 14 00 00       	call   801786 <sys_destroy_env>
  80030c:	83 c4 10             	add    $0x10,%esp
}
  80030f:	90                   	nop
  800310:	c9                   	leave  
  800311:	c3                   	ret    

00800312 <exit>:

void
exit(void)
{
  800312:	55                   	push   %ebp
  800313:	89 e5                	mov    %esp,%ebp
  800315:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800318:	e8 cf 14 00 00       	call   8017ec <sys_exit_env>
}
  80031d:	90                   	nop
  80031e:	c9                   	leave  
  80031f:	c3                   	ret    

00800320 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800320:	55                   	push   %ebp
  800321:	89 e5                	mov    %esp,%ebp
  800323:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800326:	8d 45 10             	lea    0x10(%ebp),%eax
  800329:	83 c0 04             	add    $0x4,%eax
  80032c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80032f:	a1 28 31 80 00       	mov    0x803128,%eax
  800334:	85 c0                	test   %eax,%eax
  800336:	74 16                	je     80034e <_panic+0x2e>
		cprintf("%s: ", argv0);
  800338:	a1 28 31 80 00       	mov    0x803128,%eax
  80033d:	83 ec 08             	sub    $0x8,%esp
  800340:	50                   	push   %eax
  800341:	68 80 23 80 00       	push   $0x802380
  800346:	e8 a3 02 00 00       	call   8005ee <cprintf>
  80034b:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80034e:	a1 04 30 80 00       	mov    0x803004,%eax
  800353:	83 ec 0c             	sub    $0xc,%esp
  800356:	ff 75 0c             	pushl  0xc(%ebp)
  800359:	ff 75 08             	pushl  0x8(%ebp)
  80035c:	50                   	push   %eax
  80035d:	68 88 23 80 00       	push   $0x802388
  800362:	6a 74                	push   $0x74
  800364:	e8 b2 02 00 00       	call   80061b <cprintf_colored>
  800369:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80036c:	8b 45 10             	mov    0x10(%ebp),%eax
  80036f:	83 ec 08             	sub    $0x8,%esp
  800372:	ff 75 f4             	pushl  -0xc(%ebp)
  800375:	50                   	push   %eax
  800376:	e8 04 02 00 00       	call   80057f <vcprintf>
  80037b:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80037e:	83 ec 08             	sub    $0x8,%esp
  800381:	6a 00                	push   $0x0
  800383:	68 b0 23 80 00       	push   $0x8023b0
  800388:	e8 f2 01 00 00       	call   80057f <vcprintf>
  80038d:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800390:	e8 7d ff ff ff       	call   800312 <exit>

	// should not return here
	while (1) ;
  800395:	eb fe                	jmp    800395 <_panic+0x75>

00800397 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800397:	55                   	push   %ebp
  800398:	89 e5                	mov    %esp,%ebp
  80039a:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80039d:	a1 20 30 80 00       	mov    0x803020,%eax
  8003a2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8003a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ab:	39 c2                	cmp    %eax,%edx
  8003ad:	74 14                	je     8003c3 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8003af:	83 ec 04             	sub    $0x4,%esp
  8003b2:	68 b4 23 80 00       	push   $0x8023b4
  8003b7:	6a 26                	push   $0x26
  8003b9:	68 00 24 80 00       	push   $0x802400
  8003be:	e8 5d ff ff ff       	call   800320 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8003c3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8003ca:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8003d1:	e9 c5 00 00 00       	jmp    80049b <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8003d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003d9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8003e3:	01 d0                	add    %edx,%eax
  8003e5:	8b 00                	mov    (%eax),%eax
  8003e7:	85 c0                	test   %eax,%eax
  8003e9:	75 08                	jne    8003f3 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8003eb:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8003ee:	e9 a5 00 00 00       	jmp    800498 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8003f3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8003fa:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800401:	eb 69                	jmp    80046c <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800403:	a1 20 30 80 00       	mov    0x803020,%eax
  800408:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80040e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800411:	89 d0                	mov    %edx,%eax
  800413:	01 c0                	add    %eax,%eax
  800415:	01 d0                	add    %edx,%eax
  800417:	c1 e0 03             	shl    $0x3,%eax
  80041a:	01 c8                	add    %ecx,%eax
  80041c:	8a 40 04             	mov    0x4(%eax),%al
  80041f:	84 c0                	test   %al,%al
  800421:	75 46                	jne    800469 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800423:	a1 20 30 80 00       	mov    0x803020,%eax
  800428:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80042e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800431:	89 d0                	mov    %edx,%eax
  800433:	01 c0                	add    %eax,%eax
  800435:	01 d0                	add    %edx,%eax
  800437:	c1 e0 03             	shl    $0x3,%eax
  80043a:	01 c8                	add    %ecx,%eax
  80043c:	8b 00                	mov    (%eax),%eax
  80043e:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800441:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800444:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800449:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80044b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80044e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800455:	8b 45 08             	mov    0x8(%ebp),%eax
  800458:	01 c8                	add    %ecx,%eax
  80045a:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80045c:	39 c2                	cmp    %eax,%edx
  80045e:	75 09                	jne    800469 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800460:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800467:	eb 15                	jmp    80047e <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800469:	ff 45 e8             	incl   -0x18(%ebp)
  80046c:	a1 20 30 80 00       	mov    0x803020,%eax
  800471:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800477:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80047a:	39 c2                	cmp    %eax,%edx
  80047c:	77 85                	ja     800403 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80047e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800482:	75 14                	jne    800498 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800484:	83 ec 04             	sub    $0x4,%esp
  800487:	68 0c 24 80 00       	push   $0x80240c
  80048c:	6a 3a                	push   $0x3a
  80048e:	68 00 24 80 00       	push   $0x802400
  800493:	e8 88 fe ff ff       	call   800320 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800498:	ff 45 f0             	incl   -0x10(%ebp)
  80049b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80049e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004a1:	0f 8c 2f ff ff ff    	jl     8003d6 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8004a7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004ae:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8004b5:	eb 26                	jmp    8004dd <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8004b7:	a1 20 30 80 00       	mov    0x803020,%eax
  8004bc:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004c2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8004c5:	89 d0                	mov    %edx,%eax
  8004c7:	01 c0                	add    %eax,%eax
  8004c9:	01 d0                	add    %edx,%eax
  8004cb:	c1 e0 03             	shl    $0x3,%eax
  8004ce:	01 c8                	add    %ecx,%eax
  8004d0:	8a 40 04             	mov    0x4(%eax),%al
  8004d3:	3c 01                	cmp    $0x1,%al
  8004d5:	75 03                	jne    8004da <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8004d7:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004da:	ff 45 e0             	incl   -0x20(%ebp)
  8004dd:	a1 20 30 80 00       	mov    0x803020,%eax
  8004e2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004e8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004eb:	39 c2                	cmp    %eax,%edx
  8004ed:	77 c8                	ja     8004b7 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8004ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004f2:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8004f5:	74 14                	je     80050b <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8004f7:	83 ec 04             	sub    $0x4,%esp
  8004fa:	68 60 24 80 00       	push   $0x802460
  8004ff:	6a 44                	push   $0x44
  800501:	68 00 24 80 00       	push   $0x802400
  800506:	e8 15 fe ff ff       	call   800320 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80050b:	90                   	nop
  80050c:	c9                   	leave  
  80050d:	c3                   	ret    

0080050e <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80050e:	55                   	push   %ebp
  80050f:	89 e5                	mov    %esp,%ebp
  800511:	53                   	push   %ebx
  800512:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800515:	8b 45 0c             	mov    0xc(%ebp),%eax
  800518:	8b 00                	mov    (%eax),%eax
  80051a:	8d 48 01             	lea    0x1(%eax),%ecx
  80051d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800520:	89 0a                	mov    %ecx,(%edx)
  800522:	8b 55 08             	mov    0x8(%ebp),%edx
  800525:	88 d1                	mov    %dl,%cl
  800527:	8b 55 0c             	mov    0xc(%ebp),%edx
  80052a:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80052e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800531:	8b 00                	mov    (%eax),%eax
  800533:	3d ff 00 00 00       	cmp    $0xff,%eax
  800538:	75 30                	jne    80056a <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80053a:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800540:	a0 40 30 80 00       	mov    0x803040,%al
  800545:	0f b6 c0             	movzbl %al,%eax
  800548:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80054b:	8b 09                	mov    (%ecx),%ecx
  80054d:	89 cb                	mov    %ecx,%ebx
  80054f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800552:	83 c1 08             	add    $0x8,%ecx
  800555:	52                   	push   %edx
  800556:	50                   	push   %eax
  800557:	53                   	push   %ebx
  800558:	51                   	push   %ecx
  800559:	e8 a0 0f 00 00       	call   8014fe <sys_cputs>
  80055e:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800561:	8b 45 0c             	mov    0xc(%ebp),%eax
  800564:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80056a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80056d:	8b 40 04             	mov    0x4(%eax),%eax
  800570:	8d 50 01             	lea    0x1(%eax),%edx
  800573:	8b 45 0c             	mov    0xc(%ebp),%eax
  800576:	89 50 04             	mov    %edx,0x4(%eax)
}
  800579:	90                   	nop
  80057a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80057d:	c9                   	leave  
  80057e:	c3                   	ret    

0080057f <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80057f:	55                   	push   %ebp
  800580:	89 e5                	mov    %esp,%ebp
  800582:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800588:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80058f:	00 00 00 
	b.cnt = 0;
  800592:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800599:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80059c:	ff 75 0c             	pushl  0xc(%ebp)
  80059f:	ff 75 08             	pushl  0x8(%ebp)
  8005a2:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005a8:	50                   	push   %eax
  8005a9:	68 0e 05 80 00       	push   $0x80050e
  8005ae:	e8 5a 02 00 00       	call   80080d <vprintfmt>
  8005b3:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005b6:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005bc:	a0 40 30 80 00       	mov    0x803040,%al
  8005c1:	0f b6 c0             	movzbl %al,%eax
  8005c4:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005ca:	52                   	push   %edx
  8005cb:	50                   	push   %eax
  8005cc:	51                   	push   %ecx
  8005cd:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005d3:	83 c0 08             	add    $0x8,%eax
  8005d6:	50                   	push   %eax
  8005d7:	e8 22 0f 00 00       	call   8014fe <sys_cputs>
  8005dc:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005df:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8005e6:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005ec:	c9                   	leave  
  8005ed:	c3                   	ret    

008005ee <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005ee:	55                   	push   %ebp
  8005ef:	89 e5                	mov    %esp,%ebp
  8005f1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005f4:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8005fb:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800601:	8b 45 08             	mov    0x8(%ebp),%eax
  800604:	83 ec 08             	sub    $0x8,%esp
  800607:	ff 75 f4             	pushl  -0xc(%ebp)
  80060a:	50                   	push   %eax
  80060b:	e8 6f ff ff ff       	call   80057f <vcprintf>
  800610:	83 c4 10             	add    $0x10,%esp
  800613:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800616:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800619:	c9                   	leave  
  80061a:	c3                   	ret    

0080061b <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80061b:	55                   	push   %ebp
  80061c:	89 e5                	mov    %esp,%ebp
  80061e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800621:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800628:	8b 45 08             	mov    0x8(%ebp),%eax
  80062b:	c1 e0 08             	shl    $0x8,%eax
  80062e:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800633:	8d 45 0c             	lea    0xc(%ebp),%eax
  800636:	83 c0 04             	add    $0x4,%eax
  800639:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80063c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80063f:	83 ec 08             	sub    $0x8,%esp
  800642:	ff 75 f4             	pushl  -0xc(%ebp)
  800645:	50                   	push   %eax
  800646:	e8 34 ff ff ff       	call   80057f <vcprintf>
  80064b:	83 c4 10             	add    $0x10,%esp
  80064e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800651:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800658:	07 00 00 

	return cnt;
  80065b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80065e:	c9                   	leave  
  80065f:	c3                   	ret    

00800660 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800660:	55                   	push   %ebp
  800661:	89 e5                	mov    %esp,%ebp
  800663:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800666:	e8 d7 0e 00 00       	call   801542 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80066b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80066e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800671:	8b 45 08             	mov    0x8(%ebp),%eax
  800674:	83 ec 08             	sub    $0x8,%esp
  800677:	ff 75 f4             	pushl  -0xc(%ebp)
  80067a:	50                   	push   %eax
  80067b:	e8 ff fe ff ff       	call   80057f <vcprintf>
  800680:	83 c4 10             	add    $0x10,%esp
  800683:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800686:	e8 d1 0e 00 00       	call   80155c <sys_unlock_cons>
	return cnt;
  80068b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80068e:	c9                   	leave  
  80068f:	c3                   	ret    

00800690 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800690:	55                   	push   %ebp
  800691:	89 e5                	mov    %esp,%ebp
  800693:	53                   	push   %ebx
  800694:	83 ec 14             	sub    $0x14,%esp
  800697:	8b 45 10             	mov    0x10(%ebp),%eax
  80069a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80069d:	8b 45 14             	mov    0x14(%ebp),%eax
  8006a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006a3:	8b 45 18             	mov    0x18(%ebp),%eax
  8006a6:	ba 00 00 00 00       	mov    $0x0,%edx
  8006ab:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006ae:	77 55                	ja     800705 <printnum+0x75>
  8006b0:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006b3:	72 05                	jb     8006ba <printnum+0x2a>
  8006b5:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006b8:	77 4b                	ja     800705 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006ba:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006bd:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006c0:	8b 45 18             	mov    0x18(%ebp),%eax
  8006c3:	ba 00 00 00 00       	mov    $0x0,%edx
  8006c8:	52                   	push   %edx
  8006c9:	50                   	push   %eax
  8006ca:	ff 75 f4             	pushl  -0xc(%ebp)
  8006cd:	ff 75 f0             	pushl  -0x10(%ebp)
  8006d0:	e8 ab 17 00 00       	call   801e80 <__udivdi3>
  8006d5:	83 c4 10             	add    $0x10,%esp
  8006d8:	83 ec 04             	sub    $0x4,%esp
  8006db:	ff 75 20             	pushl  0x20(%ebp)
  8006de:	53                   	push   %ebx
  8006df:	ff 75 18             	pushl  0x18(%ebp)
  8006e2:	52                   	push   %edx
  8006e3:	50                   	push   %eax
  8006e4:	ff 75 0c             	pushl  0xc(%ebp)
  8006e7:	ff 75 08             	pushl  0x8(%ebp)
  8006ea:	e8 a1 ff ff ff       	call   800690 <printnum>
  8006ef:	83 c4 20             	add    $0x20,%esp
  8006f2:	eb 1a                	jmp    80070e <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8006f4:	83 ec 08             	sub    $0x8,%esp
  8006f7:	ff 75 0c             	pushl  0xc(%ebp)
  8006fa:	ff 75 20             	pushl  0x20(%ebp)
  8006fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800700:	ff d0                	call   *%eax
  800702:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800705:	ff 4d 1c             	decl   0x1c(%ebp)
  800708:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80070c:	7f e6                	jg     8006f4 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80070e:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800711:	bb 00 00 00 00       	mov    $0x0,%ebx
  800716:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800719:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80071c:	53                   	push   %ebx
  80071d:	51                   	push   %ecx
  80071e:	52                   	push   %edx
  80071f:	50                   	push   %eax
  800720:	e8 6b 18 00 00       	call   801f90 <__umoddi3>
  800725:	83 c4 10             	add    $0x10,%esp
  800728:	05 d4 26 80 00       	add    $0x8026d4,%eax
  80072d:	8a 00                	mov    (%eax),%al
  80072f:	0f be c0             	movsbl %al,%eax
  800732:	83 ec 08             	sub    $0x8,%esp
  800735:	ff 75 0c             	pushl  0xc(%ebp)
  800738:	50                   	push   %eax
  800739:	8b 45 08             	mov    0x8(%ebp),%eax
  80073c:	ff d0                	call   *%eax
  80073e:	83 c4 10             	add    $0x10,%esp
}
  800741:	90                   	nop
  800742:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800745:	c9                   	leave  
  800746:	c3                   	ret    

00800747 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800747:	55                   	push   %ebp
  800748:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80074a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80074e:	7e 1c                	jle    80076c <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800750:	8b 45 08             	mov    0x8(%ebp),%eax
  800753:	8b 00                	mov    (%eax),%eax
  800755:	8d 50 08             	lea    0x8(%eax),%edx
  800758:	8b 45 08             	mov    0x8(%ebp),%eax
  80075b:	89 10                	mov    %edx,(%eax)
  80075d:	8b 45 08             	mov    0x8(%ebp),%eax
  800760:	8b 00                	mov    (%eax),%eax
  800762:	83 e8 08             	sub    $0x8,%eax
  800765:	8b 50 04             	mov    0x4(%eax),%edx
  800768:	8b 00                	mov    (%eax),%eax
  80076a:	eb 40                	jmp    8007ac <getuint+0x65>
	else if (lflag)
  80076c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800770:	74 1e                	je     800790 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800772:	8b 45 08             	mov    0x8(%ebp),%eax
  800775:	8b 00                	mov    (%eax),%eax
  800777:	8d 50 04             	lea    0x4(%eax),%edx
  80077a:	8b 45 08             	mov    0x8(%ebp),%eax
  80077d:	89 10                	mov    %edx,(%eax)
  80077f:	8b 45 08             	mov    0x8(%ebp),%eax
  800782:	8b 00                	mov    (%eax),%eax
  800784:	83 e8 04             	sub    $0x4,%eax
  800787:	8b 00                	mov    (%eax),%eax
  800789:	ba 00 00 00 00       	mov    $0x0,%edx
  80078e:	eb 1c                	jmp    8007ac <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800790:	8b 45 08             	mov    0x8(%ebp),%eax
  800793:	8b 00                	mov    (%eax),%eax
  800795:	8d 50 04             	lea    0x4(%eax),%edx
  800798:	8b 45 08             	mov    0x8(%ebp),%eax
  80079b:	89 10                	mov    %edx,(%eax)
  80079d:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a0:	8b 00                	mov    (%eax),%eax
  8007a2:	83 e8 04             	sub    $0x4,%eax
  8007a5:	8b 00                	mov    (%eax),%eax
  8007a7:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007ac:	5d                   	pop    %ebp
  8007ad:	c3                   	ret    

008007ae <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007ae:	55                   	push   %ebp
  8007af:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007b1:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007b5:	7e 1c                	jle    8007d3 <getint+0x25>
		return va_arg(*ap, long long);
  8007b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ba:	8b 00                	mov    (%eax),%eax
  8007bc:	8d 50 08             	lea    0x8(%eax),%edx
  8007bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c2:	89 10                	mov    %edx,(%eax)
  8007c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c7:	8b 00                	mov    (%eax),%eax
  8007c9:	83 e8 08             	sub    $0x8,%eax
  8007cc:	8b 50 04             	mov    0x4(%eax),%edx
  8007cf:	8b 00                	mov    (%eax),%eax
  8007d1:	eb 38                	jmp    80080b <getint+0x5d>
	else if (lflag)
  8007d3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007d7:	74 1a                	je     8007f3 <getint+0x45>
		return va_arg(*ap, long);
  8007d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007dc:	8b 00                	mov    (%eax),%eax
  8007de:	8d 50 04             	lea    0x4(%eax),%edx
  8007e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e4:	89 10                	mov    %edx,(%eax)
  8007e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e9:	8b 00                	mov    (%eax),%eax
  8007eb:	83 e8 04             	sub    $0x4,%eax
  8007ee:	8b 00                	mov    (%eax),%eax
  8007f0:	99                   	cltd   
  8007f1:	eb 18                	jmp    80080b <getint+0x5d>
	else
		return va_arg(*ap, int);
  8007f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f6:	8b 00                	mov    (%eax),%eax
  8007f8:	8d 50 04             	lea    0x4(%eax),%edx
  8007fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fe:	89 10                	mov    %edx,(%eax)
  800800:	8b 45 08             	mov    0x8(%ebp),%eax
  800803:	8b 00                	mov    (%eax),%eax
  800805:	83 e8 04             	sub    $0x4,%eax
  800808:	8b 00                	mov    (%eax),%eax
  80080a:	99                   	cltd   
}
  80080b:	5d                   	pop    %ebp
  80080c:	c3                   	ret    

0080080d <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80080d:	55                   	push   %ebp
  80080e:	89 e5                	mov    %esp,%ebp
  800810:	56                   	push   %esi
  800811:	53                   	push   %ebx
  800812:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800815:	eb 17                	jmp    80082e <vprintfmt+0x21>
			if (ch == '\0')
  800817:	85 db                	test   %ebx,%ebx
  800819:	0f 84 c1 03 00 00    	je     800be0 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80081f:	83 ec 08             	sub    $0x8,%esp
  800822:	ff 75 0c             	pushl  0xc(%ebp)
  800825:	53                   	push   %ebx
  800826:	8b 45 08             	mov    0x8(%ebp),%eax
  800829:	ff d0                	call   *%eax
  80082b:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80082e:	8b 45 10             	mov    0x10(%ebp),%eax
  800831:	8d 50 01             	lea    0x1(%eax),%edx
  800834:	89 55 10             	mov    %edx,0x10(%ebp)
  800837:	8a 00                	mov    (%eax),%al
  800839:	0f b6 d8             	movzbl %al,%ebx
  80083c:	83 fb 25             	cmp    $0x25,%ebx
  80083f:	75 d6                	jne    800817 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800841:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800845:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80084c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800853:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80085a:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800861:	8b 45 10             	mov    0x10(%ebp),%eax
  800864:	8d 50 01             	lea    0x1(%eax),%edx
  800867:	89 55 10             	mov    %edx,0x10(%ebp)
  80086a:	8a 00                	mov    (%eax),%al
  80086c:	0f b6 d8             	movzbl %al,%ebx
  80086f:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800872:	83 f8 5b             	cmp    $0x5b,%eax
  800875:	0f 87 3d 03 00 00    	ja     800bb8 <vprintfmt+0x3ab>
  80087b:	8b 04 85 f8 26 80 00 	mov    0x8026f8(,%eax,4),%eax
  800882:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800884:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800888:	eb d7                	jmp    800861 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80088a:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80088e:	eb d1                	jmp    800861 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800890:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800897:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80089a:	89 d0                	mov    %edx,%eax
  80089c:	c1 e0 02             	shl    $0x2,%eax
  80089f:	01 d0                	add    %edx,%eax
  8008a1:	01 c0                	add    %eax,%eax
  8008a3:	01 d8                	add    %ebx,%eax
  8008a5:	83 e8 30             	sub    $0x30,%eax
  8008a8:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8008ae:	8a 00                	mov    (%eax),%al
  8008b0:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008b3:	83 fb 2f             	cmp    $0x2f,%ebx
  8008b6:	7e 3e                	jle    8008f6 <vprintfmt+0xe9>
  8008b8:	83 fb 39             	cmp    $0x39,%ebx
  8008bb:	7f 39                	jg     8008f6 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008bd:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008c0:	eb d5                	jmp    800897 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008c2:	8b 45 14             	mov    0x14(%ebp),%eax
  8008c5:	83 c0 04             	add    $0x4,%eax
  8008c8:	89 45 14             	mov    %eax,0x14(%ebp)
  8008cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8008ce:	83 e8 04             	sub    $0x4,%eax
  8008d1:	8b 00                	mov    (%eax),%eax
  8008d3:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008d6:	eb 1f                	jmp    8008f7 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008d8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008dc:	79 83                	jns    800861 <vprintfmt+0x54>
				width = 0;
  8008de:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008e5:	e9 77 ff ff ff       	jmp    800861 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008ea:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8008f1:	e9 6b ff ff ff       	jmp    800861 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8008f6:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8008f7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008fb:	0f 89 60 ff ff ff    	jns    800861 <vprintfmt+0x54>
				width = precision, precision = -1;
  800901:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800904:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800907:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80090e:	e9 4e ff ff ff       	jmp    800861 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800913:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800916:	e9 46 ff ff ff       	jmp    800861 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80091b:	8b 45 14             	mov    0x14(%ebp),%eax
  80091e:	83 c0 04             	add    $0x4,%eax
  800921:	89 45 14             	mov    %eax,0x14(%ebp)
  800924:	8b 45 14             	mov    0x14(%ebp),%eax
  800927:	83 e8 04             	sub    $0x4,%eax
  80092a:	8b 00                	mov    (%eax),%eax
  80092c:	83 ec 08             	sub    $0x8,%esp
  80092f:	ff 75 0c             	pushl  0xc(%ebp)
  800932:	50                   	push   %eax
  800933:	8b 45 08             	mov    0x8(%ebp),%eax
  800936:	ff d0                	call   *%eax
  800938:	83 c4 10             	add    $0x10,%esp
			break;
  80093b:	e9 9b 02 00 00       	jmp    800bdb <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800940:	8b 45 14             	mov    0x14(%ebp),%eax
  800943:	83 c0 04             	add    $0x4,%eax
  800946:	89 45 14             	mov    %eax,0x14(%ebp)
  800949:	8b 45 14             	mov    0x14(%ebp),%eax
  80094c:	83 e8 04             	sub    $0x4,%eax
  80094f:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800951:	85 db                	test   %ebx,%ebx
  800953:	79 02                	jns    800957 <vprintfmt+0x14a>
				err = -err;
  800955:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800957:	83 fb 64             	cmp    $0x64,%ebx
  80095a:	7f 0b                	jg     800967 <vprintfmt+0x15a>
  80095c:	8b 34 9d 40 25 80 00 	mov    0x802540(,%ebx,4),%esi
  800963:	85 f6                	test   %esi,%esi
  800965:	75 19                	jne    800980 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800967:	53                   	push   %ebx
  800968:	68 e5 26 80 00       	push   $0x8026e5
  80096d:	ff 75 0c             	pushl  0xc(%ebp)
  800970:	ff 75 08             	pushl  0x8(%ebp)
  800973:	e8 70 02 00 00       	call   800be8 <printfmt>
  800978:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80097b:	e9 5b 02 00 00       	jmp    800bdb <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800980:	56                   	push   %esi
  800981:	68 ee 26 80 00       	push   $0x8026ee
  800986:	ff 75 0c             	pushl  0xc(%ebp)
  800989:	ff 75 08             	pushl  0x8(%ebp)
  80098c:	e8 57 02 00 00       	call   800be8 <printfmt>
  800991:	83 c4 10             	add    $0x10,%esp
			break;
  800994:	e9 42 02 00 00       	jmp    800bdb <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800999:	8b 45 14             	mov    0x14(%ebp),%eax
  80099c:	83 c0 04             	add    $0x4,%eax
  80099f:	89 45 14             	mov    %eax,0x14(%ebp)
  8009a2:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a5:	83 e8 04             	sub    $0x4,%eax
  8009a8:	8b 30                	mov    (%eax),%esi
  8009aa:	85 f6                	test   %esi,%esi
  8009ac:	75 05                	jne    8009b3 <vprintfmt+0x1a6>
				p = "(null)";
  8009ae:	be f1 26 80 00       	mov    $0x8026f1,%esi
			if (width > 0 && padc != '-')
  8009b3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009b7:	7e 6d                	jle    800a26 <vprintfmt+0x219>
  8009b9:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009bd:	74 67                	je     800a26 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009bf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009c2:	83 ec 08             	sub    $0x8,%esp
  8009c5:	50                   	push   %eax
  8009c6:	56                   	push   %esi
  8009c7:	e8 1e 03 00 00       	call   800cea <strnlen>
  8009cc:	83 c4 10             	add    $0x10,%esp
  8009cf:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009d2:	eb 16                	jmp    8009ea <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009d4:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009d8:	83 ec 08             	sub    $0x8,%esp
  8009db:	ff 75 0c             	pushl  0xc(%ebp)
  8009de:	50                   	push   %eax
  8009df:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e2:	ff d0                	call   *%eax
  8009e4:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009e7:	ff 4d e4             	decl   -0x1c(%ebp)
  8009ea:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009ee:	7f e4                	jg     8009d4 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009f0:	eb 34                	jmp    800a26 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8009f2:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8009f6:	74 1c                	je     800a14 <vprintfmt+0x207>
  8009f8:	83 fb 1f             	cmp    $0x1f,%ebx
  8009fb:	7e 05                	jle    800a02 <vprintfmt+0x1f5>
  8009fd:	83 fb 7e             	cmp    $0x7e,%ebx
  800a00:	7e 12                	jle    800a14 <vprintfmt+0x207>
					putch('?', putdat);
  800a02:	83 ec 08             	sub    $0x8,%esp
  800a05:	ff 75 0c             	pushl  0xc(%ebp)
  800a08:	6a 3f                	push   $0x3f
  800a0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0d:	ff d0                	call   *%eax
  800a0f:	83 c4 10             	add    $0x10,%esp
  800a12:	eb 0f                	jmp    800a23 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a14:	83 ec 08             	sub    $0x8,%esp
  800a17:	ff 75 0c             	pushl  0xc(%ebp)
  800a1a:	53                   	push   %ebx
  800a1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1e:	ff d0                	call   *%eax
  800a20:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a23:	ff 4d e4             	decl   -0x1c(%ebp)
  800a26:	89 f0                	mov    %esi,%eax
  800a28:	8d 70 01             	lea    0x1(%eax),%esi
  800a2b:	8a 00                	mov    (%eax),%al
  800a2d:	0f be d8             	movsbl %al,%ebx
  800a30:	85 db                	test   %ebx,%ebx
  800a32:	74 24                	je     800a58 <vprintfmt+0x24b>
  800a34:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a38:	78 b8                	js     8009f2 <vprintfmt+0x1e5>
  800a3a:	ff 4d e0             	decl   -0x20(%ebp)
  800a3d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a41:	79 af                	jns    8009f2 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a43:	eb 13                	jmp    800a58 <vprintfmt+0x24b>
				putch(' ', putdat);
  800a45:	83 ec 08             	sub    $0x8,%esp
  800a48:	ff 75 0c             	pushl  0xc(%ebp)
  800a4b:	6a 20                	push   $0x20
  800a4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a50:	ff d0                	call   *%eax
  800a52:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a55:	ff 4d e4             	decl   -0x1c(%ebp)
  800a58:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a5c:	7f e7                	jg     800a45 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a5e:	e9 78 01 00 00       	jmp    800bdb <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a63:	83 ec 08             	sub    $0x8,%esp
  800a66:	ff 75 e8             	pushl  -0x18(%ebp)
  800a69:	8d 45 14             	lea    0x14(%ebp),%eax
  800a6c:	50                   	push   %eax
  800a6d:	e8 3c fd ff ff       	call   8007ae <getint>
  800a72:	83 c4 10             	add    $0x10,%esp
  800a75:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a78:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a7e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a81:	85 d2                	test   %edx,%edx
  800a83:	79 23                	jns    800aa8 <vprintfmt+0x29b>
				putch('-', putdat);
  800a85:	83 ec 08             	sub    $0x8,%esp
  800a88:	ff 75 0c             	pushl  0xc(%ebp)
  800a8b:	6a 2d                	push   $0x2d
  800a8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a90:	ff d0                	call   *%eax
  800a92:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800a95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a98:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a9b:	f7 d8                	neg    %eax
  800a9d:	83 d2 00             	adc    $0x0,%edx
  800aa0:	f7 da                	neg    %edx
  800aa2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aa5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800aa8:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800aaf:	e9 bc 00 00 00       	jmp    800b70 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ab4:	83 ec 08             	sub    $0x8,%esp
  800ab7:	ff 75 e8             	pushl  -0x18(%ebp)
  800aba:	8d 45 14             	lea    0x14(%ebp),%eax
  800abd:	50                   	push   %eax
  800abe:	e8 84 fc ff ff       	call   800747 <getuint>
  800ac3:	83 c4 10             	add    $0x10,%esp
  800ac6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ac9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800acc:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ad3:	e9 98 00 00 00       	jmp    800b70 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ad8:	83 ec 08             	sub    $0x8,%esp
  800adb:	ff 75 0c             	pushl  0xc(%ebp)
  800ade:	6a 58                	push   $0x58
  800ae0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae3:	ff d0                	call   *%eax
  800ae5:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ae8:	83 ec 08             	sub    $0x8,%esp
  800aeb:	ff 75 0c             	pushl  0xc(%ebp)
  800aee:	6a 58                	push   $0x58
  800af0:	8b 45 08             	mov    0x8(%ebp),%eax
  800af3:	ff d0                	call   *%eax
  800af5:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800af8:	83 ec 08             	sub    $0x8,%esp
  800afb:	ff 75 0c             	pushl  0xc(%ebp)
  800afe:	6a 58                	push   $0x58
  800b00:	8b 45 08             	mov    0x8(%ebp),%eax
  800b03:	ff d0                	call   *%eax
  800b05:	83 c4 10             	add    $0x10,%esp
			break;
  800b08:	e9 ce 00 00 00       	jmp    800bdb <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b0d:	83 ec 08             	sub    $0x8,%esp
  800b10:	ff 75 0c             	pushl  0xc(%ebp)
  800b13:	6a 30                	push   $0x30
  800b15:	8b 45 08             	mov    0x8(%ebp),%eax
  800b18:	ff d0                	call   *%eax
  800b1a:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b1d:	83 ec 08             	sub    $0x8,%esp
  800b20:	ff 75 0c             	pushl  0xc(%ebp)
  800b23:	6a 78                	push   $0x78
  800b25:	8b 45 08             	mov    0x8(%ebp),%eax
  800b28:	ff d0                	call   *%eax
  800b2a:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b2d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b30:	83 c0 04             	add    $0x4,%eax
  800b33:	89 45 14             	mov    %eax,0x14(%ebp)
  800b36:	8b 45 14             	mov    0x14(%ebp),%eax
  800b39:	83 e8 04             	sub    $0x4,%eax
  800b3c:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b3e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b41:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b48:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b4f:	eb 1f                	jmp    800b70 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b51:	83 ec 08             	sub    $0x8,%esp
  800b54:	ff 75 e8             	pushl  -0x18(%ebp)
  800b57:	8d 45 14             	lea    0x14(%ebp),%eax
  800b5a:	50                   	push   %eax
  800b5b:	e8 e7 fb ff ff       	call   800747 <getuint>
  800b60:	83 c4 10             	add    $0x10,%esp
  800b63:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b66:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b69:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b70:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b74:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b77:	83 ec 04             	sub    $0x4,%esp
  800b7a:	52                   	push   %edx
  800b7b:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b7e:	50                   	push   %eax
  800b7f:	ff 75 f4             	pushl  -0xc(%ebp)
  800b82:	ff 75 f0             	pushl  -0x10(%ebp)
  800b85:	ff 75 0c             	pushl  0xc(%ebp)
  800b88:	ff 75 08             	pushl  0x8(%ebp)
  800b8b:	e8 00 fb ff ff       	call   800690 <printnum>
  800b90:	83 c4 20             	add    $0x20,%esp
			break;
  800b93:	eb 46                	jmp    800bdb <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800b95:	83 ec 08             	sub    $0x8,%esp
  800b98:	ff 75 0c             	pushl  0xc(%ebp)
  800b9b:	53                   	push   %ebx
  800b9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9f:	ff d0                	call   *%eax
  800ba1:	83 c4 10             	add    $0x10,%esp
			break;
  800ba4:	eb 35                	jmp    800bdb <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800ba6:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800bad:	eb 2c                	jmp    800bdb <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800baf:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800bb6:	eb 23                	jmp    800bdb <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bb8:	83 ec 08             	sub    $0x8,%esp
  800bbb:	ff 75 0c             	pushl  0xc(%ebp)
  800bbe:	6a 25                	push   $0x25
  800bc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc3:	ff d0                	call   *%eax
  800bc5:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bc8:	ff 4d 10             	decl   0x10(%ebp)
  800bcb:	eb 03                	jmp    800bd0 <vprintfmt+0x3c3>
  800bcd:	ff 4d 10             	decl   0x10(%ebp)
  800bd0:	8b 45 10             	mov    0x10(%ebp),%eax
  800bd3:	48                   	dec    %eax
  800bd4:	8a 00                	mov    (%eax),%al
  800bd6:	3c 25                	cmp    $0x25,%al
  800bd8:	75 f3                	jne    800bcd <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800bda:	90                   	nop
		}
	}
  800bdb:	e9 35 fc ff ff       	jmp    800815 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800be0:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800be1:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800be4:	5b                   	pop    %ebx
  800be5:	5e                   	pop    %esi
  800be6:	5d                   	pop    %ebp
  800be7:	c3                   	ret    

00800be8 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800be8:	55                   	push   %ebp
  800be9:	89 e5                	mov    %esp,%ebp
  800beb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800bee:	8d 45 10             	lea    0x10(%ebp),%eax
  800bf1:	83 c0 04             	add    $0x4,%eax
  800bf4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800bf7:	8b 45 10             	mov    0x10(%ebp),%eax
  800bfa:	ff 75 f4             	pushl  -0xc(%ebp)
  800bfd:	50                   	push   %eax
  800bfe:	ff 75 0c             	pushl  0xc(%ebp)
  800c01:	ff 75 08             	pushl  0x8(%ebp)
  800c04:	e8 04 fc ff ff       	call   80080d <vprintfmt>
  800c09:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c0c:	90                   	nop
  800c0d:	c9                   	leave  
  800c0e:	c3                   	ret    

00800c0f <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c0f:	55                   	push   %ebp
  800c10:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c12:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c15:	8b 40 08             	mov    0x8(%eax),%eax
  800c18:	8d 50 01             	lea    0x1(%eax),%edx
  800c1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1e:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c21:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c24:	8b 10                	mov    (%eax),%edx
  800c26:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c29:	8b 40 04             	mov    0x4(%eax),%eax
  800c2c:	39 c2                	cmp    %eax,%edx
  800c2e:	73 12                	jae    800c42 <sprintputch+0x33>
		*b->buf++ = ch;
  800c30:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c33:	8b 00                	mov    (%eax),%eax
  800c35:	8d 48 01             	lea    0x1(%eax),%ecx
  800c38:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c3b:	89 0a                	mov    %ecx,(%edx)
  800c3d:	8b 55 08             	mov    0x8(%ebp),%edx
  800c40:	88 10                	mov    %dl,(%eax)
}
  800c42:	90                   	nop
  800c43:	5d                   	pop    %ebp
  800c44:	c3                   	ret    

00800c45 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c45:	55                   	push   %ebp
  800c46:	89 e5                	mov    %esp,%ebp
  800c48:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c51:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c54:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c57:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5a:	01 d0                	add    %edx,%eax
  800c5c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c5f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c66:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c6a:	74 06                	je     800c72 <vsnprintf+0x2d>
  800c6c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c70:	7f 07                	jg     800c79 <vsnprintf+0x34>
		return -E_INVAL;
  800c72:	b8 03 00 00 00       	mov    $0x3,%eax
  800c77:	eb 20                	jmp    800c99 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c79:	ff 75 14             	pushl  0x14(%ebp)
  800c7c:	ff 75 10             	pushl  0x10(%ebp)
  800c7f:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c82:	50                   	push   %eax
  800c83:	68 0f 0c 80 00       	push   $0x800c0f
  800c88:	e8 80 fb ff ff       	call   80080d <vprintfmt>
  800c8d:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800c90:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c93:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800c96:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800c99:	c9                   	leave  
  800c9a:	c3                   	ret    

00800c9b <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800c9b:	55                   	push   %ebp
  800c9c:	89 e5                	mov    %esp,%ebp
  800c9e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ca1:	8d 45 10             	lea    0x10(%ebp),%eax
  800ca4:	83 c0 04             	add    $0x4,%eax
  800ca7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800caa:	8b 45 10             	mov    0x10(%ebp),%eax
  800cad:	ff 75 f4             	pushl  -0xc(%ebp)
  800cb0:	50                   	push   %eax
  800cb1:	ff 75 0c             	pushl  0xc(%ebp)
  800cb4:	ff 75 08             	pushl  0x8(%ebp)
  800cb7:	e8 89 ff ff ff       	call   800c45 <vsnprintf>
  800cbc:	83 c4 10             	add    $0x10,%esp
  800cbf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cc5:	c9                   	leave  
  800cc6:	c3                   	ret    

00800cc7 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cc7:	55                   	push   %ebp
  800cc8:	89 e5                	mov    %esp,%ebp
  800cca:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ccd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cd4:	eb 06                	jmp    800cdc <strlen+0x15>
		n++;
  800cd6:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800cd9:	ff 45 08             	incl   0x8(%ebp)
  800cdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdf:	8a 00                	mov    (%eax),%al
  800ce1:	84 c0                	test   %al,%al
  800ce3:	75 f1                	jne    800cd6 <strlen+0xf>
		n++;
	return n;
  800ce5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ce8:	c9                   	leave  
  800ce9:	c3                   	ret    

00800cea <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800cea:	55                   	push   %ebp
  800ceb:	89 e5                	mov    %esp,%ebp
  800ced:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800cf0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cf7:	eb 09                	jmp    800d02 <strnlen+0x18>
		n++;
  800cf9:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800cfc:	ff 45 08             	incl   0x8(%ebp)
  800cff:	ff 4d 0c             	decl   0xc(%ebp)
  800d02:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d06:	74 09                	je     800d11 <strnlen+0x27>
  800d08:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0b:	8a 00                	mov    (%eax),%al
  800d0d:	84 c0                	test   %al,%al
  800d0f:	75 e8                	jne    800cf9 <strnlen+0xf>
		n++;
	return n;
  800d11:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d14:	c9                   	leave  
  800d15:	c3                   	ret    

00800d16 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d16:	55                   	push   %ebp
  800d17:	89 e5                	mov    %esp,%ebp
  800d19:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d22:	90                   	nop
  800d23:	8b 45 08             	mov    0x8(%ebp),%eax
  800d26:	8d 50 01             	lea    0x1(%eax),%edx
  800d29:	89 55 08             	mov    %edx,0x8(%ebp)
  800d2c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d2f:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d32:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d35:	8a 12                	mov    (%edx),%dl
  800d37:	88 10                	mov    %dl,(%eax)
  800d39:	8a 00                	mov    (%eax),%al
  800d3b:	84 c0                	test   %al,%al
  800d3d:	75 e4                	jne    800d23 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d3f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d42:	c9                   	leave  
  800d43:	c3                   	ret    

00800d44 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d44:	55                   	push   %ebp
  800d45:	89 e5                	mov    %esp,%ebp
  800d47:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d50:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d57:	eb 1f                	jmp    800d78 <strncpy+0x34>
		*dst++ = *src;
  800d59:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5c:	8d 50 01             	lea    0x1(%eax),%edx
  800d5f:	89 55 08             	mov    %edx,0x8(%ebp)
  800d62:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d65:	8a 12                	mov    (%edx),%dl
  800d67:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d69:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d6c:	8a 00                	mov    (%eax),%al
  800d6e:	84 c0                	test   %al,%al
  800d70:	74 03                	je     800d75 <strncpy+0x31>
			src++;
  800d72:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d75:	ff 45 fc             	incl   -0x4(%ebp)
  800d78:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d7b:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d7e:	72 d9                	jb     800d59 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d80:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d83:	c9                   	leave  
  800d84:	c3                   	ret    

00800d85 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d85:	55                   	push   %ebp
  800d86:	89 e5                	mov    %esp,%ebp
  800d88:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800d91:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d95:	74 30                	je     800dc7 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800d97:	eb 16                	jmp    800daf <strlcpy+0x2a>
			*dst++ = *src++;
  800d99:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9c:	8d 50 01             	lea    0x1(%eax),%edx
  800d9f:	89 55 08             	mov    %edx,0x8(%ebp)
  800da2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800da5:	8d 4a 01             	lea    0x1(%edx),%ecx
  800da8:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dab:	8a 12                	mov    (%edx),%dl
  800dad:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800daf:	ff 4d 10             	decl   0x10(%ebp)
  800db2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800db6:	74 09                	je     800dc1 <strlcpy+0x3c>
  800db8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dbb:	8a 00                	mov    (%eax),%al
  800dbd:	84 c0                	test   %al,%al
  800dbf:	75 d8                	jne    800d99 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800dc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc4:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dc7:	8b 55 08             	mov    0x8(%ebp),%edx
  800dca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dcd:	29 c2                	sub    %eax,%edx
  800dcf:	89 d0                	mov    %edx,%eax
}
  800dd1:	c9                   	leave  
  800dd2:	c3                   	ret    

00800dd3 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800dd3:	55                   	push   %ebp
  800dd4:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800dd6:	eb 06                	jmp    800dde <strcmp+0xb>
		p++, q++;
  800dd8:	ff 45 08             	incl   0x8(%ebp)
  800ddb:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800dde:	8b 45 08             	mov    0x8(%ebp),%eax
  800de1:	8a 00                	mov    (%eax),%al
  800de3:	84 c0                	test   %al,%al
  800de5:	74 0e                	je     800df5 <strcmp+0x22>
  800de7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dea:	8a 10                	mov    (%eax),%dl
  800dec:	8b 45 0c             	mov    0xc(%ebp),%eax
  800def:	8a 00                	mov    (%eax),%al
  800df1:	38 c2                	cmp    %al,%dl
  800df3:	74 e3                	je     800dd8 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800df5:	8b 45 08             	mov    0x8(%ebp),%eax
  800df8:	8a 00                	mov    (%eax),%al
  800dfa:	0f b6 d0             	movzbl %al,%edx
  800dfd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e00:	8a 00                	mov    (%eax),%al
  800e02:	0f b6 c0             	movzbl %al,%eax
  800e05:	29 c2                	sub    %eax,%edx
  800e07:	89 d0                	mov    %edx,%eax
}
  800e09:	5d                   	pop    %ebp
  800e0a:	c3                   	ret    

00800e0b <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e0b:	55                   	push   %ebp
  800e0c:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e0e:	eb 09                	jmp    800e19 <strncmp+0xe>
		n--, p++, q++;
  800e10:	ff 4d 10             	decl   0x10(%ebp)
  800e13:	ff 45 08             	incl   0x8(%ebp)
  800e16:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e19:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e1d:	74 17                	je     800e36 <strncmp+0x2b>
  800e1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e22:	8a 00                	mov    (%eax),%al
  800e24:	84 c0                	test   %al,%al
  800e26:	74 0e                	je     800e36 <strncmp+0x2b>
  800e28:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2b:	8a 10                	mov    (%eax),%dl
  800e2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e30:	8a 00                	mov    (%eax),%al
  800e32:	38 c2                	cmp    %al,%dl
  800e34:	74 da                	je     800e10 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e36:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e3a:	75 07                	jne    800e43 <strncmp+0x38>
		return 0;
  800e3c:	b8 00 00 00 00       	mov    $0x0,%eax
  800e41:	eb 14                	jmp    800e57 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e43:	8b 45 08             	mov    0x8(%ebp),%eax
  800e46:	8a 00                	mov    (%eax),%al
  800e48:	0f b6 d0             	movzbl %al,%edx
  800e4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4e:	8a 00                	mov    (%eax),%al
  800e50:	0f b6 c0             	movzbl %al,%eax
  800e53:	29 c2                	sub    %eax,%edx
  800e55:	89 d0                	mov    %edx,%eax
}
  800e57:	5d                   	pop    %ebp
  800e58:	c3                   	ret    

00800e59 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e59:	55                   	push   %ebp
  800e5a:	89 e5                	mov    %esp,%ebp
  800e5c:	83 ec 04             	sub    $0x4,%esp
  800e5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e62:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e65:	eb 12                	jmp    800e79 <strchr+0x20>
		if (*s == c)
  800e67:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6a:	8a 00                	mov    (%eax),%al
  800e6c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e6f:	75 05                	jne    800e76 <strchr+0x1d>
			return (char *) s;
  800e71:	8b 45 08             	mov    0x8(%ebp),%eax
  800e74:	eb 11                	jmp    800e87 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e76:	ff 45 08             	incl   0x8(%ebp)
  800e79:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7c:	8a 00                	mov    (%eax),%al
  800e7e:	84 c0                	test   %al,%al
  800e80:	75 e5                	jne    800e67 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e82:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e87:	c9                   	leave  
  800e88:	c3                   	ret    

00800e89 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e89:	55                   	push   %ebp
  800e8a:	89 e5                	mov    %esp,%ebp
  800e8c:	83 ec 04             	sub    $0x4,%esp
  800e8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e92:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e95:	eb 0d                	jmp    800ea4 <strfind+0x1b>
		if (*s == c)
  800e97:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9a:	8a 00                	mov    (%eax),%al
  800e9c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e9f:	74 0e                	je     800eaf <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800ea1:	ff 45 08             	incl   0x8(%ebp)
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea7:	8a 00                	mov    (%eax),%al
  800ea9:	84 c0                	test   %al,%al
  800eab:	75 ea                	jne    800e97 <strfind+0xe>
  800ead:	eb 01                	jmp    800eb0 <strfind+0x27>
		if (*s == c)
			break;
  800eaf:	90                   	nop
	return (char *) s;
  800eb0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800eb3:	c9                   	leave  
  800eb4:	c3                   	ret    

00800eb5 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800eb5:	55                   	push   %ebp
  800eb6:	89 e5                	mov    %esp,%ebp
  800eb8:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ec1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ec5:	76 63                	jbe    800f2a <memset+0x75>
		uint64 data_block = c;
  800ec7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eca:	99                   	cltd   
  800ecb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ece:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ed1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ed4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ed7:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800edb:	c1 e0 08             	shl    $0x8,%eax
  800ede:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ee1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ee4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ee7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800eea:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800eee:	c1 e0 10             	shl    $0x10,%eax
  800ef1:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ef4:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800ef7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800efa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800efd:	89 c2                	mov    %eax,%edx
  800eff:	b8 00 00 00 00       	mov    $0x0,%eax
  800f04:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f07:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f0a:	eb 18                	jmp    800f24 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f0c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f0f:	8d 41 08             	lea    0x8(%ecx),%eax
  800f12:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f15:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f18:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f1b:	89 01                	mov    %eax,(%ecx)
  800f1d:	89 51 04             	mov    %edx,0x4(%ecx)
  800f20:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f24:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f28:	77 e2                	ja     800f0c <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f2a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f2e:	74 23                	je     800f53 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f30:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f33:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f36:	eb 0e                	jmp    800f46 <memset+0x91>
			*p8++ = (uint8)c;
  800f38:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f3b:	8d 50 01             	lea    0x1(%eax),%edx
  800f3e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f41:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f44:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f46:	8b 45 10             	mov    0x10(%ebp),%eax
  800f49:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f4c:	89 55 10             	mov    %edx,0x10(%ebp)
  800f4f:	85 c0                	test   %eax,%eax
  800f51:	75 e5                	jne    800f38 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f53:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f56:	c9                   	leave  
  800f57:	c3                   	ret    

00800f58 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f58:	55                   	push   %ebp
  800f59:	89 e5                	mov    %esp,%ebp
  800f5b:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f61:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f64:	8b 45 08             	mov    0x8(%ebp),%eax
  800f67:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f6a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f6e:	76 24                	jbe    800f94 <memcpy+0x3c>
		while(n >= 8){
  800f70:	eb 1c                	jmp    800f8e <memcpy+0x36>
			*d64 = *s64;
  800f72:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f75:	8b 50 04             	mov    0x4(%eax),%edx
  800f78:	8b 00                	mov    (%eax),%eax
  800f7a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f7d:	89 01                	mov    %eax,(%ecx)
  800f7f:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f82:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f86:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f8a:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f8e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f92:	77 de                	ja     800f72 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800f94:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f98:	74 31                	je     800fcb <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800f9a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f9d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fa0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fa3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fa6:	eb 16                	jmp    800fbe <memcpy+0x66>
			*d8++ = *s8++;
  800fa8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fab:	8d 50 01             	lea    0x1(%eax),%edx
  800fae:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fb1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb4:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fb7:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fba:	8a 12                	mov    (%edx),%dl
  800fbc:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fbe:	8b 45 10             	mov    0x10(%ebp),%eax
  800fc1:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fc4:	89 55 10             	mov    %edx,0x10(%ebp)
  800fc7:	85 c0                	test   %eax,%eax
  800fc9:	75 dd                	jne    800fa8 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fcb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fce:	c9                   	leave  
  800fcf:	c3                   	ret    

00800fd0 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fd0:	55                   	push   %ebp
  800fd1:	89 e5                	mov    %esp,%ebp
  800fd3:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800fe2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fe5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800fe8:	73 50                	jae    80103a <memmove+0x6a>
  800fea:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800fed:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff0:	01 d0                	add    %edx,%eax
  800ff2:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800ff5:	76 43                	jbe    80103a <memmove+0x6a>
		s += n;
  800ff7:	8b 45 10             	mov    0x10(%ebp),%eax
  800ffa:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800ffd:	8b 45 10             	mov    0x10(%ebp),%eax
  801000:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801003:	eb 10                	jmp    801015 <memmove+0x45>
			*--d = *--s;
  801005:	ff 4d f8             	decl   -0x8(%ebp)
  801008:	ff 4d fc             	decl   -0x4(%ebp)
  80100b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80100e:	8a 10                	mov    (%eax),%dl
  801010:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801013:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801015:	8b 45 10             	mov    0x10(%ebp),%eax
  801018:	8d 50 ff             	lea    -0x1(%eax),%edx
  80101b:	89 55 10             	mov    %edx,0x10(%ebp)
  80101e:	85 c0                	test   %eax,%eax
  801020:	75 e3                	jne    801005 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801022:	eb 23                	jmp    801047 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801024:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801027:	8d 50 01             	lea    0x1(%eax),%edx
  80102a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80102d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801030:	8d 4a 01             	lea    0x1(%edx),%ecx
  801033:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801036:	8a 12                	mov    (%edx),%dl
  801038:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80103a:	8b 45 10             	mov    0x10(%ebp),%eax
  80103d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801040:	89 55 10             	mov    %edx,0x10(%ebp)
  801043:	85 c0                	test   %eax,%eax
  801045:	75 dd                	jne    801024 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801047:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80104a:	c9                   	leave  
  80104b:	c3                   	ret    

0080104c <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80104c:	55                   	push   %ebp
  80104d:	89 e5                	mov    %esp,%ebp
  80104f:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801052:	8b 45 08             	mov    0x8(%ebp),%eax
  801055:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801058:	8b 45 0c             	mov    0xc(%ebp),%eax
  80105b:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80105e:	eb 2a                	jmp    80108a <memcmp+0x3e>
		if (*s1 != *s2)
  801060:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801063:	8a 10                	mov    (%eax),%dl
  801065:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801068:	8a 00                	mov    (%eax),%al
  80106a:	38 c2                	cmp    %al,%dl
  80106c:	74 16                	je     801084 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80106e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801071:	8a 00                	mov    (%eax),%al
  801073:	0f b6 d0             	movzbl %al,%edx
  801076:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801079:	8a 00                	mov    (%eax),%al
  80107b:	0f b6 c0             	movzbl %al,%eax
  80107e:	29 c2                	sub    %eax,%edx
  801080:	89 d0                	mov    %edx,%eax
  801082:	eb 18                	jmp    80109c <memcmp+0x50>
		s1++, s2++;
  801084:	ff 45 fc             	incl   -0x4(%ebp)
  801087:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80108a:	8b 45 10             	mov    0x10(%ebp),%eax
  80108d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801090:	89 55 10             	mov    %edx,0x10(%ebp)
  801093:	85 c0                	test   %eax,%eax
  801095:	75 c9                	jne    801060 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801097:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80109c:	c9                   	leave  
  80109d:	c3                   	ret    

0080109e <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80109e:	55                   	push   %ebp
  80109f:	89 e5                	mov    %esp,%ebp
  8010a1:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010a4:	8b 55 08             	mov    0x8(%ebp),%edx
  8010a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8010aa:	01 d0                	add    %edx,%eax
  8010ac:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010af:	eb 15                	jmp    8010c6 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b4:	8a 00                	mov    (%eax),%al
  8010b6:	0f b6 d0             	movzbl %al,%edx
  8010b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010bc:	0f b6 c0             	movzbl %al,%eax
  8010bf:	39 c2                	cmp    %eax,%edx
  8010c1:	74 0d                	je     8010d0 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010c3:	ff 45 08             	incl   0x8(%ebp)
  8010c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c9:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010cc:	72 e3                	jb     8010b1 <memfind+0x13>
  8010ce:	eb 01                	jmp    8010d1 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010d0:	90                   	nop
	return (void *) s;
  8010d1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010d4:	c9                   	leave  
  8010d5:	c3                   	ret    

008010d6 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010d6:	55                   	push   %ebp
  8010d7:	89 e5                	mov    %esp,%ebp
  8010d9:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010dc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010e3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010ea:	eb 03                	jmp    8010ef <strtol+0x19>
		s++;
  8010ec:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f2:	8a 00                	mov    (%eax),%al
  8010f4:	3c 20                	cmp    $0x20,%al
  8010f6:	74 f4                	je     8010ec <strtol+0x16>
  8010f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fb:	8a 00                	mov    (%eax),%al
  8010fd:	3c 09                	cmp    $0x9,%al
  8010ff:	74 eb                	je     8010ec <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801101:	8b 45 08             	mov    0x8(%ebp),%eax
  801104:	8a 00                	mov    (%eax),%al
  801106:	3c 2b                	cmp    $0x2b,%al
  801108:	75 05                	jne    80110f <strtol+0x39>
		s++;
  80110a:	ff 45 08             	incl   0x8(%ebp)
  80110d:	eb 13                	jmp    801122 <strtol+0x4c>
	else if (*s == '-')
  80110f:	8b 45 08             	mov    0x8(%ebp),%eax
  801112:	8a 00                	mov    (%eax),%al
  801114:	3c 2d                	cmp    $0x2d,%al
  801116:	75 0a                	jne    801122 <strtol+0x4c>
		s++, neg = 1;
  801118:	ff 45 08             	incl   0x8(%ebp)
  80111b:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801122:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801126:	74 06                	je     80112e <strtol+0x58>
  801128:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80112c:	75 20                	jne    80114e <strtol+0x78>
  80112e:	8b 45 08             	mov    0x8(%ebp),%eax
  801131:	8a 00                	mov    (%eax),%al
  801133:	3c 30                	cmp    $0x30,%al
  801135:	75 17                	jne    80114e <strtol+0x78>
  801137:	8b 45 08             	mov    0x8(%ebp),%eax
  80113a:	40                   	inc    %eax
  80113b:	8a 00                	mov    (%eax),%al
  80113d:	3c 78                	cmp    $0x78,%al
  80113f:	75 0d                	jne    80114e <strtol+0x78>
		s += 2, base = 16;
  801141:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801145:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80114c:	eb 28                	jmp    801176 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80114e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801152:	75 15                	jne    801169 <strtol+0x93>
  801154:	8b 45 08             	mov    0x8(%ebp),%eax
  801157:	8a 00                	mov    (%eax),%al
  801159:	3c 30                	cmp    $0x30,%al
  80115b:	75 0c                	jne    801169 <strtol+0x93>
		s++, base = 8;
  80115d:	ff 45 08             	incl   0x8(%ebp)
  801160:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801167:	eb 0d                	jmp    801176 <strtol+0xa0>
	else if (base == 0)
  801169:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80116d:	75 07                	jne    801176 <strtol+0xa0>
		base = 10;
  80116f:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801176:	8b 45 08             	mov    0x8(%ebp),%eax
  801179:	8a 00                	mov    (%eax),%al
  80117b:	3c 2f                	cmp    $0x2f,%al
  80117d:	7e 19                	jle    801198 <strtol+0xc2>
  80117f:	8b 45 08             	mov    0x8(%ebp),%eax
  801182:	8a 00                	mov    (%eax),%al
  801184:	3c 39                	cmp    $0x39,%al
  801186:	7f 10                	jg     801198 <strtol+0xc2>
			dig = *s - '0';
  801188:	8b 45 08             	mov    0x8(%ebp),%eax
  80118b:	8a 00                	mov    (%eax),%al
  80118d:	0f be c0             	movsbl %al,%eax
  801190:	83 e8 30             	sub    $0x30,%eax
  801193:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801196:	eb 42                	jmp    8011da <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801198:	8b 45 08             	mov    0x8(%ebp),%eax
  80119b:	8a 00                	mov    (%eax),%al
  80119d:	3c 60                	cmp    $0x60,%al
  80119f:	7e 19                	jle    8011ba <strtol+0xe4>
  8011a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a4:	8a 00                	mov    (%eax),%al
  8011a6:	3c 7a                	cmp    $0x7a,%al
  8011a8:	7f 10                	jg     8011ba <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ad:	8a 00                	mov    (%eax),%al
  8011af:	0f be c0             	movsbl %al,%eax
  8011b2:	83 e8 57             	sub    $0x57,%eax
  8011b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011b8:	eb 20                	jmp    8011da <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bd:	8a 00                	mov    (%eax),%al
  8011bf:	3c 40                	cmp    $0x40,%al
  8011c1:	7e 39                	jle    8011fc <strtol+0x126>
  8011c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c6:	8a 00                	mov    (%eax),%al
  8011c8:	3c 5a                	cmp    $0x5a,%al
  8011ca:	7f 30                	jg     8011fc <strtol+0x126>
			dig = *s - 'A' + 10;
  8011cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cf:	8a 00                	mov    (%eax),%al
  8011d1:	0f be c0             	movsbl %al,%eax
  8011d4:	83 e8 37             	sub    $0x37,%eax
  8011d7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011dd:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011e0:	7d 19                	jge    8011fb <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011e2:	ff 45 08             	incl   0x8(%ebp)
  8011e5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011e8:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011ec:	89 c2                	mov    %eax,%edx
  8011ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011f1:	01 d0                	add    %edx,%eax
  8011f3:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8011f6:	e9 7b ff ff ff       	jmp    801176 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8011fb:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8011fc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801200:	74 08                	je     80120a <strtol+0x134>
		*endptr = (char *) s;
  801202:	8b 45 0c             	mov    0xc(%ebp),%eax
  801205:	8b 55 08             	mov    0x8(%ebp),%edx
  801208:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80120a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80120e:	74 07                	je     801217 <strtol+0x141>
  801210:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801213:	f7 d8                	neg    %eax
  801215:	eb 03                	jmp    80121a <strtol+0x144>
  801217:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80121a:	c9                   	leave  
  80121b:	c3                   	ret    

0080121c <ltostr>:

void
ltostr(long value, char *str)
{
  80121c:	55                   	push   %ebp
  80121d:	89 e5                	mov    %esp,%ebp
  80121f:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801222:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801229:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801230:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801234:	79 13                	jns    801249 <ltostr+0x2d>
	{
		neg = 1;
  801236:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80123d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801240:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801243:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801246:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801249:	8b 45 08             	mov    0x8(%ebp),%eax
  80124c:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801251:	99                   	cltd   
  801252:	f7 f9                	idiv   %ecx
  801254:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801257:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80125a:	8d 50 01             	lea    0x1(%eax),%edx
  80125d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801260:	89 c2                	mov    %eax,%edx
  801262:	8b 45 0c             	mov    0xc(%ebp),%eax
  801265:	01 d0                	add    %edx,%eax
  801267:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80126a:	83 c2 30             	add    $0x30,%edx
  80126d:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80126f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801272:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801277:	f7 e9                	imul   %ecx
  801279:	c1 fa 02             	sar    $0x2,%edx
  80127c:	89 c8                	mov    %ecx,%eax
  80127e:	c1 f8 1f             	sar    $0x1f,%eax
  801281:	29 c2                	sub    %eax,%edx
  801283:	89 d0                	mov    %edx,%eax
  801285:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801288:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80128c:	75 bb                	jne    801249 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80128e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801295:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801298:	48                   	dec    %eax
  801299:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80129c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012a0:	74 3d                	je     8012df <ltostr+0xc3>
		start = 1 ;
  8012a2:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012a9:	eb 34                	jmp    8012df <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012ab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b1:	01 d0                	add    %edx,%eax
  8012b3:	8a 00                	mov    (%eax),%al
  8012b5:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012b8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012be:	01 c2                	add    %eax,%edx
  8012c0:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c6:	01 c8                	add    %ecx,%eax
  8012c8:	8a 00                	mov    (%eax),%al
  8012ca:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012cc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d2:	01 c2                	add    %eax,%edx
  8012d4:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012d7:	88 02                	mov    %al,(%edx)
		start++ ;
  8012d9:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012dc:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012e2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012e5:	7c c4                	jl     8012ab <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012e7:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ed:	01 d0                	add    %edx,%eax
  8012ef:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8012f2:	90                   	nop
  8012f3:	c9                   	leave  
  8012f4:	c3                   	ret    

008012f5 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8012f5:	55                   	push   %ebp
  8012f6:	89 e5                	mov    %esp,%ebp
  8012f8:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8012fb:	ff 75 08             	pushl  0x8(%ebp)
  8012fe:	e8 c4 f9 ff ff       	call   800cc7 <strlen>
  801303:	83 c4 04             	add    $0x4,%esp
  801306:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801309:	ff 75 0c             	pushl  0xc(%ebp)
  80130c:	e8 b6 f9 ff ff       	call   800cc7 <strlen>
  801311:	83 c4 04             	add    $0x4,%esp
  801314:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801317:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80131e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801325:	eb 17                	jmp    80133e <strcconcat+0x49>
		final[s] = str1[s] ;
  801327:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80132a:	8b 45 10             	mov    0x10(%ebp),%eax
  80132d:	01 c2                	add    %eax,%edx
  80132f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801332:	8b 45 08             	mov    0x8(%ebp),%eax
  801335:	01 c8                	add    %ecx,%eax
  801337:	8a 00                	mov    (%eax),%al
  801339:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80133b:	ff 45 fc             	incl   -0x4(%ebp)
  80133e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801341:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801344:	7c e1                	jl     801327 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801346:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80134d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801354:	eb 1f                	jmp    801375 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801356:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801359:	8d 50 01             	lea    0x1(%eax),%edx
  80135c:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80135f:	89 c2                	mov    %eax,%edx
  801361:	8b 45 10             	mov    0x10(%ebp),%eax
  801364:	01 c2                	add    %eax,%edx
  801366:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801369:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136c:	01 c8                	add    %ecx,%eax
  80136e:	8a 00                	mov    (%eax),%al
  801370:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801372:	ff 45 f8             	incl   -0x8(%ebp)
  801375:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801378:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80137b:	7c d9                	jl     801356 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80137d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801380:	8b 45 10             	mov    0x10(%ebp),%eax
  801383:	01 d0                	add    %edx,%eax
  801385:	c6 00 00             	movb   $0x0,(%eax)
}
  801388:	90                   	nop
  801389:	c9                   	leave  
  80138a:	c3                   	ret    

0080138b <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80138b:	55                   	push   %ebp
  80138c:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80138e:	8b 45 14             	mov    0x14(%ebp),%eax
  801391:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801397:	8b 45 14             	mov    0x14(%ebp),%eax
  80139a:	8b 00                	mov    (%eax),%eax
  80139c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8013a6:	01 d0                	add    %edx,%eax
  8013a8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013ae:	eb 0c                	jmp    8013bc <strsplit+0x31>
			*string++ = 0;
  8013b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b3:	8d 50 01             	lea    0x1(%eax),%edx
  8013b6:	89 55 08             	mov    %edx,0x8(%ebp)
  8013b9:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bf:	8a 00                	mov    (%eax),%al
  8013c1:	84 c0                	test   %al,%al
  8013c3:	74 18                	je     8013dd <strsplit+0x52>
  8013c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c8:	8a 00                	mov    (%eax),%al
  8013ca:	0f be c0             	movsbl %al,%eax
  8013cd:	50                   	push   %eax
  8013ce:	ff 75 0c             	pushl  0xc(%ebp)
  8013d1:	e8 83 fa ff ff       	call   800e59 <strchr>
  8013d6:	83 c4 08             	add    $0x8,%esp
  8013d9:	85 c0                	test   %eax,%eax
  8013db:	75 d3                	jne    8013b0 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e0:	8a 00                	mov    (%eax),%al
  8013e2:	84 c0                	test   %al,%al
  8013e4:	74 5a                	je     801440 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8013e9:	8b 00                	mov    (%eax),%eax
  8013eb:	83 f8 0f             	cmp    $0xf,%eax
  8013ee:	75 07                	jne    8013f7 <strsplit+0x6c>
		{
			return 0;
  8013f0:	b8 00 00 00 00       	mov    $0x0,%eax
  8013f5:	eb 66                	jmp    80145d <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8013f7:	8b 45 14             	mov    0x14(%ebp),%eax
  8013fa:	8b 00                	mov    (%eax),%eax
  8013fc:	8d 48 01             	lea    0x1(%eax),%ecx
  8013ff:	8b 55 14             	mov    0x14(%ebp),%edx
  801402:	89 0a                	mov    %ecx,(%edx)
  801404:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80140b:	8b 45 10             	mov    0x10(%ebp),%eax
  80140e:	01 c2                	add    %eax,%edx
  801410:	8b 45 08             	mov    0x8(%ebp),%eax
  801413:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801415:	eb 03                	jmp    80141a <strsplit+0x8f>
			string++;
  801417:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80141a:	8b 45 08             	mov    0x8(%ebp),%eax
  80141d:	8a 00                	mov    (%eax),%al
  80141f:	84 c0                	test   %al,%al
  801421:	74 8b                	je     8013ae <strsplit+0x23>
  801423:	8b 45 08             	mov    0x8(%ebp),%eax
  801426:	8a 00                	mov    (%eax),%al
  801428:	0f be c0             	movsbl %al,%eax
  80142b:	50                   	push   %eax
  80142c:	ff 75 0c             	pushl  0xc(%ebp)
  80142f:	e8 25 fa ff ff       	call   800e59 <strchr>
  801434:	83 c4 08             	add    $0x8,%esp
  801437:	85 c0                	test   %eax,%eax
  801439:	74 dc                	je     801417 <strsplit+0x8c>
			string++;
	}
  80143b:	e9 6e ff ff ff       	jmp    8013ae <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801440:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801441:	8b 45 14             	mov    0x14(%ebp),%eax
  801444:	8b 00                	mov    (%eax),%eax
  801446:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80144d:	8b 45 10             	mov    0x10(%ebp),%eax
  801450:	01 d0                	add    %edx,%eax
  801452:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801458:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80145d:	c9                   	leave  
  80145e:	c3                   	ret    

0080145f <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80145f:	55                   	push   %ebp
  801460:	89 e5                	mov    %esp,%ebp
  801462:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801465:	8b 45 08             	mov    0x8(%ebp),%eax
  801468:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80146b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801472:	eb 4a                	jmp    8014be <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801474:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801477:	8b 45 08             	mov    0x8(%ebp),%eax
  80147a:	01 c2                	add    %eax,%edx
  80147c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80147f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801482:	01 c8                	add    %ecx,%eax
  801484:	8a 00                	mov    (%eax),%al
  801486:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801488:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80148b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148e:	01 d0                	add    %edx,%eax
  801490:	8a 00                	mov    (%eax),%al
  801492:	3c 40                	cmp    $0x40,%al
  801494:	7e 25                	jle    8014bb <str2lower+0x5c>
  801496:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801499:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149c:	01 d0                	add    %edx,%eax
  80149e:	8a 00                	mov    (%eax),%al
  8014a0:	3c 5a                	cmp    $0x5a,%al
  8014a2:	7f 17                	jg     8014bb <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014a4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014aa:	01 d0                	add    %edx,%eax
  8014ac:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014af:	8b 55 08             	mov    0x8(%ebp),%edx
  8014b2:	01 ca                	add    %ecx,%edx
  8014b4:	8a 12                	mov    (%edx),%dl
  8014b6:	83 c2 20             	add    $0x20,%edx
  8014b9:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014bb:	ff 45 fc             	incl   -0x4(%ebp)
  8014be:	ff 75 0c             	pushl  0xc(%ebp)
  8014c1:	e8 01 f8 ff ff       	call   800cc7 <strlen>
  8014c6:	83 c4 04             	add    $0x4,%esp
  8014c9:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014cc:	7f a6                	jg     801474 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014ce:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014d1:	c9                   	leave  
  8014d2:	c3                   	ret    

008014d3 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8014d3:	55                   	push   %ebp
  8014d4:	89 e5                	mov    %esp,%ebp
  8014d6:	57                   	push   %edi
  8014d7:	56                   	push   %esi
  8014d8:	53                   	push   %ebx
  8014d9:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8014dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014df:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014e2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8014e5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8014e8:	8b 7d 18             	mov    0x18(%ebp),%edi
  8014eb:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8014ee:	cd 30                	int    $0x30
  8014f0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8014f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8014f6:	83 c4 10             	add    $0x10,%esp
  8014f9:	5b                   	pop    %ebx
  8014fa:	5e                   	pop    %esi
  8014fb:	5f                   	pop    %edi
  8014fc:	5d                   	pop    %ebp
  8014fd:	c3                   	ret    

008014fe <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8014fe:	55                   	push   %ebp
  8014ff:	89 e5                	mov    %esp,%ebp
  801501:	83 ec 04             	sub    $0x4,%esp
  801504:	8b 45 10             	mov    0x10(%ebp),%eax
  801507:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80150a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80150d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801511:	8b 45 08             	mov    0x8(%ebp),%eax
  801514:	6a 00                	push   $0x0
  801516:	51                   	push   %ecx
  801517:	52                   	push   %edx
  801518:	ff 75 0c             	pushl  0xc(%ebp)
  80151b:	50                   	push   %eax
  80151c:	6a 00                	push   $0x0
  80151e:	e8 b0 ff ff ff       	call   8014d3 <syscall>
  801523:	83 c4 18             	add    $0x18,%esp
}
  801526:	90                   	nop
  801527:	c9                   	leave  
  801528:	c3                   	ret    

00801529 <sys_cgetc>:

int
sys_cgetc(void)
{
  801529:	55                   	push   %ebp
  80152a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80152c:	6a 00                	push   $0x0
  80152e:	6a 00                	push   $0x0
  801530:	6a 00                	push   $0x0
  801532:	6a 00                	push   $0x0
  801534:	6a 00                	push   $0x0
  801536:	6a 02                	push   $0x2
  801538:	e8 96 ff ff ff       	call   8014d3 <syscall>
  80153d:	83 c4 18             	add    $0x18,%esp
}
  801540:	c9                   	leave  
  801541:	c3                   	ret    

00801542 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801542:	55                   	push   %ebp
  801543:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801545:	6a 00                	push   $0x0
  801547:	6a 00                	push   $0x0
  801549:	6a 00                	push   $0x0
  80154b:	6a 00                	push   $0x0
  80154d:	6a 00                	push   $0x0
  80154f:	6a 03                	push   $0x3
  801551:	e8 7d ff ff ff       	call   8014d3 <syscall>
  801556:	83 c4 18             	add    $0x18,%esp
}
  801559:	90                   	nop
  80155a:	c9                   	leave  
  80155b:	c3                   	ret    

0080155c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80155c:	55                   	push   %ebp
  80155d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80155f:	6a 00                	push   $0x0
  801561:	6a 00                	push   $0x0
  801563:	6a 00                	push   $0x0
  801565:	6a 00                	push   $0x0
  801567:	6a 00                	push   $0x0
  801569:	6a 04                	push   $0x4
  80156b:	e8 63 ff ff ff       	call   8014d3 <syscall>
  801570:	83 c4 18             	add    $0x18,%esp
}
  801573:	90                   	nop
  801574:	c9                   	leave  
  801575:	c3                   	ret    

00801576 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801576:	55                   	push   %ebp
  801577:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801579:	8b 55 0c             	mov    0xc(%ebp),%edx
  80157c:	8b 45 08             	mov    0x8(%ebp),%eax
  80157f:	6a 00                	push   $0x0
  801581:	6a 00                	push   $0x0
  801583:	6a 00                	push   $0x0
  801585:	52                   	push   %edx
  801586:	50                   	push   %eax
  801587:	6a 08                	push   $0x8
  801589:	e8 45 ff ff ff       	call   8014d3 <syscall>
  80158e:	83 c4 18             	add    $0x18,%esp
}
  801591:	c9                   	leave  
  801592:	c3                   	ret    

00801593 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801593:	55                   	push   %ebp
  801594:	89 e5                	mov    %esp,%ebp
  801596:	56                   	push   %esi
  801597:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801598:	8b 75 18             	mov    0x18(%ebp),%esi
  80159b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80159e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015a1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a7:	56                   	push   %esi
  8015a8:	53                   	push   %ebx
  8015a9:	51                   	push   %ecx
  8015aa:	52                   	push   %edx
  8015ab:	50                   	push   %eax
  8015ac:	6a 09                	push   $0x9
  8015ae:	e8 20 ff ff ff       	call   8014d3 <syscall>
  8015b3:	83 c4 18             	add    $0x18,%esp
}
  8015b6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8015b9:	5b                   	pop    %ebx
  8015ba:	5e                   	pop    %esi
  8015bb:	5d                   	pop    %ebp
  8015bc:	c3                   	ret    

008015bd <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8015bd:	55                   	push   %ebp
  8015be:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8015c0:	6a 00                	push   $0x0
  8015c2:	6a 00                	push   $0x0
  8015c4:	6a 00                	push   $0x0
  8015c6:	6a 00                	push   $0x0
  8015c8:	ff 75 08             	pushl  0x8(%ebp)
  8015cb:	6a 0a                	push   $0xa
  8015cd:	e8 01 ff ff ff       	call   8014d3 <syscall>
  8015d2:	83 c4 18             	add    $0x18,%esp
}
  8015d5:	c9                   	leave  
  8015d6:	c3                   	ret    

008015d7 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8015d7:	55                   	push   %ebp
  8015d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8015da:	6a 00                	push   $0x0
  8015dc:	6a 00                	push   $0x0
  8015de:	6a 00                	push   $0x0
  8015e0:	ff 75 0c             	pushl  0xc(%ebp)
  8015e3:	ff 75 08             	pushl  0x8(%ebp)
  8015e6:	6a 0b                	push   $0xb
  8015e8:	e8 e6 fe ff ff       	call   8014d3 <syscall>
  8015ed:	83 c4 18             	add    $0x18,%esp
}
  8015f0:	c9                   	leave  
  8015f1:	c3                   	ret    

008015f2 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8015f2:	55                   	push   %ebp
  8015f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 00                	push   $0x0
  8015fb:	6a 00                	push   $0x0
  8015fd:	6a 00                	push   $0x0
  8015ff:	6a 0c                	push   $0xc
  801601:	e8 cd fe ff ff       	call   8014d3 <syscall>
  801606:	83 c4 18             	add    $0x18,%esp
}
  801609:	c9                   	leave  
  80160a:	c3                   	ret    

0080160b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80160b:	55                   	push   %ebp
  80160c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80160e:	6a 00                	push   $0x0
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	6a 00                	push   $0x0
  801618:	6a 0d                	push   $0xd
  80161a:	e8 b4 fe ff ff       	call   8014d3 <syscall>
  80161f:	83 c4 18             	add    $0x18,%esp
}
  801622:	c9                   	leave  
  801623:	c3                   	ret    

00801624 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801624:	55                   	push   %ebp
  801625:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801627:	6a 00                	push   $0x0
  801629:	6a 00                	push   $0x0
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	6a 00                	push   $0x0
  801631:	6a 0e                	push   $0xe
  801633:	e8 9b fe ff ff       	call   8014d3 <syscall>
  801638:	83 c4 18             	add    $0x18,%esp
}
  80163b:	c9                   	leave  
  80163c:	c3                   	ret    

0080163d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80163d:	55                   	push   %ebp
  80163e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801640:	6a 00                	push   $0x0
  801642:	6a 00                	push   $0x0
  801644:	6a 00                	push   $0x0
  801646:	6a 00                	push   $0x0
  801648:	6a 00                	push   $0x0
  80164a:	6a 0f                	push   $0xf
  80164c:	e8 82 fe ff ff       	call   8014d3 <syscall>
  801651:	83 c4 18             	add    $0x18,%esp
}
  801654:	c9                   	leave  
  801655:	c3                   	ret    

00801656 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801656:	55                   	push   %ebp
  801657:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801659:	6a 00                	push   $0x0
  80165b:	6a 00                	push   $0x0
  80165d:	6a 00                	push   $0x0
  80165f:	6a 00                	push   $0x0
  801661:	ff 75 08             	pushl  0x8(%ebp)
  801664:	6a 10                	push   $0x10
  801666:	e8 68 fe ff ff       	call   8014d3 <syscall>
  80166b:	83 c4 18             	add    $0x18,%esp
}
  80166e:	c9                   	leave  
  80166f:	c3                   	ret    

00801670 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801670:	55                   	push   %ebp
  801671:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801673:	6a 00                	push   $0x0
  801675:	6a 00                	push   $0x0
  801677:	6a 00                	push   $0x0
  801679:	6a 00                	push   $0x0
  80167b:	6a 00                	push   $0x0
  80167d:	6a 11                	push   $0x11
  80167f:	e8 4f fe ff ff       	call   8014d3 <syscall>
  801684:	83 c4 18             	add    $0x18,%esp
}
  801687:	90                   	nop
  801688:	c9                   	leave  
  801689:	c3                   	ret    

0080168a <sys_cputc>:

void
sys_cputc(const char c)
{
  80168a:	55                   	push   %ebp
  80168b:	89 e5                	mov    %esp,%ebp
  80168d:	83 ec 04             	sub    $0x4,%esp
  801690:	8b 45 08             	mov    0x8(%ebp),%eax
  801693:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801696:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80169a:	6a 00                	push   $0x0
  80169c:	6a 00                	push   $0x0
  80169e:	6a 00                	push   $0x0
  8016a0:	6a 00                	push   $0x0
  8016a2:	50                   	push   %eax
  8016a3:	6a 01                	push   $0x1
  8016a5:	e8 29 fe ff ff       	call   8014d3 <syscall>
  8016aa:	83 c4 18             	add    $0x18,%esp
}
  8016ad:	90                   	nop
  8016ae:	c9                   	leave  
  8016af:	c3                   	ret    

008016b0 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8016b0:	55                   	push   %ebp
  8016b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8016b3:	6a 00                	push   $0x0
  8016b5:	6a 00                	push   $0x0
  8016b7:	6a 00                	push   $0x0
  8016b9:	6a 00                	push   $0x0
  8016bb:	6a 00                	push   $0x0
  8016bd:	6a 14                	push   $0x14
  8016bf:	e8 0f fe ff ff       	call   8014d3 <syscall>
  8016c4:	83 c4 18             	add    $0x18,%esp
}
  8016c7:	90                   	nop
  8016c8:	c9                   	leave  
  8016c9:	c3                   	ret    

008016ca <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8016ca:	55                   	push   %ebp
  8016cb:	89 e5                	mov    %esp,%ebp
  8016cd:	83 ec 04             	sub    $0x4,%esp
  8016d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d3:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8016d6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016d9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e0:	6a 00                	push   $0x0
  8016e2:	51                   	push   %ecx
  8016e3:	52                   	push   %edx
  8016e4:	ff 75 0c             	pushl  0xc(%ebp)
  8016e7:	50                   	push   %eax
  8016e8:	6a 15                	push   $0x15
  8016ea:	e8 e4 fd ff ff       	call   8014d3 <syscall>
  8016ef:	83 c4 18             	add    $0x18,%esp
}
  8016f2:	c9                   	leave  
  8016f3:	c3                   	ret    

008016f4 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8016f4:	55                   	push   %ebp
  8016f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8016f7:	8b 55 10             	mov    0x10(%ebp),%edx
  8016fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	52                   	push   %edx
  801702:	50                   	push   %eax
  801703:	ff 75 08             	pushl  0x8(%ebp)
  801706:	6a 16                	push   $0x16
  801708:	e8 c6 fd ff ff       	call   8014d3 <syscall>
  80170d:	83 c4 18             	add    $0x18,%esp
}
  801710:	c9                   	leave  
  801711:	c3                   	ret    

00801712 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801712:	55                   	push   %ebp
  801713:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801715:	8b 55 0c             	mov    0xc(%ebp),%edx
  801718:	8b 45 08             	mov    0x8(%ebp),%eax
  80171b:	6a 00                	push   $0x0
  80171d:	6a 00                	push   $0x0
  80171f:	6a 00                	push   $0x0
  801721:	52                   	push   %edx
  801722:	50                   	push   %eax
  801723:	6a 17                	push   $0x17
  801725:	e8 a9 fd ff ff       	call   8014d3 <syscall>
  80172a:	83 c4 18             	add    $0x18,%esp
}
  80172d:	c9                   	leave  
  80172e:	c3                   	ret    

0080172f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80172f:	55                   	push   %ebp
  801730:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801732:	8b 55 0c             	mov    0xc(%ebp),%edx
  801735:	8b 45 08             	mov    0x8(%ebp),%eax
  801738:	6a 00                	push   $0x0
  80173a:	6a 00                	push   $0x0
  80173c:	6a 00                	push   $0x0
  80173e:	52                   	push   %edx
  80173f:	50                   	push   %eax
  801740:	6a 18                	push   $0x18
  801742:	e8 8c fd ff ff       	call   8014d3 <syscall>
  801747:	83 c4 18             	add    $0x18,%esp
}
  80174a:	c9                   	leave  
  80174b:	c3                   	ret    

0080174c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80174c:	55                   	push   %ebp
  80174d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80174f:	8b 45 08             	mov    0x8(%ebp),%eax
  801752:	6a 00                	push   $0x0
  801754:	ff 75 14             	pushl  0x14(%ebp)
  801757:	ff 75 10             	pushl  0x10(%ebp)
  80175a:	ff 75 0c             	pushl  0xc(%ebp)
  80175d:	50                   	push   %eax
  80175e:	6a 19                	push   $0x19
  801760:	e8 6e fd ff ff       	call   8014d3 <syscall>
  801765:	83 c4 18             	add    $0x18,%esp
}
  801768:	c9                   	leave  
  801769:	c3                   	ret    

0080176a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80176a:	55                   	push   %ebp
  80176b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80176d:	8b 45 08             	mov    0x8(%ebp),%eax
  801770:	6a 00                	push   $0x0
  801772:	6a 00                	push   $0x0
  801774:	6a 00                	push   $0x0
  801776:	6a 00                	push   $0x0
  801778:	50                   	push   %eax
  801779:	6a 1a                	push   $0x1a
  80177b:	e8 53 fd ff ff       	call   8014d3 <syscall>
  801780:	83 c4 18             	add    $0x18,%esp
}
  801783:	90                   	nop
  801784:	c9                   	leave  
  801785:	c3                   	ret    

00801786 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801786:	55                   	push   %ebp
  801787:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801789:	8b 45 08             	mov    0x8(%ebp),%eax
  80178c:	6a 00                	push   $0x0
  80178e:	6a 00                	push   $0x0
  801790:	6a 00                	push   $0x0
  801792:	6a 00                	push   $0x0
  801794:	50                   	push   %eax
  801795:	6a 1b                	push   $0x1b
  801797:	e8 37 fd ff ff       	call   8014d3 <syscall>
  80179c:	83 c4 18             	add    $0x18,%esp
}
  80179f:	c9                   	leave  
  8017a0:	c3                   	ret    

008017a1 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017a1:	55                   	push   %ebp
  8017a2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 00                	push   $0x0
  8017aa:	6a 00                	push   $0x0
  8017ac:	6a 00                	push   $0x0
  8017ae:	6a 05                	push   $0x5
  8017b0:	e8 1e fd ff ff       	call   8014d3 <syscall>
  8017b5:	83 c4 18             	add    $0x18,%esp
}
  8017b8:	c9                   	leave  
  8017b9:	c3                   	ret    

008017ba <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8017ba:	55                   	push   %ebp
  8017bb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8017bd:	6a 00                	push   $0x0
  8017bf:	6a 00                	push   $0x0
  8017c1:	6a 00                	push   $0x0
  8017c3:	6a 00                	push   $0x0
  8017c5:	6a 00                	push   $0x0
  8017c7:	6a 06                	push   $0x6
  8017c9:	e8 05 fd ff ff       	call   8014d3 <syscall>
  8017ce:	83 c4 18             	add    $0x18,%esp
}
  8017d1:	c9                   	leave  
  8017d2:	c3                   	ret    

008017d3 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8017d3:	55                   	push   %ebp
  8017d4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 07                	push   $0x7
  8017e2:	e8 ec fc ff ff       	call   8014d3 <syscall>
  8017e7:	83 c4 18             	add    $0x18,%esp
}
  8017ea:	c9                   	leave  
  8017eb:	c3                   	ret    

008017ec <sys_exit_env>:


void sys_exit_env(void)
{
  8017ec:	55                   	push   %ebp
  8017ed:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8017ef:	6a 00                	push   $0x0
  8017f1:	6a 00                	push   $0x0
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 1c                	push   $0x1c
  8017fb:	e8 d3 fc ff ff       	call   8014d3 <syscall>
  801800:	83 c4 18             	add    $0x18,%esp
}
  801803:	90                   	nop
  801804:	c9                   	leave  
  801805:	c3                   	ret    

00801806 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801806:	55                   	push   %ebp
  801807:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801809:	6a 00                	push   $0x0
  80180b:	6a 00                	push   $0x0
  80180d:	ff 75 10             	pushl  0x10(%ebp)
  801810:	ff 75 0c             	pushl  0xc(%ebp)
  801813:	ff 75 08             	pushl  0x8(%ebp)
  801816:	6a 13                	push   $0x13
  801818:	e8 b6 fc ff ff       	call   8014d3 <syscall>
  80181d:	83 c4 18             	add    $0x18,%esp
	return ;
  801820:	90                   	nop
}
  801821:	c9                   	leave  
  801822:	c3                   	ret    

00801823 <sys_rcr2>:
uint32 sys_rcr2()
{
  801823:	55                   	push   %ebp
  801824:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801826:	6a 00                	push   $0x0
  801828:	6a 00                	push   $0x0
  80182a:	6a 00                	push   $0x0
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	6a 1e                	push   $0x1e
  801832:	e8 9c fc ff ff       	call   8014d3 <syscall>
  801837:	83 c4 18             	add    $0x18,%esp
}
  80183a:	c9                   	leave  
  80183b:	c3                   	ret    

0080183c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80183c:	55                   	push   %ebp
  80183d:	89 e5                	mov    %esp,%ebp
  80183f:	83 ec 04             	sub    $0x4,%esp
  801842:	8b 45 08             	mov    0x8(%ebp),%eax
  801845:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801848:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80184c:	6a 00                	push   $0x0
  80184e:	6a 00                	push   $0x0
  801850:	6a 00                	push   $0x0
  801852:	6a 00                	push   $0x0
  801854:	50                   	push   %eax
  801855:	6a 1f                	push   $0x1f
  801857:	e8 77 fc ff ff       	call   8014d3 <syscall>
  80185c:	83 c4 18             	add    $0x18,%esp
	return ;
  80185f:	90                   	nop
}
  801860:	c9                   	leave  
  801861:	c3                   	ret    

00801862 <rsttst>:
void rsttst()
{
  801862:	55                   	push   %ebp
  801863:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 00                	push   $0x0
  80186f:	6a 21                	push   $0x21
  801871:	e8 5d fc ff ff       	call   8014d3 <syscall>
  801876:	83 c4 18             	add    $0x18,%esp
	return ;
  801879:	90                   	nop
}
  80187a:	c9                   	leave  
  80187b:	c3                   	ret    

0080187c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80187c:	55                   	push   %ebp
  80187d:	89 e5                	mov    %esp,%ebp
  80187f:	83 ec 04             	sub    $0x4,%esp
  801882:	8b 45 14             	mov    0x14(%ebp),%eax
  801885:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801888:	8b 55 18             	mov    0x18(%ebp),%edx
  80188b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80188f:	52                   	push   %edx
  801890:	50                   	push   %eax
  801891:	ff 75 10             	pushl  0x10(%ebp)
  801894:	ff 75 0c             	pushl  0xc(%ebp)
  801897:	ff 75 08             	pushl  0x8(%ebp)
  80189a:	6a 20                	push   $0x20
  80189c:	e8 32 fc ff ff       	call   8014d3 <syscall>
  8018a1:	83 c4 18             	add    $0x18,%esp
	return ;
  8018a4:	90                   	nop
}
  8018a5:	c9                   	leave  
  8018a6:	c3                   	ret    

008018a7 <chktst>:
void chktst(uint32 n)
{
  8018a7:	55                   	push   %ebp
  8018a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018aa:	6a 00                	push   $0x0
  8018ac:	6a 00                	push   $0x0
  8018ae:	6a 00                	push   $0x0
  8018b0:	6a 00                	push   $0x0
  8018b2:	ff 75 08             	pushl  0x8(%ebp)
  8018b5:	6a 22                	push   $0x22
  8018b7:	e8 17 fc ff ff       	call   8014d3 <syscall>
  8018bc:	83 c4 18             	add    $0x18,%esp
	return ;
  8018bf:	90                   	nop
}
  8018c0:	c9                   	leave  
  8018c1:	c3                   	ret    

008018c2 <inctst>:

void inctst()
{
  8018c2:	55                   	push   %ebp
  8018c3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8018c5:	6a 00                	push   $0x0
  8018c7:	6a 00                	push   $0x0
  8018c9:	6a 00                	push   $0x0
  8018cb:	6a 00                	push   $0x0
  8018cd:	6a 00                	push   $0x0
  8018cf:	6a 23                	push   $0x23
  8018d1:	e8 fd fb ff ff       	call   8014d3 <syscall>
  8018d6:	83 c4 18             	add    $0x18,%esp
	return ;
  8018d9:	90                   	nop
}
  8018da:	c9                   	leave  
  8018db:	c3                   	ret    

008018dc <gettst>:
uint32 gettst()
{
  8018dc:	55                   	push   %ebp
  8018dd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8018df:	6a 00                	push   $0x0
  8018e1:	6a 00                	push   $0x0
  8018e3:	6a 00                	push   $0x0
  8018e5:	6a 00                	push   $0x0
  8018e7:	6a 00                	push   $0x0
  8018e9:	6a 24                	push   $0x24
  8018eb:	e8 e3 fb ff ff       	call   8014d3 <syscall>
  8018f0:	83 c4 18             	add    $0x18,%esp
}
  8018f3:	c9                   	leave  
  8018f4:	c3                   	ret    

008018f5 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8018f5:	55                   	push   %ebp
  8018f6:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8018f8:	6a 00                	push   $0x0
  8018fa:	6a 00                	push   $0x0
  8018fc:	6a 00                	push   $0x0
  8018fe:	6a 00                	push   $0x0
  801900:	6a 00                	push   $0x0
  801902:	6a 25                	push   $0x25
  801904:	e8 ca fb ff ff       	call   8014d3 <syscall>
  801909:	83 c4 18             	add    $0x18,%esp
  80190c:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801911:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801916:	c9                   	leave  
  801917:	c3                   	ret    

00801918 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801918:	55                   	push   %ebp
  801919:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80191b:	8b 45 08             	mov    0x8(%ebp),%eax
  80191e:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801923:	6a 00                	push   $0x0
  801925:	6a 00                	push   $0x0
  801927:	6a 00                	push   $0x0
  801929:	6a 00                	push   $0x0
  80192b:	ff 75 08             	pushl  0x8(%ebp)
  80192e:	6a 26                	push   $0x26
  801930:	e8 9e fb ff ff       	call   8014d3 <syscall>
  801935:	83 c4 18             	add    $0x18,%esp
	return ;
  801938:	90                   	nop
}
  801939:	c9                   	leave  
  80193a:	c3                   	ret    

0080193b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80193b:	55                   	push   %ebp
  80193c:	89 e5                	mov    %esp,%ebp
  80193e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80193f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801942:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801945:	8b 55 0c             	mov    0xc(%ebp),%edx
  801948:	8b 45 08             	mov    0x8(%ebp),%eax
  80194b:	6a 00                	push   $0x0
  80194d:	53                   	push   %ebx
  80194e:	51                   	push   %ecx
  80194f:	52                   	push   %edx
  801950:	50                   	push   %eax
  801951:	6a 27                	push   $0x27
  801953:	e8 7b fb ff ff       	call   8014d3 <syscall>
  801958:	83 c4 18             	add    $0x18,%esp
}
  80195b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80195e:	c9                   	leave  
  80195f:	c3                   	ret    

00801960 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801960:	55                   	push   %ebp
  801961:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801963:	8b 55 0c             	mov    0xc(%ebp),%edx
  801966:	8b 45 08             	mov    0x8(%ebp),%eax
  801969:	6a 00                	push   $0x0
  80196b:	6a 00                	push   $0x0
  80196d:	6a 00                	push   $0x0
  80196f:	52                   	push   %edx
  801970:	50                   	push   %eax
  801971:	6a 28                	push   $0x28
  801973:	e8 5b fb ff ff       	call   8014d3 <syscall>
  801978:	83 c4 18             	add    $0x18,%esp
}
  80197b:	c9                   	leave  
  80197c:	c3                   	ret    

0080197d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80197d:	55                   	push   %ebp
  80197e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801980:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801983:	8b 55 0c             	mov    0xc(%ebp),%edx
  801986:	8b 45 08             	mov    0x8(%ebp),%eax
  801989:	6a 00                	push   $0x0
  80198b:	51                   	push   %ecx
  80198c:	ff 75 10             	pushl  0x10(%ebp)
  80198f:	52                   	push   %edx
  801990:	50                   	push   %eax
  801991:	6a 29                	push   $0x29
  801993:	e8 3b fb ff ff       	call   8014d3 <syscall>
  801998:	83 c4 18             	add    $0x18,%esp
}
  80199b:	c9                   	leave  
  80199c:	c3                   	ret    

0080199d <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80199d:	55                   	push   %ebp
  80199e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019a0:	6a 00                	push   $0x0
  8019a2:	6a 00                	push   $0x0
  8019a4:	ff 75 10             	pushl  0x10(%ebp)
  8019a7:	ff 75 0c             	pushl  0xc(%ebp)
  8019aa:	ff 75 08             	pushl  0x8(%ebp)
  8019ad:	6a 12                	push   $0x12
  8019af:	e8 1f fb ff ff       	call   8014d3 <syscall>
  8019b4:	83 c4 18             	add    $0x18,%esp
	return ;
  8019b7:	90                   	nop
}
  8019b8:	c9                   	leave  
  8019b9:	c3                   	ret    

008019ba <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8019ba:	55                   	push   %ebp
  8019bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8019bd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c3:	6a 00                	push   $0x0
  8019c5:	6a 00                	push   $0x0
  8019c7:	6a 00                	push   $0x0
  8019c9:	52                   	push   %edx
  8019ca:	50                   	push   %eax
  8019cb:	6a 2a                	push   $0x2a
  8019cd:	e8 01 fb ff ff       	call   8014d3 <syscall>
  8019d2:	83 c4 18             	add    $0x18,%esp
	return;
  8019d5:	90                   	nop
}
  8019d6:	c9                   	leave  
  8019d7:	c3                   	ret    

008019d8 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8019d8:	55                   	push   %ebp
  8019d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8019db:	6a 00                	push   $0x0
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	6a 00                	push   $0x0
  8019e5:	6a 2b                	push   $0x2b
  8019e7:	e8 e7 fa ff ff       	call   8014d3 <syscall>
  8019ec:	83 c4 18             	add    $0x18,%esp
}
  8019ef:	c9                   	leave  
  8019f0:	c3                   	ret    

008019f1 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8019f1:	55                   	push   %ebp
  8019f2:	89 e5                	mov    %esp,%ebp
  8019f4:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8019f7:	83 ec 04             	sub    $0x4,%esp
  8019fa:	68 68 28 80 00       	push   $0x802868
  8019ff:	68 0a 01 00 00       	push   $0x10a
  801a04:	68 78 28 80 00       	push   $0x802878
  801a09:	e8 12 e9 ff ff       	call   800320 <_panic>

00801a0e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a0e:	55                   	push   %ebp
  801a0f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a11:	6a 00                	push   $0x0
  801a13:	6a 00                	push   $0x0
  801a15:	6a 00                	push   $0x0
  801a17:	ff 75 0c             	pushl  0xc(%ebp)
  801a1a:	ff 75 08             	pushl  0x8(%ebp)
  801a1d:	6a 33                	push   $0x33
  801a1f:	e8 af fa ff ff       	call   8014d3 <syscall>
  801a24:	83 c4 18             	add    $0x18,%esp
	return;
  801a27:	90                   	nop
}
  801a28:	c9                   	leave  
  801a29:	c3                   	ret    

00801a2a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a2a:	55                   	push   %ebp
  801a2b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	ff 75 0c             	pushl  0xc(%ebp)
  801a36:	ff 75 08             	pushl  0x8(%ebp)
  801a39:	6a 34                	push   $0x34
  801a3b:	e8 93 fa ff ff       	call   8014d3 <syscall>
  801a40:	83 c4 18             	add    $0x18,%esp
	return ;
  801a43:	90                   	nop
}
  801a44:	c9                   	leave  
  801a45:	c3                   	ret    

00801a46 <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  801a46:	55                   	push   %ebp
  801a47:	89 e5                	mov    %esp,%ebp
  801a49:	83 ec 14             	sub    $0x14,%esp
  801a4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a4f:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  801a53:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a57:	75 07                	jne    801a60 <ipc_create_data_message+0x1a>
  801a59:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801a5e:	eb 68                	jmp    801ac8 <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  801a60:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  801a66:	76 07                	jbe    801a6f <ipc_create_data_message+0x29>
  801a68:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801a6d:	eb 59                	jmp    801ac8 <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  801a6f:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  801a74:	74 0d                	je     801a83 <ipc_create_data_message+0x3d>
  801a76:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a7a:	75 07                	jne    801a83 <ipc_create_data_message+0x3d>
  801a7c:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801a81:	eb 45                	jmp    801ac8 <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  801a83:	8b 45 10             	mov    0x10(%ebp),%eax
  801a86:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  801a8a:	8b 55 10             	mov    0x10(%ebp),%edx
  801a8d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a90:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  801a97:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a9e:	eb 1a                	jmp    801aba <ipc_create_data_message+0x74>
  801aa0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801aa3:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa6:	01 d0                	add    %edx,%eax
  801aa8:	8a 00                	mov    (%eax),%al
  801aaa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801aad:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ab0:	01 ca                	add    %ecx,%edx
  801ab2:	83 c2 09             	add    $0x9,%edx
  801ab5:	88 02                	mov    %al,(%edx)
  801ab7:	ff 45 fc             	incl   -0x4(%ebp)
  801aba:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  801abe:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801ac1:	7f dd                	jg     801aa0 <ipc_create_data_message+0x5a>
	return 0;
  801ac3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801ac8:	c9                   	leave  
  801ac9:	c3                   	ret    

00801aca <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  801aca:	55                   	push   %ebp
  801acb:	89 e5                	mov    %esp,%ebp
  801acd:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  801ad0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801ad4:	75 07                	jne    801add <ipc_send+0x13>
  801ad6:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801adb:	eb 6b                	jmp    801b48 <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801add:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ae0:	8a 40 08             	mov    0x8(%eax),%al
  801ae3:	3c 01                	cmp    $0x1,%al
  801ae5:	75 17                	jne    801afe <ipc_send+0x34>
  801ae7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801aea:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801af1:	66 3d 80 00          	cmp    $0x80,%ax
  801af5:	76 07                	jbe    801afe <ipc_send+0x34>
  801af7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801afc:	eb 4a                	jmp    801b48 <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  801afe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b01:	8b 10                	mov    (%eax),%edx
  801b03:	a1 20 30 80 00       	mov    0x803020,%eax
  801b08:	8b 00                	mov    (%eax),%eax
  801b0a:	39 c2                	cmp    %eax,%edx
  801b0c:	74 07                	je     801b15 <ipc_send+0x4b>
  801b0e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b13:	eb 33                	jmp    801b48 <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  801b15:	83 ec 08             	sub    $0x8,%esp
  801b18:	ff 75 0c             	pushl  0xc(%ebp)
  801b1b:	ff 75 08             	pushl  0x8(%ebp)
  801b1e:	e8 f6 02 00 00       	call   801e19 <sys_ipc_send>
  801b23:	83 c4 10             	add    $0x10,%esp
  801b26:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  801b29:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801b2d:	79 14                	jns    801b43 <ipc_send+0x79>
  801b2f:	83 ec 04             	sub    $0x4,%esp
  801b32:	68 88 28 80 00       	push   $0x802888
  801b37:	6a 29                	push   $0x29
  801b39:	68 97 28 80 00       	push   $0x802897
  801b3e:	e8 dd e7 ff ff       	call   800320 <_panic>
	return 0;
  801b43:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801b48:	c9                   	leave  
  801b49:	c3                   	ret    

00801b4a <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  801b4a:	55                   	push   %ebp
  801b4b:	89 e5                	mov    %esp,%ebp
  801b4d:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  801b50:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b54:	75 07                	jne    801b5d <ipc_receive+0x13>
  801b56:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b5b:	eb 6d                	jmp    801bca <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801b5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b60:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801b67:	66 3d 80 00          	cmp    $0x80,%ax
  801b6b:	76 07                	jbe    801b74 <ipc_receive+0x2a>
  801b6d:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b72:	eb 56                	jmp    801bca <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  801b74:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b77:	8b 50 04             	mov    0x4(%eax),%edx
  801b7a:	a1 20 30 80 00       	mov    0x803020,%eax
  801b7f:	8b 00                	mov    (%eax),%eax
  801b81:	39 c2                	cmp    %eax,%edx
  801b83:	74 12                	je     801b97 <ipc_receive+0x4d>
  801b85:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b88:	8b 40 04             	mov    0x4(%eax),%eax
  801b8b:	83 f8 ff             	cmp    $0xffffffff,%eax
  801b8e:	74 07                	je     801b97 <ipc_receive+0x4d>
  801b90:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b95:	eb 33                	jmp    801bca <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  801b97:	83 ec 08             	sub    $0x8,%esp
  801b9a:	ff 75 0c             	pushl  0xc(%ebp)
  801b9d:	ff 75 08             	pushl  0x8(%ebp)
  801ba0:	e8 96 02 00 00       	call   801e3b <sys_ipc_receive>
  801ba5:	83 c4 10             	add    $0x10,%esp
  801ba8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  801bab:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801baf:	79 14                	jns    801bc5 <ipc_receive+0x7b>
  801bb1:	83 ec 04             	sub    $0x4,%esp
  801bb4:	68 a1 28 80 00       	push   $0x8028a1
  801bb9:	6a 38                	push   $0x38
  801bbb:	68 97 28 80 00       	push   $0x802897
  801bc0:	e8 5b e7 ff ff       	call   800320 <_panic>
	return 0;
  801bc5:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801bca:	c9                   	leave  
  801bcb:	c3                   	ret    

00801bcc <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  801bcc:	55                   	push   %ebp
  801bcd:	89 e5                	mov    %esp,%ebp
  801bcf:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  801bd2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801bd6:	74 1a                	je     801bf2 <ipc_broadcast+0x26>
  801bd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bdb:	8a 40 08             	mov    0x8(%eax),%al
  801bde:	3c 01                	cmp    $0x1,%al
  801be0:	75 17                	jne    801bf9 <ipc_broadcast+0x2d>
  801be2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801be5:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801bec:	66 3d 80 00          	cmp    $0x80,%ax
  801bf0:	76 07                	jbe    801bf9 <ipc_broadcast+0x2d>
  801bf2:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801bf7:	eb 53                	jmp    801c4c <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  801bf9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bfc:	8b 10                	mov    (%eax),%edx
  801bfe:	a1 20 30 80 00       	mov    0x803020,%eax
  801c03:	8b 00                	mov    (%eax),%eax
  801c05:	39 c2                	cmp    %eax,%edx
  801c07:	75 0b                	jne    801c14 <ipc_broadcast+0x48>
  801c09:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c0c:	8b 40 04             	mov    0x4(%eax),%eax
  801c0f:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c12:	74 07                	je     801c1b <ipc_broadcast+0x4f>
  801c14:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c19:	eb 31                	jmp    801c4c <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  801c1b:	83 ec 08             	sub    $0x8,%esp
  801c1e:	ff 75 0c             	pushl  0xc(%ebp)
  801c21:	ff 75 08             	pushl  0x8(%ebp)
  801c24:	e8 34 02 00 00       	call   801e5d <sys_ipc_broadcast>
  801c29:	83 c4 10             	add    $0x10,%esp
  801c2c:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  801c2f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801c33:	79 14                	jns    801c49 <ipc_broadcast+0x7d>
  801c35:	83 ec 04             	sub    $0x4,%esp
  801c38:	68 b3 28 80 00       	push   $0x8028b3
  801c3d:	6a 44                	push   $0x44
  801c3f:	68 97 28 80 00       	push   $0x802897
  801c44:	e8 d7 e6 ff ff       	call   800320 <_panic>
    return x;
  801c49:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801c4c:	c9                   	leave  
  801c4d:	c3                   	ret    

00801c4e <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801c4e:	55                   	push   %ebp
  801c4f:	89 e5                	mov    %esp,%ebp
  801c51:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801c54:	a1 20 30 80 00       	mov    0x803020,%eax
  801c59:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801c5f:	83 f8 20             	cmp    $0x20,%eax
  801c62:	75 21                	jne    801c85 <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801c64:	a1 20 30 80 00       	mov    0x803020,%eax
  801c69:	8b 00                	mov    (%eax),%eax
  801c6b:	83 ec 04             	sub    $0x4,%esp
  801c6e:	50                   	push   %eax
  801c6f:	68 c8 28 80 00       	push   $0x8028c8
  801c74:	6a 7c                	push   $0x7c
  801c76:	e8 a0 e9 ff ff       	call   80061b <cprintf_colored>
  801c7b:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801c7e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c83:	eb 21                	jmp    801ca6 <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  801c85:	83 ec 0c             	sub    $0xc,%esp
  801c88:	ff 75 08             	pushl  0x8(%ebp)
  801c8b:	e8 48 01 00 00       	call   801dd8 <sys_ipc_create_mailbox>
  801c90:	83 c4 10             	add    $0x10,%esp
  801c93:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801c96:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801c9a:	79 07                	jns    801ca3 <ipc_create_mailbox+0x55>
  801c9c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ca1:	eb 03                	jmp    801ca6 <ipc_create_mailbox+0x58>
	return ret;
  801ca3:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ca6:	c9                   	leave  
  801ca7:	c3                   	ret    

00801ca8 <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  801ca8:	55                   	push   %ebp
  801ca9:	89 e5                	mov    %esp,%ebp
  801cab:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  801cae:	83 ec 0c             	sub    $0xc,%esp
  801cb1:	ff 75 08             	pushl  0x8(%ebp)
  801cb4:	e8 40 01 00 00       	call   801df9 <sys_ipc_delete_mailbox>
  801cb9:	83 c4 10             	add    $0x10,%esp
  801cbc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801cbf:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cc3:	79 07                	jns    801ccc <ipc_delete_mailbox+0x24>
  801cc5:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801cca:	eb 05                	jmp    801cd1 <ipc_delete_mailbox+0x29>
	return 0;
  801ccc:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801cd1:	c9                   	leave  
  801cd2:	c3                   	ret    

00801cd3 <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  801cd3:	55                   	push   %ebp
  801cd4:	89 e5                	mov    %esp,%ebp
  801cd6:	83 ec 28             	sub    $0x28,%esp
  801cd9:	8b 45 10             	mov    0x10(%ebp),%eax
  801cdc:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  801cdf:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  801ce3:	75 21                	jne    801d06 <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  801ce5:	a1 20 30 80 00       	mov    0x803020,%eax
  801cea:	8b 00                	mov    (%eax),%eax
  801cec:	ff 75 0c             	pushl  0xc(%ebp)
  801cef:	50                   	push   %eax
  801cf0:	68 fc 28 80 00       	push   $0x8028fc
  801cf5:	6a 7c                	push   $0x7c
  801cf7:	e8 1f e9 ff ff       	call   80061b <cprintf_colored>
  801cfc:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801cff:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d04:	eb 5a                	jmp    801d60 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801d06:	a1 20 30 80 00       	mov    0x803020,%eax
  801d0b:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801d11:	83 f8 20             	cmp    $0x20,%eax
  801d14:	75 21                	jne    801d37 <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  801d16:	a1 20 30 80 00       	mov    0x803020,%eax
  801d1b:	8b 00                	mov    (%eax),%eax
  801d1d:	83 ec 04             	sub    $0x4,%esp
  801d20:	50                   	push   %eax
  801d21:	68 3c 29 80 00       	push   $0x80293c
  801d26:	6a 7c                	push   $0x7c
  801d28:	e8 ee e8 ff ff       	call   80061b <cprintf_colored>
  801d2d:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801d30:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d35:	eb 29                	jmp    801d60 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  801d37:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  801d3b:	83 ec 04             	sub    $0x4,%esp
  801d3e:	50                   	push   %eax
  801d3f:	ff 75 0c             	pushl  0xc(%ebp)
  801d42:	ff 75 08             	pushl  0x8(%ebp)
  801d45:	e8 43 00 00 00       	call   801d8d <sys_ipc_connect>
  801d4a:	83 c4 10             	add    $0x10,%esp
  801d4d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801d50:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d54:	79 07                	jns    801d5d <ipc_connect+0x8a>
  801d56:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d5b:	eb 03                	jmp    801d60 <ipc_connect+0x8d>
		return ret;
  801d5d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d60:	c9                   	leave  
  801d61:	c3                   	ret    

00801d62 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  801d62:	55                   	push   %ebp
  801d63:	89 e5                	mov    %esp,%ebp
  801d65:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  801d68:	83 ec 0c             	sub    $0xc,%esp
  801d6b:	ff 75 08             	pushl  0x8(%ebp)
  801d6e:	e8 45 00 00 00       	call   801db8 <sys_ipc_disconnect>
  801d73:	83 c4 10             	add    $0x10,%esp
  801d76:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801d79:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d7d:	79 07                	jns    801d86 <ipc_disconnect+0x24>
  801d7f:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d84:	eb 05                	jmp    801d8b <ipc_disconnect+0x29>
	return 0;
  801d86:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d8b:	c9                   	leave  
  801d8c:	c3                   	ret    

00801d8d <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  801d8d:	55                   	push   %ebp
  801d8e:	89 e5                	mov    %esp,%ebp
  801d90:	83 ec 18             	sub    $0x18,%esp
  801d93:	8b 45 10             	mov    0x10(%ebp),%eax
  801d96:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  801d99:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  801d9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801da0:	83 ec 08             	sub    $0x8,%esp
  801da3:	6a 00                	push   $0x0
  801da5:	6a 00                	push   $0x0
  801da7:	52                   	push   %edx
  801da8:	50                   	push   %eax
  801da9:	ff 75 08             	pushl  0x8(%ebp)
  801dac:	6a 2c                	push   $0x2c
  801dae:	e8 20 f7 ff ff       	call   8014d3 <syscall>
  801db3:	83 c4 20             	add    $0x20,%esp
}
  801db6:	c9                   	leave  
  801db7:	c3                   	ret    

00801db8 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  801db8:	55                   	push   %ebp
  801db9:	89 e5                	mov    %esp,%ebp
  801dbb:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  801dbe:	83 ec 08             	sub    $0x8,%esp
  801dc1:	6a 00                	push   $0x0
  801dc3:	6a 00                	push   $0x0
  801dc5:	6a 00                	push   $0x0
  801dc7:	6a 00                	push   $0x0
  801dc9:	ff 75 08             	pushl  0x8(%ebp)
  801dcc:	6a 2d                	push   $0x2d
  801dce:	e8 00 f7 ff ff       	call   8014d3 <syscall>
  801dd3:	83 c4 20             	add    $0x20,%esp
}
  801dd6:	c9                   	leave  
  801dd7:	c3                   	ret    

00801dd8 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  801dd8:	55                   	push   %ebp
  801dd9:	89 e5                	mov    %esp,%ebp
  801ddb:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  801dde:	8b 45 08             	mov    0x8(%ebp),%eax
  801de1:	83 ec 08             	sub    $0x8,%esp
  801de4:	6a 00                	push   $0x0
  801de6:	6a 00                	push   $0x0
  801de8:	6a 00                	push   $0x0
  801dea:	6a 00                	push   $0x0
  801dec:	50                   	push   %eax
  801ded:	6a 2e                	push   $0x2e
  801def:	e8 df f6 ff ff       	call   8014d3 <syscall>
  801df4:	83 c4 20             	add    $0x20,%esp
}
  801df7:	c9                   	leave  
  801df8:	c3                   	ret    

00801df9 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  801df9:	55                   	push   %ebp
  801dfa:	89 e5                	mov    %esp,%ebp
  801dfc:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  801dff:	83 ec 08             	sub    $0x8,%esp
  801e02:	6a 00                	push   $0x0
  801e04:	6a 00                	push   $0x0
  801e06:	6a 00                	push   $0x0
  801e08:	6a 00                	push   $0x0
  801e0a:	ff 75 08             	pushl  0x8(%ebp)
  801e0d:	6a 2f                	push   $0x2f
  801e0f:	e8 bf f6 ff ff       	call   8014d3 <syscall>
  801e14:	83 c4 20             	add    $0x20,%esp
}
  801e17:	c9                   	leave  
  801e18:	c3                   	ret    

00801e19 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  801e19:	55                   	push   %ebp
  801e1a:	89 e5                	mov    %esp,%ebp
  801e1c:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  801e1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e22:	83 ec 08             	sub    $0x8,%esp
  801e25:	6a 00                	push   $0x0
  801e27:	6a 00                	push   $0x0
  801e29:	6a 00                	push   $0x0
  801e2b:	50                   	push   %eax
  801e2c:	ff 75 08             	pushl  0x8(%ebp)
  801e2f:	6a 30                	push   $0x30
  801e31:	e8 9d f6 ff ff       	call   8014d3 <syscall>
  801e36:	83 c4 20             	add    $0x20,%esp
}
  801e39:	c9                   	leave  
  801e3a:	c3                   	ret    

00801e3b <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  801e3b:	55                   	push   %ebp
  801e3c:	89 e5                	mov    %esp,%ebp
  801e3e:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  801e41:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e44:	83 ec 08             	sub    $0x8,%esp
  801e47:	6a 00                	push   $0x0
  801e49:	6a 00                	push   $0x0
  801e4b:	6a 00                	push   $0x0
  801e4d:	50                   	push   %eax
  801e4e:	ff 75 08             	pushl  0x8(%ebp)
  801e51:	6a 31                	push   $0x31
  801e53:	e8 7b f6 ff ff       	call   8014d3 <syscall>
  801e58:	83 c4 20             	add    $0x20,%esp
}
  801e5b:	c9                   	leave  
  801e5c:	c3                   	ret    

00801e5d <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  801e5d:	55                   	push   %ebp
  801e5e:	89 e5                	mov    %esp,%ebp
  801e60:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  801e63:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e66:	83 ec 08             	sub    $0x8,%esp
  801e69:	6a 00                	push   $0x0
  801e6b:	6a 00                	push   $0x0
  801e6d:	6a 00                	push   $0x0
  801e6f:	50                   	push   %eax
  801e70:	ff 75 08             	pushl  0x8(%ebp)
  801e73:	6a 32                	push   $0x32
  801e75:	e8 59 f6 ff ff       	call   8014d3 <syscall>
  801e7a:	83 c4 20             	add    $0x20,%esp
}
  801e7d:	c9                   	leave  
  801e7e:	c3                   	ret    
  801e7f:	90                   	nop

00801e80 <__udivdi3>:
  801e80:	55                   	push   %ebp
  801e81:	57                   	push   %edi
  801e82:	56                   	push   %esi
  801e83:	53                   	push   %ebx
  801e84:	83 ec 1c             	sub    $0x1c,%esp
  801e87:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801e8b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801e8f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e93:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801e97:	89 ca                	mov    %ecx,%edx
  801e99:	89 f8                	mov    %edi,%eax
  801e9b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801e9f:	85 f6                	test   %esi,%esi
  801ea1:	75 2d                	jne    801ed0 <__udivdi3+0x50>
  801ea3:	39 cf                	cmp    %ecx,%edi
  801ea5:	77 65                	ja     801f0c <__udivdi3+0x8c>
  801ea7:	89 fd                	mov    %edi,%ebp
  801ea9:	85 ff                	test   %edi,%edi
  801eab:	75 0b                	jne    801eb8 <__udivdi3+0x38>
  801ead:	b8 01 00 00 00       	mov    $0x1,%eax
  801eb2:	31 d2                	xor    %edx,%edx
  801eb4:	f7 f7                	div    %edi
  801eb6:	89 c5                	mov    %eax,%ebp
  801eb8:	31 d2                	xor    %edx,%edx
  801eba:	89 c8                	mov    %ecx,%eax
  801ebc:	f7 f5                	div    %ebp
  801ebe:	89 c1                	mov    %eax,%ecx
  801ec0:	89 d8                	mov    %ebx,%eax
  801ec2:	f7 f5                	div    %ebp
  801ec4:	89 cf                	mov    %ecx,%edi
  801ec6:	89 fa                	mov    %edi,%edx
  801ec8:	83 c4 1c             	add    $0x1c,%esp
  801ecb:	5b                   	pop    %ebx
  801ecc:	5e                   	pop    %esi
  801ecd:	5f                   	pop    %edi
  801ece:	5d                   	pop    %ebp
  801ecf:	c3                   	ret    
  801ed0:	39 ce                	cmp    %ecx,%esi
  801ed2:	77 28                	ja     801efc <__udivdi3+0x7c>
  801ed4:	0f bd fe             	bsr    %esi,%edi
  801ed7:	83 f7 1f             	xor    $0x1f,%edi
  801eda:	75 40                	jne    801f1c <__udivdi3+0x9c>
  801edc:	39 ce                	cmp    %ecx,%esi
  801ede:	72 0a                	jb     801eea <__udivdi3+0x6a>
  801ee0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801ee4:	0f 87 9e 00 00 00    	ja     801f88 <__udivdi3+0x108>
  801eea:	b8 01 00 00 00       	mov    $0x1,%eax
  801eef:	89 fa                	mov    %edi,%edx
  801ef1:	83 c4 1c             	add    $0x1c,%esp
  801ef4:	5b                   	pop    %ebx
  801ef5:	5e                   	pop    %esi
  801ef6:	5f                   	pop    %edi
  801ef7:	5d                   	pop    %ebp
  801ef8:	c3                   	ret    
  801ef9:	8d 76 00             	lea    0x0(%esi),%esi
  801efc:	31 ff                	xor    %edi,%edi
  801efe:	31 c0                	xor    %eax,%eax
  801f00:	89 fa                	mov    %edi,%edx
  801f02:	83 c4 1c             	add    $0x1c,%esp
  801f05:	5b                   	pop    %ebx
  801f06:	5e                   	pop    %esi
  801f07:	5f                   	pop    %edi
  801f08:	5d                   	pop    %ebp
  801f09:	c3                   	ret    
  801f0a:	66 90                	xchg   %ax,%ax
  801f0c:	89 d8                	mov    %ebx,%eax
  801f0e:	f7 f7                	div    %edi
  801f10:	31 ff                	xor    %edi,%edi
  801f12:	89 fa                	mov    %edi,%edx
  801f14:	83 c4 1c             	add    $0x1c,%esp
  801f17:	5b                   	pop    %ebx
  801f18:	5e                   	pop    %esi
  801f19:	5f                   	pop    %edi
  801f1a:	5d                   	pop    %ebp
  801f1b:	c3                   	ret    
  801f1c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801f21:	89 eb                	mov    %ebp,%ebx
  801f23:	29 fb                	sub    %edi,%ebx
  801f25:	89 f9                	mov    %edi,%ecx
  801f27:	d3 e6                	shl    %cl,%esi
  801f29:	89 c5                	mov    %eax,%ebp
  801f2b:	88 d9                	mov    %bl,%cl
  801f2d:	d3 ed                	shr    %cl,%ebp
  801f2f:	89 e9                	mov    %ebp,%ecx
  801f31:	09 f1                	or     %esi,%ecx
  801f33:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801f37:	89 f9                	mov    %edi,%ecx
  801f39:	d3 e0                	shl    %cl,%eax
  801f3b:	89 c5                	mov    %eax,%ebp
  801f3d:	89 d6                	mov    %edx,%esi
  801f3f:	88 d9                	mov    %bl,%cl
  801f41:	d3 ee                	shr    %cl,%esi
  801f43:	89 f9                	mov    %edi,%ecx
  801f45:	d3 e2                	shl    %cl,%edx
  801f47:	8b 44 24 08          	mov    0x8(%esp),%eax
  801f4b:	88 d9                	mov    %bl,%cl
  801f4d:	d3 e8                	shr    %cl,%eax
  801f4f:	09 c2                	or     %eax,%edx
  801f51:	89 d0                	mov    %edx,%eax
  801f53:	89 f2                	mov    %esi,%edx
  801f55:	f7 74 24 0c          	divl   0xc(%esp)
  801f59:	89 d6                	mov    %edx,%esi
  801f5b:	89 c3                	mov    %eax,%ebx
  801f5d:	f7 e5                	mul    %ebp
  801f5f:	39 d6                	cmp    %edx,%esi
  801f61:	72 19                	jb     801f7c <__udivdi3+0xfc>
  801f63:	74 0b                	je     801f70 <__udivdi3+0xf0>
  801f65:	89 d8                	mov    %ebx,%eax
  801f67:	31 ff                	xor    %edi,%edi
  801f69:	e9 58 ff ff ff       	jmp    801ec6 <__udivdi3+0x46>
  801f6e:	66 90                	xchg   %ax,%ax
  801f70:	8b 54 24 08          	mov    0x8(%esp),%edx
  801f74:	89 f9                	mov    %edi,%ecx
  801f76:	d3 e2                	shl    %cl,%edx
  801f78:	39 c2                	cmp    %eax,%edx
  801f7a:	73 e9                	jae    801f65 <__udivdi3+0xe5>
  801f7c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801f7f:	31 ff                	xor    %edi,%edi
  801f81:	e9 40 ff ff ff       	jmp    801ec6 <__udivdi3+0x46>
  801f86:	66 90                	xchg   %ax,%ax
  801f88:	31 c0                	xor    %eax,%eax
  801f8a:	e9 37 ff ff ff       	jmp    801ec6 <__udivdi3+0x46>
  801f8f:	90                   	nop

00801f90 <__umoddi3>:
  801f90:	55                   	push   %ebp
  801f91:	57                   	push   %edi
  801f92:	56                   	push   %esi
  801f93:	53                   	push   %ebx
  801f94:	83 ec 1c             	sub    $0x1c,%esp
  801f97:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801f9b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801f9f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801fa3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801fa7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801fab:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801faf:	89 f3                	mov    %esi,%ebx
  801fb1:	89 fa                	mov    %edi,%edx
  801fb3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801fb7:	89 34 24             	mov    %esi,(%esp)
  801fba:	85 c0                	test   %eax,%eax
  801fbc:	75 1a                	jne    801fd8 <__umoddi3+0x48>
  801fbe:	39 f7                	cmp    %esi,%edi
  801fc0:	0f 86 a2 00 00 00    	jbe    802068 <__umoddi3+0xd8>
  801fc6:	89 c8                	mov    %ecx,%eax
  801fc8:	89 f2                	mov    %esi,%edx
  801fca:	f7 f7                	div    %edi
  801fcc:	89 d0                	mov    %edx,%eax
  801fce:	31 d2                	xor    %edx,%edx
  801fd0:	83 c4 1c             	add    $0x1c,%esp
  801fd3:	5b                   	pop    %ebx
  801fd4:	5e                   	pop    %esi
  801fd5:	5f                   	pop    %edi
  801fd6:	5d                   	pop    %ebp
  801fd7:	c3                   	ret    
  801fd8:	39 f0                	cmp    %esi,%eax
  801fda:	0f 87 ac 00 00 00    	ja     80208c <__umoddi3+0xfc>
  801fe0:	0f bd e8             	bsr    %eax,%ebp
  801fe3:	83 f5 1f             	xor    $0x1f,%ebp
  801fe6:	0f 84 ac 00 00 00    	je     802098 <__umoddi3+0x108>
  801fec:	bf 20 00 00 00       	mov    $0x20,%edi
  801ff1:	29 ef                	sub    %ebp,%edi
  801ff3:	89 fe                	mov    %edi,%esi
  801ff5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801ff9:	89 e9                	mov    %ebp,%ecx
  801ffb:	d3 e0                	shl    %cl,%eax
  801ffd:	89 d7                	mov    %edx,%edi
  801fff:	89 f1                	mov    %esi,%ecx
  802001:	d3 ef                	shr    %cl,%edi
  802003:	09 c7                	or     %eax,%edi
  802005:	89 e9                	mov    %ebp,%ecx
  802007:	d3 e2                	shl    %cl,%edx
  802009:	89 14 24             	mov    %edx,(%esp)
  80200c:	89 d8                	mov    %ebx,%eax
  80200e:	d3 e0                	shl    %cl,%eax
  802010:	89 c2                	mov    %eax,%edx
  802012:	8b 44 24 08          	mov    0x8(%esp),%eax
  802016:	d3 e0                	shl    %cl,%eax
  802018:	89 44 24 04          	mov    %eax,0x4(%esp)
  80201c:	8b 44 24 08          	mov    0x8(%esp),%eax
  802020:	89 f1                	mov    %esi,%ecx
  802022:	d3 e8                	shr    %cl,%eax
  802024:	09 d0                	or     %edx,%eax
  802026:	d3 eb                	shr    %cl,%ebx
  802028:	89 da                	mov    %ebx,%edx
  80202a:	f7 f7                	div    %edi
  80202c:	89 d3                	mov    %edx,%ebx
  80202e:	f7 24 24             	mull   (%esp)
  802031:	89 c6                	mov    %eax,%esi
  802033:	89 d1                	mov    %edx,%ecx
  802035:	39 d3                	cmp    %edx,%ebx
  802037:	0f 82 87 00 00 00    	jb     8020c4 <__umoddi3+0x134>
  80203d:	0f 84 91 00 00 00    	je     8020d4 <__umoddi3+0x144>
  802043:	8b 54 24 04          	mov    0x4(%esp),%edx
  802047:	29 f2                	sub    %esi,%edx
  802049:	19 cb                	sbb    %ecx,%ebx
  80204b:	89 d8                	mov    %ebx,%eax
  80204d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802051:	d3 e0                	shl    %cl,%eax
  802053:	89 e9                	mov    %ebp,%ecx
  802055:	d3 ea                	shr    %cl,%edx
  802057:	09 d0                	or     %edx,%eax
  802059:	89 e9                	mov    %ebp,%ecx
  80205b:	d3 eb                	shr    %cl,%ebx
  80205d:	89 da                	mov    %ebx,%edx
  80205f:	83 c4 1c             	add    $0x1c,%esp
  802062:	5b                   	pop    %ebx
  802063:	5e                   	pop    %esi
  802064:	5f                   	pop    %edi
  802065:	5d                   	pop    %ebp
  802066:	c3                   	ret    
  802067:	90                   	nop
  802068:	89 fd                	mov    %edi,%ebp
  80206a:	85 ff                	test   %edi,%edi
  80206c:	75 0b                	jne    802079 <__umoddi3+0xe9>
  80206e:	b8 01 00 00 00       	mov    $0x1,%eax
  802073:	31 d2                	xor    %edx,%edx
  802075:	f7 f7                	div    %edi
  802077:	89 c5                	mov    %eax,%ebp
  802079:	89 f0                	mov    %esi,%eax
  80207b:	31 d2                	xor    %edx,%edx
  80207d:	f7 f5                	div    %ebp
  80207f:	89 c8                	mov    %ecx,%eax
  802081:	f7 f5                	div    %ebp
  802083:	89 d0                	mov    %edx,%eax
  802085:	e9 44 ff ff ff       	jmp    801fce <__umoddi3+0x3e>
  80208a:	66 90                	xchg   %ax,%ax
  80208c:	89 c8                	mov    %ecx,%eax
  80208e:	89 f2                	mov    %esi,%edx
  802090:	83 c4 1c             	add    $0x1c,%esp
  802093:	5b                   	pop    %ebx
  802094:	5e                   	pop    %esi
  802095:	5f                   	pop    %edi
  802096:	5d                   	pop    %ebp
  802097:	c3                   	ret    
  802098:	3b 04 24             	cmp    (%esp),%eax
  80209b:	72 06                	jb     8020a3 <__umoddi3+0x113>
  80209d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8020a1:	77 0f                	ja     8020b2 <__umoddi3+0x122>
  8020a3:	89 f2                	mov    %esi,%edx
  8020a5:	29 f9                	sub    %edi,%ecx
  8020a7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8020ab:	89 14 24             	mov    %edx,(%esp)
  8020ae:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8020b2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8020b6:	8b 14 24             	mov    (%esp),%edx
  8020b9:	83 c4 1c             	add    $0x1c,%esp
  8020bc:	5b                   	pop    %ebx
  8020bd:	5e                   	pop    %esi
  8020be:	5f                   	pop    %edi
  8020bf:	5d                   	pop    %ebp
  8020c0:	c3                   	ret    
  8020c1:	8d 76 00             	lea    0x0(%esi),%esi
  8020c4:	2b 04 24             	sub    (%esp),%eax
  8020c7:	19 fa                	sbb    %edi,%edx
  8020c9:	89 d1                	mov    %edx,%ecx
  8020cb:	89 c6                	mov    %eax,%esi
  8020cd:	e9 71 ff ff ff       	jmp    802043 <__umoddi3+0xb3>
  8020d2:	66 90                	xchg   %ax,%ax
  8020d4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8020d8:	72 ea                	jb     8020c4 <__umoddi3+0x134>
  8020da:	89 d9                	mov    %ebx,%ecx
  8020dc:	e9 62 ff ff ff       	jmp    802043 <__umoddi3+0xb3>
