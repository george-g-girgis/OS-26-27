
obj/user/ipc2_receiver2:     file format elf32-i386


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
  800031:	e8 b0 00 00 00       	call   8000e6 <libmain>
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
  800055:	8d 45 ac             	lea    -0x54(%ebp),%eax
  800058:	50                   	push   %eax
  800059:	ff 75 f4             	pushl  -0xc(%ebp)
  80005c:	e8 fd 11 00 00       	call   80125e <ltostr>
  800061:	83 c4 10             	add    $0x10,%esp

	//Connect to ALL mailboxes from the parent
	int handleMB1 = ipc_connect(myEnv->env_parent_id, "MB1", MB_RECEIVER);
  800064:	a1 20 30 80 00       	mov    0x803020,%eax
  800069:	8b 40 04             	mov    0x4(%eax),%eax
  80006c:	83 ec 04             	sub    $0x4,%esp
  80006f:	6a 03                	push   $0x3
  800071:	68 40 21 80 00       	push   $0x802140
  800076:	50                   	push   %eax
  800077:	e8 99 1c 00 00       	call   801d15 <ipc_connect>
  80007c:	83 c4 10             	add    $0x10,%esp
  80007f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (handleMB1 < 0) panic ("Failed to connect to MB1. ret = %d",handleMB1) ;
  800082:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800086:	79 14                	jns    80009c <_main+0x64>
  800088:	ff 75 f0             	pushl  -0x10(%ebp)
  80008b:	68 44 21 80 00       	push   $0x802144
  800090:	6a 17                	push   $0x17
  800092:	68 67 21 80 00       	push   $0x802167
  800097:	e8 c6 02 00 00       	call   800362 <_panic>
	int handleMB2 = ipc_connect(myEnv->env_parent_id, "MB2", MB_RECEIVER);
  80009c:	a1 20 30 80 00       	mov    0x803020,%eax
  8000a1:	8b 40 04             	mov    0x4(%eax),%eax
  8000a4:	83 ec 04             	sub    $0x4,%esp
  8000a7:	6a 03                	push   $0x3
  8000a9:	68 7d 21 80 00       	push   $0x80217d
  8000ae:	50                   	push   %eax
  8000af:	e8 61 1c 00 00       	call   801d15 <ipc_connect>
  8000b4:	83 c4 10             	add    $0x10,%esp
  8000b7:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if (handleMB2 < 0) panic ("Failed to connect to MB2. ret = %d",handleMB2) ;
  8000ba:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8000be:	79 14                	jns    8000d4 <_main+0x9c>
  8000c0:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c3:	68 84 21 80 00       	push   $0x802184
  8000c8:	6a 19                	push   $0x19
  8000ca:	68 67 21 80 00       	push   $0x802167
  8000cf:	e8 8e 02 00 00       	call   800362 <_panic>

	//Acknowledge the master
	inctst();
  8000d4:	e8 2b 18 00 00       	call   801904 <inctst>

	//Wait a signal from the master
	while (gettst() != 0) ;
  8000d9:	90                   	nop
  8000da:	e8 3f 18 00 00       	call   80191e <gettst>
  8000df:	85 c0                	test   %eax,%eax
  8000e1:	75 f7                	jne    8000da <_main+0xa2>
}
  8000e3:	90                   	nop
  8000e4:	c9                   	leave  
  8000e5:	c3                   	ret    

008000e6 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000e6:	55                   	push   %ebp
  8000e7:	89 e5                	mov    %esp,%ebp
  8000e9:	57                   	push   %edi
  8000ea:	56                   	push   %esi
  8000eb:	53                   	push   %ebx
  8000ec:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000f2:	e8 05 17 00 00       	call   8017fc <sys_getenvindex>
  8000f7:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000fa:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000fd:	89 d0                	mov    %edx,%eax
  8000ff:	c1 e0 03             	shl    $0x3,%eax
  800102:	01 d0                	add    %edx,%eax
  800104:	c1 e0 05             	shl    $0x5,%eax
  800107:	01 d0                	add    %edx,%eax
  800109:	c1 e0 04             	shl    $0x4,%eax
  80010c:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800111:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800116:	a1 20 30 80 00       	mov    0x803020,%eax
  80011b:	8a 40 10             	mov    0x10(%eax),%al
  80011e:	84 c0                	test   %al,%al
  800120:	74 0d                	je     80012f <libmain+0x49>
		binaryname = myEnv->prog_name;
  800122:	a1 20 30 80 00       	mov    0x803020,%eax
  800127:	83 c0 10             	add    $0x10,%eax
  80012a:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80012f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800133:	7e 0a                	jle    80013f <libmain+0x59>
		binaryname = argv[0];
  800135:	8b 45 0c             	mov    0xc(%ebp),%eax
  800138:	8b 00                	mov    (%eax),%eax
  80013a:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80013f:	83 ec 08             	sub    $0x8,%esp
  800142:	ff 75 0c             	pushl  0xc(%ebp)
  800145:	ff 75 08             	pushl  0x8(%ebp)
  800148:	e8 eb fe ff ff       	call   800038 <_main>
  80014d:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800150:	a1 00 30 80 00       	mov    0x803000,%eax
  800155:	85 c0                	test   %eax,%eax
  800157:	0f 84 d3 01 00 00    	je     800330 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80015d:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800163:	bb 23 23 80 00       	mov    $0x802323,%ebx
  800168:	ba 0e 00 00 00       	mov    $0xe,%edx
  80016d:	89 c7                	mov    %eax,%edi
  80016f:	89 de                	mov    %ebx,%esi
  800171:	89 d1                	mov    %edx,%ecx
  800173:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800175:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80017b:	b9 56 00 00 00       	mov    $0x56,%ecx
  800180:	b0 00                	mov    $0x0,%al
  800182:	89 d7                	mov    %edx,%edi
  800184:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800186:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80018d:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800190:	83 ec 08             	sub    $0x8,%esp
  800193:	50                   	push   %eax
  800194:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80019a:	50                   	push   %eax
  80019b:	e8 5c 18 00 00       	call   8019fc <sys_utilities>
  8001a0:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001a3:	e8 dc 13 00 00       	call   801584 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001a8:	83 ec 0c             	sub    $0xc,%esp
  8001ab:	68 c0 21 80 00       	push   $0x8021c0
  8001b0:	e8 7b 04 00 00       	call   800630 <cprintf>
  8001b5:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001b8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001bb:	85 c0                	test   %eax,%eax
  8001bd:	74 58                	je     800217 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001bf:	e8 56 18 00 00       	call   801a1a <sys_get_optimal_num_faults>
  8001c4:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001c7:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001cd:	bb 87 23 80 00       	mov    $0x802387,%ebx
  8001d2:	ba 11 00 00 00       	mov    $0x11,%edx
  8001d7:	89 c7                	mov    %eax,%edi
  8001d9:	89 de                	mov    %ebx,%esi
  8001db:	89 d1                	mov    %edx,%ecx
  8001dd:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001df:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001e2:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001e7:	b0 00                	mov    $0x0,%al
  8001e9:	89 d7                	mov    %edx,%edi
  8001eb:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001ed:	83 ec 08             	sub    $0x8,%esp
  8001f0:	ff 75 dc             	pushl  -0x24(%ebp)
  8001f3:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001f9:	50                   	push   %eax
  8001fa:	e8 fd 17 00 00       	call   8019fc <sys_utilities>
  8001ff:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800202:	83 ec 08             	sub    $0x8,%esp
  800205:	ff 75 dc             	pushl  -0x24(%ebp)
  800208:	68 e8 21 80 00       	push   $0x8021e8
  80020d:	e8 1e 04 00 00       	call   800630 <cprintf>
  800212:	83 c4 10             	add    $0x10,%esp
  800215:	eb 59                	jmp    800270 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800217:	a1 20 30 80 00       	mov    0x803020,%eax
  80021c:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800222:	a1 20 30 80 00       	mov    0x803020,%eax
  800227:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80022d:	83 ec 04             	sub    $0x4,%esp
  800230:	52                   	push   %edx
  800231:	50                   	push   %eax
  800232:	68 0c 22 80 00       	push   $0x80220c
  800237:	e8 f4 03 00 00       	call   800630 <cprintf>
  80023c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80023f:	a1 20 30 80 00       	mov    0x803020,%eax
  800244:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80024a:	a1 20 30 80 00       	mov    0x803020,%eax
  80024f:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800255:	a1 20 30 80 00       	mov    0x803020,%eax
  80025a:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800260:	51                   	push   %ecx
  800261:	52                   	push   %edx
  800262:	50                   	push   %eax
  800263:	68 38 22 80 00       	push   $0x802238
  800268:	e8 c3 03 00 00       	call   800630 <cprintf>
  80026d:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800270:	a1 20 30 80 00       	mov    0x803020,%eax
  800275:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80027b:	83 ec 08             	sub    $0x8,%esp
  80027e:	50                   	push   %eax
  80027f:	68 95 22 80 00       	push   $0x802295
  800284:	e8 a7 03 00 00       	call   800630 <cprintf>
  800289:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80028c:	83 ec 0c             	sub    $0xc,%esp
  80028f:	68 ae 22 80 00       	push   $0x8022ae
  800294:	e8 97 03 00 00       	call   800630 <cprintf>
  800299:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80029c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002a3:	eb 28                	jmp    8002cd <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002a5:	a1 20 30 80 00       	mov    0x803020,%eax
  8002aa:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002ad:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002b3:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8002b6:	83 ec 04             	sub    $0x4,%esp
  8002b9:	50                   	push   %eax
  8002ba:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002bd:	68 ca 22 80 00       	push   $0x8022ca
  8002c2:	e8 69 03 00 00       	call   800630 <cprintf>
  8002c7:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002ca:	ff 45 e4             	incl   -0x1c(%ebp)
  8002cd:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002d1:	7e d2                	jle    8002a5 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002d3:	83 ec 0c             	sub    $0xc,%esp
  8002d6:	68 d9 22 80 00       	push   $0x8022d9
  8002db:	e8 50 03 00 00       	call   800630 <cprintf>
  8002e0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002e3:	a1 20 30 80 00       	mov    0x803020,%eax
  8002e8:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002ee:	83 ec 08             	sub    $0x8,%esp
  8002f1:	50                   	push   %eax
  8002f2:	68 e0 22 80 00       	push   $0x8022e0
  8002f7:	e8 34 03 00 00       	call   800630 <cprintf>
  8002fc:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002ff:	a1 20 30 80 00       	mov    0x803020,%eax
  800304:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80030a:	83 ec 08             	sub    $0x8,%esp
  80030d:	50                   	push   %eax
  80030e:	68 00 23 80 00       	push   $0x802300
  800313:	e8 18 03 00 00       	call   800630 <cprintf>
  800318:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80031b:	83 ec 0c             	sub    $0xc,%esp
  80031e:	68 c0 21 80 00       	push   $0x8021c0
  800323:	e8 08 03 00 00       	call   800630 <cprintf>
  800328:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80032b:	e8 6e 12 00 00       	call   80159e <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800330:	e8 1f 00 00 00       	call   800354 <exit>
}
  800335:	90                   	nop
  800336:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800339:	5b                   	pop    %ebx
  80033a:	5e                   	pop    %esi
  80033b:	5f                   	pop    %edi
  80033c:	5d                   	pop    %ebp
  80033d:	c3                   	ret    

0080033e <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80033e:	55                   	push   %ebp
  80033f:	89 e5                	mov    %esp,%ebp
  800341:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800344:	83 ec 0c             	sub    $0xc,%esp
  800347:	6a 00                	push   $0x0
  800349:	e8 7a 14 00 00       	call   8017c8 <sys_destroy_env>
  80034e:	83 c4 10             	add    $0x10,%esp
}
  800351:	90                   	nop
  800352:	c9                   	leave  
  800353:	c3                   	ret    

00800354 <exit>:

void
exit(void)
{
  800354:	55                   	push   %ebp
  800355:	89 e5                	mov    %esp,%ebp
  800357:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80035a:	e8 cf 14 00 00       	call   80182e <sys_exit_env>
}
  80035f:	90                   	nop
  800360:	c9                   	leave  
  800361:	c3                   	ret    

00800362 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800362:	55                   	push   %ebp
  800363:	89 e5                	mov    %esp,%ebp
  800365:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800368:	8d 45 10             	lea    0x10(%ebp),%eax
  80036b:	83 c0 04             	add    $0x4,%eax
  80036e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800371:	a1 28 31 80 00       	mov    0x803128,%eax
  800376:	85 c0                	test   %eax,%eax
  800378:	74 16                	je     800390 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80037a:	a1 28 31 80 00       	mov    0x803128,%eax
  80037f:	83 ec 08             	sub    $0x8,%esp
  800382:	50                   	push   %eax
  800383:	68 ec 23 80 00       	push   $0x8023ec
  800388:	e8 a3 02 00 00       	call   800630 <cprintf>
  80038d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800390:	a1 04 30 80 00       	mov    0x803004,%eax
  800395:	83 ec 0c             	sub    $0xc,%esp
  800398:	ff 75 0c             	pushl  0xc(%ebp)
  80039b:	ff 75 08             	pushl  0x8(%ebp)
  80039e:	50                   	push   %eax
  80039f:	68 f4 23 80 00       	push   $0x8023f4
  8003a4:	6a 74                	push   $0x74
  8003a6:	e8 b2 02 00 00       	call   80065d <cprintf_colored>
  8003ab:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8003ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8003b1:	83 ec 08             	sub    $0x8,%esp
  8003b4:	ff 75 f4             	pushl  -0xc(%ebp)
  8003b7:	50                   	push   %eax
  8003b8:	e8 04 02 00 00       	call   8005c1 <vcprintf>
  8003bd:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8003c0:	83 ec 08             	sub    $0x8,%esp
  8003c3:	6a 00                	push   $0x0
  8003c5:	68 1c 24 80 00       	push   $0x80241c
  8003ca:	e8 f2 01 00 00       	call   8005c1 <vcprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8003d2:	e8 7d ff ff ff       	call   800354 <exit>

	// should not return here
	while (1) ;
  8003d7:	eb fe                	jmp    8003d7 <_panic+0x75>

008003d9 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8003d9:	55                   	push   %ebp
  8003da:	89 e5                	mov    %esp,%ebp
  8003dc:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8003df:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e4:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8003ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ed:	39 c2                	cmp    %eax,%edx
  8003ef:	74 14                	je     800405 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8003f1:	83 ec 04             	sub    $0x4,%esp
  8003f4:	68 20 24 80 00       	push   $0x802420
  8003f9:	6a 26                	push   $0x26
  8003fb:	68 6c 24 80 00       	push   $0x80246c
  800400:	e8 5d ff ff ff       	call   800362 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800405:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80040c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800413:	e9 c5 00 00 00       	jmp    8004dd <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800418:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80041b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800422:	8b 45 08             	mov    0x8(%ebp),%eax
  800425:	01 d0                	add    %edx,%eax
  800427:	8b 00                	mov    (%eax),%eax
  800429:	85 c0                	test   %eax,%eax
  80042b:	75 08                	jne    800435 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80042d:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800430:	e9 a5 00 00 00       	jmp    8004da <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800435:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80043c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800443:	eb 69                	jmp    8004ae <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800445:	a1 20 30 80 00       	mov    0x803020,%eax
  80044a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800450:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800453:	89 d0                	mov    %edx,%eax
  800455:	01 c0                	add    %eax,%eax
  800457:	01 d0                	add    %edx,%eax
  800459:	c1 e0 03             	shl    $0x3,%eax
  80045c:	01 c8                	add    %ecx,%eax
  80045e:	8a 40 04             	mov    0x4(%eax),%al
  800461:	84 c0                	test   %al,%al
  800463:	75 46                	jne    8004ab <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800465:	a1 20 30 80 00       	mov    0x803020,%eax
  80046a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800470:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800473:	89 d0                	mov    %edx,%eax
  800475:	01 c0                	add    %eax,%eax
  800477:	01 d0                	add    %edx,%eax
  800479:	c1 e0 03             	shl    $0x3,%eax
  80047c:	01 c8                	add    %ecx,%eax
  80047e:	8b 00                	mov    (%eax),%eax
  800480:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800483:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800486:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80048b:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80048d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800490:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800497:	8b 45 08             	mov    0x8(%ebp),%eax
  80049a:	01 c8                	add    %ecx,%eax
  80049c:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80049e:	39 c2                	cmp    %eax,%edx
  8004a0:	75 09                	jne    8004ab <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8004a2:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8004a9:	eb 15                	jmp    8004c0 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004ab:	ff 45 e8             	incl   -0x18(%ebp)
  8004ae:	a1 20 30 80 00       	mov    0x803020,%eax
  8004b3:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8004bc:	39 c2                	cmp    %eax,%edx
  8004be:	77 85                	ja     800445 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8004c0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8004c4:	75 14                	jne    8004da <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8004c6:	83 ec 04             	sub    $0x4,%esp
  8004c9:	68 78 24 80 00       	push   $0x802478
  8004ce:	6a 3a                	push   $0x3a
  8004d0:	68 6c 24 80 00       	push   $0x80246c
  8004d5:	e8 88 fe ff ff       	call   800362 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8004da:	ff 45 f0             	incl   -0x10(%ebp)
  8004dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004e0:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004e3:	0f 8c 2f ff ff ff    	jl     800418 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8004e9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004f0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8004f7:	eb 26                	jmp    80051f <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8004f9:	a1 20 30 80 00       	mov    0x803020,%eax
  8004fe:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800504:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800507:	89 d0                	mov    %edx,%eax
  800509:	01 c0                	add    %eax,%eax
  80050b:	01 d0                	add    %edx,%eax
  80050d:	c1 e0 03             	shl    $0x3,%eax
  800510:	01 c8                	add    %ecx,%eax
  800512:	8a 40 04             	mov    0x4(%eax),%al
  800515:	3c 01                	cmp    $0x1,%al
  800517:	75 03                	jne    80051c <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800519:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80051c:	ff 45 e0             	incl   -0x20(%ebp)
  80051f:	a1 20 30 80 00       	mov    0x803020,%eax
  800524:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80052a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80052d:	39 c2                	cmp    %eax,%edx
  80052f:	77 c8                	ja     8004f9 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800531:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800534:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800537:	74 14                	je     80054d <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800539:	83 ec 04             	sub    $0x4,%esp
  80053c:	68 cc 24 80 00       	push   $0x8024cc
  800541:	6a 44                	push   $0x44
  800543:	68 6c 24 80 00       	push   $0x80246c
  800548:	e8 15 fe ff ff       	call   800362 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80054d:	90                   	nop
  80054e:	c9                   	leave  
  80054f:	c3                   	ret    

00800550 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800550:	55                   	push   %ebp
  800551:	89 e5                	mov    %esp,%ebp
  800553:	53                   	push   %ebx
  800554:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800557:	8b 45 0c             	mov    0xc(%ebp),%eax
  80055a:	8b 00                	mov    (%eax),%eax
  80055c:	8d 48 01             	lea    0x1(%eax),%ecx
  80055f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800562:	89 0a                	mov    %ecx,(%edx)
  800564:	8b 55 08             	mov    0x8(%ebp),%edx
  800567:	88 d1                	mov    %dl,%cl
  800569:	8b 55 0c             	mov    0xc(%ebp),%edx
  80056c:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800570:	8b 45 0c             	mov    0xc(%ebp),%eax
  800573:	8b 00                	mov    (%eax),%eax
  800575:	3d ff 00 00 00       	cmp    $0xff,%eax
  80057a:	75 30                	jne    8005ac <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80057c:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800582:	a0 40 30 80 00       	mov    0x803040,%al
  800587:	0f b6 c0             	movzbl %al,%eax
  80058a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80058d:	8b 09                	mov    (%ecx),%ecx
  80058f:	89 cb                	mov    %ecx,%ebx
  800591:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800594:	83 c1 08             	add    $0x8,%ecx
  800597:	52                   	push   %edx
  800598:	50                   	push   %eax
  800599:	53                   	push   %ebx
  80059a:	51                   	push   %ecx
  80059b:	e8 a0 0f 00 00       	call   801540 <sys_cputs>
  8005a0:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005af:	8b 40 04             	mov    0x4(%eax),%eax
  8005b2:	8d 50 01             	lea    0x1(%eax),%edx
  8005b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005b8:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005bb:	90                   	nop
  8005bc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005bf:	c9                   	leave  
  8005c0:	c3                   	ret    

008005c1 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8005c1:	55                   	push   %ebp
  8005c2:	89 e5                	mov    %esp,%ebp
  8005c4:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8005ca:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005d1:	00 00 00 
	b.cnt = 0;
  8005d4:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005db:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005de:	ff 75 0c             	pushl  0xc(%ebp)
  8005e1:	ff 75 08             	pushl  0x8(%ebp)
  8005e4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005ea:	50                   	push   %eax
  8005eb:	68 50 05 80 00       	push   $0x800550
  8005f0:	e8 5a 02 00 00       	call   80084f <vprintfmt>
  8005f5:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005f8:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005fe:	a0 40 30 80 00       	mov    0x803040,%al
  800603:	0f b6 c0             	movzbl %al,%eax
  800606:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80060c:	52                   	push   %edx
  80060d:	50                   	push   %eax
  80060e:	51                   	push   %ecx
  80060f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800615:	83 c0 08             	add    $0x8,%eax
  800618:	50                   	push   %eax
  800619:	e8 22 0f 00 00       	call   801540 <sys_cputs>
  80061e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800621:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800628:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80062e:	c9                   	leave  
  80062f:	c3                   	ret    

00800630 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800630:	55                   	push   %ebp
  800631:	89 e5                	mov    %esp,%ebp
  800633:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800636:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80063d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800640:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800643:	8b 45 08             	mov    0x8(%ebp),%eax
  800646:	83 ec 08             	sub    $0x8,%esp
  800649:	ff 75 f4             	pushl  -0xc(%ebp)
  80064c:	50                   	push   %eax
  80064d:	e8 6f ff ff ff       	call   8005c1 <vcprintf>
  800652:	83 c4 10             	add    $0x10,%esp
  800655:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800658:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80065b:	c9                   	leave  
  80065c:	c3                   	ret    

0080065d <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80065d:	55                   	push   %ebp
  80065e:	89 e5                	mov    %esp,%ebp
  800660:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800663:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80066a:	8b 45 08             	mov    0x8(%ebp),%eax
  80066d:	c1 e0 08             	shl    $0x8,%eax
  800670:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800675:	8d 45 0c             	lea    0xc(%ebp),%eax
  800678:	83 c0 04             	add    $0x4,%eax
  80067b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80067e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800681:	83 ec 08             	sub    $0x8,%esp
  800684:	ff 75 f4             	pushl  -0xc(%ebp)
  800687:	50                   	push   %eax
  800688:	e8 34 ff ff ff       	call   8005c1 <vcprintf>
  80068d:	83 c4 10             	add    $0x10,%esp
  800690:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800693:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  80069a:	07 00 00 

	return cnt;
  80069d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006a0:	c9                   	leave  
  8006a1:	c3                   	ret    

008006a2 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006a2:	55                   	push   %ebp
  8006a3:	89 e5                	mov    %esp,%ebp
  8006a5:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006a8:	e8 d7 0e 00 00       	call   801584 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006ad:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006b0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006b6:	83 ec 08             	sub    $0x8,%esp
  8006b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8006bc:	50                   	push   %eax
  8006bd:	e8 ff fe ff ff       	call   8005c1 <vcprintf>
  8006c2:	83 c4 10             	add    $0x10,%esp
  8006c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8006c8:	e8 d1 0e 00 00       	call   80159e <sys_unlock_cons>
	return cnt;
  8006cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006d0:	c9                   	leave  
  8006d1:	c3                   	ret    

008006d2 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006d2:	55                   	push   %ebp
  8006d3:	89 e5                	mov    %esp,%ebp
  8006d5:	53                   	push   %ebx
  8006d6:	83 ec 14             	sub    $0x14,%esp
  8006d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8006dc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006df:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006e5:	8b 45 18             	mov    0x18(%ebp),%eax
  8006e8:	ba 00 00 00 00       	mov    $0x0,%edx
  8006ed:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006f0:	77 55                	ja     800747 <printnum+0x75>
  8006f2:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006f5:	72 05                	jb     8006fc <printnum+0x2a>
  8006f7:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006fa:	77 4b                	ja     800747 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006fc:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006ff:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800702:	8b 45 18             	mov    0x18(%ebp),%eax
  800705:	ba 00 00 00 00       	mov    $0x0,%edx
  80070a:	52                   	push   %edx
  80070b:	50                   	push   %eax
  80070c:	ff 75 f4             	pushl  -0xc(%ebp)
  80070f:	ff 75 f0             	pushl  -0x10(%ebp)
  800712:	e8 ad 17 00 00       	call   801ec4 <__udivdi3>
  800717:	83 c4 10             	add    $0x10,%esp
  80071a:	83 ec 04             	sub    $0x4,%esp
  80071d:	ff 75 20             	pushl  0x20(%ebp)
  800720:	53                   	push   %ebx
  800721:	ff 75 18             	pushl  0x18(%ebp)
  800724:	52                   	push   %edx
  800725:	50                   	push   %eax
  800726:	ff 75 0c             	pushl  0xc(%ebp)
  800729:	ff 75 08             	pushl  0x8(%ebp)
  80072c:	e8 a1 ff ff ff       	call   8006d2 <printnum>
  800731:	83 c4 20             	add    $0x20,%esp
  800734:	eb 1a                	jmp    800750 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800736:	83 ec 08             	sub    $0x8,%esp
  800739:	ff 75 0c             	pushl  0xc(%ebp)
  80073c:	ff 75 20             	pushl  0x20(%ebp)
  80073f:	8b 45 08             	mov    0x8(%ebp),%eax
  800742:	ff d0                	call   *%eax
  800744:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800747:	ff 4d 1c             	decl   0x1c(%ebp)
  80074a:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80074e:	7f e6                	jg     800736 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800750:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800753:	bb 00 00 00 00       	mov    $0x0,%ebx
  800758:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80075b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80075e:	53                   	push   %ebx
  80075f:	51                   	push   %ecx
  800760:	52                   	push   %edx
  800761:	50                   	push   %eax
  800762:	e8 6d 18 00 00       	call   801fd4 <__umoddi3>
  800767:	83 c4 10             	add    $0x10,%esp
  80076a:	05 34 27 80 00       	add    $0x802734,%eax
  80076f:	8a 00                	mov    (%eax),%al
  800771:	0f be c0             	movsbl %al,%eax
  800774:	83 ec 08             	sub    $0x8,%esp
  800777:	ff 75 0c             	pushl  0xc(%ebp)
  80077a:	50                   	push   %eax
  80077b:	8b 45 08             	mov    0x8(%ebp),%eax
  80077e:	ff d0                	call   *%eax
  800780:	83 c4 10             	add    $0x10,%esp
}
  800783:	90                   	nop
  800784:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800787:	c9                   	leave  
  800788:	c3                   	ret    

00800789 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800789:	55                   	push   %ebp
  80078a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80078c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800790:	7e 1c                	jle    8007ae <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800792:	8b 45 08             	mov    0x8(%ebp),%eax
  800795:	8b 00                	mov    (%eax),%eax
  800797:	8d 50 08             	lea    0x8(%eax),%edx
  80079a:	8b 45 08             	mov    0x8(%ebp),%eax
  80079d:	89 10                	mov    %edx,(%eax)
  80079f:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a2:	8b 00                	mov    (%eax),%eax
  8007a4:	83 e8 08             	sub    $0x8,%eax
  8007a7:	8b 50 04             	mov    0x4(%eax),%edx
  8007aa:	8b 00                	mov    (%eax),%eax
  8007ac:	eb 40                	jmp    8007ee <getuint+0x65>
	else if (lflag)
  8007ae:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007b2:	74 1e                	je     8007d2 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b7:	8b 00                	mov    (%eax),%eax
  8007b9:	8d 50 04             	lea    0x4(%eax),%edx
  8007bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007bf:	89 10                	mov    %edx,(%eax)
  8007c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c4:	8b 00                	mov    (%eax),%eax
  8007c6:	83 e8 04             	sub    $0x4,%eax
  8007c9:	8b 00                	mov    (%eax),%eax
  8007cb:	ba 00 00 00 00       	mov    $0x0,%edx
  8007d0:	eb 1c                	jmp    8007ee <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d5:	8b 00                	mov    (%eax),%eax
  8007d7:	8d 50 04             	lea    0x4(%eax),%edx
  8007da:	8b 45 08             	mov    0x8(%ebp),%eax
  8007dd:	89 10                	mov    %edx,(%eax)
  8007df:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e2:	8b 00                	mov    (%eax),%eax
  8007e4:	83 e8 04             	sub    $0x4,%eax
  8007e7:	8b 00                	mov    (%eax),%eax
  8007e9:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007ee:	5d                   	pop    %ebp
  8007ef:	c3                   	ret    

008007f0 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007f0:	55                   	push   %ebp
  8007f1:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007f3:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007f7:	7e 1c                	jle    800815 <getint+0x25>
		return va_arg(*ap, long long);
  8007f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fc:	8b 00                	mov    (%eax),%eax
  8007fe:	8d 50 08             	lea    0x8(%eax),%edx
  800801:	8b 45 08             	mov    0x8(%ebp),%eax
  800804:	89 10                	mov    %edx,(%eax)
  800806:	8b 45 08             	mov    0x8(%ebp),%eax
  800809:	8b 00                	mov    (%eax),%eax
  80080b:	83 e8 08             	sub    $0x8,%eax
  80080e:	8b 50 04             	mov    0x4(%eax),%edx
  800811:	8b 00                	mov    (%eax),%eax
  800813:	eb 38                	jmp    80084d <getint+0x5d>
	else if (lflag)
  800815:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800819:	74 1a                	je     800835 <getint+0x45>
		return va_arg(*ap, long);
  80081b:	8b 45 08             	mov    0x8(%ebp),%eax
  80081e:	8b 00                	mov    (%eax),%eax
  800820:	8d 50 04             	lea    0x4(%eax),%edx
  800823:	8b 45 08             	mov    0x8(%ebp),%eax
  800826:	89 10                	mov    %edx,(%eax)
  800828:	8b 45 08             	mov    0x8(%ebp),%eax
  80082b:	8b 00                	mov    (%eax),%eax
  80082d:	83 e8 04             	sub    $0x4,%eax
  800830:	8b 00                	mov    (%eax),%eax
  800832:	99                   	cltd   
  800833:	eb 18                	jmp    80084d <getint+0x5d>
	else
		return va_arg(*ap, int);
  800835:	8b 45 08             	mov    0x8(%ebp),%eax
  800838:	8b 00                	mov    (%eax),%eax
  80083a:	8d 50 04             	lea    0x4(%eax),%edx
  80083d:	8b 45 08             	mov    0x8(%ebp),%eax
  800840:	89 10                	mov    %edx,(%eax)
  800842:	8b 45 08             	mov    0x8(%ebp),%eax
  800845:	8b 00                	mov    (%eax),%eax
  800847:	83 e8 04             	sub    $0x4,%eax
  80084a:	8b 00                	mov    (%eax),%eax
  80084c:	99                   	cltd   
}
  80084d:	5d                   	pop    %ebp
  80084e:	c3                   	ret    

0080084f <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80084f:	55                   	push   %ebp
  800850:	89 e5                	mov    %esp,%ebp
  800852:	56                   	push   %esi
  800853:	53                   	push   %ebx
  800854:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800857:	eb 17                	jmp    800870 <vprintfmt+0x21>
			if (ch == '\0')
  800859:	85 db                	test   %ebx,%ebx
  80085b:	0f 84 c1 03 00 00    	je     800c22 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800861:	83 ec 08             	sub    $0x8,%esp
  800864:	ff 75 0c             	pushl  0xc(%ebp)
  800867:	53                   	push   %ebx
  800868:	8b 45 08             	mov    0x8(%ebp),%eax
  80086b:	ff d0                	call   *%eax
  80086d:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800870:	8b 45 10             	mov    0x10(%ebp),%eax
  800873:	8d 50 01             	lea    0x1(%eax),%edx
  800876:	89 55 10             	mov    %edx,0x10(%ebp)
  800879:	8a 00                	mov    (%eax),%al
  80087b:	0f b6 d8             	movzbl %al,%ebx
  80087e:	83 fb 25             	cmp    $0x25,%ebx
  800881:	75 d6                	jne    800859 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800883:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800887:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80088e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800895:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80089c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8008a6:	8d 50 01             	lea    0x1(%eax),%edx
  8008a9:	89 55 10             	mov    %edx,0x10(%ebp)
  8008ac:	8a 00                	mov    (%eax),%al
  8008ae:	0f b6 d8             	movzbl %al,%ebx
  8008b1:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008b4:	83 f8 5b             	cmp    $0x5b,%eax
  8008b7:	0f 87 3d 03 00 00    	ja     800bfa <vprintfmt+0x3ab>
  8008bd:	8b 04 85 58 27 80 00 	mov    0x802758(,%eax,4),%eax
  8008c4:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8008c6:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8008ca:	eb d7                	jmp    8008a3 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8008cc:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8008d0:	eb d1                	jmp    8008a3 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008d2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008d9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008dc:	89 d0                	mov    %edx,%eax
  8008de:	c1 e0 02             	shl    $0x2,%eax
  8008e1:	01 d0                	add    %edx,%eax
  8008e3:	01 c0                	add    %eax,%eax
  8008e5:	01 d8                	add    %ebx,%eax
  8008e7:	83 e8 30             	sub    $0x30,%eax
  8008ea:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008ed:	8b 45 10             	mov    0x10(%ebp),%eax
  8008f0:	8a 00                	mov    (%eax),%al
  8008f2:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008f5:	83 fb 2f             	cmp    $0x2f,%ebx
  8008f8:	7e 3e                	jle    800938 <vprintfmt+0xe9>
  8008fa:	83 fb 39             	cmp    $0x39,%ebx
  8008fd:	7f 39                	jg     800938 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008ff:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800902:	eb d5                	jmp    8008d9 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800904:	8b 45 14             	mov    0x14(%ebp),%eax
  800907:	83 c0 04             	add    $0x4,%eax
  80090a:	89 45 14             	mov    %eax,0x14(%ebp)
  80090d:	8b 45 14             	mov    0x14(%ebp),%eax
  800910:	83 e8 04             	sub    $0x4,%eax
  800913:	8b 00                	mov    (%eax),%eax
  800915:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800918:	eb 1f                	jmp    800939 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80091a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80091e:	79 83                	jns    8008a3 <vprintfmt+0x54>
				width = 0;
  800920:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800927:	e9 77 ff ff ff       	jmp    8008a3 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80092c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800933:	e9 6b ff ff ff       	jmp    8008a3 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800938:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800939:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80093d:	0f 89 60 ff ff ff    	jns    8008a3 <vprintfmt+0x54>
				width = precision, precision = -1;
  800943:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800946:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800949:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800950:	e9 4e ff ff ff       	jmp    8008a3 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800955:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800958:	e9 46 ff ff ff       	jmp    8008a3 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80095d:	8b 45 14             	mov    0x14(%ebp),%eax
  800960:	83 c0 04             	add    $0x4,%eax
  800963:	89 45 14             	mov    %eax,0x14(%ebp)
  800966:	8b 45 14             	mov    0x14(%ebp),%eax
  800969:	83 e8 04             	sub    $0x4,%eax
  80096c:	8b 00                	mov    (%eax),%eax
  80096e:	83 ec 08             	sub    $0x8,%esp
  800971:	ff 75 0c             	pushl  0xc(%ebp)
  800974:	50                   	push   %eax
  800975:	8b 45 08             	mov    0x8(%ebp),%eax
  800978:	ff d0                	call   *%eax
  80097a:	83 c4 10             	add    $0x10,%esp
			break;
  80097d:	e9 9b 02 00 00       	jmp    800c1d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800982:	8b 45 14             	mov    0x14(%ebp),%eax
  800985:	83 c0 04             	add    $0x4,%eax
  800988:	89 45 14             	mov    %eax,0x14(%ebp)
  80098b:	8b 45 14             	mov    0x14(%ebp),%eax
  80098e:	83 e8 04             	sub    $0x4,%eax
  800991:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800993:	85 db                	test   %ebx,%ebx
  800995:	79 02                	jns    800999 <vprintfmt+0x14a>
				err = -err;
  800997:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800999:	83 fb 64             	cmp    $0x64,%ebx
  80099c:	7f 0b                	jg     8009a9 <vprintfmt+0x15a>
  80099e:	8b 34 9d a0 25 80 00 	mov    0x8025a0(,%ebx,4),%esi
  8009a5:	85 f6                	test   %esi,%esi
  8009a7:	75 19                	jne    8009c2 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009a9:	53                   	push   %ebx
  8009aa:	68 45 27 80 00       	push   $0x802745
  8009af:	ff 75 0c             	pushl  0xc(%ebp)
  8009b2:	ff 75 08             	pushl  0x8(%ebp)
  8009b5:	e8 70 02 00 00       	call   800c2a <printfmt>
  8009ba:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009bd:	e9 5b 02 00 00       	jmp    800c1d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8009c2:	56                   	push   %esi
  8009c3:	68 4e 27 80 00       	push   $0x80274e
  8009c8:	ff 75 0c             	pushl  0xc(%ebp)
  8009cb:	ff 75 08             	pushl  0x8(%ebp)
  8009ce:	e8 57 02 00 00       	call   800c2a <printfmt>
  8009d3:	83 c4 10             	add    $0x10,%esp
			break;
  8009d6:	e9 42 02 00 00       	jmp    800c1d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009db:	8b 45 14             	mov    0x14(%ebp),%eax
  8009de:	83 c0 04             	add    $0x4,%eax
  8009e1:	89 45 14             	mov    %eax,0x14(%ebp)
  8009e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8009e7:	83 e8 04             	sub    $0x4,%eax
  8009ea:	8b 30                	mov    (%eax),%esi
  8009ec:	85 f6                	test   %esi,%esi
  8009ee:	75 05                	jne    8009f5 <vprintfmt+0x1a6>
				p = "(null)";
  8009f0:	be 51 27 80 00       	mov    $0x802751,%esi
			if (width > 0 && padc != '-')
  8009f5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009f9:	7e 6d                	jle    800a68 <vprintfmt+0x219>
  8009fb:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009ff:	74 67                	je     800a68 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a01:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a04:	83 ec 08             	sub    $0x8,%esp
  800a07:	50                   	push   %eax
  800a08:	56                   	push   %esi
  800a09:	e8 1e 03 00 00       	call   800d2c <strnlen>
  800a0e:	83 c4 10             	add    $0x10,%esp
  800a11:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a14:	eb 16                	jmp    800a2c <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a16:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a1a:	83 ec 08             	sub    $0x8,%esp
  800a1d:	ff 75 0c             	pushl  0xc(%ebp)
  800a20:	50                   	push   %eax
  800a21:	8b 45 08             	mov    0x8(%ebp),%eax
  800a24:	ff d0                	call   *%eax
  800a26:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a29:	ff 4d e4             	decl   -0x1c(%ebp)
  800a2c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a30:	7f e4                	jg     800a16 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a32:	eb 34                	jmp    800a68 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a34:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a38:	74 1c                	je     800a56 <vprintfmt+0x207>
  800a3a:	83 fb 1f             	cmp    $0x1f,%ebx
  800a3d:	7e 05                	jle    800a44 <vprintfmt+0x1f5>
  800a3f:	83 fb 7e             	cmp    $0x7e,%ebx
  800a42:	7e 12                	jle    800a56 <vprintfmt+0x207>
					putch('?', putdat);
  800a44:	83 ec 08             	sub    $0x8,%esp
  800a47:	ff 75 0c             	pushl  0xc(%ebp)
  800a4a:	6a 3f                	push   $0x3f
  800a4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4f:	ff d0                	call   *%eax
  800a51:	83 c4 10             	add    $0x10,%esp
  800a54:	eb 0f                	jmp    800a65 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a56:	83 ec 08             	sub    $0x8,%esp
  800a59:	ff 75 0c             	pushl  0xc(%ebp)
  800a5c:	53                   	push   %ebx
  800a5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a60:	ff d0                	call   *%eax
  800a62:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a65:	ff 4d e4             	decl   -0x1c(%ebp)
  800a68:	89 f0                	mov    %esi,%eax
  800a6a:	8d 70 01             	lea    0x1(%eax),%esi
  800a6d:	8a 00                	mov    (%eax),%al
  800a6f:	0f be d8             	movsbl %al,%ebx
  800a72:	85 db                	test   %ebx,%ebx
  800a74:	74 24                	je     800a9a <vprintfmt+0x24b>
  800a76:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a7a:	78 b8                	js     800a34 <vprintfmt+0x1e5>
  800a7c:	ff 4d e0             	decl   -0x20(%ebp)
  800a7f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a83:	79 af                	jns    800a34 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a85:	eb 13                	jmp    800a9a <vprintfmt+0x24b>
				putch(' ', putdat);
  800a87:	83 ec 08             	sub    $0x8,%esp
  800a8a:	ff 75 0c             	pushl  0xc(%ebp)
  800a8d:	6a 20                	push   $0x20
  800a8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a92:	ff d0                	call   *%eax
  800a94:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a97:	ff 4d e4             	decl   -0x1c(%ebp)
  800a9a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a9e:	7f e7                	jg     800a87 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800aa0:	e9 78 01 00 00       	jmp    800c1d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800aa5:	83 ec 08             	sub    $0x8,%esp
  800aa8:	ff 75 e8             	pushl  -0x18(%ebp)
  800aab:	8d 45 14             	lea    0x14(%ebp),%eax
  800aae:	50                   	push   %eax
  800aaf:	e8 3c fd ff ff       	call   8007f0 <getint>
  800ab4:	83 c4 10             	add    $0x10,%esp
  800ab7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aba:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800abd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ac0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ac3:	85 d2                	test   %edx,%edx
  800ac5:	79 23                	jns    800aea <vprintfmt+0x29b>
				putch('-', putdat);
  800ac7:	83 ec 08             	sub    $0x8,%esp
  800aca:	ff 75 0c             	pushl  0xc(%ebp)
  800acd:	6a 2d                	push   $0x2d
  800acf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad2:	ff d0                	call   *%eax
  800ad4:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800ad7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ada:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800add:	f7 d8                	neg    %eax
  800adf:	83 d2 00             	adc    $0x0,%edx
  800ae2:	f7 da                	neg    %edx
  800ae4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ae7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800aea:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800af1:	e9 bc 00 00 00       	jmp    800bb2 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800af6:	83 ec 08             	sub    $0x8,%esp
  800af9:	ff 75 e8             	pushl  -0x18(%ebp)
  800afc:	8d 45 14             	lea    0x14(%ebp),%eax
  800aff:	50                   	push   %eax
  800b00:	e8 84 fc ff ff       	call   800789 <getuint>
  800b05:	83 c4 10             	add    $0x10,%esp
  800b08:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b0b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b0e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b15:	e9 98 00 00 00       	jmp    800bb2 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b1a:	83 ec 08             	sub    $0x8,%esp
  800b1d:	ff 75 0c             	pushl  0xc(%ebp)
  800b20:	6a 58                	push   $0x58
  800b22:	8b 45 08             	mov    0x8(%ebp),%eax
  800b25:	ff d0                	call   *%eax
  800b27:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b2a:	83 ec 08             	sub    $0x8,%esp
  800b2d:	ff 75 0c             	pushl  0xc(%ebp)
  800b30:	6a 58                	push   $0x58
  800b32:	8b 45 08             	mov    0x8(%ebp),%eax
  800b35:	ff d0                	call   *%eax
  800b37:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b3a:	83 ec 08             	sub    $0x8,%esp
  800b3d:	ff 75 0c             	pushl  0xc(%ebp)
  800b40:	6a 58                	push   $0x58
  800b42:	8b 45 08             	mov    0x8(%ebp),%eax
  800b45:	ff d0                	call   *%eax
  800b47:	83 c4 10             	add    $0x10,%esp
			break;
  800b4a:	e9 ce 00 00 00       	jmp    800c1d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b4f:	83 ec 08             	sub    $0x8,%esp
  800b52:	ff 75 0c             	pushl  0xc(%ebp)
  800b55:	6a 30                	push   $0x30
  800b57:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5a:	ff d0                	call   *%eax
  800b5c:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b5f:	83 ec 08             	sub    $0x8,%esp
  800b62:	ff 75 0c             	pushl  0xc(%ebp)
  800b65:	6a 78                	push   $0x78
  800b67:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6a:	ff d0                	call   *%eax
  800b6c:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b6f:	8b 45 14             	mov    0x14(%ebp),%eax
  800b72:	83 c0 04             	add    $0x4,%eax
  800b75:	89 45 14             	mov    %eax,0x14(%ebp)
  800b78:	8b 45 14             	mov    0x14(%ebp),%eax
  800b7b:	83 e8 04             	sub    $0x4,%eax
  800b7e:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b80:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b83:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b8a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b91:	eb 1f                	jmp    800bb2 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b93:	83 ec 08             	sub    $0x8,%esp
  800b96:	ff 75 e8             	pushl  -0x18(%ebp)
  800b99:	8d 45 14             	lea    0x14(%ebp),%eax
  800b9c:	50                   	push   %eax
  800b9d:	e8 e7 fb ff ff       	call   800789 <getuint>
  800ba2:	83 c4 10             	add    $0x10,%esp
  800ba5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ba8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800bab:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800bb2:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800bb6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bb9:	83 ec 04             	sub    $0x4,%esp
  800bbc:	52                   	push   %edx
  800bbd:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bc0:	50                   	push   %eax
  800bc1:	ff 75 f4             	pushl  -0xc(%ebp)
  800bc4:	ff 75 f0             	pushl  -0x10(%ebp)
  800bc7:	ff 75 0c             	pushl  0xc(%ebp)
  800bca:	ff 75 08             	pushl  0x8(%ebp)
  800bcd:	e8 00 fb ff ff       	call   8006d2 <printnum>
  800bd2:	83 c4 20             	add    $0x20,%esp
			break;
  800bd5:	eb 46                	jmp    800c1d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800bd7:	83 ec 08             	sub    $0x8,%esp
  800bda:	ff 75 0c             	pushl  0xc(%ebp)
  800bdd:	53                   	push   %ebx
  800bde:	8b 45 08             	mov    0x8(%ebp),%eax
  800be1:	ff d0                	call   *%eax
  800be3:	83 c4 10             	add    $0x10,%esp
			break;
  800be6:	eb 35                	jmp    800c1d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800be8:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800bef:	eb 2c                	jmp    800c1d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800bf1:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800bf8:	eb 23                	jmp    800c1d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bfa:	83 ec 08             	sub    $0x8,%esp
  800bfd:	ff 75 0c             	pushl  0xc(%ebp)
  800c00:	6a 25                	push   $0x25
  800c02:	8b 45 08             	mov    0x8(%ebp),%eax
  800c05:	ff d0                	call   *%eax
  800c07:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c0a:	ff 4d 10             	decl   0x10(%ebp)
  800c0d:	eb 03                	jmp    800c12 <vprintfmt+0x3c3>
  800c0f:	ff 4d 10             	decl   0x10(%ebp)
  800c12:	8b 45 10             	mov    0x10(%ebp),%eax
  800c15:	48                   	dec    %eax
  800c16:	8a 00                	mov    (%eax),%al
  800c18:	3c 25                	cmp    $0x25,%al
  800c1a:	75 f3                	jne    800c0f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c1c:	90                   	nop
		}
	}
  800c1d:	e9 35 fc ff ff       	jmp    800857 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c22:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c23:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c26:	5b                   	pop    %ebx
  800c27:	5e                   	pop    %esi
  800c28:	5d                   	pop    %ebp
  800c29:	c3                   	ret    

00800c2a <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c2a:	55                   	push   %ebp
  800c2b:	89 e5                	mov    %esp,%ebp
  800c2d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c30:	8d 45 10             	lea    0x10(%ebp),%eax
  800c33:	83 c0 04             	add    $0x4,%eax
  800c36:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c39:	8b 45 10             	mov    0x10(%ebp),%eax
  800c3c:	ff 75 f4             	pushl  -0xc(%ebp)
  800c3f:	50                   	push   %eax
  800c40:	ff 75 0c             	pushl  0xc(%ebp)
  800c43:	ff 75 08             	pushl  0x8(%ebp)
  800c46:	e8 04 fc ff ff       	call   80084f <vprintfmt>
  800c4b:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c4e:	90                   	nop
  800c4f:	c9                   	leave  
  800c50:	c3                   	ret    

00800c51 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c51:	55                   	push   %ebp
  800c52:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c57:	8b 40 08             	mov    0x8(%eax),%eax
  800c5a:	8d 50 01             	lea    0x1(%eax),%edx
  800c5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c60:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c66:	8b 10                	mov    (%eax),%edx
  800c68:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6b:	8b 40 04             	mov    0x4(%eax),%eax
  800c6e:	39 c2                	cmp    %eax,%edx
  800c70:	73 12                	jae    800c84 <sprintputch+0x33>
		*b->buf++ = ch;
  800c72:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c75:	8b 00                	mov    (%eax),%eax
  800c77:	8d 48 01             	lea    0x1(%eax),%ecx
  800c7a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c7d:	89 0a                	mov    %ecx,(%edx)
  800c7f:	8b 55 08             	mov    0x8(%ebp),%edx
  800c82:	88 10                	mov    %dl,(%eax)
}
  800c84:	90                   	nop
  800c85:	5d                   	pop    %ebp
  800c86:	c3                   	ret    

00800c87 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c87:	55                   	push   %ebp
  800c88:	89 e5                	mov    %esp,%ebp
  800c8a:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c90:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c93:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c96:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c99:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9c:	01 d0                	add    %edx,%eax
  800c9e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ca1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ca8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cac:	74 06                	je     800cb4 <vsnprintf+0x2d>
  800cae:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cb2:	7f 07                	jg     800cbb <vsnprintf+0x34>
		return -E_INVAL;
  800cb4:	b8 03 00 00 00       	mov    $0x3,%eax
  800cb9:	eb 20                	jmp    800cdb <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800cbb:	ff 75 14             	pushl  0x14(%ebp)
  800cbe:	ff 75 10             	pushl  0x10(%ebp)
  800cc1:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800cc4:	50                   	push   %eax
  800cc5:	68 51 0c 80 00       	push   $0x800c51
  800cca:	e8 80 fb ff ff       	call   80084f <vprintfmt>
  800ccf:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800cd2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800cd5:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800cd8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800cdb:	c9                   	leave  
  800cdc:	c3                   	ret    

00800cdd <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800cdd:	55                   	push   %ebp
  800cde:	89 e5                	mov    %esp,%ebp
  800ce0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ce3:	8d 45 10             	lea    0x10(%ebp),%eax
  800ce6:	83 c0 04             	add    $0x4,%eax
  800ce9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cec:	8b 45 10             	mov    0x10(%ebp),%eax
  800cef:	ff 75 f4             	pushl  -0xc(%ebp)
  800cf2:	50                   	push   %eax
  800cf3:	ff 75 0c             	pushl  0xc(%ebp)
  800cf6:	ff 75 08             	pushl  0x8(%ebp)
  800cf9:	e8 89 ff ff ff       	call   800c87 <vsnprintf>
  800cfe:	83 c4 10             	add    $0x10,%esp
  800d01:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d04:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d07:	c9                   	leave  
  800d08:	c3                   	ret    

00800d09 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d09:	55                   	push   %ebp
  800d0a:	89 e5                	mov    %esp,%ebp
  800d0c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d0f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d16:	eb 06                	jmp    800d1e <strlen+0x15>
		n++;
  800d18:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d1b:	ff 45 08             	incl   0x8(%ebp)
  800d1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d21:	8a 00                	mov    (%eax),%al
  800d23:	84 c0                	test   %al,%al
  800d25:	75 f1                	jne    800d18 <strlen+0xf>
		n++;
	return n;
  800d27:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d2a:	c9                   	leave  
  800d2b:	c3                   	ret    

00800d2c <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d2c:	55                   	push   %ebp
  800d2d:	89 e5                	mov    %esp,%ebp
  800d2f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d32:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d39:	eb 09                	jmp    800d44 <strnlen+0x18>
		n++;
  800d3b:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d3e:	ff 45 08             	incl   0x8(%ebp)
  800d41:	ff 4d 0c             	decl   0xc(%ebp)
  800d44:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d48:	74 09                	je     800d53 <strnlen+0x27>
  800d4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4d:	8a 00                	mov    (%eax),%al
  800d4f:	84 c0                	test   %al,%al
  800d51:	75 e8                	jne    800d3b <strnlen+0xf>
		n++;
	return n;
  800d53:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d56:	c9                   	leave  
  800d57:	c3                   	ret    

00800d58 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d58:	55                   	push   %ebp
  800d59:	89 e5                	mov    %esp,%ebp
  800d5b:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d61:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d64:	90                   	nop
  800d65:	8b 45 08             	mov    0x8(%ebp),%eax
  800d68:	8d 50 01             	lea    0x1(%eax),%edx
  800d6b:	89 55 08             	mov    %edx,0x8(%ebp)
  800d6e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d71:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d74:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d77:	8a 12                	mov    (%edx),%dl
  800d79:	88 10                	mov    %dl,(%eax)
  800d7b:	8a 00                	mov    (%eax),%al
  800d7d:	84 c0                	test   %al,%al
  800d7f:	75 e4                	jne    800d65 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d81:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d84:	c9                   	leave  
  800d85:	c3                   	ret    

00800d86 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d86:	55                   	push   %ebp
  800d87:	89 e5                	mov    %esp,%ebp
  800d89:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d92:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d99:	eb 1f                	jmp    800dba <strncpy+0x34>
		*dst++ = *src;
  800d9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9e:	8d 50 01             	lea    0x1(%eax),%edx
  800da1:	89 55 08             	mov    %edx,0x8(%ebp)
  800da4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800da7:	8a 12                	mov    (%edx),%dl
  800da9:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800dab:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dae:	8a 00                	mov    (%eax),%al
  800db0:	84 c0                	test   %al,%al
  800db2:	74 03                	je     800db7 <strncpy+0x31>
			src++;
  800db4:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800db7:	ff 45 fc             	incl   -0x4(%ebp)
  800dba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dbd:	3b 45 10             	cmp    0x10(%ebp),%eax
  800dc0:	72 d9                	jb     800d9b <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800dc2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800dc5:	c9                   	leave  
  800dc6:	c3                   	ret    

00800dc7 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800dc7:	55                   	push   %ebp
  800dc8:	89 e5                	mov    %esp,%ebp
  800dca:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800dcd:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800dd3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dd7:	74 30                	je     800e09 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800dd9:	eb 16                	jmp    800df1 <strlcpy+0x2a>
			*dst++ = *src++;
  800ddb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dde:	8d 50 01             	lea    0x1(%eax),%edx
  800de1:	89 55 08             	mov    %edx,0x8(%ebp)
  800de4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800de7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dea:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ded:	8a 12                	mov    (%edx),%dl
  800def:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800df1:	ff 4d 10             	decl   0x10(%ebp)
  800df4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800df8:	74 09                	je     800e03 <strlcpy+0x3c>
  800dfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dfd:	8a 00                	mov    (%eax),%al
  800dff:	84 c0                	test   %al,%al
  800e01:	75 d8                	jne    800ddb <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e03:	8b 45 08             	mov    0x8(%ebp),%eax
  800e06:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e09:	8b 55 08             	mov    0x8(%ebp),%edx
  800e0c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e0f:	29 c2                	sub    %eax,%edx
  800e11:	89 d0                	mov    %edx,%eax
}
  800e13:	c9                   	leave  
  800e14:	c3                   	ret    

00800e15 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e15:	55                   	push   %ebp
  800e16:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e18:	eb 06                	jmp    800e20 <strcmp+0xb>
		p++, q++;
  800e1a:	ff 45 08             	incl   0x8(%ebp)
  800e1d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e20:	8b 45 08             	mov    0x8(%ebp),%eax
  800e23:	8a 00                	mov    (%eax),%al
  800e25:	84 c0                	test   %al,%al
  800e27:	74 0e                	je     800e37 <strcmp+0x22>
  800e29:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2c:	8a 10                	mov    (%eax),%dl
  800e2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e31:	8a 00                	mov    (%eax),%al
  800e33:	38 c2                	cmp    %al,%dl
  800e35:	74 e3                	je     800e1a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e37:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3a:	8a 00                	mov    (%eax),%al
  800e3c:	0f b6 d0             	movzbl %al,%edx
  800e3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e42:	8a 00                	mov    (%eax),%al
  800e44:	0f b6 c0             	movzbl %al,%eax
  800e47:	29 c2                	sub    %eax,%edx
  800e49:	89 d0                	mov    %edx,%eax
}
  800e4b:	5d                   	pop    %ebp
  800e4c:	c3                   	ret    

00800e4d <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e4d:	55                   	push   %ebp
  800e4e:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e50:	eb 09                	jmp    800e5b <strncmp+0xe>
		n--, p++, q++;
  800e52:	ff 4d 10             	decl   0x10(%ebp)
  800e55:	ff 45 08             	incl   0x8(%ebp)
  800e58:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e5b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e5f:	74 17                	je     800e78 <strncmp+0x2b>
  800e61:	8b 45 08             	mov    0x8(%ebp),%eax
  800e64:	8a 00                	mov    (%eax),%al
  800e66:	84 c0                	test   %al,%al
  800e68:	74 0e                	je     800e78 <strncmp+0x2b>
  800e6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6d:	8a 10                	mov    (%eax),%dl
  800e6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e72:	8a 00                	mov    (%eax),%al
  800e74:	38 c2                	cmp    %al,%dl
  800e76:	74 da                	je     800e52 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e78:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e7c:	75 07                	jne    800e85 <strncmp+0x38>
		return 0;
  800e7e:	b8 00 00 00 00       	mov    $0x0,%eax
  800e83:	eb 14                	jmp    800e99 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e85:	8b 45 08             	mov    0x8(%ebp),%eax
  800e88:	8a 00                	mov    (%eax),%al
  800e8a:	0f b6 d0             	movzbl %al,%edx
  800e8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e90:	8a 00                	mov    (%eax),%al
  800e92:	0f b6 c0             	movzbl %al,%eax
  800e95:	29 c2                	sub    %eax,%edx
  800e97:	89 d0                	mov    %edx,%eax
}
  800e99:	5d                   	pop    %ebp
  800e9a:	c3                   	ret    

00800e9b <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e9b:	55                   	push   %ebp
  800e9c:	89 e5                	mov    %esp,%ebp
  800e9e:	83 ec 04             	sub    $0x4,%esp
  800ea1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ea7:	eb 12                	jmp    800ebb <strchr+0x20>
		if (*s == c)
  800ea9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eac:	8a 00                	mov    (%eax),%al
  800eae:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eb1:	75 05                	jne    800eb8 <strchr+0x1d>
			return (char *) s;
  800eb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb6:	eb 11                	jmp    800ec9 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800eb8:	ff 45 08             	incl   0x8(%ebp)
  800ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebe:	8a 00                	mov    (%eax),%al
  800ec0:	84 c0                	test   %al,%al
  800ec2:	75 e5                	jne    800ea9 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800ec4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ec9:	c9                   	leave  
  800eca:	c3                   	ret    

00800ecb <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ecb:	55                   	push   %ebp
  800ecc:	89 e5                	mov    %esp,%ebp
  800ece:	83 ec 04             	sub    $0x4,%esp
  800ed1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ed7:	eb 0d                	jmp    800ee6 <strfind+0x1b>
		if (*s == c)
  800ed9:	8b 45 08             	mov    0x8(%ebp),%eax
  800edc:	8a 00                	mov    (%eax),%al
  800ede:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ee1:	74 0e                	je     800ef1 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800ee3:	ff 45 08             	incl   0x8(%ebp)
  800ee6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee9:	8a 00                	mov    (%eax),%al
  800eeb:	84 c0                	test   %al,%al
  800eed:	75 ea                	jne    800ed9 <strfind+0xe>
  800eef:	eb 01                	jmp    800ef2 <strfind+0x27>
		if (*s == c)
			break;
  800ef1:	90                   	nop
	return (char *) s;
  800ef2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ef5:	c9                   	leave  
  800ef6:	c3                   	ret    

00800ef7 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ef7:	55                   	push   %ebp
  800ef8:	89 e5                	mov    %esp,%ebp
  800efa:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f03:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f07:	76 63                	jbe    800f6c <memset+0x75>
		uint64 data_block = c;
  800f09:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f0c:	99                   	cltd   
  800f0d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f10:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f13:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f16:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f19:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f1d:	c1 e0 08             	shl    $0x8,%eax
  800f20:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f23:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f29:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f2c:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f30:	c1 e0 10             	shl    $0x10,%eax
  800f33:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f36:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f3c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f3f:	89 c2                	mov    %eax,%edx
  800f41:	b8 00 00 00 00       	mov    $0x0,%eax
  800f46:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f49:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f4c:	eb 18                	jmp    800f66 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f4e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f51:	8d 41 08             	lea    0x8(%ecx),%eax
  800f54:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f57:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f5a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f5d:	89 01                	mov    %eax,(%ecx)
  800f5f:	89 51 04             	mov    %edx,0x4(%ecx)
  800f62:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f66:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f6a:	77 e2                	ja     800f4e <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f6c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f70:	74 23                	je     800f95 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f72:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f75:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f78:	eb 0e                	jmp    800f88 <memset+0x91>
			*p8++ = (uint8)c;
  800f7a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f7d:	8d 50 01             	lea    0x1(%eax),%edx
  800f80:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f83:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f86:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f88:	8b 45 10             	mov    0x10(%ebp),%eax
  800f8b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f8e:	89 55 10             	mov    %edx,0x10(%ebp)
  800f91:	85 c0                	test   %eax,%eax
  800f93:	75 e5                	jne    800f7a <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f95:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f98:	c9                   	leave  
  800f99:	c3                   	ret    

00800f9a <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f9a:	55                   	push   %ebp
  800f9b:	89 e5                	mov    %esp,%ebp
  800f9d:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fa0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fa6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fac:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fb0:	76 24                	jbe    800fd6 <memcpy+0x3c>
		while(n >= 8){
  800fb2:	eb 1c                	jmp    800fd0 <memcpy+0x36>
			*d64 = *s64;
  800fb4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fb7:	8b 50 04             	mov    0x4(%eax),%edx
  800fba:	8b 00                	mov    (%eax),%eax
  800fbc:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fbf:	89 01                	mov    %eax,(%ecx)
  800fc1:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fc4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800fc8:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800fcc:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800fd0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fd4:	77 de                	ja     800fb4 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fd6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fda:	74 31                	je     80100d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fdc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fdf:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fe2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fe5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fe8:	eb 16                	jmp    801000 <memcpy+0x66>
			*d8++ = *s8++;
  800fea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fed:	8d 50 01             	lea    0x1(%eax),%edx
  800ff0:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800ff3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ff6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ff9:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800ffc:	8a 12                	mov    (%edx),%dl
  800ffe:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801000:	8b 45 10             	mov    0x10(%ebp),%eax
  801003:	8d 50 ff             	lea    -0x1(%eax),%edx
  801006:	89 55 10             	mov    %edx,0x10(%ebp)
  801009:	85 c0                	test   %eax,%eax
  80100b:	75 dd                	jne    800fea <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80100d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801010:	c9                   	leave  
  801011:	c3                   	ret    

00801012 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801012:	55                   	push   %ebp
  801013:	89 e5                	mov    %esp,%ebp
  801015:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801018:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80101e:	8b 45 08             	mov    0x8(%ebp),%eax
  801021:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801024:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801027:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80102a:	73 50                	jae    80107c <memmove+0x6a>
  80102c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80102f:	8b 45 10             	mov    0x10(%ebp),%eax
  801032:	01 d0                	add    %edx,%eax
  801034:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801037:	76 43                	jbe    80107c <memmove+0x6a>
		s += n;
  801039:	8b 45 10             	mov    0x10(%ebp),%eax
  80103c:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80103f:	8b 45 10             	mov    0x10(%ebp),%eax
  801042:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801045:	eb 10                	jmp    801057 <memmove+0x45>
			*--d = *--s;
  801047:	ff 4d f8             	decl   -0x8(%ebp)
  80104a:	ff 4d fc             	decl   -0x4(%ebp)
  80104d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801050:	8a 10                	mov    (%eax),%dl
  801052:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801055:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801057:	8b 45 10             	mov    0x10(%ebp),%eax
  80105a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80105d:	89 55 10             	mov    %edx,0x10(%ebp)
  801060:	85 c0                	test   %eax,%eax
  801062:	75 e3                	jne    801047 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801064:	eb 23                	jmp    801089 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801066:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801069:	8d 50 01             	lea    0x1(%eax),%edx
  80106c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80106f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801072:	8d 4a 01             	lea    0x1(%edx),%ecx
  801075:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801078:	8a 12                	mov    (%edx),%dl
  80107a:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80107c:	8b 45 10             	mov    0x10(%ebp),%eax
  80107f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801082:	89 55 10             	mov    %edx,0x10(%ebp)
  801085:	85 c0                	test   %eax,%eax
  801087:	75 dd                	jne    801066 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801089:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80108c:	c9                   	leave  
  80108d:	c3                   	ret    

0080108e <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80108e:	55                   	push   %ebp
  80108f:	89 e5                	mov    %esp,%ebp
  801091:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801094:	8b 45 08             	mov    0x8(%ebp),%eax
  801097:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80109a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80109d:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010a0:	eb 2a                	jmp    8010cc <memcmp+0x3e>
		if (*s1 != *s2)
  8010a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a5:	8a 10                	mov    (%eax),%dl
  8010a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010aa:	8a 00                	mov    (%eax),%al
  8010ac:	38 c2                	cmp    %al,%dl
  8010ae:	74 16                	je     8010c6 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010b0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010b3:	8a 00                	mov    (%eax),%al
  8010b5:	0f b6 d0             	movzbl %al,%edx
  8010b8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010bb:	8a 00                	mov    (%eax),%al
  8010bd:	0f b6 c0             	movzbl %al,%eax
  8010c0:	29 c2                	sub    %eax,%edx
  8010c2:	89 d0                	mov    %edx,%eax
  8010c4:	eb 18                	jmp    8010de <memcmp+0x50>
		s1++, s2++;
  8010c6:	ff 45 fc             	incl   -0x4(%ebp)
  8010c9:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8010cf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010d2:	89 55 10             	mov    %edx,0x10(%ebp)
  8010d5:	85 c0                	test   %eax,%eax
  8010d7:	75 c9                	jne    8010a2 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010d9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010de:	c9                   	leave  
  8010df:	c3                   	ret    

008010e0 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010e0:	55                   	push   %ebp
  8010e1:	89 e5                	mov    %esp,%ebp
  8010e3:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010e6:	8b 55 08             	mov    0x8(%ebp),%edx
  8010e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ec:	01 d0                	add    %edx,%eax
  8010ee:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010f1:	eb 15                	jmp    801108 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f6:	8a 00                	mov    (%eax),%al
  8010f8:	0f b6 d0             	movzbl %al,%edx
  8010fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010fe:	0f b6 c0             	movzbl %al,%eax
  801101:	39 c2                	cmp    %eax,%edx
  801103:	74 0d                	je     801112 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801105:	ff 45 08             	incl   0x8(%ebp)
  801108:	8b 45 08             	mov    0x8(%ebp),%eax
  80110b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80110e:	72 e3                	jb     8010f3 <memfind+0x13>
  801110:	eb 01                	jmp    801113 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801112:	90                   	nop
	return (void *) s;
  801113:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801116:	c9                   	leave  
  801117:	c3                   	ret    

00801118 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801118:	55                   	push   %ebp
  801119:	89 e5                	mov    %esp,%ebp
  80111b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80111e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801125:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80112c:	eb 03                	jmp    801131 <strtol+0x19>
		s++;
  80112e:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801131:	8b 45 08             	mov    0x8(%ebp),%eax
  801134:	8a 00                	mov    (%eax),%al
  801136:	3c 20                	cmp    $0x20,%al
  801138:	74 f4                	je     80112e <strtol+0x16>
  80113a:	8b 45 08             	mov    0x8(%ebp),%eax
  80113d:	8a 00                	mov    (%eax),%al
  80113f:	3c 09                	cmp    $0x9,%al
  801141:	74 eb                	je     80112e <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801143:	8b 45 08             	mov    0x8(%ebp),%eax
  801146:	8a 00                	mov    (%eax),%al
  801148:	3c 2b                	cmp    $0x2b,%al
  80114a:	75 05                	jne    801151 <strtol+0x39>
		s++;
  80114c:	ff 45 08             	incl   0x8(%ebp)
  80114f:	eb 13                	jmp    801164 <strtol+0x4c>
	else if (*s == '-')
  801151:	8b 45 08             	mov    0x8(%ebp),%eax
  801154:	8a 00                	mov    (%eax),%al
  801156:	3c 2d                	cmp    $0x2d,%al
  801158:	75 0a                	jne    801164 <strtol+0x4c>
		s++, neg = 1;
  80115a:	ff 45 08             	incl   0x8(%ebp)
  80115d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801164:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801168:	74 06                	je     801170 <strtol+0x58>
  80116a:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80116e:	75 20                	jne    801190 <strtol+0x78>
  801170:	8b 45 08             	mov    0x8(%ebp),%eax
  801173:	8a 00                	mov    (%eax),%al
  801175:	3c 30                	cmp    $0x30,%al
  801177:	75 17                	jne    801190 <strtol+0x78>
  801179:	8b 45 08             	mov    0x8(%ebp),%eax
  80117c:	40                   	inc    %eax
  80117d:	8a 00                	mov    (%eax),%al
  80117f:	3c 78                	cmp    $0x78,%al
  801181:	75 0d                	jne    801190 <strtol+0x78>
		s += 2, base = 16;
  801183:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801187:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80118e:	eb 28                	jmp    8011b8 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801190:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801194:	75 15                	jne    8011ab <strtol+0x93>
  801196:	8b 45 08             	mov    0x8(%ebp),%eax
  801199:	8a 00                	mov    (%eax),%al
  80119b:	3c 30                	cmp    $0x30,%al
  80119d:	75 0c                	jne    8011ab <strtol+0x93>
		s++, base = 8;
  80119f:	ff 45 08             	incl   0x8(%ebp)
  8011a2:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011a9:	eb 0d                	jmp    8011b8 <strtol+0xa0>
	else if (base == 0)
  8011ab:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011af:	75 07                	jne    8011b8 <strtol+0xa0>
		base = 10;
  8011b1:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bb:	8a 00                	mov    (%eax),%al
  8011bd:	3c 2f                	cmp    $0x2f,%al
  8011bf:	7e 19                	jle    8011da <strtol+0xc2>
  8011c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c4:	8a 00                	mov    (%eax),%al
  8011c6:	3c 39                	cmp    $0x39,%al
  8011c8:	7f 10                	jg     8011da <strtol+0xc2>
			dig = *s - '0';
  8011ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cd:	8a 00                	mov    (%eax),%al
  8011cf:	0f be c0             	movsbl %al,%eax
  8011d2:	83 e8 30             	sub    $0x30,%eax
  8011d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011d8:	eb 42                	jmp    80121c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dd:	8a 00                	mov    (%eax),%al
  8011df:	3c 60                	cmp    $0x60,%al
  8011e1:	7e 19                	jle    8011fc <strtol+0xe4>
  8011e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e6:	8a 00                	mov    (%eax),%al
  8011e8:	3c 7a                	cmp    $0x7a,%al
  8011ea:	7f 10                	jg     8011fc <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ef:	8a 00                	mov    (%eax),%al
  8011f1:	0f be c0             	movsbl %al,%eax
  8011f4:	83 e8 57             	sub    $0x57,%eax
  8011f7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011fa:	eb 20                	jmp    80121c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ff:	8a 00                	mov    (%eax),%al
  801201:	3c 40                	cmp    $0x40,%al
  801203:	7e 39                	jle    80123e <strtol+0x126>
  801205:	8b 45 08             	mov    0x8(%ebp),%eax
  801208:	8a 00                	mov    (%eax),%al
  80120a:	3c 5a                	cmp    $0x5a,%al
  80120c:	7f 30                	jg     80123e <strtol+0x126>
			dig = *s - 'A' + 10;
  80120e:	8b 45 08             	mov    0x8(%ebp),%eax
  801211:	8a 00                	mov    (%eax),%al
  801213:	0f be c0             	movsbl %al,%eax
  801216:	83 e8 37             	sub    $0x37,%eax
  801219:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80121c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80121f:	3b 45 10             	cmp    0x10(%ebp),%eax
  801222:	7d 19                	jge    80123d <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801224:	ff 45 08             	incl   0x8(%ebp)
  801227:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80122a:	0f af 45 10          	imul   0x10(%ebp),%eax
  80122e:	89 c2                	mov    %eax,%edx
  801230:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801233:	01 d0                	add    %edx,%eax
  801235:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801238:	e9 7b ff ff ff       	jmp    8011b8 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80123d:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80123e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801242:	74 08                	je     80124c <strtol+0x134>
		*endptr = (char *) s;
  801244:	8b 45 0c             	mov    0xc(%ebp),%eax
  801247:	8b 55 08             	mov    0x8(%ebp),%edx
  80124a:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80124c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801250:	74 07                	je     801259 <strtol+0x141>
  801252:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801255:	f7 d8                	neg    %eax
  801257:	eb 03                	jmp    80125c <strtol+0x144>
  801259:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80125c:	c9                   	leave  
  80125d:	c3                   	ret    

0080125e <ltostr>:

void
ltostr(long value, char *str)
{
  80125e:	55                   	push   %ebp
  80125f:	89 e5                	mov    %esp,%ebp
  801261:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801264:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80126b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801272:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801276:	79 13                	jns    80128b <ltostr+0x2d>
	{
		neg = 1;
  801278:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80127f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801282:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801285:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801288:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80128b:	8b 45 08             	mov    0x8(%ebp),%eax
  80128e:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801293:	99                   	cltd   
  801294:	f7 f9                	idiv   %ecx
  801296:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801299:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80129c:	8d 50 01             	lea    0x1(%eax),%edx
  80129f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012a2:	89 c2                	mov    %eax,%edx
  8012a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a7:	01 d0                	add    %edx,%eax
  8012a9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012ac:	83 c2 30             	add    $0x30,%edx
  8012af:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012b1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012b4:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012b9:	f7 e9                	imul   %ecx
  8012bb:	c1 fa 02             	sar    $0x2,%edx
  8012be:	89 c8                	mov    %ecx,%eax
  8012c0:	c1 f8 1f             	sar    $0x1f,%eax
  8012c3:	29 c2                	sub    %eax,%edx
  8012c5:	89 d0                	mov    %edx,%eax
  8012c7:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012ca:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012ce:	75 bb                	jne    80128b <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012d0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012d7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012da:	48                   	dec    %eax
  8012db:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012de:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012e2:	74 3d                	je     801321 <ltostr+0xc3>
		start = 1 ;
  8012e4:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012eb:	eb 34                	jmp    801321 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012ed:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f3:	01 d0                	add    %edx,%eax
  8012f5:	8a 00                	mov    (%eax),%al
  8012f7:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012fa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801300:	01 c2                	add    %eax,%edx
  801302:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801305:	8b 45 0c             	mov    0xc(%ebp),%eax
  801308:	01 c8                	add    %ecx,%eax
  80130a:	8a 00                	mov    (%eax),%al
  80130c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80130e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801311:	8b 45 0c             	mov    0xc(%ebp),%eax
  801314:	01 c2                	add    %eax,%edx
  801316:	8a 45 eb             	mov    -0x15(%ebp),%al
  801319:	88 02                	mov    %al,(%edx)
		start++ ;
  80131b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80131e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801321:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801324:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801327:	7c c4                	jl     8012ed <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801329:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80132c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132f:	01 d0                	add    %edx,%eax
  801331:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801334:	90                   	nop
  801335:	c9                   	leave  
  801336:	c3                   	ret    

00801337 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801337:	55                   	push   %ebp
  801338:	89 e5                	mov    %esp,%ebp
  80133a:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80133d:	ff 75 08             	pushl  0x8(%ebp)
  801340:	e8 c4 f9 ff ff       	call   800d09 <strlen>
  801345:	83 c4 04             	add    $0x4,%esp
  801348:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80134b:	ff 75 0c             	pushl  0xc(%ebp)
  80134e:	e8 b6 f9 ff ff       	call   800d09 <strlen>
  801353:	83 c4 04             	add    $0x4,%esp
  801356:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801359:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801360:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801367:	eb 17                	jmp    801380 <strcconcat+0x49>
		final[s] = str1[s] ;
  801369:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80136c:	8b 45 10             	mov    0x10(%ebp),%eax
  80136f:	01 c2                	add    %eax,%edx
  801371:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801374:	8b 45 08             	mov    0x8(%ebp),%eax
  801377:	01 c8                	add    %ecx,%eax
  801379:	8a 00                	mov    (%eax),%al
  80137b:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80137d:	ff 45 fc             	incl   -0x4(%ebp)
  801380:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801383:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801386:	7c e1                	jl     801369 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801388:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80138f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801396:	eb 1f                	jmp    8013b7 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801398:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80139b:	8d 50 01             	lea    0x1(%eax),%edx
  80139e:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013a1:	89 c2                	mov    %eax,%edx
  8013a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8013a6:	01 c2                	add    %eax,%edx
  8013a8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ae:	01 c8                	add    %ecx,%eax
  8013b0:	8a 00                	mov    (%eax),%al
  8013b2:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013b4:	ff 45 f8             	incl   -0x8(%ebp)
  8013b7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013ba:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013bd:	7c d9                	jl     801398 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013bf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8013c5:	01 d0                	add    %edx,%eax
  8013c7:	c6 00 00             	movb   $0x0,(%eax)
}
  8013ca:	90                   	nop
  8013cb:	c9                   	leave  
  8013cc:	c3                   	ret    

008013cd <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013cd:	55                   	push   %ebp
  8013ce:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8013d3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013d9:	8b 45 14             	mov    0x14(%ebp),%eax
  8013dc:	8b 00                	mov    (%eax),%eax
  8013de:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8013e8:	01 d0                	add    %edx,%eax
  8013ea:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013f0:	eb 0c                	jmp    8013fe <strsplit+0x31>
			*string++ = 0;
  8013f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f5:	8d 50 01             	lea    0x1(%eax),%edx
  8013f8:	89 55 08             	mov    %edx,0x8(%ebp)
  8013fb:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801401:	8a 00                	mov    (%eax),%al
  801403:	84 c0                	test   %al,%al
  801405:	74 18                	je     80141f <strsplit+0x52>
  801407:	8b 45 08             	mov    0x8(%ebp),%eax
  80140a:	8a 00                	mov    (%eax),%al
  80140c:	0f be c0             	movsbl %al,%eax
  80140f:	50                   	push   %eax
  801410:	ff 75 0c             	pushl  0xc(%ebp)
  801413:	e8 83 fa ff ff       	call   800e9b <strchr>
  801418:	83 c4 08             	add    $0x8,%esp
  80141b:	85 c0                	test   %eax,%eax
  80141d:	75 d3                	jne    8013f2 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80141f:	8b 45 08             	mov    0x8(%ebp),%eax
  801422:	8a 00                	mov    (%eax),%al
  801424:	84 c0                	test   %al,%al
  801426:	74 5a                	je     801482 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801428:	8b 45 14             	mov    0x14(%ebp),%eax
  80142b:	8b 00                	mov    (%eax),%eax
  80142d:	83 f8 0f             	cmp    $0xf,%eax
  801430:	75 07                	jne    801439 <strsplit+0x6c>
		{
			return 0;
  801432:	b8 00 00 00 00       	mov    $0x0,%eax
  801437:	eb 66                	jmp    80149f <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801439:	8b 45 14             	mov    0x14(%ebp),%eax
  80143c:	8b 00                	mov    (%eax),%eax
  80143e:	8d 48 01             	lea    0x1(%eax),%ecx
  801441:	8b 55 14             	mov    0x14(%ebp),%edx
  801444:	89 0a                	mov    %ecx,(%edx)
  801446:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80144d:	8b 45 10             	mov    0x10(%ebp),%eax
  801450:	01 c2                	add    %eax,%edx
  801452:	8b 45 08             	mov    0x8(%ebp),%eax
  801455:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801457:	eb 03                	jmp    80145c <strsplit+0x8f>
			string++;
  801459:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80145c:	8b 45 08             	mov    0x8(%ebp),%eax
  80145f:	8a 00                	mov    (%eax),%al
  801461:	84 c0                	test   %al,%al
  801463:	74 8b                	je     8013f0 <strsplit+0x23>
  801465:	8b 45 08             	mov    0x8(%ebp),%eax
  801468:	8a 00                	mov    (%eax),%al
  80146a:	0f be c0             	movsbl %al,%eax
  80146d:	50                   	push   %eax
  80146e:	ff 75 0c             	pushl  0xc(%ebp)
  801471:	e8 25 fa ff ff       	call   800e9b <strchr>
  801476:	83 c4 08             	add    $0x8,%esp
  801479:	85 c0                	test   %eax,%eax
  80147b:	74 dc                	je     801459 <strsplit+0x8c>
			string++;
	}
  80147d:	e9 6e ff ff ff       	jmp    8013f0 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801482:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801483:	8b 45 14             	mov    0x14(%ebp),%eax
  801486:	8b 00                	mov    (%eax),%eax
  801488:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80148f:	8b 45 10             	mov    0x10(%ebp),%eax
  801492:	01 d0                	add    %edx,%eax
  801494:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80149a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80149f:	c9                   	leave  
  8014a0:	c3                   	ret    

008014a1 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014a1:	55                   	push   %ebp
  8014a2:	89 e5                	mov    %esp,%ebp
  8014a4:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014aa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014ad:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014b4:	eb 4a                	jmp    801500 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014b6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bc:	01 c2                	add    %eax,%edx
  8014be:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c4:	01 c8                	add    %ecx,%eax
  8014c6:	8a 00                	mov    (%eax),%al
  8014c8:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014ca:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d0:	01 d0                	add    %edx,%eax
  8014d2:	8a 00                	mov    (%eax),%al
  8014d4:	3c 40                	cmp    $0x40,%al
  8014d6:	7e 25                	jle    8014fd <str2lower+0x5c>
  8014d8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014de:	01 d0                	add    %edx,%eax
  8014e0:	8a 00                	mov    (%eax),%al
  8014e2:	3c 5a                	cmp    $0x5a,%al
  8014e4:	7f 17                	jg     8014fd <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014e6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ec:	01 d0                	add    %edx,%eax
  8014ee:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014f1:	8b 55 08             	mov    0x8(%ebp),%edx
  8014f4:	01 ca                	add    %ecx,%edx
  8014f6:	8a 12                	mov    (%edx),%dl
  8014f8:	83 c2 20             	add    $0x20,%edx
  8014fb:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014fd:	ff 45 fc             	incl   -0x4(%ebp)
  801500:	ff 75 0c             	pushl  0xc(%ebp)
  801503:	e8 01 f8 ff ff       	call   800d09 <strlen>
  801508:	83 c4 04             	add    $0x4,%esp
  80150b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80150e:	7f a6                	jg     8014b6 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801510:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801513:	c9                   	leave  
  801514:	c3                   	ret    

00801515 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801515:	55                   	push   %ebp
  801516:	89 e5                	mov    %esp,%ebp
  801518:	57                   	push   %edi
  801519:	56                   	push   %esi
  80151a:	53                   	push   %ebx
  80151b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80151e:	8b 45 08             	mov    0x8(%ebp),%eax
  801521:	8b 55 0c             	mov    0xc(%ebp),%edx
  801524:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801527:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80152a:	8b 7d 18             	mov    0x18(%ebp),%edi
  80152d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801530:	cd 30                	int    $0x30
  801532:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801535:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801538:	83 c4 10             	add    $0x10,%esp
  80153b:	5b                   	pop    %ebx
  80153c:	5e                   	pop    %esi
  80153d:	5f                   	pop    %edi
  80153e:	5d                   	pop    %ebp
  80153f:	c3                   	ret    

00801540 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801540:	55                   	push   %ebp
  801541:	89 e5                	mov    %esp,%ebp
  801543:	83 ec 04             	sub    $0x4,%esp
  801546:	8b 45 10             	mov    0x10(%ebp),%eax
  801549:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80154c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80154f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801553:	8b 45 08             	mov    0x8(%ebp),%eax
  801556:	6a 00                	push   $0x0
  801558:	51                   	push   %ecx
  801559:	52                   	push   %edx
  80155a:	ff 75 0c             	pushl  0xc(%ebp)
  80155d:	50                   	push   %eax
  80155e:	6a 00                	push   $0x0
  801560:	e8 b0 ff ff ff       	call   801515 <syscall>
  801565:	83 c4 18             	add    $0x18,%esp
}
  801568:	90                   	nop
  801569:	c9                   	leave  
  80156a:	c3                   	ret    

0080156b <sys_cgetc>:

int
sys_cgetc(void)
{
  80156b:	55                   	push   %ebp
  80156c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80156e:	6a 00                	push   $0x0
  801570:	6a 00                	push   $0x0
  801572:	6a 00                	push   $0x0
  801574:	6a 00                	push   $0x0
  801576:	6a 00                	push   $0x0
  801578:	6a 02                	push   $0x2
  80157a:	e8 96 ff ff ff       	call   801515 <syscall>
  80157f:	83 c4 18             	add    $0x18,%esp
}
  801582:	c9                   	leave  
  801583:	c3                   	ret    

00801584 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801584:	55                   	push   %ebp
  801585:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801587:	6a 00                	push   $0x0
  801589:	6a 00                	push   $0x0
  80158b:	6a 00                	push   $0x0
  80158d:	6a 00                	push   $0x0
  80158f:	6a 00                	push   $0x0
  801591:	6a 03                	push   $0x3
  801593:	e8 7d ff ff ff       	call   801515 <syscall>
  801598:	83 c4 18             	add    $0x18,%esp
}
  80159b:	90                   	nop
  80159c:	c9                   	leave  
  80159d:	c3                   	ret    

0080159e <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80159e:	55                   	push   %ebp
  80159f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015a1:	6a 00                	push   $0x0
  8015a3:	6a 00                	push   $0x0
  8015a5:	6a 00                	push   $0x0
  8015a7:	6a 00                	push   $0x0
  8015a9:	6a 00                	push   $0x0
  8015ab:	6a 04                	push   $0x4
  8015ad:	e8 63 ff ff ff       	call   801515 <syscall>
  8015b2:	83 c4 18             	add    $0x18,%esp
}
  8015b5:	90                   	nop
  8015b6:	c9                   	leave  
  8015b7:	c3                   	ret    

008015b8 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015b8:	55                   	push   %ebp
  8015b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015bb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015be:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c1:	6a 00                	push   $0x0
  8015c3:	6a 00                	push   $0x0
  8015c5:	6a 00                	push   $0x0
  8015c7:	52                   	push   %edx
  8015c8:	50                   	push   %eax
  8015c9:	6a 08                	push   $0x8
  8015cb:	e8 45 ff ff ff       	call   801515 <syscall>
  8015d0:	83 c4 18             	add    $0x18,%esp
}
  8015d3:	c9                   	leave  
  8015d4:	c3                   	ret    

008015d5 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015d5:	55                   	push   %ebp
  8015d6:	89 e5                	mov    %esp,%ebp
  8015d8:	56                   	push   %esi
  8015d9:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015da:	8b 75 18             	mov    0x18(%ebp),%esi
  8015dd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015e0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e9:	56                   	push   %esi
  8015ea:	53                   	push   %ebx
  8015eb:	51                   	push   %ecx
  8015ec:	52                   	push   %edx
  8015ed:	50                   	push   %eax
  8015ee:	6a 09                	push   $0x9
  8015f0:	e8 20 ff ff ff       	call   801515 <syscall>
  8015f5:	83 c4 18             	add    $0x18,%esp
}
  8015f8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8015fb:	5b                   	pop    %ebx
  8015fc:	5e                   	pop    %esi
  8015fd:	5d                   	pop    %ebp
  8015fe:	c3                   	ret    

008015ff <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8015ff:	55                   	push   %ebp
  801600:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801602:	6a 00                	push   $0x0
  801604:	6a 00                	push   $0x0
  801606:	6a 00                	push   $0x0
  801608:	6a 00                	push   $0x0
  80160a:	ff 75 08             	pushl  0x8(%ebp)
  80160d:	6a 0a                	push   $0xa
  80160f:	e8 01 ff ff ff       	call   801515 <syscall>
  801614:	83 c4 18             	add    $0x18,%esp
}
  801617:	c9                   	leave  
  801618:	c3                   	ret    

00801619 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801619:	55                   	push   %ebp
  80161a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80161c:	6a 00                	push   $0x0
  80161e:	6a 00                	push   $0x0
  801620:	6a 00                	push   $0x0
  801622:	ff 75 0c             	pushl  0xc(%ebp)
  801625:	ff 75 08             	pushl  0x8(%ebp)
  801628:	6a 0b                	push   $0xb
  80162a:	e8 e6 fe ff ff       	call   801515 <syscall>
  80162f:	83 c4 18             	add    $0x18,%esp
}
  801632:	c9                   	leave  
  801633:	c3                   	ret    

00801634 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801634:	55                   	push   %ebp
  801635:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801637:	6a 00                	push   $0x0
  801639:	6a 00                	push   $0x0
  80163b:	6a 00                	push   $0x0
  80163d:	6a 00                	push   $0x0
  80163f:	6a 00                	push   $0x0
  801641:	6a 0c                	push   $0xc
  801643:	e8 cd fe ff ff       	call   801515 <syscall>
  801648:	83 c4 18             	add    $0x18,%esp
}
  80164b:	c9                   	leave  
  80164c:	c3                   	ret    

0080164d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80164d:	55                   	push   %ebp
  80164e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801650:	6a 00                	push   $0x0
  801652:	6a 00                	push   $0x0
  801654:	6a 00                	push   $0x0
  801656:	6a 00                	push   $0x0
  801658:	6a 00                	push   $0x0
  80165a:	6a 0d                	push   $0xd
  80165c:	e8 b4 fe ff ff       	call   801515 <syscall>
  801661:	83 c4 18             	add    $0x18,%esp
}
  801664:	c9                   	leave  
  801665:	c3                   	ret    

00801666 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801666:	55                   	push   %ebp
  801667:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801669:	6a 00                	push   $0x0
  80166b:	6a 00                	push   $0x0
  80166d:	6a 00                	push   $0x0
  80166f:	6a 00                	push   $0x0
  801671:	6a 00                	push   $0x0
  801673:	6a 0e                	push   $0xe
  801675:	e8 9b fe ff ff       	call   801515 <syscall>
  80167a:	83 c4 18             	add    $0x18,%esp
}
  80167d:	c9                   	leave  
  80167e:	c3                   	ret    

0080167f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80167f:	55                   	push   %ebp
  801680:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801682:	6a 00                	push   $0x0
  801684:	6a 00                	push   $0x0
  801686:	6a 00                	push   $0x0
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	6a 0f                	push   $0xf
  80168e:	e8 82 fe ff ff       	call   801515 <syscall>
  801693:	83 c4 18             	add    $0x18,%esp
}
  801696:	c9                   	leave  
  801697:	c3                   	ret    

00801698 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801698:	55                   	push   %ebp
  801699:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80169b:	6a 00                	push   $0x0
  80169d:	6a 00                	push   $0x0
  80169f:	6a 00                	push   $0x0
  8016a1:	6a 00                	push   $0x0
  8016a3:	ff 75 08             	pushl  0x8(%ebp)
  8016a6:	6a 10                	push   $0x10
  8016a8:	e8 68 fe ff ff       	call   801515 <syscall>
  8016ad:	83 c4 18             	add    $0x18,%esp
}
  8016b0:	c9                   	leave  
  8016b1:	c3                   	ret    

008016b2 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016b2:	55                   	push   %ebp
  8016b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016b5:	6a 00                	push   $0x0
  8016b7:	6a 00                	push   $0x0
  8016b9:	6a 00                	push   $0x0
  8016bb:	6a 00                	push   $0x0
  8016bd:	6a 00                	push   $0x0
  8016bf:	6a 11                	push   $0x11
  8016c1:	e8 4f fe ff ff       	call   801515 <syscall>
  8016c6:	83 c4 18             	add    $0x18,%esp
}
  8016c9:	90                   	nop
  8016ca:	c9                   	leave  
  8016cb:	c3                   	ret    

008016cc <sys_cputc>:

void
sys_cputc(const char c)
{
  8016cc:	55                   	push   %ebp
  8016cd:	89 e5                	mov    %esp,%ebp
  8016cf:	83 ec 04             	sub    $0x4,%esp
  8016d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8016d8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016dc:	6a 00                	push   $0x0
  8016de:	6a 00                	push   $0x0
  8016e0:	6a 00                	push   $0x0
  8016e2:	6a 00                	push   $0x0
  8016e4:	50                   	push   %eax
  8016e5:	6a 01                	push   $0x1
  8016e7:	e8 29 fe ff ff       	call   801515 <syscall>
  8016ec:	83 c4 18             	add    $0x18,%esp
}
  8016ef:	90                   	nop
  8016f0:	c9                   	leave  
  8016f1:	c3                   	ret    

008016f2 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8016f2:	55                   	push   %ebp
  8016f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8016f5:	6a 00                	push   $0x0
  8016f7:	6a 00                	push   $0x0
  8016f9:	6a 00                	push   $0x0
  8016fb:	6a 00                	push   $0x0
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 14                	push   $0x14
  801701:	e8 0f fe ff ff       	call   801515 <syscall>
  801706:	83 c4 18             	add    $0x18,%esp
}
  801709:	90                   	nop
  80170a:	c9                   	leave  
  80170b:	c3                   	ret    

0080170c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80170c:	55                   	push   %ebp
  80170d:	89 e5                	mov    %esp,%ebp
  80170f:	83 ec 04             	sub    $0x4,%esp
  801712:	8b 45 10             	mov    0x10(%ebp),%eax
  801715:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801718:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80171b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80171f:	8b 45 08             	mov    0x8(%ebp),%eax
  801722:	6a 00                	push   $0x0
  801724:	51                   	push   %ecx
  801725:	52                   	push   %edx
  801726:	ff 75 0c             	pushl  0xc(%ebp)
  801729:	50                   	push   %eax
  80172a:	6a 15                	push   $0x15
  80172c:	e8 e4 fd ff ff       	call   801515 <syscall>
  801731:	83 c4 18             	add    $0x18,%esp
}
  801734:	c9                   	leave  
  801735:	c3                   	ret    

00801736 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801736:	55                   	push   %ebp
  801737:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801739:	8b 55 10             	mov    0x10(%ebp),%edx
  80173c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80173f:	6a 00                	push   $0x0
  801741:	6a 00                	push   $0x0
  801743:	52                   	push   %edx
  801744:	50                   	push   %eax
  801745:	ff 75 08             	pushl  0x8(%ebp)
  801748:	6a 16                	push   $0x16
  80174a:	e8 c6 fd ff ff       	call   801515 <syscall>
  80174f:	83 c4 18             	add    $0x18,%esp
}
  801752:	c9                   	leave  
  801753:	c3                   	ret    

00801754 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801754:	55                   	push   %ebp
  801755:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801757:	8b 55 0c             	mov    0xc(%ebp),%edx
  80175a:	8b 45 08             	mov    0x8(%ebp),%eax
  80175d:	6a 00                	push   $0x0
  80175f:	6a 00                	push   $0x0
  801761:	6a 00                	push   $0x0
  801763:	52                   	push   %edx
  801764:	50                   	push   %eax
  801765:	6a 17                	push   $0x17
  801767:	e8 a9 fd ff ff       	call   801515 <syscall>
  80176c:	83 c4 18             	add    $0x18,%esp
}
  80176f:	c9                   	leave  
  801770:	c3                   	ret    

00801771 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801771:	55                   	push   %ebp
  801772:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801774:	8b 55 0c             	mov    0xc(%ebp),%edx
  801777:	8b 45 08             	mov    0x8(%ebp),%eax
  80177a:	6a 00                	push   $0x0
  80177c:	6a 00                	push   $0x0
  80177e:	6a 00                	push   $0x0
  801780:	52                   	push   %edx
  801781:	50                   	push   %eax
  801782:	6a 18                	push   $0x18
  801784:	e8 8c fd ff ff       	call   801515 <syscall>
  801789:	83 c4 18             	add    $0x18,%esp
}
  80178c:	c9                   	leave  
  80178d:	c3                   	ret    

0080178e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80178e:	55                   	push   %ebp
  80178f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801791:	8b 45 08             	mov    0x8(%ebp),%eax
  801794:	6a 00                	push   $0x0
  801796:	ff 75 14             	pushl  0x14(%ebp)
  801799:	ff 75 10             	pushl  0x10(%ebp)
  80179c:	ff 75 0c             	pushl  0xc(%ebp)
  80179f:	50                   	push   %eax
  8017a0:	6a 19                	push   $0x19
  8017a2:	e8 6e fd ff ff       	call   801515 <syscall>
  8017a7:	83 c4 18             	add    $0x18,%esp
}
  8017aa:	c9                   	leave  
  8017ab:	c3                   	ret    

008017ac <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017ac:	55                   	push   %ebp
  8017ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017af:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b2:	6a 00                	push   $0x0
  8017b4:	6a 00                	push   $0x0
  8017b6:	6a 00                	push   $0x0
  8017b8:	6a 00                	push   $0x0
  8017ba:	50                   	push   %eax
  8017bb:	6a 1a                	push   $0x1a
  8017bd:	e8 53 fd ff ff       	call   801515 <syscall>
  8017c2:	83 c4 18             	add    $0x18,%esp
}
  8017c5:	90                   	nop
  8017c6:	c9                   	leave  
  8017c7:	c3                   	ret    

008017c8 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017c8:	55                   	push   %ebp
  8017c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ce:	6a 00                	push   $0x0
  8017d0:	6a 00                	push   $0x0
  8017d2:	6a 00                	push   $0x0
  8017d4:	6a 00                	push   $0x0
  8017d6:	50                   	push   %eax
  8017d7:	6a 1b                	push   $0x1b
  8017d9:	e8 37 fd ff ff       	call   801515 <syscall>
  8017de:	83 c4 18             	add    $0x18,%esp
}
  8017e1:	c9                   	leave  
  8017e2:	c3                   	ret    

008017e3 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017e3:	55                   	push   %ebp
  8017e4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017e6:	6a 00                	push   $0x0
  8017e8:	6a 00                	push   $0x0
  8017ea:	6a 00                	push   $0x0
  8017ec:	6a 00                	push   $0x0
  8017ee:	6a 00                	push   $0x0
  8017f0:	6a 05                	push   $0x5
  8017f2:	e8 1e fd ff ff       	call   801515 <syscall>
  8017f7:	83 c4 18             	add    $0x18,%esp
}
  8017fa:	c9                   	leave  
  8017fb:	c3                   	ret    

008017fc <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8017fc:	55                   	push   %ebp
  8017fd:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8017ff:	6a 00                	push   $0x0
  801801:	6a 00                	push   $0x0
  801803:	6a 00                	push   $0x0
  801805:	6a 00                	push   $0x0
  801807:	6a 00                	push   $0x0
  801809:	6a 06                	push   $0x6
  80180b:	e8 05 fd ff ff       	call   801515 <syscall>
  801810:	83 c4 18             	add    $0x18,%esp
}
  801813:	c9                   	leave  
  801814:	c3                   	ret    

00801815 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801815:	55                   	push   %ebp
  801816:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801818:	6a 00                	push   $0x0
  80181a:	6a 00                	push   $0x0
  80181c:	6a 00                	push   $0x0
  80181e:	6a 00                	push   $0x0
  801820:	6a 00                	push   $0x0
  801822:	6a 07                	push   $0x7
  801824:	e8 ec fc ff ff       	call   801515 <syscall>
  801829:	83 c4 18             	add    $0x18,%esp
}
  80182c:	c9                   	leave  
  80182d:	c3                   	ret    

0080182e <sys_exit_env>:


void sys_exit_env(void)
{
  80182e:	55                   	push   %ebp
  80182f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801831:	6a 00                	push   $0x0
  801833:	6a 00                	push   $0x0
  801835:	6a 00                	push   $0x0
  801837:	6a 00                	push   $0x0
  801839:	6a 00                	push   $0x0
  80183b:	6a 1c                	push   $0x1c
  80183d:	e8 d3 fc ff ff       	call   801515 <syscall>
  801842:	83 c4 18             	add    $0x18,%esp
}
  801845:	90                   	nop
  801846:	c9                   	leave  
  801847:	c3                   	ret    

00801848 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801848:	55                   	push   %ebp
  801849:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80184b:	6a 00                	push   $0x0
  80184d:	6a 00                	push   $0x0
  80184f:	ff 75 10             	pushl  0x10(%ebp)
  801852:	ff 75 0c             	pushl  0xc(%ebp)
  801855:	ff 75 08             	pushl  0x8(%ebp)
  801858:	6a 13                	push   $0x13
  80185a:	e8 b6 fc ff ff       	call   801515 <syscall>
  80185f:	83 c4 18             	add    $0x18,%esp
	return ;
  801862:	90                   	nop
}
  801863:	c9                   	leave  
  801864:	c3                   	ret    

00801865 <sys_rcr2>:
uint32 sys_rcr2()
{
  801865:	55                   	push   %ebp
  801866:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801868:	6a 00                	push   $0x0
  80186a:	6a 00                	push   $0x0
  80186c:	6a 00                	push   $0x0
  80186e:	6a 00                	push   $0x0
  801870:	6a 00                	push   $0x0
  801872:	6a 1e                	push   $0x1e
  801874:	e8 9c fc ff ff       	call   801515 <syscall>
  801879:	83 c4 18             	add    $0x18,%esp
}
  80187c:	c9                   	leave  
  80187d:	c3                   	ret    

0080187e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80187e:	55                   	push   %ebp
  80187f:	89 e5                	mov    %esp,%ebp
  801881:	83 ec 04             	sub    $0x4,%esp
  801884:	8b 45 08             	mov    0x8(%ebp),%eax
  801887:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80188a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80188e:	6a 00                	push   $0x0
  801890:	6a 00                	push   $0x0
  801892:	6a 00                	push   $0x0
  801894:	6a 00                	push   $0x0
  801896:	50                   	push   %eax
  801897:	6a 1f                	push   $0x1f
  801899:	e8 77 fc ff ff       	call   801515 <syscall>
  80189e:	83 c4 18             	add    $0x18,%esp
	return ;
  8018a1:	90                   	nop
}
  8018a2:	c9                   	leave  
  8018a3:	c3                   	ret    

008018a4 <rsttst>:
void rsttst()
{
  8018a4:	55                   	push   %ebp
  8018a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018a7:	6a 00                	push   $0x0
  8018a9:	6a 00                	push   $0x0
  8018ab:	6a 00                	push   $0x0
  8018ad:	6a 00                	push   $0x0
  8018af:	6a 00                	push   $0x0
  8018b1:	6a 21                	push   $0x21
  8018b3:	e8 5d fc ff ff       	call   801515 <syscall>
  8018b8:	83 c4 18             	add    $0x18,%esp
	return ;
  8018bb:	90                   	nop
}
  8018bc:	c9                   	leave  
  8018bd:	c3                   	ret    

008018be <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018be:	55                   	push   %ebp
  8018bf:	89 e5                	mov    %esp,%ebp
  8018c1:	83 ec 04             	sub    $0x4,%esp
  8018c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8018c7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018ca:	8b 55 18             	mov    0x18(%ebp),%edx
  8018cd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018d1:	52                   	push   %edx
  8018d2:	50                   	push   %eax
  8018d3:	ff 75 10             	pushl  0x10(%ebp)
  8018d6:	ff 75 0c             	pushl  0xc(%ebp)
  8018d9:	ff 75 08             	pushl  0x8(%ebp)
  8018dc:	6a 20                	push   $0x20
  8018de:	e8 32 fc ff ff       	call   801515 <syscall>
  8018e3:	83 c4 18             	add    $0x18,%esp
	return ;
  8018e6:	90                   	nop
}
  8018e7:	c9                   	leave  
  8018e8:	c3                   	ret    

008018e9 <chktst>:
void chktst(uint32 n)
{
  8018e9:	55                   	push   %ebp
  8018ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018ec:	6a 00                	push   $0x0
  8018ee:	6a 00                	push   $0x0
  8018f0:	6a 00                	push   $0x0
  8018f2:	6a 00                	push   $0x0
  8018f4:	ff 75 08             	pushl  0x8(%ebp)
  8018f7:	6a 22                	push   $0x22
  8018f9:	e8 17 fc ff ff       	call   801515 <syscall>
  8018fe:	83 c4 18             	add    $0x18,%esp
	return ;
  801901:	90                   	nop
}
  801902:	c9                   	leave  
  801903:	c3                   	ret    

00801904 <inctst>:

void inctst()
{
  801904:	55                   	push   %ebp
  801905:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801907:	6a 00                	push   $0x0
  801909:	6a 00                	push   $0x0
  80190b:	6a 00                	push   $0x0
  80190d:	6a 00                	push   $0x0
  80190f:	6a 00                	push   $0x0
  801911:	6a 23                	push   $0x23
  801913:	e8 fd fb ff ff       	call   801515 <syscall>
  801918:	83 c4 18             	add    $0x18,%esp
	return ;
  80191b:	90                   	nop
}
  80191c:	c9                   	leave  
  80191d:	c3                   	ret    

0080191e <gettst>:
uint32 gettst()
{
  80191e:	55                   	push   %ebp
  80191f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801921:	6a 00                	push   $0x0
  801923:	6a 00                	push   $0x0
  801925:	6a 00                	push   $0x0
  801927:	6a 00                	push   $0x0
  801929:	6a 00                	push   $0x0
  80192b:	6a 24                	push   $0x24
  80192d:	e8 e3 fb ff ff       	call   801515 <syscall>
  801932:	83 c4 18             	add    $0x18,%esp
}
  801935:	c9                   	leave  
  801936:	c3                   	ret    

00801937 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801937:	55                   	push   %ebp
  801938:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80193a:	6a 00                	push   $0x0
  80193c:	6a 00                	push   $0x0
  80193e:	6a 00                	push   $0x0
  801940:	6a 00                	push   $0x0
  801942:	6a 00                	push   $0x0
  801944:	6a 25                	push   $0x25
  801946:	e8 ca fb ff ff       	call   801515 <syscall>
  80194b:	83 c4 18             	add    $0x18,%esp
  80194e:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801953:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801958:	c9                   	leave  
  801959:	c3                   	ret    

0080195a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80195a:	55                   	push   %ebp
  80195b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80195d:	8b 45 08             	mov    0x8(%ebp),%eax
  801960:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801965:	6a 00                	push   $0x0
  801967:	6a 00                	push   $0x0
  801969:	6a 00                	push   $0x0
  80196b:	6a 00                	push   $0x0
  80196d:	ff 75 08             	pushl  0x8(%ebp)
  801970:	6a 26                	push   $0x26
  801972:	e8 9e fb ff ff       	call   801515 <syscall>
  801977:	83 c4 18             	add    $0x18,%esp
	return ;
  80197a:	90                   	nop
}
  80197b:	c9                   	leave  
  80197c:	c3                   	ret    

0080197d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80197d:	55                   	push   %ebp
  80197e:	89 e5                	mov    %esp,%ebp
  801980:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801981:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801984:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801987:	8b 55 0c             	mov    0xc(%ebp),%edx
  80198a:	8b 45 08             	mov    0x8(%ebp),%eax
  80198d:	6a 00                	push   $0x0
  80198f:	53                   	push   %ebx
  801990:	51                   	push   %ecx
  801991:	52                   	push   %edx
  801992:	50                   	push   %eax
  801993:	6a 27                	push   $0x27
  801995:	e8 7b fb ff ff       	call   801515 <syscall>
  80199a:	83 c4 18             	add    $0x18,%esp
}
  80199d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019a0:	c9                   	leave  
  8019a1:	c3                   	ret    

008019a2 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019a2:	55                   	push   %ebp
  8019a3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ab:	6a 00                	push   $0x0
  8019ad:	6a 00                	push   $0x0
  8019af:	6a 00                	push   $0x0
  8019b1:	52                   	push   %edx
  8019b2:	50                   	push   %eax
  8019b3:	6a 28                	push   $0x28
  8019b5:	e8 5b fb ff ff       	call   801515 <syscall>
  8019ba:	83 c4 18             	add    $0x18,%esp
}
  8019bd:	c9                   	leave  
  8019be:	c3                   	ret    

008019bf <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019bf:	55                   	push   %ebp
  8019c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019c2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019cb:	6a 00                	push   $0x0
  8019cd:	51                   	push   %ecx
  8019ce:	ff 75 10             	pushl  0x10(%ebp)
  8019d1:	52                   	push   %edx
  8019d2:	50                   	push   %eax
  8019d3:	6a 29                	push   $0x29
  8019d5:	e8 3b fb ff ff       	call   801515 <syscall>
  8019da:	83 c4 18             	add    $0x18,%esp
}
  8019dd:	c9                   	leave  
  8019de:	c3                   	ret    

008019df <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8019df:	55                   	push   %ebp
  8019e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019e2:	6a 00                	push   $0x0
  8019e4:	6a 00                	push   $0x0
  8019e6:	ff 75 10             	pushl  0x10(%ebp)
  8019e9:	ff 75 0c             	pushl  0xc(%ebp)
  8019ec:	ff 75 08             	pushl  0x8(%ebp)
  8019ef:	6a 12                	push   $0x12
  8019f1:	e8 1f fb ff ff       	call   801515 <syscall>
  8019f6:	83 c4 18             	add    $0x18,%esp
	return ;
  8019f9:	90                   	nop
}
  8019fa:	c9                   	leave  
  8019fb:	c3                   	ret    

008019fc <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8019fc:	55                   	push   %ebp
  8019fd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8019ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a02:	8b 45 08             	mov    0x8(%ebp),%eax
  801a05:	6a 00                	push   $0x0
  801a07:	6a 00                	push   $0x0
  801a09:	6a 00                	push   $0x0
  801a0b:	52                   	push   %edx
  801a0c:	50                   	push   %eax
  801a0d:	6a 2a                	push   $0x2a
  801a0f:	e8 01 fb ff ff       	call   801515 <syscall>
  801a14:	83 c4 18             	add    $0x18,%esp
	return;
  801a17:	90                   	nop
}
  801a18:	c9                   	leave  
  801a19:	c3                   	ret    

00801a1a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a1a:	55                   	push   %ebp
  801a1b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a1d:	6a 00                	push   $0x0
  801a1f:	6a 00                	push   $0x0
  801a21:	6a 00                	push   $0x0
  801a23:	6a 00                	push   $0x0
  801a25:	6a 00                	push   $0x0
  801a27:	6a 2b                	push   $0x2b
  801a29:	e8 e7 fa ff ff       	call   801515 <syscall>
  801a2e:	83 c4 18             	add    $0x18,%esp
}
  801a31:	c9                   	leave  
  801a32:	c3                   	ret    

00801a33 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a33:	55                   	push   %ebp
  801a34:	89 e5                	mov    %esp,%ebp
  801a36:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a39:	83 ec 04             	sub    $0x4,%esp
  801a3c:	68 c8 28 80 00       	push   $0x8028c8
  801a41:	68 0a 01 00 00       	push   $0x10a
  801a46:	68 d8 28 80 00       	push   $0x8028d8
  801a4b:	e8 12 e9 ff ff       	call   800362 <_panic>

00801a50 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a50:	55                   	push   %ebp
  801a51:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a53:	6a 00                	push   $0x0
  801a55:	6a 00                	push   $0x0
  801a57:	6a 00                	push   $0x0
  801a59:	ff 75 0c             	pushl  0xc(%ebp)
  801a5c:	ff 75 08             	pushl  0x8(%ebp)
  801a5f:	6a 33                	push   $0x33
  801a61:	e8 af fa ff ff       	call   801515 <syscall>
  801a66:	83 c4 18             	add    $0x18,%esp
	return;
  801a69:	90                   	nop
}
  801a6a:	c9                   	leave  
  801a6b:	c3                   	ret    

00801a6c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a6c:	55                   	push   %ebp
  801a6d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a6f:	6a 00                	push   $0x0
  801a71:	6a 00                	push   $0x0
  801a73:	6a 00                	push   $0x0
  801a75:	ff 75 0c             	pushl  0xc(%ebp)
  801a78:	ff 75 08             	pushl  0x8(%ebp)
  801a7b:	6a 34                	push   $0x34
  801a7d:	e8 93 fa ff ff       	call   801515 <syscall>
  801a82:	83 c4 18             	add    $0x18,%esp
	return ;
  801a85:	90                   	nop
}
  801a86:	c9                   	leave  
  801a87:	c3                   	ret    

00801a88 <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  801a88:	55                   	push   %ebp
  801a89:	89 e5                	mov    %esp,%ebp
  801a8b:	83 ec 14             	sub    $0x14,%esp
  801a8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a91:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  801a95:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a99:	75 07                	jne    801aa2 <ipc_create_data_message+0x1a>
  801a9b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801aa0:	eb 68                	jmp    801b0a <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  801aa2:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  801aa8:	76 07                	jbe    801ab1 <ipc_create_data_message+0x29>
  801aaa:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801aaf:	eb 59                	jmp    801b0a <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  801ab1:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  801ab6:	74 0d                	je     801ac5 <ipc_create_data_message+0x3d>
  801ab8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801abc:	75 07                	jne    801ac5 <ipc_create_data_message+0x3d>
  801abe:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801ac3:	eb 45                	jmp    801b0a <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  801ac5:	8b 45 10             	mov    0x10(%ebp),%eax
  801ac8:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  801acc:	8b 55 10             	mov    0x10(%ebp),%edx
  801acf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ad2:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  801ad9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801ae0:	eb 1a                	jmp    801afc <ipc_create_data_message+0x74>
  801ae2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae8:	01 d0                	add    %edx,%eax
  801aea:	8a 00                	mov    (%eax),%al
  801aec:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801aef:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801af2:	01 ca                	add    %ecx,%edx
  801af4:	83 c2 09             	add    $0x9,%edx
  801af7:	88 02                	mov    %al,(%edx)
  801af9:	ff 45 fc             	incl   -0x4(%ebp)
  801afc:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  801b00:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b03:	7f dd                	jg     801ae2 <ipc_create_data_message+0x5a>
	return 0;
  801b05:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801b0a:	c9                   	leave  
  801b0b:	c3                   	ret    

00801b0c <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  801b0c:	55                   	push   %ebp
  801b0d:	89 e5                	mov    %esp,%ebp
  801b0f:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  801b12:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b16:	75 07                	jne    801b1f <ipc_send+0x13>
  801b18:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b1d:	eb 6b                	jmp    801b8a <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801b1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b22:	8a 40 08             	mov    0x8(%eax),%al
  801b25:	3c 01                	cmp    $0x1,%al
  801b27:	75 17                	jne    801b40 <ipc_send+0x34>
  801b29:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b2c:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801b33:	66 3d 80 00          	cmp    $0x80,%ax
  801b37:	76 07                	jbe    801b40 <ipc_send+0x34>
  801b39:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b3e:	eb 4a                	jmp    801b8a <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  801b40:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b43:	8b 10                	mov    (%eax),%edx
  801b45:	a1 20 30 80 00       	mov    0x803020,%eax
  801b4a:	8b 00                	mov    (%eax),%eax
  801b4c:	39 c2                	cmp    %eax,%edx
  801b4e:	74 07                	je     801b57 <ipc_send+0x4b>
  801b50:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b55:	eb 33                	jmp    801b8a <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  801b57:	83 ec 08             	sub    $0x8,%esp
  801b5a:	ff 75 0c             	pushl  0xc(%ebp)
  801b5d:	ff 75 08             	pushl  0x8(%ebp)
  801b60:	e8 f6 02 00 00       	call   801e5b <sys_ipc_send>
  801b65:	83 c4 10             	add    $0x10,%esp
  801b68:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  801b6b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801b6f:	79 14                	jns    801b85 <ipc_send+0x79>
  801b71:	83 ec 04             	sub    $0x4,%esp
  801b74:	68 e8 28 80 00       	push   $0x8028e8
  801b79:	6a 29                	push   $0x29
  801b7b:	68 f7 28 80 00       	push   $0x8028f7
  801b80:	e8 dd e7 ff ff       	call   800362 <_panic>
	return 0;
  801b85:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801b8a:	c9                   	leave  
  801b8b:	c3                   	ret    

00801b8c <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  801b8c:	55                   	push   %ebp
  801b8d:	89 e5                	mov    %esp,%ebp
  801b8f:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  801b92:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b96:	75 07                	jne    801b9f <ipc_receive+0x13>
  801b98:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b9d:	eb 6d                	jmp    801c0c <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801b9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ba2:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801ba9:	66 3d 80 00          	cmp    $0x80,%ax
  801bad:	76 07                	jbe    801bb6 <ipc_receive+0x2a>
  801baf:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801bb4:	eb 56                	jmp    801c0c <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  801bb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bb9:	8b 50 04             	mov    0x4(%eax),%edx
  801bbc:	a1 20 30 80 00       	mov    0x803020,%eax
  801bc1:	8b 00                	mov    (%eax),%eax
  801bc3:	39 c2                	cmp    %eax,%edx
  801bc5:	74 12                	je     801bd9 <ipc_receive+0x4d>
  801bc7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bca:	8b 40 04             	mov    0x4(%eax),%eax
  801bcd:	83 f8 ff             	cmp    $0xffffffff,%eax
  801bd0:	74 07                	je     801bd9 <ipc_receive+0x4d>
  801bd2:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801bd7:	eb 33                	jmp    801c0c <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  801bd9:	83 ec 08             	sub    $0x8,%esp
  801bdc:	ff 75 0c             	pushl  0xc(%ebp)
  801bdf:	ff 75 08             	pushl  0x8(%ebp)
  801be2:	e8 96 02 00 00       	call   801e7d <sys_ipc_receive>
  801be7:	83 c4 10             	add    $0x10,%esp
  801bea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  801bed:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801bf1:	79 14                	jns    801c07 <ipc_receive+0x7b>
  801bf3:	83 ec 04             	sub    $0x4,%esp
  801bf6:	68 01 29 80 00       	push   $0x802901
  801bfb:	6a 38                	push   $0x38
  801bfd:	68 f7 28 80 00       	push   $0x8028f7
  801c02:	e8 5b e7 ff ff       	call   800362 <_panic>
	return 0;
  801c07:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801c0c:	c9                   	leave  
  801c0d:	c3                   	ret    

00801c0e <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  801c0e:	55                   	push   %ebp
  801c0f:	89 e5                	mov    %esp,%ebp
  801c11:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  801c14:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c18:	74 1a                	je     801c34 <ipc_broadcast+0x26>
  801c1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c1d:	8a 40 08             	mov    0x8(%eax),%al
  801c20:	3c 01                	cmp    $0x1,%al
  801c22:	75 17                	jne    801c3b <ipc_broadcast+0x2d>
  801c24:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c27:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801c2e:	66 3d 80 00          	cmp    $0x80,%ax
  801c32:	76 07                	jbe    801c3b <ipc_broadcast+0x2d>
  801c34:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c39:	eb 53                	jmp    801c8e <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  801c3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c3e:	8b 10                	mov    (%eax),%edx
  801c40:	a1 20 30 80 00       	mov    0x803020,%eax
  801c45:	8b 00                	mov    (%eax),%eax
  801c47:	39 c2                	cmp    %eax,%edx
  801c49:	75 0b                	jne    801c56 <ipc_broadcast+0x48>
  801c4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c4e:	8b 40 04             	mov    0x4(%eax),%eax
  801c51:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c54:	74 07                	je     801c5d <ipc_broadcast+0x4f>
  801c56:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c5b:	eb 31                	jmp    801c8e <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  801c5d:	83 ec 08             	sub    $0x8,%esp
  801c60:	ff 75 0c             	pushl  0xc(%ebp)
  801c63:	ff 75 08             	pushl  0x8(%ebp)
  801c66:	e8 34 02 00 00       	call   801e9f <sys_ipc_broadcast>
  801c6b:	83 c4 10             	add    $0x10,%esp
  801c6e:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  801c71:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801c75:	79 14                	jns    801c8b <ipc_broadcast+0x7d>
  801c77:	83 ec 04             	sub    $0x4,%esp
  801c7a:	68 13 29 80 00       	push   $0x802913
  801c7f:	6a 44                	push   $0x44
  801c81:	68 f7 28 80 00       	push   $0x8028f7
  801c86:	e8 d7 e6 ff ff       	call   800362 <_panic>
    return x;
  801c8b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801c8e:	c9                   	leave  
  801c8f:	c3                   	ret    

00801c90 <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801c90:	55                   	push   %ebp
  801c91:	89 e5                	mov    %esp,%ebp
  801c93:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801c96:	a1 20 30 80 00       	mov    0x803020,%eax
  801c9b:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801ca1:	83 f8 20             	cmp    $0x20,%eax
  801ca4:	75 21                	jne    801cc7 <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801ca6:	a1 20 30 80 00       	mov    0x803020,%eax
  801cab:	8b 00                	mov    (%eax),%eax
  801cad:	83 ec 04             	sub    $0x4,%esp
  801cb0:	50                   	push   %eax
  801cb1:	68 28 29 80 00       	push   $0x802928
  801cb6:	6a 7c                	push   $0x7c
  801cb8:	e8 a0 e9 ff ff       	call   80065d <cprintf_colored>
  801cbd:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801cc0:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801cc5:	eb 21                	jmp    801ce8 <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  801cc7:	83 ec 0c             	sub    $0xc,%esp
  801cca:	ff 75 08             	pushl  0x8(%ebp)
  801ccd:	e8 48 01 00 00       	call   801e1a <sys_ipc_create_mailbox>
  801cd2:	83 c4 10             	add    $0x10,%esp
  801cd5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801cd8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cdc:	79 07                	jns    801ce5 <ipc_create_mailbox+0x55>
  801cde:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ce3:	eb 03                	jmp    801ce8 <ipc_create_mailbox+0x58>
	return ret;
  801ce5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ce8:	c9                   	leave  
  801ce9:	c3                   	ret    

00801cea <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  801cea:	55                   	push   %ebp
  801ceb:	89 e5                	mov    %esp,%ebp
  801ced:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  801cf0:	83 ec 0c             	sub    $0xc,%esp
  801cf3:	ff 75 08             	pushl  0x8(%ebp)
  801cf6:	e8 40 01 00 00       	call   801e3b <sys_ipc_delete_mailbox>
  801cfb:	83 c4 10             	add    $0x10,%esp
  801cfe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801d01:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d05:	79 07                	jns    801d0e <ipc_delete_mailbox+0x24>
  801d07:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d0c:	eb 05                	jmp    801d13 <ipc_delete_mailbox+0x29>
	return 0;
  801d0e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d13:	c9                   	leave  
  801d14:	c3                   	ret    

00801d15 <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  801d15:	55                   	push   %ebp
  801d16:	89 e5                	mov    %esp,%ebp
  801d18:	83 ec 28             	sub    $0x28,%esp
  801d1b:	8b 45 10             	mov    0x10(%ebp),%eax
  801d1e:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  801d21:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  801d25:	75 21                	jne    801d48 <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  801d27:	a1 20 30 80 00       	mov    0x803020,%eax
  801d2c:	8b 00                	mov    (%eax),%eax
  801d2e:	ff 75 0c             	pushl  0xc(%ebp)
  801d31:	50                   	push   %eax
  801d32:	68 5c 29 80 00       	push   $0x80295c
  801d37:	6a 7c                	push   $0x7c
  801d39:	e8 1f e9 ff ff       	call   80065d <cprintf_colored>
  801d3e:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801d41:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d46:	eb 5a                	jmp    801da2 <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801d48:	a1 20 30 80 00       	mov    0x803020,%eax
  801d4d:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801d53:	83 f8 20             	cmp    $0x20,%eax
  801d56:	75 21                	jne    801d79 <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  801d58:	a1 20 30 80 00       	mov    0x803020,%eax
  801d5d:	8b 00                	mov    (%eax),%eax
  801d5f:	83 ec 04             	sub    $0x4,%esp
  801d62:	50                   	push   %eax
  801d63:	68 9c 29 80 00       	push   $0x80299c
  801d68:	6a 7c                	push   $0x7c
  801d6a:	e8 ee e8 ff ff       	call   80065d <cprintf_colored>
  801d6f:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801d72:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d77:	eb 29                	jmp    801da2 <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  801d79:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  801d7d:	83 ec 04             	sub    $0x4,%esp
  801d80:	50                   	push   %eax
  801d81:	ff 75 0c             	pushl  0xc(%ebp)
  801d84:	ff 75 08             	pushl  0x8(%ebp)
  801d87:	e8 43 00 00 00       	call   801dcf <sys_ipc_connect>
  801d8c:	83 c4 10             	add    $0x10,%esp
  801d8f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801d92:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d96:	79 07                	jns    801d9f <ipc_connect+0x8a>
  801d98:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d9d:	eb 03                	jmp    801da2 <ipc_connect+0x8d>
		return ret;
  801d9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801da2:	c9                   	leave  
  801da3:	c3                   	ret    

00801da4 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  801da4:	55                   	push   %ebp
  801da5:	89 e5                	mov    %esp,%ebp
  801da7:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  801daa:	83 ec 0c             	sub    $0xc,%esp
  801dad:	ff 75 08             	pushl  0x8(%ebp)
  801db0:	e8 45 00 00 00       	call   801dfa <sys_ipc_disconnect>
  801db5:	83 c4 10             	add    $0x10,%esp
  801db8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801dbb:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801dbf:	79 07                	jns    801dc8 <ipc_disconnect+0x24>
  801dc1:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801dc6:	eb 05                	jmp    801dcd <ipc_disconnect+0x29>
	return 0;
  801dc8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801dcd:	c9                   	leave  
  801dce:	c3                   	ret    

00801dcf <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  801dcf:	55                   	push   %ebp
  801dd0:	89 e5                	mov    %esp,%ebp
  801dd2:	83 ec 18             	sub    $0x18,%esp
  801dd5:	8b 45 10             	mov    0x10(%ebp),%eax
  801dd8:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  801ddb:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  801ddf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801de2:	83 ec 08             	sub    $0x8,%esp
  801de5:	6a 00                	push   $0x0
  801de7:	6a 00                	push   $0x0
  801de9:	52                   	push   %edx
  801dea:	50                   	push   %eax
  801deb:	ff 75 08             	pushl  0x8(%ebp)
  801dee:	6a 2c                	push   $0x2c
  801df0:	e8 20 f7 ff ff       	call   801515 <syscall>
  801df5:	83 c4 20             	add    $0x20,%esp
}
  801df8:	c9                   	leave  
  801df9:	c3                   	ret    

00801dfa <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  801dfa:	55                   	push   %ebp
  801dfb:	89 e5                	mov    %esp,%ebp
  801dfd:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  801e00:	83 ec 08             	sub    $0x8,%esp
  801e03:	6a 00                	push   $0x0
  801e05:	6a 00                	push   $0x0
  801e07:	6a 00                	push   $0x0
  801e09:	6a 00                	push   $0x0
  801e0b:	ff 75 08             	pushl  0x8(%ebp)
  801e0e:	6a 2d                	push   $0x2d
  801e10:	e8 00 f7 ff ff       	call   801515 <syscall>
  801e15:	83 c4 20             	add    $0x20,%esp
}
  801e18:	c9                   	leave  
  801e19:	c3                   	ret    

00801e1a <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  801e1a:	55                   	push   %ebp
  801e1b:	89 e5                	mov    %esp,%ebp
  801e1d:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  801e20:	8b 45 08             	mov    0x8(%ebp),%eax
  801e23:	83 ec 08             	sub    $0x8,%esp
  801e26:	6a 00                	push   $0x0
  801e28:	6a 00                	push   $0x0
  801e2a:	6a 00                	push   $0x0
  801e2c:	6a 00                	push   $0x0
  801e2e:	50                   	push   %eax
  801e2f:	6a 2e                	push   $0x2e
  801e31:	e8 df f6 ff ff       	call   801515 <syscall>
  801e36:	83 c4 20             	add    $0x20,%esp
}
  801e39:	c9                   	leave  
  801e3a:	c3                   	ret    

00801e3b <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  801e3b:	55                   	push   %ebp
  801e3c:	89 e5                	mov    %esp,%ebp
  801e3e:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  801e41:	83 ec 08             	sub    $0x8,%esp
  801e44:	6a 00                	push   $0x0
  801e46:	6a 00                	push   $0x0
  801e48:	6a 00                	push   $0x0
  801e4a:	6a 00                	push   $0x0
  801e4c:	ff 75 08             	pushl  0x8(%ebp)
  801e4f:	6a 2f                	push   $0x2f
  801e51:	e8 bf f6 ff ff       	call   801515 <syscall>
  801e56:	83 c4 20             	add    $0x20,%esp
}
  801e59:	c9                   	leave  
  801e5a:	c3                   	ret    

00801e5b <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  801e5b:	55                   	push   %ebp
  801e5c:	89 e5                	mov    %esp,%ebp
  801e5e:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  801e61:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e64:	83 ec 08             	sub    $0x8,%esp
  801e67:	6a 00                	push   $0x0
  801e69:	6a 00                	push   $0x0
  801e6b:	6a 00                	push   $0x0
  801e6d:	50                   	push   %eax
  801e6e:	ff 75 08             	pushl  0x8(%ebp)
  801e71:	6a 30                	push   $0x30
  801e73:	e8 9d f6 ff ff       	call   801515 <syscall>
  801e78:	83 c4 20             	add    $0x20,%esp
}
  801e7b:	c9                   	leave  
  801e7c:	c3                   	ret    

00801e7d <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  801e7d:	55                   	push   %ebp
  801e7e:	89 e5                	mov    %esp,%ebp
  801e80:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  801e83:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e86:	83 ec 08             	sub    $0x8,%esp
  801e89:	6a 00                	push   $0x0
  801e8b:	6a 00                	push   $0x0
  801e8d:	6a 00                	push   $0x0
  801e8f:	50                   	push   %eax
  801e90:	ff 75 08             	pushl  0x8(%ebp)
  801e93:	6a 31                	push   $0x31
  801e95:	e8 7b f6 ff ff       	call   801515 <syscall>
  801e9a:	83 c4 20             	add    $0x20,%esp
}
  801e9d:	c9                   	leave  
  801e9e:	c3                   	ret    

00801e9f <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  801e9f:	55                   	push   %ebp
  801ea0:	89 e5                	mov    %esp,%ebp
  801ea2:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  801ea5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ea8:	83 ec 08             	sub    $0x8,%esp
  801eab:	6a 00                	push   $0x0
  801ead:	6a 00                	push   $0x0
  801eaf:	6a 00                	push   $0x0
  801eb1:	50                   	push   %eax
  801eb2:	ff 75 08             	pushl  0x8(%ebp)
  801eb5:	6a 32                	push   $0x32
  801eb7:	e8 59 f6 ff ff       	call   801515 <syscall>
  801ebc:	83 c4 20             	add    $0x20,%esp
}
  801ebf:	c9                   	leave  
  801ec0:	c3                   	ret    
  801ec1:	66 90                	xchg   %ax,%ax
  801ec3:	90                   	nop

00801ec4 <__udivdi3>:
  801ec4:	55                   	push   %ebp
  801ec5:	57                   	push   %edi
  801ec6:	56                   	push   %esi
  801ec7:	53                   	push   %ebx
  801ec8:	83 ec 1c             	sub    $0x1c,%esp
  801ecb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801ecf:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801ed3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801ed7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801edb:	89 ca                	mov    %ecx,%edx
  801edd:	89 f8                	mov    %edi,%eax
  801edf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801ee3:	85 f6                	test   %esi,%esi
  801ee5:	75 2d                	jne    801f14 <__udivdi3+0x50>
  801ee7:	39 cf                	cmp    %ecx,%edi
  801ee9:	77 65                	ja     801f50 <__udivdi3+0x8c>
  801eeb:	89 fd                	mov    %edi,%ebp
  801eed:	85 ff                	test   %edi,%edi
  801eef:	75 0b                	jne    801efc <__udivdi3+0x38>
  801ef1:	b8 01 00 00 00       	mov    $0x1,%eax
  801ef6:	31 d2                	xor    %edx,%edx
  801ef8:	f7 f7                	div    %edi
  801efa:	89 c5                	mov    %eax,%ebp
  801efc:	31 d2                	xor    %edx,%edx
  801efe:	89 c8                	mov    %ecx,%eax
  801f00:	f7 f5                	div    %ebp
  801f02:	89 c1                	mov    %eax,%ecx
  801f04:	89 d8                	mov    %ebx,%eax
  801f06:	f7 f5                	div    %ebp
  801f08:	89 cf                	mov    %ecx,%edi
  801f0a:	89 fa                	mov    %edi,%edx
  801f0c:	83 c4 1c             	add    $0x1c,%esp
  801f0f:	5b                   	pop    %ebx
  801f10:	5e                   	pop    %esi
  801f11:	5f                   	pop    %edi
  801f12:	5d                   	pop    %ebp
  801f13:	c3                   	ret    
  801f14:	39 ce                	cmp    %ecx,%esi
  801f16:	77 28                	ja     801f40 <__udivdi3+0x7c>
  801f18:	0f bd fe             	bsr    %esi,%edi
  801f1b:	83 f7 1f             	xor    $0x1f,%edi
  801f1e:	75 40                	jne    801f60 <__udivdi3+0x9c>
  801f20:	39 ce                	cmp    %ecx,%esi
  801f22:	72 0a                	jb     801f2e <__udivdi3+0x6a>
  801f24:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801f28:	0f 87 9e 00 00 00    	ja     801fcc <__udivdi3+0x108>
  801f2e:	b8 01 00 00 00       	mov    $0x1,%eax
  801f33:	89 fa                	mov    %edi,%edx
  801f35:	83 c4 1c             	add    $0x1c,%esp
  801f38:	5b                   	pop    %ebx
  801f39:	5e                   	pop    %esi
  801f3a:	5f                   	pop    %edi
  801f3b:	5d                   	pop    %ebp
  801f3c:	c3                   	ret    
  801f3d:	8d 76 00             	lea    0x0(%esi),%esi
  801f40:	31 ff                	xor    %edi,%edi
  801f42:	31 c0                	xor    %eax,%eax
  801f44:	89 fa                	mov    %edi,%edx
  801f46:	83 c4 1c             	add    $0x1c,%esp
  801f49:	5b                   	pop    %ebx
  801f4a:	5e                   	pop    %esi
  801f4b:	5f                   	pop    %edi
  801f4c:	5d                   	pop    %ebp
  801f4d:	c3                   	ret    
  801f4e:	66 90                	xchg   %ax,%ax
  801f50:	89 d8                	mov    %ebx,%eax
  801f52:	f7 f7                	div    %edi
  801f54:	31 ff                	xor    %edi,%edi
  801f56:	89 fa                	mov    %edi,%edx
  801f58:	83 c4 1c             	add    $0x1c,%esp
  801f5b:	5b                   	pop    %ebx
  801f5c:	5e                   	pop    %esi
  801f5d:	5f                   	pop    %edi
  801f5e:	5d                   	pop    %ebp
  801f5f:	c3                   	ret    
  801f60:	bd 20 00 00 00       	mov    $0x20,%ebp
  801f65:	89 eb                	mov    %ebp,%ebx
  801f67:	29 fb                	sub    %edi,%ebx
  801f69:	89 f9                	mov    %edi,%ecx
  801f6b:	d3 e6                	shl    %cl,%esi
  801f6d:	89 c5                	mov    %eax,%ebp
  801f6f:	88 d9                	mov    %bl,%cl
  801f71:	d3 ed                	shr    %cl,%ebp
  801f73:	89 e9                	mov    %ebp,%ecx
  801f75:	09 f1                	or     %esi,%ecx
  801f77:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801f7b:	89 f9                	mov    %edi,%ecx
  801f7d:	d3 e0                	shl    %cl,%eax
  801f7f:	89 c5                	mov    %eax,%ebp
  801f81:	89 d6                	mov    %edx,%esi
  801f83:	88 d9                	mov    %bl,%cl
  801f85:	d3 ee                	shr    %cl,%esi
  801f87:	89 f9                	mov    %edi,%ecx
  801f89:	d3 e2                	shl    %cl,%edx
  801f8b:	8b 44 24 08          	mov    0x8(%esp),%eax
  801f8f:	88 d9                	mov    %bl,%cl
  801f91:	d3 e8                	shr    %cl,%eax
  801f93:	09 c2                	or     %eax,%edx
  801f95:	89 d0                	mov    %edx,%eax
  801f97:	89 f2                	mov    %esi,%edx
  801f99:	f7 74 24 0c          	divl   0xc(%esp)
  801f9d:	89 d6                	mov    %edx,%esi
  801f9f:	89 c3                	mov    %eax,%ebx
  801fa1:	f7 e5                	mul    %ebp
  801fa3:	39 d6                	cmp    %edx,%esi
  801fa5:	72 19                	jb     801fc0 <__udivdi3+0xfc>
  801fa7:	74 0b                	je     801fb4 <__udivdi3+0xf0>
  801fa9:	89 d8                	mov    %ebx,%eax
  801fab:	31 ff                	xor    %edi,%edi
  801fad:	e9 58 ff ff ff       	jmp    801f0a <__udivdi3+0x46>
  801fb2:	66 90                	xchg   %ax,%ax
  801fb4:	8b 54 24 08          	mov    0x8(%esp),%edx
  801fb8:	89 f9                	mov    %edi,%ecx
  801fba:	d3 e2                	shl    %cl,%edx
  801fbc:	39 c2                	cmp    %eax,%edx
  801fbe:	73 e9                	jae    801fa9 <__udivdi3+0xe5>
  801fc0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801fc3:	31 ff                	xor    %edi,%edi
  801fc5:	e9 40 ff ff ff       	jmp    801f0a <__udivdi3+0x46>
  801fca:	66 90                	xchg   %ax,%ax
  801fcc:	31 c0                	xor    %eax,%eax
  801fce:	e9 37 ff ff ff       	jmp    801f0a <__udivdi3+0x46>
  801fd3:	90                   	nop

00801fd4 <__umoddi3>:
  801fd4:	55                   	push   %ebp
  801fd5:	57                   	push   %edi
  801fd6:	56                   	push   %esi
  801fd7:	53                   	push   %ebx
  801fd8:	83 ec 1c             	sub    $0x1c,%esp
  801fdb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801fdf:	8b 74 24 34          	mov    0x34(%esp),%esi
  801fe3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801fe7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801feb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801fef:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801ff3:	89 f3                	mov    %esi,%ebx
  801ff5:	89 fa                	mov    %edi,%edx
  801ff7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801ffb:	89 34 24             	mov    %esi,(%esp)
  801ffe:	85 c0                	test   %eax,%eax
  802000:	75 1a                	jne    80201c <__umoddi3+0x48>
  802002:	39 f7                	cmp    %esi,%edi
  802004:	0f 86 a2 00 00 00    	jbe    8020ac <__umoddi3+0xd8>
  80200a:	89 c8                	mov    %ecx,%eax
  80200c:	89 f2                	mov    %esi,%edx
  80200e:	f7 f7                	div    %edi
  802010:	89 d0                	mov    %edx,%eax
  802012:	31 d2                	xor    %edx,%edx
  802014:	83 c4 1c             	add    $0x1c,%esp
  802017:	5b                   	pop    %ebx
  802018:	5e                   	pop    %esi
  802019:	5f                   	pop    %edi
  80201a:	5d                   	pop    %ebp
  80201b:	c3                   	ret    
  80201c:	39 f0                	cmp    %esi,%eax
  80201e:	0f 87 ac 00 00 00    	ja     8020d0 <__umoddi3+0xfc>
  802024:	0f bd e8             	bsr    %eax,%ebp
  802027:	83 f5 1f             	xor    $0x1f,%ebp
  80202a:	0f 84 ac 00 00 00    	je     8020dc <__umoddi3+0x108>
  802030:	bf 20 00 00 00       	mov    $0x20,%edi
  802035:	29 ef                	sub    %ebp,%edi
  802037:	89 fe                	mov    %edi,%esi
  802039:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80203d:	89 e9                	mov    %ebp,%ecx
  80203f:	d3 e0                	shl    %cl,%eax
  802041:	89 d7                	mov    %edx,%edi
  802043:	89 f1                	mov    %esi,%ecx
  802045:	d3 ef                	shr    %cl,%edi
  802047:	09 c7                	or     %eax,%edi
  802049:	89 e9                	mov    %ebp,%ecx
  80204b:	d3 e2                	shl    %cl,%edx
  80204d:	89 14 24             	mov    %edx,(%esp)
  802050:	89 d8                	mov    %ebx,%eax
  802052:	d3 e0                	shl    %cl,%eax
  802054:	89 c2                	mov    %eax,%edx
  802056:	8b 44 24 08          	mov    0x8(%esp),%eax
  80205a:	d3 e0                	shl    %cl,%eax
  80205c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802060:	8b 44 24 08          	mov    0x8(%esp),%eax
  802064:	89 f1                	mov    %esi,%ecx
  802066:	d3 e8                	shr    %cl,%eax
  802068:	09 d0                	or     %edx,%eax
  80206a:	d3 eb                	shr    %cl,%ebx
  80206c:	89 da                	mov    %ebx,%edx
  80206e:	f7 f7                	div    %edi
  802070:	89 d3                	mov    %edx,%ebx
  802072:	f7 24 24             	mull   (%esp)
  802075:	89 c6                	mov    %eax,%esi
  802077:	89 d1                	mov    %edx,%ecx
  802079:	39 d3                	cmp    %edx,%ebx
  80207b:	0f 82 87 00 00 00    	jb     802108 <__umoddi3+0x134>
  802081:	0f 84 91 00 00 00    	je     802118 <__umoddi3+0x144>
  802087:	8b 54 24 04          	mov    0x4(%esp),%edx
  80208b:	29 f2                	sub    %esi,%edx
  80208d:	19 cb                	sbb    %ecx,%ebx
  80208f:	89 d8                	mov    %ebx,%eax
  802091:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802095:	d3 e0                	shl    %cl,%eax
  802097:	89 e9                	mov    %ebp,%ecx
  802099:	d3 ea                	shr    %cl,%edx
  80209b:	09 d0                	or     %edx,%eax
  80209d:	89 e9                	mov    %ebp,%ecx
  80209f:	d3 eb                	shr    %cl,%ebx
  8020a1:	89 da                	mov    %ebx,%edx
  8020a3:	83 c4 1c             	add    $0x1c,%esp
  8020a6:	5b                   	pop    %ebx
  8020a7:	5e                   	pop    %esi
  8020a8:	5f                   	pop    %edi
  8020a9:	5d                   	pop    %ebp
  8020aa:	c3                   	ret    
  8020ab:	90                   	nop
  8020ac:	89 fd                	mov    %edi,%ebp
  8020ae:	85 ff                	test   %edi,%edi
  8020b0:	75 0b                	jne    8020bd <__umoddi3+0xe9>
  8020b2:	b8 01 00 00 00       	mov    $0x1,%eax
  8020b7:	31 d2                	xor    %edx,%edx
  8020b9:	f7 f7                	div    %edi
  8020bb:	89 c5                	mov    %eax,%ebp
  8020bd:	89 f0                	mov    %esi,%eax
  8020bf:	31 d2                	xor    %edx,%edx
  8020c1:	f7 f5                	div    %ebp
  8020c3:	89 c8                	mov    %ecx,%eax
  8020c5:	f7 f5                	div    %ebp
  8020c7:	89 d0                	mov    %edx,%eax
  8020c9:	e9 44 ff ff ff       	jmp    802012 <__umoddi3+0x3e>
  8020ce:	66 90                	xchg   %ax,%ax
  8020d0:	89 c8                	mov    %ecx,%eax
  8020d2:	89 f2                	mov    %esi,%edx
  8020d4:	83 c4 1c             	add    $0x1c,%esp
  8020d7:	5b                   	pop    %ebx
  8020d8:	5e                   	pop    %esi
  8020d9:	5f                   	pop    %edi
  8020da:	5d                   	pop    %ebp
  8020db:	c3                   	ret    
  8020dc:	3b 04 24             	cmp    (%esp),%eax
  8020df:	72 06                	jb     8020e7 <__umoddi3+0x113>
  8020e1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8020e5:	77 0f                	ja     8020f6 <__umoddi3+0x122>
  8020e7:	89 f2                	mov    %esi,%edx
  8020e9:	29 f9                	sub    %edi,%ecx
  8020eb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8020ef:	89 14 24             	mov    %edx,(%esp)
  8020f2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8020f6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8020fa:	8b 14 24             	mov    (%esp),%edx
  8020fd:	83 c4 1c             	add    $0x1c,%esp
  802100:	5b                   	pop    %ebx
  802101:	5e                   	pop    %esi
  802102:	5f                   	pop    %edi
  802103:	5d                   	pop    %ebp
  802104:	c3                   	ret    
  802105:	8d 76 00             	lea    0x0(%esi),%esi
  802108:	2b 04 24             	sub    (%esp),%eax
  80210b:	19 fa                	sbb    %edi,%edx
  80210d:	89 d1                	mov    %edx,%ecx
  80210f:	89 c6                	mov    %eax,%esi
  802111:	e9 71 ff ff ff       	jmp    802087 <__umoddi3+0xb3>
  802116:	66 90                	xchg   %ax,%ax
  802118:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80211c:	72 ea                	jb     802108 <__umoddi3+0x134>
  80211e:	89 d9                	mov    %ebx,%ecx
  802120:	e9 62 ff ff ff       	jmp    802087 <__umoddi3+0xb3>
