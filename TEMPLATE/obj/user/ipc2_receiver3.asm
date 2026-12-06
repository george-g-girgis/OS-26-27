
obj/user/ipc2_receiver3:     file format elf32-i386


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
  800031:	e8 e8 00 00 00       	call   80011e <libmain>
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
  800055:	8d 45 a8             	lea    -0x58(%ebp),%eax
  800058:	50                   	push   %eax
  800059:	ff 75 f4             	pushl  -0xc(%ebp)
  80005c:	e8 35 12 00 00       	call   801296 <ltostr>
  800061:	83 c4 10             	add    $0x10,%esp

	//Connect to ALL mailboxes from the parent
	int handleMB1 = ipc_connect(myEnv->env_parent_id, "MB1", MB_RECEIVER);
  800064:	a1 20 30 80 00       	mov    0x803020,%eax
  800069:	8b 40 04             	mov    0x4(%eax),%eax
  80006c:	83 ec 04             	sub    $0x4,%esp
  80006f:	6a 03                	push   $0x3
  800071:	68 60 21 80 00       	push   $0x802160
  800076:	50                   	push   %eax
  800077:	e8 d1 1c 00 00       	call   801d4d <ipc_connect>
  80007c:	83 c4 10             	add    $0x10,%esp
  80007f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (handleMB1 < 0) panic ("Failed to connect to MB1. ret = %d",handleMB1) ;
  800082:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800086:	79 14                	jns    80009c <_main+0x64>
  800088:	ff 75 f0             	pushl  -0x10(%ebp)
  80008b:	68 64 21 80 00       	push   $0x802164
  800090:	6a 17                	push   $0x17
  800092:	68 87 21 80 00       	push   $0x802187
  800097:	e8 fe 02 00 00       	call   80039a <_panic>
	int handleMB2 = ipc_connect(myEnv->env_parent_id, "MB2", MB_RECEIVER);
  80009c:	a1 20 30 80 00       	mov    0x803020,%eax
  8000a1:	8b 40 04             	mov    0x4(%eax),%eax
  8000a4:	83 ec 04             	sub    $0x4,%esp
  8000a7:	6a 03                	push   $0x3
  8000a9:	68 9d 21 80 00       	push   $0x80219d
  8000ae:	50                   	push   %eax
  8000af:	e8 99 1c 00 00       	call   801d4d <ipc_connect>
  8000b4:	83 c4 10             	add    $0x10,%esp
  8000b7:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if (handleMB2 < 0) panic ("Failed to connect to MB2. ret = %d",handleMB2) ;
  8000ba:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8000be:	79 14                	jns    8000d4 <_main+0x9c>
  8000c0:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c3:	68 a4 21 80 00       	push   $0x8021a4
  8000c8:	6a 19                	push   $0x19
  8000ca:	68 87 21 80 00       	push   $0x802187
  8000cf:	e8 c6 02 00 00       	call   80039a <_panic>
	int handleMB3 = ipc_connect(myEnv->env_parent_id, "MB3", MB_RECEIVER);
  8000d4:	a1 20 30 80 00       	mov    0x803020,%eax
  8000d9:	8b 40 04             	mov    0x4(%eax),%eax
  8000dc:	83 ec 04             	sub    $0x4,%esp
  8000df:	6a 03                	push   $0x3
  8000e1:	68 c7 21 80 00       	push   $0x8021c7
  8000e6:	50                   	push   %eax
  8000e7:	e8 61 1c 00 00       	call   801d4d <ipc_connect>
  8000ec:	83 c4 10             	add    $0x10,%esp
  8000ef:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if (handleMB3 < 0) panic ("Failed to connect to MB3. ret = %d",handleMB3) ;
  8000f2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8000f6:	79 14                	jns    80010c <_main+0xd4>
  8000f8:	ff 75 e8             	pushl  -0x18(%ebp)
  8000fb:	68 cc 21 80 00       	push   $0x8021cc
  800100:	6a 1b                	push   $0x1b
  800102:	68 87 21 80 00       	push   $0x802187
  800107:	e8 8e 02 00 00       	call   80039a <_panic>

	//Acknowledge the master
	inctst();
  80010c:	e8 2b 18 00 00       	call   80193c <inctst>

	//Wait a signal from the master
	while (gettst() != 0) ;
  800111:	90                   	nop
  800112:	e8 3f 18 00 00       	call   801956 <gettst>
  800117:	85 c0                	test   %eax,%eax
  800119:	75 f7                	jne    800112 <_main+0xda>
}
  80011b:	90                   	nop
  80011c:	c9                   	leave  
  80011d:	c3                   	ret    

0080011e <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80011e:	55                   	push   %ebp
  80011f:	89 e5                	mov    %esp,%ebp
  800121:	57                   	push   %edi
  800122:	56                   	push   %esi
  800123:	53                   	push   %ebx
  800124:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80012a:	e8 05 17 00 00       	call   801834 <sys_getenvindex>
  80012f:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800132:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800135:	89 d0                	mov    %edx,%eax
  800137:	c1 e0 03             	shl    $0x3,%eax
  80013a:	01 d0                	add    %edx,%eax
  80013c:	c1 e0 05             	shl    $0x5,%eax
  80013f:	01 d0                	add    %edx,%eax
  800141:	c1 e0 04             	shl    $0x4,%eax
  800144:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800149:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80014e:	a1 20 30 80 00       	mov    0x803020,%eax
  800153:	8a 40 10             	mov    0x10(%eax),%al
  800156:	84 c0                	test   %al,%al
  800158:	74 0d                	je     800167 <libmain+0x49>
		binaryname = myEnv->prog_name;
  80015a:	a1 20 30 80 00       	mov    0x803020,%eax
  80015f:	83 c0 10             	add    $0x10,%eax
  800162:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800167:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80016b:	7e 0a                	jle    800177 <libmain+0x59>
		binaryname = argv[0];
  80016d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800170:	8b 00                	mov    (%eax),%eax
  800172:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800177:	83 ec 08             	sub    $0x8,%esp
  80017a:	ff 75 0c             	pushl  0xc(%ebp)
  80017d:	ff 75 08             	pushl  0x8(%ebp)
  800180:	e8 b3 fe ff ff       	call   800038 <_main>
  800185:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800188:	a1 00 30 80 00       	mov    0x803000,%eax
  80018d:	85 c0                	test   %eax,%eax
  80018f:	0f 84 d3 01 00 00    	je     800368 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800195:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80019b:	bb 6b 23 80 00       	mov    $0x80236b,%ebx
  8001a0:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001a5:	89 c7                	mov    %eax,%edi
  8001a7:	89 de                	mov    %ebx,%esi
  8001a9:	89 d1                	mov    %edx,%ecx
  8001ab:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001ad:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001b3:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001b8:	b0 00                	mov    $0x0,%al
  8001ba:	89 d7                	mov    %edx,%edi
  8001bc:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001be:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8001c5:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8001c8:	83 ec 08             	sub    $0x8,%esp
  8001cb:	50                   	push   %eax
  8001cc:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001d2:	50                   	push   %eax
  8001d3:	e8 5c 18 00 00       	call   801a34 <sys_utilities>
  8001d8:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001db:	e8 dc 13 00 00       	call   8015bc <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001e0:	83 ec 0c             	sub    $0xc,%esp
  8001e3:	68 08 22 80 00       	push   $0x802208
  8001e8:	e8 7b 04 00 00       	call   800668 <cprintf>
  8001ed:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001f0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001f3:	85 c0                	test   %eax,%eax
  8001f5:	74 58                	je     80024f <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001f7:	e8 56 18 00 00       	call   801a52 <sys_get_optimal_num_faults>
  8001fc:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001ff:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800205:	bb cf 23 80 00       	mov    $0x8023cf,%ebx
  80020a:	ba 11 00 00 00       	mov    $0x11,%edx
  80020f:	89 c7                	mov    %eax,%edi
  800211:	89 de                	mov    %ebx,%esi
  800213:	89 d1                	mov    %edx,%ecx
  800215:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800217:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80021a:	b9 53 00 00 00       	mov    $0x53,%ecx
  80021f:	b0 00                	mov    $0x0,%al
  800221:	89 d7                	mov    %edx,%edi
  800223:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800225:	83 ec 08             	sub    $0x8,%esp
  800228:	ff 75 dc             	pushl  -0x24(%ebp)
  80022b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800231:	50                   	push   %eax
  800232:	e8 fd 17 00 00       	call   801a34 <sys_utilities>
  800237:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80023a:	83 ec 08             	sub    $0x8,%esp
  80023d:	ff 75 dc             	pushl  -0x24(%ebp)
  800240:	68 30 22 80 00       	push   $0x802230
  800245:	e8 1e 04 00 00       	call   800668 <cprintf>
  80024a:	83 c4 10             	add    $0x10,%esp
  80024d:	eb 59                	jmp    8002a8 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80024f:	a1 20 30 80 00       	mov    0x803020,%eax
  800254:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80025a:	a1 20 30 80 00       	mov    0x803020,%eax
  80025f:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800265:	83 ec 04             	sub    $0x4,%esp
  800268:	52                   	push   %edx
  800269:	50                   	push   %eax
  80026a:	68 54 22 80 00       	push   $0x802254
  80026f:	e8 f4 03 00 00       	call   800668 <cprintf>
  800274:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800277:	a1 20 30 80 00       	mov    0x803020,%eax
  80027c:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800282:	a1 20 30 80 00       	mov    0x803020,%eax
  800287:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80028d:	a1 20 30 80 00       	mov    0x803020,%eax
  800292:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800298:	51                   	push   %ecx
  800299:	52                   	push   %edx
  80029a:	50                   	push   %eax
  80029b:	68 80 22 80 00       	push   $0x802280
  8002a0:	e8 c3 03 00 00       	call   800668 <cprintf>
  8002a5:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002a8:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ad:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002b3:	83 ec 08             	sub    $0x8,%esp
  8002b6:	50                   	push   %eax
  8002b7:	68 dd 22 80 00       	push   $0x8022dd
  8002bc:	e8 a7 03 00 00       	call   800668 <cprintf>
  8002c1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002c4:	83 ec 0c             	sub    $0xc,%esp
  8002c7:	68 f6 22 80 00       	push   $0x8022f6
  8002cc:	e8 97 03 00 00       	call   800668 <cprintf>
  8002d1:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002d4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002db:	eb 28                	jmp    800305 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002dd:	a1 20 30 80 00       	mov    0x803020,%eax
  8002e2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002e5:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002eb:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8002ee:	83 ec 04             	sub    $0x4,%esp
  8002f1:	50                   	push   %eax
  8002f2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002f5:	68 12 23 80 00       	push   $0x802312
  8002fa:	e8 69 03 00 00       	call   800668 <cprintf>
  8002ff:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800302:	ff 45 e4             	incl   -0x1c(%ebp)
  800305:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800309:	7e d2                	jle    8002dd <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80030b:	83 ec 0c             	sub    $0xc,%esp
  80030e:	68 21 23 80 00       	push   $0x802321
  800313:	e8 50 03 00 00       	call   800668 <cprintf>
  800318:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80031b:	a1 20 30 80 00       	mov    0x803020,%eax
  800320:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800326:	83 ec 08             	sub    $0x8,%esp
  800329:	50                   	push   %eax
  80032a:	68 28 23 80 00       	push   $0x802328
  80032f:	e8 34 03 00 00       	call   800668 <cprintf>
  800334:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800337:	a1 20 30 80 00       	mov    0x803020,%eax
  80033c:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800342:	83 ec 08             	sub    $0x8,%esp
  800345:	50                   	push   %eax
  800346:	68 48 23 80 00       	push   $0x802348
  80034b:	e8 18 03 00 00       	call   800668 <cprintf>
  800350:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800353:	83 ec 0c             	sub    $0xc,%esp
  800356:	68 08 22 80 00       	push   $0x802208
  80035b:	e8 08 03 00 00       	call   800668 <cprintf>
  800360:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800363:	e8 6e 12 00 00       	call   8015d6 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800368:	e8 1f 00 00 00       	call   80038c <exit>
}
  80036d:	90                   	nop
  80036e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800371:	5b                   	pop    %ebx
  800372:	5e                   	pop    %esi
  800373:	5f                   	pop    %edi
  800374:	5d                   	pop    %ebp
  800375:	c3                   	ret    

00800376 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800376:	55                   	push   %ebp
  800377:	89 e5                	mov    %esp,%ebp
  800379:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80037c:	83 ec 0c             	sub    $0xc,%esp
  80037f:	6a 00                	push   $0x0
  800381:	e8 7a 14 00 00       	call   801800 <sys_destroy_env>
  800386:	83 c4 10             	add    $0x10,%esp
}
  800389:	90                   	nop
  80038a:	c9                   	leave  
  80038b:	c3                   	ret    

0080038c <exit>:

void
exit(void)
{
  80038c:	55                   	push   %ebp
  80038d:	89 e5                	mov    %esp,%ebp
  80038f:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800392:	e8 cf 14 00 00       	call   801866 <sys_exit_env>
}
  800397:	90                   	nop
  800398:	c9                   	leave  
  800399:	c3                   	ret    

0080039a <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80039a:	55                   	push   %ebp
  80039b:	89 e5                	mov    %esp,%ebp
  80039d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003a0:	8d 45 10             	lea    0x10(%ebp),%eax
  8003a3:	83 c0 04             	add    $0x4,%eax
  8003a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003a9:	a1 28 31 80 00       	mov    0x803128,%eax
  8003ae:	85 c0                	test   %eax,%eax
  8003b0:	74 16                	je     8003c8 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003b2:	a1 28 31 80 00       	mov    0x803128,%eax
  8003b7:	83 ec 08             	sub    $0x8,%esp
  8003ba:	50                   	push   %eax
  8003bb:	68 34 24 80 00       	push   $0x802434
  8003c0:	e8 a3 02 00 00       	call   800668 <cprintf>
  8003c5:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8003c8:	a1 04 30 80 00       	mov    0x803004,%eax
  8003cd:	83 ec 0c             	sub    $0xc,%esp
  8003d0:	ff 75 0c             	pushl  0xc(%ebp)
  8003d3:	ff 75 08             	pushl  0x8(%ebp)
  8003d6:	50                   	push   %eax
  8003d7:	68 3c 24 80 00       	push   $0x80243c
  8003dc:	6a 74                	push   $0x74
  8003de:	e8 b2 02 00 00       	call   800695 <cprintf_colored>
  8003e3:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8003e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8003e9:	83 ec 08             	sub    $0x8,%esp
  8003ec:	ff 75 f4             	pushl  -0xc(%ebp)
  8003ef:	50                   	push   %eax
  8003f0:	e8 04 02 00 00       	call   8005f9 <vcprintf>
  8003f5:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8003f8:	83 ec 08             	sub    $0x8,%esp
  8003fb:	6a 00                	push   $0x0
  8003fd:	68 64 24 80 00       	push   $0x802464
  800402:	e8 f2 01 00 00       	call   8005f9 <vcprintf>
  800407:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80040a:	e8 7d ff ff ff       	call   80038c <exit>

	// should not return here
	while (1) ;
  80040f:	eb fe                	jmp    80040f <_panic+0x75>

00800411 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800411:	55                   	push   %ebp
  800412:	89 e5                	mov    %esp,%ebp
  800414:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800417:	a1 20 30 80 00       	mov    0x803020,%eax
  80041c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800422:	8b 45 0c             	mov    0xc(%ebp),%eax
  800425:	39 c2                	cmp    %eax,%edx
  800427:	74 14                	je     80043d <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800429:	83 ec 04             	sub    $0x4,%esp
  80042c:	68 68 24 80 00       	push   $0x802468
  800431:	6a 26                	push   $0x26
  800433:	68 b4 24 80 00       	push   $0x8024b4
  800438:	e8 5d ff ff ff       	call   80039a <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80043d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800444:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80044b:	e9 c5 00 00 00       	jmp    800515 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800450:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800453:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045a:	8b 45 08             	mov    0x8(%ebp),%eax
  80045d:	01 d0                	add    %edx,%eax
  80045f:	8b 00                	mov    (%eax),%eax
  800461:	85 c0                	test   %eax,%eax
  800463:	75 08                	jne    80046d <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800465:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800468:	e9 a5 00 00 00       	jmp    800512 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80046d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800474:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80047b:	eb 69                	jmp    8004e6 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80047d:	a1 20 30 80 00       	mov    0x803020,%eax
  800482:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800488:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80048b:	89 d0                	mov    %edx,%eax
  80048d:	01 c0                	add    %eax,%eax
  80048f:	01 d0                	add    %edx,%eax
  800491:	c1 e0 03             	shl    $0x3,%eax
  800494:	01 c8                	add    %ecx,%eax
  800496:	8a 40 04             	mov    0x4(%eax),%al
  800499:	84 c0                	test   %al,%al
  80049b:	75 46                	jne    8004e3 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80049d:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a2:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004a8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004ab:	89 d0                	mov    %edx,%eax
  8004ad:	01 c0                	add    %eax,%eax
  8004af:	01 d0                	add    %edx,%eax
  8004b1:	c1 e0 03             	shl    $0x3,%eax
  8004b4:	01 c8                	add    %ecx,%eax
  8004b6:	8b 00                	mov    (%eax),%eax
  8004b8:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004bb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004be:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8004c3:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8004c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004c8:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8004cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d2:	01 c8                	add    %ecx,%eax
  8004d4:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004d6:	39 c2                	cmp    %eax,%edx
  8004d8:	75 09                	jne    8004e3 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8004da:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8004e1:	eb 15                	jmp    8004f8 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004e3:	ff 45 e8             	incl   -0x18(%ebp)
  8004e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8004eb:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004f1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8004f4:	39 c2                	cmp    %eax,%edx
  8004f6:	77 85                	ja     80047d <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8004f8:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8004fc:	75 14                	jne    800512 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8004fe:	83 ec 04             	sub    $0x4,%esp
  800501:	68 c0 24 80 00       	push   $0x8024c0
  800506:	6a 3a                	push   $0x3a
  800508:	68 b4 24 80 00       	push   $0x8024b4
  80050d:	e8 88 fe ff ff       	call   80039a <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800512:	ff 45 f0             	incl   -0x10(%ebp)
  800515:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800518:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80051b:	0f 8c 2f ff ff ff    	jl     800450 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800521:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800528:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80052f:	eb 26                	jmp    800557 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800531:	a1 20 30 80 00       	mov    0x803020,%eax
  800536:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80053c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80053f:	89 d0                	mov    %edx,%eax
  800541:	01 c0                	add    %eax,%eax
  800543:	01 d0                	add    %edx,%eax
  800545:	c1 e0 03             	shl    $0x3,%eax
  800548:	01 c8                	add    %ecx,%eax
  80054a:	8a 40 04             	mov    0x4(%eax),%al
  80054d:	3c 01                	cmp    $0x1,%al
  80054f:	75 03                	jne    800554 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800551:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800554:	ff 45 e0             	incl   -0x20(%ebp)
  800557:	a1 20 30 80 00       	mov    0x803020,%eax
  80055c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800562:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800565:	39 c2                	cmp    %eax,%edx
  800567:	77 c8                	ja     800531 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800569:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80056c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80056f:	74 14                	je     800585 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800571:	83 ec 04             	sub    $0x4,%esp
  800574:	68 14 25 80 00       	push   $0x802514
  800579:	6a 44                	push   $0x44
  80057b:	68 b4 24 80 00       	push   $0x8024b4
  800580:	e8 15 fe ff ff       	call   80039a <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800585:	90                   	nop
  800586:	c9                   	leave  
  800587:	c3                   	ret    

00800588 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800588:	55                   	push   %ebp
  800589:	89 e5                	mov    %esp,%ebp
  80058b:	53                   	push   %ebx
  80058c:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80058f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800592:	8b 00                	mov    (%eax),%eax
  800594:	8d 48 01             	lea    0x1(%eax),%ecx
  800597:	8b 55 0c             	mov    0xc(%ebp),%edx
  80059a:	89 0a                	mov    %ecx,(%edx)
  80059c:	8b 55 08             	mov    0x8(%ebp),%edx
  80059f:	88 d1                	mov    %dl,%cl
  8005a1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005a4:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ab:	8b 00                	mov    (%eax),%eax
  8005ad:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005b2:	75 30                	jne    8005e4 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005b4:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005ba:	a0 40 30 80 00       	mov    0x803040,%al
  8005bf:	0f b6 c0             	movzbl %al,%eax
  8005c2:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005c5:	8b 09                	mov    (%ecx),%ecx
  8005c7:	89 cb                	mov    %ecx,%ebx
  8005c9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005cc:	83 c1 08             	add    $0x8,%ecx
  8005cf:	52                   	push   %edx
  8005d0:	50                   	push   %eax
  8005d1:	53                   	push   %ebx
  8005d2:	51                   	push   %ecx
  8005d3:	e8 a0 0f 00 00       	call   801578 <sys_cputs>
  8005d8:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005de:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e7:	8b 40 04             	mov    0x4(%eax),%eax
  8005ea:	8d 50 01             	lea    0x1(%eax),%edx
  8005ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f0:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005f3:	90                   	nop
  8005f4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005f7:	c9                   	leave  
  8005f8:	c3                   	ret    

008005f9 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8005f9:	55                   	push   %ebp
  8005fa:	89 e5                	mov    %esp,%ebp
  8005fc:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800602:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800609:	00 00 00 
	b.cnt = 0;
  80060c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800613:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800616:	ff 75 0c             	pushl  0xc(%ebp)
  800619:	ff 75 08             	pushl  0x8(%ebp)
  80061c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800622:	50                   	push   %eax
  800623:	68 88 05 80 00       	push   $0x800588
  800628:	e8 5a 02 00 00       	call   800887 <vprintfmt>
  80062d:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800630:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800636:	a0 40 30 80 00       	mov    0x803040,%al
  80063b:	0f b6 c0             	movzbl %al,%eax
  80063e:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800644:	52                   	push   %edx
  800645:	50                   	push   %eax
  800646:	51                   	push   %ecx
  800647:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80064d:	83 c0 08             	add    $0x8,%eax
  800650:	50                   	push   %eax
  800651:	e8 22 0f 00 00       	call   801578 <sys_cputs>
  800656:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800659:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800660:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800666:	c9                   	leave  
  800667:	c3                   	ret    

00800668 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800668:	55                   	push   %ebp
  800669:	89 e5                	mov    %esp,%ebp
  80066b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80066e:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800675:	8d 45 0c             	lea    0xc(%ebp),%eax
  800678:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80067b:	8b 45 08             	mov    0x8(%ebp),%eax
  80067e:	83 ec 08             	sub    $0x8,%esp
  800681:	ff 75 f4             	pushl  -0xc(%ebp)
  800684:	50                   	push   %eax
  800685:	e8 6f ff ff ff       	call   8005f9 <vcprintf>
  80068a:	83 c4 10             	add    $0x10,%esp
  80068d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800690:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800693:	c9                   	leave  
  800694:	c3                   	ret    

00800695 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800695:	55                   	push   %ebp
  800696:	89 e5                	mov    %esp,%ebp
  800698:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80069b:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a5:	c1 e0 08             	shl    $0x8,%eax
  8006a8:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8006ad:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006b0:	83 c0 04             	add    $0x4,%eax
  8006b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006b9:	83 ec 08             	sub    $0x8,%esp
  8006bc:	ff 75 f4             	pushl  -0xc(%ebp)
  8006bf:	50                   	push   %eax
  8006c0:	e8 34 ff ff ff       	call   8005f9 <vcprintf>
  8006c5:	83 c4 10             	add    $0x10,%esp
  8006c8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006cb:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8006d2:	07 00 00 

	return cnt;
  8006d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006d8:	c9                   	leave  
  8006d9:	c3                   	ret    

008006da <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006da:	55                   	push   %ebp
  8006db:	89 e5                	mov    %esp,%ebp
  8006dd:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006e0:	e8 d7 0e 00 00       	call   8015bc <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006e5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ee:	83 ec 08             	sub    $0x8,%esp
  8006f1:	ff 75 f4             	pushl  -0xc(%ebp)
  8006f4:	50                   	push   %eax
  8006f5:	e8 ff fe ff ff       	call   8005f9 <vcprintf>
  8006fa:	83 c4 10             	add    $0x10,%esp
  8006fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800700:	e8 d1 0e 00 00       	call   8015d6 <sys_unlock_cons>
	return cnt;
  800705:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800708:	c9                   	leave  
  800709:	c3                   	ret    

0080070a <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80070a:	55                   	push   %ebp
  80070b:	89 e5                	mov    %esp,%ebp
  80070d:	53                   	push   %ebx
  80070e:	83 ec 14             	sub    $0x14,%esp
  800711:	8b 45 10             	mov    0x10(%ebp),%eax
  800714:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800717:	8b 45 14             	mov    0x14(%ebp),%eax
  80071a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80071d:	8b 45 18             	mov    0x18(%ebp),%eax
  800720:	ba 00 00 00 00       	mov    $0x0,%edx
  800725:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800728:	77 55                	ja     80077f <printnum+0x75>
  80072a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80072d:	72 05                	jb     800734 <printnum+0x2a>
  80072f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800732:	77 4b                	ja     80077f <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800734:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800737:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80073a:	8b 45 18             	mov    0x18(%ebp),%eax
  80073d:	ba 00 00 00 00       	mov    $0x0,%edx
  800742:	52                   	push   %edx
  800743:	50                   	push   %eax
  800744:	ff 75 f4             	pushl  -0xc(%ebp)
  800747:	ff 75 f0             	pushl  -0x10(%ebp)
  80074a:	e8 ad 17 00 00       	call   801efc <__udivdi3>
  80074f:	83 c4 10             	add    $0x10,%esp
  800752:	83 ec 04             	sub    $0x4,%esp
  800755:	ff 75 20             	pushl  0x20(%ebp)
  800758:	53                   	push   %ebx
  800759:	ff 75 18             	pushl  0x18(%ebp)
  80075c:	52                   	push   %edx
  80075d:	50                   	push   %eax
  80075e:	ff 75 0c             	pushl  0xc(%ebp)
  800761:	ff 75 08             	pushl  0x8(%ebp)
  800764:	e8 a1 ff ff ff       	call   80070a <printnum>
  800769:	83 c4 20             	add    $0x20,%esp
  80076c:	eb 1a                	jmp    800788 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80076e:	83 ec 08             	sub    $0x8,%esp
  800771:	ff 75 0c             	pushl  0xc(%ebp)
  800774:	ff 75 20             	pushl  0x20(%ebp)
  800777:	8b 45 08             	mov    0x8(%ebp),%eax
  80077a:	ff d0                	call   *%eax
  80077c:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80077f:	ff 4d 1c             	decl   0x1c(%ebp)
  800782:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800786:	7f e6                	jg     80076e <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800788:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80078b:	bb 00 00 00 00       	mov    $0x0,%ebx
  800790:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800793:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800796:	53                   	push   %ebx
  800797:	51                   	push   %ecx
  800798:	52                   	push   %edx
  800799:	50                   	push   %eax
  80079a:	e8 6d 18 00 00       	call   80200c <__umoddi3>
  80079f:	83 c4 10             	add    $0x10,%esp
  8007a2:	05 74 27 80 00       	add    $0x802774,%eax
  8007a7:	8a 00                	mov    (%eax),%al
  8007a9:	0f be c0             	movsbl %al,%eax
  8007ac:	83 ec 08             	sub    $0x8,%esp
  8007af:	ff 75 0c             	pushl  0xc(%ebp)
  8007b2:	50                   	push   %eax
  8007b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b6:	ff d0                	call   *%eax
  8007b8:	83 c4 10             	add    $0x10,%esp
}
  8007bb:	90                   	nop
  8007bc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007bf:	c9                   	leave  
  8007c0:	c3                   	ret    

008007c1 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007c1:	55                   	push   %ebp
  8007c2:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007c4:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007c8:	7e 1c                	jle    8007e6 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cd:	8b 00                	mov    (%eax),%eax
  8007cf:	8d 50 08             	lea    0x8(%eax),%edx
  8007d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d5:	89 10                	mov    %edx,(%eax)
  8007d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007da:	8b 00                	mov    (%eax),%eax
  8007dc:	83 e8 08             	sub    $0x8,%eax
  8007df:	8b 50 04             	mov    0x4(%eax),%edx
  8007e2:	8b 00                	mov    (%eax),%eax
  8007e4:	eb 40                	jmp    800826 <getuint+0x65>
	else if (lflag)
  8007e6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007ea:	74 1e                	je     80080a <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ef:	8b 00                	mov    (%eax),%eax
  8007f1:	8d 50 04             	lea    0x4(%eax),%edx
  8007f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f7:	89 10                	mov    %edx,(%eax)
  8007f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fc:	8b 00                	mov    (%eax),%eax
  8007fe:	83 e8 04             	sub    $0x4,%eax
  800801:	8b 00                	mov    (%eax),%eax
  800803:	ba 00 00 00 00       	mov    $0x0,%edx
  800808:	eb 1c                	jmp    800826 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80080a:	8b 45 08             	mov    0x8(%ebp),%eax
  80080d:	8b 00                	mov    (%eax),%eax
  80080f:	8d 50 04             	lea    0x4(%eax),%edx
  800812:	8b 45 08             	mov    0x8(%ebp),%eax
  800815:	89 10                	mov    %edx,(%eax)
  800817:	8b 45 08             	mov    0x8(%ebp),%eax
  80081a:	8b 00                	mov    (%eax),%eax
  80081c:	83 e8 04             	sub    $0x4,%eax
  80081f:	8b 00                	mov    (%eax),%eax
  800821:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800826:	5d                   	pop    %ebp
  800827:	c3                   	ret    

00800828 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800828:	55                   	push   %ebp
  800829:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80082b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80082f:	7e 1c                	jle    80084d <getint+0x25>
		return va_arg(*ap, long long);
  800831:	8b 45 08             	mov    0x8(%ebp),%eax
  800834:	8b 00                	mov    (%eax),%eax
  800836:	8d 50 08             	lea    0x8(%eax),%edx
  800839:	8b 45 08             	mov    0x8(%ebp),%eax
  80083c:	89 10                	mov    %edx,(%eax)
  80083e:	8b 45 08             	mov    0x8(%ebp),%eax
  800841:	8b 00                	mov    (%eax),%eax
  800843:	83 e8 08             	sub    $0x8,%eax
  800846:	8b 50 04             	mov    0x4(%eax),%edx
  800849:	8b 00                	mov    (%eax),%eax
  80084b:	eb 38                	jmp    800885 <getint+0x5d>
	else if (lflag)
  80084d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800851:	74 1a                	je     80086d <getint+0x45>
		return va_arg(*ap, long);
  800853:	8b 45 08             	mov    0x8(%ebp),%eax
  800856:	8b 00                	mov    (%eax),%eax
  800858:	8d 50 04             	lea    0x4(%eax),%edx
  80085b:	8b 45 08             	mov    0x8(%ebp),%eax
  80085e:	89 10                	mov    %edx,(%eax)
  800860:	8b 45 08             	mov    0x8(%ebp),%eax
  800863:	8b 00                	mov    (%eax),%eax
  800865:	83 e8 04             	sub    $0x4,%eax
  800868:	8b 00                	mov    (%eax),%eax
  80086a:	99                   	cltd   
  80086b:	eb 18                	jmp    800885 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80086d:	8b 45 08             	mov    0x8(%ebp),%eax
  800870:	8b 00                	mov    (%eax),%eax
  800872:	8d 50 04             	lea    0x4(%eax),%edx
  800875:	8b 45 08             	mov    0x8(%ebp),%eax
  800878:	89 10                	mov    %edx,(%eax)
  80087a:	8b 45 08             	mov    0x8(%ebp),%eax
  80087d:	8b 00                	mov    (%eax),%eax
  80087f:	83 e8 04             	sub    $0x4,%eax
  800882:	8b 00                	mov    (%eax),%eax
  800884:	99                   	cltd   
}
  800885:	5d                   	pop    %ebp
  800886:	c3                   	ret    

00800887 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800887:	55                   	push   %ebp
  800888:	89 e5                	mov    %esp,%ebp
  80088a:	56                   	push   %esi
  80088b:	53                   	push   %ebx
  80088c:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80088f:	eb 17                	jmp    8008a8 <vprintfmt+0x21>
			if (ch == '\0')
  800891:	85 db                	test   %ebx,%ebx
  800893:	0f 84 c1 03 00 00    	je     800c5a <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800899:	83 ec 08             	sub    $0x8,%esp
  80089c:	ff 75 0c             	pushl  0xc(%ebp)
  80089f:	53                   	push   %ebx
  8008a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a3:	ff d0                	call   *%eax
  8008a5:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8008ab:	8d 50 01             	lea    0x1(%eax),%edx
  8008ae:	89 55 10             	mov    %edx,0x10(%ebp)
  8008b1:	8a 00                	mov    (%eax),%al
  8008b3:	0f b6 d8             	movzbl %al,%ebx
  8008b6:	83 fb 25             	cmp    $0x25,%ebx
  8008b9:	75 d6                	jne    800891 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008bb:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008bf:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008c6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008cd:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008d4:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008db:	8b 45 10             	mov    0x10(%ebp),%eax
  8008de:	8d 50 01             	lea    0x1(%eax),%edx
  8008e1:	89 55 10             	mov    %edx,0x10(%ebp)
  8008e4:	8a 00                	mov    (%eax),%al
  8008e6:	0f b6 d8             	movzbl %al,%ebx
  8008e9:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008ec:	83 f8 5b             	cmp    $0x5b,%eax
  8008ef:	0f 87 3d 03 00 00    	ja     800c32 <vprintfmt+0x3ab>
  8008f5:	8b 04 85 98 27 80 00 	mov    0x802798(,%eax,4),%eax
  8008fc:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8008fe:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800902:	eb d7                	jmp    8008db <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800904:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800908:	eb d1                	jmp    8008db <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80090a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800911:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800914:	89 d0                	mov    %edx,%eax
  800916:	c1 e0 02             	shl    $0x2,%eax
  800919:	01 d0                	add    %edx,%eax
  80091b:	01 c0                	add    %eax,%eax
  80091d:	01 d8                	add    %ebx,%eax
  80091f:	83 e8 30             	sub    $0x30,%eax
  800922:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800925:	8b 45 10             	mov    0x10(%ebp),%eax
  800928:	8a 00                	mov    (%eax),%al
  80092a:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80092d:	83 fb 2f             	cmp    $0x2f,%ebx
  800930:	7e 3e                	jle    800970 <vprintfmt+0xe9>
  800932:	83 fb 39             	cmp    $0x39,%ebx
  800935:	7f 39                	jg     800970 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800937:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80093a:	eb d5                	jmp    800911 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80093c:	8b 45 14             	mov    0x14(%ebp),%eax
  80093f:	83 c0 04             	add    $0x4,%eax
  800942:	89 45 14             	mov    %eax,0x14(%ebp)
  800945:	8b 45 14             	mov    0x14(%ebp),%eax
  800948:	83 e8 04             	sub    $0x4,%eax
  80094b:	8b 00                	mov    (%eax),%eax
  80094d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800950:	eb 1f                	jmp    800971 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800952:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800956:	79 83                	jns    8008db <vprintfmt+0x54>
				width = 0;
  800958:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80095f:	e9 77 ff ff ff       	jmp    8008db <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800964:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80096b:	e9 6b ff ff ff       	jmp    8008db <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800970:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800971:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800975:	0f 89 60 ff ff ff    	jns    8008db <vprintfmt+0x54>
				width = precision, precision = -1;
  80097b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80097e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800981:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800988:	e9 4e ff ff ff       	jmp    8008db <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80098d:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800990:	e9 46 ff ff ff       	jmp    8008db <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800995:	8b 45 14             	mov    0x14(%ebp),%eax
  800998:	83 c0 04             	add    $0x4,%eax
  80099b:	89 45 14             	mov    %eax,0x14(%ebp)
  80099e:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a1:	83 e8 04             	sub    $0x4,%eax
  8009a4:	8b 00                	mov    (%eax),%eax
  8009a6:	83 ec 08             	sub    $0x8,%esp
  8009a9:	ff 75 0c             	pushl  0xc(%ebp)
  8009ac:	50                   	push   %eax
  8009ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b0:	ff d0                	call   *%eax
  8009b2:	83 c4 10             	add    $0x10,%esp
			break;
  8009b5:	e9 9b 02 00 00       	jmp    800c55 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8009bd:	83 c0 04             	add    $0x4,%eax
  8009c0:	89 45 14             	mov    %eax,0x14(%ebp)
  8009c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009c6:	83 e8 04             	sub    $0x4,%eax
  8009c9:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009cb:	85 db                	test   %ebx,%ebx
  8009cd:	79 02                	jns    8009d1 <vprintfmt+0x14a>
				err = -err;
  8009cf:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009d1:	83 fb 64             	cmp    $0x64,%ebx
  8009d4:	7f 0b                	jg     8009e1 <vprintfmt+0x15a>
  8009d6:	8b 34 9d e0 25 80 00 	mov    0x8025e0(,%ebx,4),%esi
  8009dd:	85 f6                	test   %esi,%esi
  8009df:	75 19                	jne    8009fa <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009e1:	53                   	push   %ebx
  8009e2:	68 85 27 80 00       	push   $0x802785
  8009e7:	ff 75 0c             	pushl  0xc(%ebp)
  8009ea:	ff 75 08             	pushl  0x8(%ebp)
  8009ed:	e8 70 02 00 00       	call   800c62 <printfmt>
  8009f2:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009f5:	e9 5b 02 00 00       	jmp    800c55 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8009fa:	56                   	push   %esi
  8009fb:	68 8e 27 80 00       	push   $0x80278e
  800a00:	ff 75 0c             	pushl  0xc(%ebp)
  800a03:	ff 75 08             	pushl  0x8(%ebp)
  800a06:	e8 57 02 00 00       	call   800c62 <printfmt>
  800a0b:	83 c4 10             	add    $0x10,%esp
			break;
  800a0e:	e9 42 02 00 00       	jmp    800c55 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a13:	8b 45 14             	mov    0x14(%ebp),%eax
  800a16:	83 c0 04             	add    $0x4,%eax
  800a19:	89 45 14             	mov    %eax,0x14(%ebp)
  800a1c:	8b 45 14             	mov    0x14(%ebp),%eax
  800a1f:	83 e8 04             	sub    $0x4,%eax
  800a22:	8b 30                	mov    (%eax),%esi
  800a24:	85 f6                	test   %esi,%esi
  800a26:	75 05                	jne    800a2d <vprintfmt+0x1a6>
				p = "(null)";
  800a28:	be 91 27 80 00       	mov    $0x802791,%esi
			if (width > 0 && padc != '-')
  800a2d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a31:	7e 6d                	jle    800aa0 <vprintfmt+0x219>
  800a33:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a37:	74 67                	je     800aa0 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a39:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a3c:	83 ec 08             	sub    $0x8,%esp
  800a3f:	50                   	push   %eax
  800a40:	56                   	push   %esi
  800a41:	e8 1e 03 00 00       	call   800d64 <strnlen>
  800a46:	83 c4 10             	add    $0x10,%esp
  800a49:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a4c:	eb 16                	jmp    800a64 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a4e:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a52:	83 ec 08             	sub    $0x8,%esp
  800a55:	ff 75 0c             	pushl  0xc(%ebp)
  800a58:	50                   	push   %eax
  800a59:	8b 45 08             	mov    0x8(%ebp),%eax
  800a5c:	ff d0                	call   *%eax
  800a5e:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a61:	ff 4d e4             	decl   -0x1c(%ebp)
  800a64:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a68:	7f e4                	jg     800a4e <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a6a:	eb 34                	jmp    800aa0 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a6c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a70:	74 1c                	je     800a8e <vprintfmt+0x207>
  800a72:	83 fb 1f             	cmp    $0x1f,%ebx
  800a75:	7e 05                	jle    800a7c <vprintfmt+0x1f5>
  800a77:	83 fb 7e             	cmp    $0x7e,%ebx
  800a7a:	7e 12                	jle    800a8e <vprintfmt+0x207>
					putch('?', putdat);
  800a7c:	83 ec 08             	sub    $0x8,%esp
  800a7f:	ff 75 0c             	pushl  0xc(%ebp)
  800a82:	6a 3f                	push   $0x3f
  800a84:	8b 45 08             	mov    0x8(%ebp),%eax
  800a87:	ff d0                	call   *%eax
  800a89:	83 c4 10             	add    $0x10,%esp
  800a8c:	eb 0f                	jmp    800a9d <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a8e:	83 ec 08             	sub    $0x8,%esp
  800a91:	ff 75 0c             	pushl  0xc(%ebp)
  800a94:	53                   	push   %ebx
  800a95:	8b 45 08             	mov    0x8(%ebp),%eax
  800a98:	ff d0                	call   *%eax
  800a9a:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a9d:	ff 4d e4             	decl   -0x1c(%ebp)
  800aa0:	89 f0                	mov    %esi,%eax
  800aa2:	8d 70 01             	lea    0x1(%eax),%esi
  800aa5:	8a 00                	mov    (%eax),%al
  800aa7:	0f be d8             	movsbl %al,%ebx
  800aaa:	85 db                	test   %ebx,%ebx
  800aac:	74 24                	je     800ad2 <vprintfmt+0x24b>
  800aae:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ab2:	78 b8                	js     800a6c <vprintfmt+0x1e5>
  800ab4:	ff 4d e0             	decl   -0x20(%ebp)
  800ab7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800abb:	79 af                	jns    800a6c <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800abd:	eb 13                	jmp    800ad2 <vprintfmt+0x24b>
				putch(' ', putdat);
  800abf:	83 ec 08             	sub    $0x8,%esp
  800ac2:	ff 75 0c             	pushl  0xc(%ebp)
  800ac5:	6a 20                	push   $0x20
  800ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aca:	ff d0                	call   *%eax
  800acc:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800acf:	ff 4d e4             	decl   -0x1c(%ebp)
  800ad2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ad6:	7f e7                	jg     800abf <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800ad8:	e9 78 01 00 00       	jmp    800c55 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800add:	83 ec 08             	sub    $0x8,%esp
  800ae0:	ff 75 e8             	pushl  -0x18(%ebp)
  800ae3:	8d 45 14             	lea    0x14(%ebp),%eax
  800ae6:	50                   	push   %eax
  800ae7:	e8 3c fd ff ff       	call   800828 <getint>
  800aec:	83 c4 10             	add    $0x10,%esp
  800aef:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800af2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800af5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800af8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800afb:	85 d2                	test   %edx,%edx
  800afd:	79 23                	jns    800b22 <vprintfmt+0x29b>
				putch('-', putdat);
  800aff:	83 ec 08             	sub    $0x8,%esp
  800b02:	ff 75 0c             	pushl  0xc(%ebp)
  800b05:	6a 2d                	push   $0x2d
  800b07:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0a:	ff d0                	call   *%eax
  800b0c:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b12:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b15:	f7 d8                	neg    %eax
  800b17:	83 d2 00             	adc    $0x0,%edx
  800b1a:	f7 da                	neg    %edx
  800b1c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b1f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b22:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b29:	e9 bc 00 00 00       	jmp    800bea <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b2e:	83 ec 08             	sub    $0x8,%esp
  800b31:	ff 75 e8             	pushl  -0x18(%ebp)
  800b34:	8d 45 14             	lea    0x14(%ebp),%eax
  800b37:	50                   	push   %eax
  800b38:	e8 84 fc ff ff       	call   8007c1 <getuint>
  800b3d:	83 c4 10             	add    $0x10,%esp
  800b40:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b43:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b46:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b4d:	e9 98 00 00 00       	jmp    800bea <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b52:	83 ec 08             	sub    $0x8,%esp
  800b55:	ff 75 0c             	pushl  0xc(%ebp)
  800b58:	6a 58                	push   $0x58
  800b5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5d:	ff d0                	call   *%eax
  800b5f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b62:	83 ec 08             	sub    $0x8,%esp
  800b65:	ff 75 0c             	pushl  0xc(%ebp)
  800b68:	6a 58                	push   $0x58
  800b6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6d:	ff d0                	call   *%eax
  800b6f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b72:	83 ec 08             	sub    $0x8,%esp
  800b75:	ff 75 0c             	pushl  0xc(%ebp)
  800b78:	6a 58                	push   $0x58
  800b7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7d:	ff d0                	call   *%eax
  800b7f:	83 c4 10             	add    $0x10,%esp
			break;
  800b82:	e9 ce 00 00 00       	jmp    800c55 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b87:	83 ec 08             	sub    $0x8,%esp
  800b8a:	ff 75 0c             	pushl  0xc(%ebp)
  800b8d:	6a 30                	push   $0x30
  800b8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b92:	ff d0                	call   *%eax
  800b94:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b97:	83 ec 08             	sub    $0x8,%esp
  800b9a:	ff 75 0c             	pushl  0xc(%ebp)
  800b9d:	6a 78                	push   $0x78
  800b9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba2:	ff d0                	call   *%eax
  800ba4:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800ba7:	8b 45 14             	mov    0x14(%ebp),%eax
  800baa:	83 c0 04             	add    $0x4,%eax
  800bad:	89 45 14             	mov    %eax,0x14(%ebp)
  800bb0:	8b 45 14             	mov    0x14(%ebp),%eax
  800bb3:	83 e8 04             	sub    $0x4,%eax
  800bb6:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bb8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bbb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bc2:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bc9:	eb 1f                	jmp    800bea <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800bcb:	83 ec 08             	sub    $0x8,%esp
  800bce:	ff 75 e8             	pushl  -0x18(%ebp)
  800bd1:	8d 45 14             	lea    0x14(%ebp),%eax
  800bd4:	50                   	push   %eax
  800bd5:	e8 e7 fb ff ff       	call   8007c1 <getuint>
  800bda:	83 c4 10             	add    $0x10,%esp
  800bdd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800be0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800be3:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800bea:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800bee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bf1:	83 ec 04             	sub    $0x4,%esp
  800bf4:	52                   	push   %edx
  800bf5:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bf8:	50                   	push   %eax
  800bf9:	ff 75 f4             	pushl  -0xc(%ebp)
  800bfc:	ff 75 f0             	pushl  -0x10(%ebp)
  800bff:	ff 75 0c             	pushl  0xc(%ebp)
  800c02:	ff 75 08             	pushl  0x8(%ebp)
  800c05:	e8 00 fb ff ff       	call   80070a <printnum>
  800c0a:	83 c4 20             	add    $0x20,%esp
			break;
  800c0d:	eb 46                	jmp    800c55 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c0f:	83 ec 08             	sub    $0x8,%esp
  800c12:	ff 75 0c             	pushl  0xc(%ebp)
  800c15:	53                   	push   %ebx
  800c16:	8b 45 08             	mov    0x8(%ebp),%eax
  800c19:	ff d0                	call   *%eax
  800c1b:	83 c4 10             	add    $0x10,%esp
			break;
  800c1e:	eb 35                	jmp    800c55 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c20:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800c27:	eb 2c                	jmp    800c55 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c29:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800c30:	eb 23                	jmp    800c55 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c32:	83 ec 08             	sub    $0x8,%esp
  800c35:	ff 75 0c             	pushl  0xc(%ebp)
  800c38:	6a 25                	push   $0x25
  800c3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3d:	ff d0                	call   *%eax
  800c3f:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c42:	ff 4d 10             	decl   0x10(%ebp)
  800c45:	eb 03                	jmp    800c4a <vprintfmt+0x3c3>
  800c47:	ff 4d 10             	decl   0x10(%ebp)
  800c4a:	8b 45 10             	mov    0x10(%ebp),%eax
  800c4d:	48                   	dec    %eax
  800c4e:	8a 00                	mov    (%eax),%al
  800c50:	3c 25                	cmp    $0x25,%al
  800c52:	75 f3                	jne    800c47 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c54:	90                   	nop
		}
	}
  800c55:	e9 35 fc ff ff       	jmp    80088f <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c5a:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c5b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c5e:	5b                   	pop    %ebx
  800c5f:	5e                   	pop    %esi
  800c60:	5d                   	pop    %ebp
  800c61:	c3                   	ret    

00800c62 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c62:	55                   	push   %ebp
  800c63:	89 e5                	mov    %esp,%ebp
  800c65:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c68:	8d 45 10             	lea    0x10(%ebp),%eax
  800c6b:	83 c0 04             	add    $0x4,%eax
  800c6e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c71:	8b 45 10             	mov    0x10(%ebp),%eax
  800c74:	ff 75 f4             	pushl  -0xc(%ebp)
  800c77:	50                   	push   %eax
  800c78:	ff 75 0c             	pushl  0xc(%ebp)
  800c7b:	ff 75 08             	pushl  0x8(%ebp)
  800c7e:	e8 04 fc ff ff       	call   800887 <vprintfmt>
  800c83:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c86:	90                   	nop
  800c87:	c9                   	leave  
  800c88:	c3                   	ret    

00800c89 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c89:	55                   	push   %ebp
  800c8a:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8f:	8b 40 08             	mov    0x8(%eax),%eax
  800c92:	8d 50 01             	lea    0x1(%eax),%edx
  800c95:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c98:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9e:	8b 10                	mov    (%eax),%edx
  800ca0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca3:	8b 40 04             	mov    0x4(%eax),%eax
  800ca6:	39 c2                	cmp    %eax,%edx
  800ca8:	73 12                	jae    800cbc <sprintputch+0x33>
		*b->buf++ = ch;
  800caa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cad:	8b 00                	mov    (%eax),%eax
  800caf:	8d 48 01             	lea    0x1(%eax),%ecx
  800cb2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cb5:	89 0a                	mov    %ecx,(%edx)
  800cb7:	8b 55 08             	mov    0x8(%ebp),%edx
  800cba:	88 10                	mov    %dl,(%eax)
}
  800cbc:	90                   	nop
  800cbd:	5d                   	pop    %ebp
  800cbe:	c3                   	ret    

00800cbf <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cbf:	55                   	push   %ebp
  800cc0:	89 e5                	mov    %esp,%ebp
  800cc2:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc8:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800ccb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cce:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd4:	01 d0                	add    %edx,%eax
  800cd6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cd9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ce0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ce4:	74 06                	je     800cec <vsnprintf+0x2d>
  800ce6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cea:	7f 07                	jg     800cf3 <vsnprintf+0x34>
		return -E_INVAL;
  800cec:	b8 03 00 00 00       	mov    $0x3,%eax
  800cf1:	eb 20                	jmp    800d13 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800cf3:	ff 75 14             	pushl  0x14(%ebp)
  800cf6:	ff 75 10             	pushl  0x10(%ebp)
  800cf9:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800cfc:	50                   	push   %eax
  800cfd:	68 89 0c 80 00       	push   $0x800c89
  800d02:	e8 80 fb ff ff       	call   800887 <vprintfmt>
  800d07:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d0a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d0d:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d10:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d13:	c9                   	leave  
  800d14:	c3                   	ret    

00800d15 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d15:	55                   	push   %ebp
  800d16:	89 e5                	mov    %esp,%ebp
  800d18:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d1b:	8d 45 10             	lea    0x10(%ebp),%eax
  800d1e:	83 c0 04             	add    $0x4,%eax
  800d21:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d24:	8b 45 10             	mov    0x10(%ebp),%eax
  800d27:	ff 75 f4             	pushl  -0xc(%ebp)
  800d2a:	50                   	push   %eax
  800d2b:	ff 75 0c             	pushl  0xc(%ebp)
  800d2e:	ff 75 08             	pushl  0x8(%ebp)
  800d31:	e8 89 ff ff ff       	call   800cbf <vsnprintf>
  800d36:	83 c4 10             	add    $0x10,%esp
  800d39:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d3f:	c9                   	leave  
  800d40:	c3                   	ret    

00800d41 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d41:	55                   	push   %ebp
  800d42:	89 e5                	mov    %esp,%ebp
  800d44:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d47:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d4e:	eb 06                	jmp    800d56 <strlen+0x15>
		n++;
  800d50:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d53:	ff 45 08             	incl   0x8(%ebp)
  800d56:	8b 45 08             	mov    0x8(%ebp),%eax
  800d59:	8a 00                	mov    (%eax),%al
  800d5b:	84 c0                	test   %al,%al
  800d5d:	75 f1                	jne    800d50 <strlen+0xf>
		n++;
	return n;
  800d5f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d62:	c9                   	leave  
  800d63:	c3                   	ret    

00800d64 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d64:	55                   	push   %ebp
  800d65:	89 e5                	mov    %esp,%ebp
  800d67:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d6a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d71:	eb 09                	jmp    800d7c <strnlen+0x18>
		n++;
  800d73:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d76:	ff 45 08             	incl   0x8(%ebp)
  800d79:	ff 4d 0c             	decl   0xc(%ebp)
  800d7c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d80:	74 09                	je     800d8b <strnlen+0x27>
  800d82:	8b 45 08             	mov    0x8(%ebp),%eax
  800d85:	8a 00                	mov    (%eax),%al
  800d87:	84 c0                	test   %al,%al
  800d89:	75 e8                	jne    800d73 <strnlen+0xf>
		n++;
	return n;
  800d8b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d8e:	c9                   	leave  
  800d8f:	c3                   	ret    

00800d90 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d90:	55                   	push   %ebp
  800d91:	89 e5                	mov    %esp,%ebp
  800d93:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d96:	8b 45 08             	mov    0x8(%ebp),%eax
  800d99:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d9c:	90                   	nop
  800d9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800da0:	8d 50 01             	lea    0x1(%eax),%edx
  800da3:	89 55 08             	mov    %edx,0x8(%ebp)
  800da6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800da9:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dac:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800daf:	8a 12                	mov    (%edx),%dl
  800db1:	88 10                	mov    %dl,(%eax)
  800db3:	8a 00                	mov    (%eax),%al
  800db5:	84 c0                	test   %al,%al
  800db7:	75 e4                	jne    800d9d <strcpy+0xd>
		/* do nothing */;
	return ret;
  800db9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dbc:	c9                   	leave  
  800dbd:	c3                   	ret    

00800dbe <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800dbe:	55                   	push   %ebp
  800dbf:	89 e5                	mov    %esp,%ebp
  800dc1:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800dc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800dca:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dd1:	eb 1f                	jmp    800df2 <strncpy+0x34>
		*dst++ = *src;
  800dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd6:	8d 50 01             	lea    0x1(%eax),%edx
  800dd9:	89 55 08             	mov    %edx,0x8(%ebp)
  800ddc:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ddf:	8a 12                	mov    (%edx),%dl
  800de1:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800de3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de6:	8a 00                	mov    (%eax),%al
  800de8:	84 c0                	test   %al,%al
  800dea:	74 03                	je     800def <strncpy+0x31>
			src++;
  800dec:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800def:	ff 45 fc             	incl   -0x4(%ebp)
  800df2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800df5:	3b 45 10             	cmp    0x10(%ebp),%eax
  800df8:	72 d9                	jb     800dd3 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800dfa:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800dfd:	c9                   	leave  
  800dfe:	c3                   	ret    

00800dff <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800dff:	55                   	push   %ebp
  800e00:	89 e5                	mov    %esp,%ebp
  800e02:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e05:	8b 45 08             	mov    0x8(%ebp),%eax
  800e08:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e0b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e0f:	74 30                	je     800e41 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e11:	eb 16                	jmp    800e29 <strlcpy+0x2a>
			*dst++ = *src++;
  800e13:	8b 45 08             	mov    0x8(%ebp),%eax
  800e16:	8d 50 01             	lea    0x1(%eax),%edx
  800e19:	89 55 08             	mov    %edx,0x8(%ebp)
  800e1c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e1f:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e22:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e25:	8a 12                	mov    (%edx),%dl
  800e27:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e29:	ff 4d 10             	decl   0x10(%ebp)
  800e2c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e30:	74 09                	je     800e3b <strlcpy+0x3c>
  800e32:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e35:	8a 00                	mov    (%eax),%al
  800e37:	84 c0                	test   %al,%al
  800e39:	75 d8                	jne    800e13 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3e:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e41:	8b 55 08             	mov    0x8(%ebp),%edx
  800e44:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e47:	29 c2                	sub    %eax,%edx
  800e49:	89 d0                	mov    %edx,%eax
}
  800e4b:	c9                   	leave  
  800e4c:	c3                   	ret    

00800e4d <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e4d:	55                   	push   %ebp
  800e4e:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e50:	eb 06                	jmp    800e58 <strcmp+0xb>
		p++, q++;
  800e52:	ff 45 08             	incl   0x8(%ebp)
  800e55:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e58:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5b:	8a 00                	mov    (%eax),%al
  800e5d:	84 c0                	test   %al,%al
  800e5f:	74 0e                	je     800e6f <strcmp+0x22>
  800e61:	8b 45 08             	mov    0x8(%ebp),%eax
  800e64:	8a 10                	mov    (%eax),%dl
  800e66:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e69:	8a 00                	mov    (%eax),%al
  800e6b:	38 c2                	cmp    %al,%dl
  800e6d:	74 e3                	je     800e52 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e72:	8a 00                	mov    (%eax),%al
  800e74:	0f b6 d0             	movzbl %al,%edx
  800e77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7a:	8a 00                	mov    (%eax),%al
  800e7c:	0f b6 c0             	movzbl %al,%eax
  800e7f:	29 c2                	sub    %eax,%edx
  800e81:	89 d0                	mov    %edx,%eax
}
  800e83:	5d                   	pop    %ebp
  800e84:	c3                   	ret    

00800e85 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e85:	55                   	push   %ebp
  800e86:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e88:	eb 09                	jmp    800e93 <strncmp+0xe>
		n--, p++, q++;
  800e8a:	ff 4d 10             	decl   0x10(%ebp)
  800e8d:	ff 45 08             	incl   0x8(%ebp)
  800e90:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e93:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e97:	74 17                	je     800eb0 <strncmp+0x2b>
  800e99:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9c:	8a 00                	mov    (%eax),%al
  800e9e:	84 c0                	test   %al,%al
  800ea0:	74 0e                	je     800eb0 <strncmp+0x2b>
  800ea2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea5:	8a 10                	mov    (%eax),%dl
  800ea7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eaa:	8a 00                	mov    (%eax),%al
  800eac:	38 c2                	cmp    %al,%dl
  800eae:	74 da                	je     800e8a <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800eb0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eb4:	75 07                	jne    800ebd <strncmp+0x38>
		return 0;
  800eb6:	b8 00 00 00 00       	mov    $0x0,%eax
  800ebb:	eb 14                	jmp    800ed1 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ebd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec0:	8a 00                	mov    (%eax),%al
  800ec2:	0f b6 d0             	movzbl %al,%edx
  800ec5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec8:	8a 00                	mov    (%eax),%al
  800eca:	0f b6 c0             	movzbl %al,%eax
  800ecd:	29 c2                	sub    %eax,%edx
  800ecf:	89 d0                	mov    %edx,%eax
}
  800ed1:	5d                   	pop    %ebp
  800ed2:	c3                   	ret    

00800ed3 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ed3:	55                   	push   %ebp
  800ed4:	89 e5                	mov    %esp,%ebp
  800ed6:	83 ec 04             	sub    $0x4,%esp
  800ed9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edc:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800edf:	eb 12                	jmp    800ef3 <strchr+0x20>
		if (*s == c)
  800ee1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee4:	8a 00                	mov    (%eax),%al
  800ee6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ee9:	75 05                	jne    800ef0 <strchr+0x1d>
			return (char *) s;
  800eeb:	8b 45 08             	mov    0x8(%ebp),%eax
  800eee:	eb 11                	jmp    800f01 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ef0:	ff 45 08             	incl   0x8(%ebp)
  800ef3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef6:	8a 00                	mov    (%eax),%al
  800ef8:	84 c0                	test   %al,%al
  800efa:	75 e5                	jne    800ee1 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800efc:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f01:	c9                   	leave  
  800f02:	c3                   	ret    

00800f03 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f03:	55                   	push   %ebp
  800f04:	89 e5                	mov    %esp,%ebp
  800f06:	83 ec 04             	sub    $0x4,%esp
  800f09:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f0c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f0f:	eb 0d                	jmp    800f1e <strfind+0x1b>
		if (*s == c)
  800f11:	8b 45 08             	mov    0x8(%ebp),%eax
  800f14:	8a 00                	mov    (%eax),%al
  800f16:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f19:	74 0e                	je     800f29 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f1b:	ff 45 08             	incl   0x8(%ebp)
  800f1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f21:	8a 00                	mov    (%eax),%al
  800f23:	84 c0                	test   %al,%al
  800f25:	75 ea                	jne    800f11 <strfind+0xe>
  800f27:	eb 01                	jmp    800f2a <strfind+0x27>
		if (*s == c)
			break;
  800f29:	90                   	nop
	return (char *) s;
  800f2a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f2d:	c9                   	leave  
  800f2e:	c3                   	ret    

00800f2f <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f2f:	55                   	push   %ebp
  800f30:	89 e5                	mov    %esp,%ebp
  800f32:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f35:	8b 45 08             	mov    0x8(%ebp),%eax
  800f38:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f3b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f3f:	76 63                	jbe    800fa4 <memset+0x75>
		uint64 data_block = c;
  800f41:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f44:	99                   	cltd   
  800f45:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f48:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f4e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f51:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f55:	c1 e0 08             	shl    $0x8,%eax
  800f58:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f5b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f61:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f64:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f68:	c1 e0 10             	shl    $0x10,%eax
  800f6b:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f6e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f74:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f77:	89 c2                	mov    %eax,%edx
  800f79:	b8 00 00 00 00       	mov    $0x0,%eax
  800f7e:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f81:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f84:	eb 18                	jmp    800f9e <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f86:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f89:	8d 41 08             	lea    0x8(%ecx),%eax
  800f8c:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f92:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f95:	89 01                	mov    %eax,(%ecx)
  800f97:	89 51 04             	mov    %edx,0x4(%ecx)
  800f9a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f9e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fa2:	77 e2                	ja     800f86 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fa4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa8:	74 23                	je     800fcd <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800faa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fad:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fb0:	eb 0e                	jmp    800fc0 <memset+0x91>
			*p8++ = (uint8)c;
  800fb2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fb5:	8d 50 01             	lea    0x1(%eax),%edx
  800fb8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fbb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fbe:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fc0:	8b 45 10             	mov    0x10(%ebp),%eax
  800fc3:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fc6:	89 55 10             	mov    %edx,0x10(%ebp)
  800fc9:	85 c0                	test   %eax,%eax
  800fcb:	75 e5                	jne    800fb2 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fcd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fd0:	c9                   	leave  
  800fd1:	c3                   	ret    

00800fd2 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fd2:	55                   	push   %ebp
  800fd3:	89 e5                	mov    %esp,%ebp
  800fd5:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fdb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fde:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fe4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fe8:	76 24                	jbe    80100e <memcpy+0x3c>
		while(n >= 8){
  800fea:	eb 1c                	jmp    801008 <memcpy+0x36>
			*d64 = *s64;
  800fec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fef:	8b 50 04             	mov    0x4(%eax),%edx
  800ff2:	8b 00                	mov    (%eax),%eax
  800ff4:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800ff7:	89 01                	mov    %eax,(%ecx)
  800ff9:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800ffc:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801000:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801004:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801008:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80100c:	77 de                	ja     800fec <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80100e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801012:	74 31                	je     801045 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801014:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801017:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80101a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801020:	eb 16                	jmp    801038 <memcpy+0x66>
			*d8++ = *s8++;
  801022:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801025:	8d 50 01             	lea    0x1(%eax),%edx
  801028:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80102b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80102e:	8d 4a 01             	lea    0x1(%edx),%ecx
  801031:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801034:	8a 12                	mov    (%edx),%dl
  801036:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801038:	8b 45 10             	mov    0x10(%ebp),%eax
  80103b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80103e:	89 55 10             	mov    %edx,0x10(%ebp)
  801041:	85 c0                	test   %eax,%eax
  801043:	75 dd                	jne    801022 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801045:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801048:	c9                   	leave  
  801049:	c3                   	ret    

0080104a <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80104a:	55                   	push   %ebp
  80104b:	89 e5                	mov    %esp,%ebp
  80104d:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801050:	8b 45 0c             	mov    0xc(%ebp),%eax
  801053:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801056:	8b 45 08             	mov    0x8(%ebp),%eax
  801059:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80105c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80105f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801062:	73 50                	jae    8010b4 <memmove+0x6a>
  801064:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801067:	8b 45 10             	mov    0x10(%ebp),%eax
  80106a:	01 d0                	add    %edx,%eax
  80106c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80106f:	76 43                	jbe    8010b4 <memmove+0x6a>
		s += n;
  801071:	8b 45 10             	mov    0x10(%ebp),%eax
  801074:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801077:	8b 45 10             	mov    0x10(%ebp),%eax
  80107a:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80107d:	eb 10                	jmp    80108f <memmove+0x45>
			*--d = *--s;
  80107f:	ff 4d f8             	decl   -0x8(%ebp)
  801082:	ff 4d fc             	decl   -0x4(%ebp)
  801085:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801088:	8a 10                	mov    (%eax),%dl
  80108a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108d:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80108f:	8b 45 10             	mov    0x10(%ebp),%eax
  801092:	8d 50 ff             	lea    -0x1(%eax),%edx
  801095:	89 55 10             	mov    %edx,0x10(%ebp)
  801098:	85 c0                	test   %eax,%eax
  80109a:	75 e3                	jne    80107f <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80109c:	eb 23                	jmp    8010c1 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80109e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010a1:	8d 50 01             	lea    0x1(%eax),%edx
  8010a4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010a7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010aa:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010ad:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010b0:	8a 12                	mov    (%edx),%dl
  8010b2:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010ba:	89 55 10             	mov    %edx,0x10(%ebp)
  8010bd:	85 c0                	test   %eax,%eax
  8010bf:	75 dd                	jne    80109e <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010c1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010c4:	c9                   	leave  
  8010c5:	c3                   	ret    

008010c6 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010c6:	55                   	push   %ebp
  8010c7:	89 e5                	mov    %esp,%ebp
  8010c9:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010d5:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010d8:	eb 2a                	jmp    801104 <memcmp+0x3e>
		if (*s1 != *s2)
  8010da:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010dd:	8a 10                	mov    (%eax),%dl
  8010df:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010e2:	8a 00                	mov    (%eax),%al
  8010e4:	38 c2                	cmp    %al,%dl
  8010e6:	74 16                	je     8010fe <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010eb:	8a 00                	mov    (%eax),%al
  8010ed:	0f b6 d0             	movzbl %al,%edx
  8010f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010f3:	8a 00                	mov    (%eax),%al
  8010f5:	0f b6 c0             	movzbl %al,%eax
  8010f8:	29 c2                	sub    %eax,%edx
  8010fa:	89 d0                	mov    %edx,%eax
  8010fc:	eb 18                	jmp    801116 <memcmp+0x50>
		s1++, s2++;
  8010fe:	ff 45 fc             	incl   -0x4(%ebp)
  801101:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801104:	8b 45 10             	mov    0x10(%ebp),%eax
  801107:	8d 50 ff             	lea    -0x1(%eax),%edx
  80110a:	89 55 10             	mov    %edx,0x10(%ebp)
  80110d:	85 c0                	test   %eax,%eax
  80110f:	75 c9                	jne    8010da <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801111:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801116:	c9                   	leave  
  801117:	c3                   	ret    

00801118 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801118:	55                   	push   %ebp
  801119:	89 e5                	mov    %esp,%ebp
  80111b:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80111e:	8b 55 08             	mov    0x8(%ebp),%edx
  801121:	8b 45 10             	mov    0x10(%ebp),%eax
  801124:	01 d0                	add    %edx,%eax
  801126:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801129:	eb 15                	jmp    801140 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80112b:	8b 45 08             	mov    0x8(%ebp),%eax
  80112e:	8a 00                	mov    (%eax),%al
  801130:	0f b6 d0             	movzbl %al,%edx
  801133:	8b 45 0c             	mov    0xc(%ebp),%eax
  801136:	0f b6 c0             	movzbl %al,%eax
  801139:	39 c2                	cmp    %eax,%edx
  80113b:	74 0d                	je     80114a <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80113d:	ff 45 08             	incl   0x8(%ebp)
  801140:	8b 45 08             	mov    0x8(%ebp),%eax
  801143:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801146:	72 e3                	jb     80112b <memfind+0x13>
  801148:	eb 01                	jmp    80114b <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80114a:	90                   	nop
	return (void *) s;
  80114b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80114e:	c9                   	leave  
  80114f:	c3                   	ret    

00801150 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801150:	55                   	push   %ebp
  801151:	89 e5                	mov    %esp,%ebp
  801153:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801156:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80115d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801164:	eb 03                	jmp    801169 <strtol+0x19>
		s++;
  801166:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801169:	8b 45 08             	mov    0x8(%ebp),%eax
  80116c:	8a 00                	mov    (%eax),%al
  80116e:	3c 20                	cmp    $0x20,%al
  801170:	74 f4                	je     801166 <strtol+0x16>
  801172:	8b 45 08             	mov    0x8(%ebp),%eax
  801175:	8a 00                	mov    (%eax),%al
  801177:	3c 09                	cmp    $0x9,%al
  801179:	74 eb                	je     801166 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80117b:	8b 45 08             	mov    0x8(%ebp),%eax
  80117e:	8a 00                	mov    (%eax),%al
  801180:	3c 2b                	cmp    $0x2b,%al
  801182:	75 05                	jne    801189 <strtol+0x39>
		s++;
  801184:	ff 45 08             	incl   0x8(%ebp)
  801187:	eb 13                	jmp    80119c <strtol+0x4c>
	else if (*s == '-')
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	8a 00                	mov    (%eax),%al
  80118e:	3c 2d                	cmp    $0x2d,%al
  801190:	75 0a                	jne    80119c <strtol+0x4c>
		s++, neg = 1;
  801192:	ff 45 08             	incl   0x8(%ebp)
  801195:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80119c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011a0:	74 06                	je     8011a8 <strtol+0x58>
  8011a2:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011a6:	75 20                	jne    8011c8 <strtol+0x78>
  8011a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ab:	8a 00                	mov    (%eax),%al
  8011ad:	3c 30                	cmp    $0x30,%al
  8011af:	75 17                	jne    8011c8 <strtol+0x78>
  8011b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b4:	40                   	inc    %eax
  8011b5:	8a 00                	mov    (%eax),%al
  8011b7:	3c 78                	cmp    $0x78,%al
  8011b9:	75 0d                	jne    8011c8 <strtol+0x78>
		s += 2, base = 16;
  8011bb:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011bf:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011c6:	eb 28                	jmp    8011f0 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011c8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011cc:	75 15                	jne    8011e3 <strtol+0x93>
  8011ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d1:	8a 00                	mov    (%eax),%al
  8011d3:	3c 30                	cmp    $0x30,%al
  8011d5:	75 0c                	jne    8011e3 <strtol+0x93>
		s++, base = 8;
  8011d7:	ff 45 08             	incl   0x8(%ebp)
  8011da:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011e1:	eb 0d                	jmp    8011f0 <strtol+0xa0>
	else if (base == 0)
  8011e3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011e7:	75 07                	jne    8011f0 <strtol+0xa0>
		base = 10;
  8011e9:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f3:	8a 00                	mov    (%eax),%al
  8011f5:	3c 2f                	cmp    $0x2f,%al
  8011f7:	7e 19                	jle    801212 <strtol+0xc2>
  8011f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fc:	8a 00                	mov    (%eax),%al
  8011fe:	3c 39                	cmp    $0x39,%al
  801200:	7f 10                	jg     801212 <strtol+0xc2>
			dig = *s - '0';
  801202:	8b 45 08             	mov    0x8(%ebp),%eax
  801205:	8a 00                	mov    (%eax),%al
  801207:	0f be c0             	movsbl %al,%eax
  80120a:	83 e8 30             	sub    $0x30,%eax
  80120d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801210:	eb 42                	jmp    801254 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801212:	8b 45 08             	mov    0x8(%ebp),%eax
  801215:	8a 00                	mov    (%eax),%al
  801217:	3c 60                	cmp    $0x60,%al
  801219:	7e 19                	jle    801234 <strtol+0xe4>
  80121b:	8b 45 08             	mov    0x8(%ebp),%eax
  80121e:	8a 00                	mov    (%eax),%al
  801220:	3c 7a                	cmp    $0x7a,%al
  801222:	7f 10                	jg     801234 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801224:	8b 45 08             	mov    0x8(%ebp),%eax
  801227:	8a 00                	mov    (%eax),%al
  801229:	0f be c0             	movsbl %al,%eax
  80122c:	83 e8 57             	sub    $0x57,%eax
  80122f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801232:	eb 20                	jmp    801254 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801234:	8b 45 08             	mov    0x8(%ebp),%eax
  801237:	8a 00                	mov    (%eax),%al
  801239:	3c 40                	cmp    $0x40,%al
  80123b:	7e 39                	jle    801276 <strtol+0x126>
  80123d:	8b 45 08             	mov    0x8(%ebp),%eax
  801240:	8a 00                	mov    (%eax),%al
  801242:	3c 5a                	cmp    $0x5a,%al
  801244:	7f 30                	jg     801276 <strtol+0x126>
			dig = *s - 'A' + 10;
  801246:	8b 45 08             	mov    0x8(%ebp),%eax
  801249:	8a 00                	mov    (%eax),%al
  80124b:	0f be c0             	movsbl %al,%eax
  80124e:	83 e8 37             	sub    $0x37,%eax
  801251:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801254:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801257:	3b 45 10             	cmp    0x10(%ebp),%eax
  80125a:	7d 19                	jge    801275 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80125c:	ff 45 08             	incl   0x8(%ebp)
  80125f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801262:	0f af 45 10          	imul   0x10(%ebp),%eax
  801266:	89 c2                	mov    %eax,%edx
  801268:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80126b:	01 d0                	add    %edx,%eax
  80126d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801270:	e9 7b ff ff ff       	jmp    8011f0 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801275:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801276:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80127a:	74 08                	je     801284 <strtol+0x134>
		*endptr = (char *) s;
  80127c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80127f:	8b 55 08             	mov    0x8(%ebp),%edx
  801282:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801284:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801288:	74 07                	je     801291 <strtol+0x141>
  80128a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80128d:	f7 d8                	neg    %eax
  80128f:	eb 03                	jmp    801294 <strtol+0x144>
  801291:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801294:	c9                   	leave  
  801295:	c3                   	ret    

00801296 <ltostr>:

void
ltostr(long value, char *str)
{
  801296:	55                   	push   %ebp
  801297:	89 e5                	mov    %esp,%ebp
  801299:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80129c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012a3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012aa:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012ae:	79 13                	jns    8012c3 <ltostr+0x2d>
	{
		neg = 1;
  8012b0:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ba:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012bd:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012c0:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c6:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012cb:	99                   	cltd   
  8012cc:	f7 f9                	idiv   %ecx
  8012ce:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012d1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012d4:	8d 50 01             	lea    0x1(%eax),%edx
  8012d7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012da:	89 c2                	mov    %eax,%edx
  8012dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012df:	01 d0                	add    %edx,%eax
  8012e1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012e4:	83 c2 30             	add    $0x30,%edx
  8012e7:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012e9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012ec:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012f1:	f7 e9                	imul   %ecx
  8012f3:	c1 fa 02             	sar    $0x2,%edx
  8012f6:	89 c8                	mov    %ecx,%eax
  8012f8:	c1 f8 1f             	sar    $0x1f,%eax
  8012fb:	29 c2                	sub    %eax,%edx
  8012fd:	89 d0                	mov    %edx,%eax
  8012ff:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801302:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801306:	75 bb                	jne    8012c3 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801308:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80130f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801312:	48                   	dec    %eax
  801313:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801316:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80131a:	74 3d                	je     801359 <ltostr+0xc3>
		start = 1 ;
  80131c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801323:	eb 34                	jmp    801359 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801325:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801328:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132b:	01 d0                	add    %edx,%eax
  80132d:	8a 00                	mov    (%eax),%al
  80132f:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801332:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801335:	8b 45 0c             	mov    0xc(%ebp),%eax
  801338:	01 c2                	add    %eax,%edx
  80133a:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80133d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801340:	01 c8                	add    %ecx,%eax
  801342:	8a 00                	mov    (%eax),%al
  801344:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801346:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801349:	8b 45 0c             	mov    0xc(%ebp),%eax
  80134c:	01 c2                	add    %eax,%edx
  80134e:	8a 45 eb             	mov    -0x15(%ebp),%al
  801351:	88 02                	mov    %al,(%edx)
		start++ ;
  801353:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801356:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801359:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80135c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80135f:	7c c4                	jl     801325 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801361:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801364:	8b 45 0c             	mov    0xc(%ebp),%eax
  801367:	01 d0                	add    %edx,%eax
  801369:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80136c:	90                   	nop
  80136d:	c9                   	leave  
  80136e:	c3                   	ret    

0080136f <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80136f:	55                   	push   %ebp
  801370:	89 e5                	mov    %esp,%ebp
  801372:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801375:	ff 75 08             	pushl  0x8(%ebp)
  801378:	e8 c4 f9 ff ff       	call   800d41 <strlen>
  80137d:	83 c4 04             	add    $0x4,%esp
  801380:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801383:	ff 75 0c             	pushl  0xc(%ebp)
  801386:	e8 b6 f9 ff ff       	call   800d41 <strlen>
  80138b:	83 c4 04             	add    $0x4,%esp
  80138e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801391:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801398:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80139f:	eb 17                	jmp    8013b8 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013a1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8013a7:	01 c2                	add    %eax,%edx
  8013a9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8013af:	01 c8                	add    %ecx,%eax
  8013b1:	8a 00                	mov    (%eax),%al
  8013b3:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013b5:	ff 45 fc             	incl   -0x4(%ebp)
  8013b8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013bb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013be:	7c e1                	jl     8013a1 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013c0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013c7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013ce:	eb 1f                	jmp    8013ef <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013d0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013d3:	8d 50 01             	lea    0x1(%eax),%edx
  8013d6:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013d9:	89 c2                	mov    %eax,%edx
  8013db:	8b 45 10             	mov    0x10(%ebp),%eax
  8013de:	01 c2                	add    %eax,%edx
  8013e0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e6:	01 c8                	add    %ecx,%eax
  8013e8:	8a 00                	mov    (%eax),%al
  8013ea:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013ec:	ff 45 f8             	incl   -0x8(%ebp)
  8013ef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013f2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013f5:	7c d9                	jl     8013d0 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013f7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013fa:	8b 45 10             	mov    0x10(%ebp),%eax
  8013fd:	01 d0                	add    %edx,%eax
  8013ff:	c6 00 00             	movb   $0x0,(%eax)
}
  801402:	90                   	nop
  801403:	c9                   	leave  
  801404:	c3                   	ret    

00801405 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801405:	55                   	push   %ebp
  801406:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801408:	8b 45 14             	mov    0x14(%ebp),%eax
  80140b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801411:	8b 45 14             	mov    0x14(%ebp),%eax
  801414:	8b 00                	mov    (%eax),%eax
  801416:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80141d:	8b 45 10             	mov    0x10(%ebp),%eax
  801420:	01 d0                	add    %edx,%eax
  801422:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801428:	eb 0c                	jmp    801436 <strsplit+0x31>
			*string++ = 0;
  80142a:	8b 45 08             	mov    0x8(%ebp),%eax
  80142d:	8d 50 01             	lea    0x1(%eax),%edx
  801430:	89 55 08             	mov    %edx,0x8(%ebp)
  801433:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801436:	8b 45 08             	mov    0x8(%ebp),%eax
  801439:	8a 00                	mov    (%eax),%al
  80143b:	84 c0                	test   %al,%al
  80143d:	74 18                	je     801457 <strsplit+0x52>
  80143f:	8b 45 08             	mov    0x8(%ebp),%eax
  801442:	8a 00                	mov    (%eax),%al
  801444:	0f be c0             	movsbl %al,%eax
  801447:	50                   	push   %eax
  801448:	ff 75 0c             	pushl  0xc(%ebp)
  80144b:	e8 83 fa ff ff       	call   800ed3 <strchr>
  801450:	83 c4 08             	add    $0x8,%esp
  801453:	85 c0                	test   %eax,%eax
  801455:	75 d3                	jne    80142a <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801457:	8b 45 08             	mov    0x8(%ebp),%eax
  80145a:	8a 00                	mov    (%eax),%al
  80145c:	84 c0                	test   %al,%al
  80145e:	74 5a                	je     8014ba <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801460:	8b 45 14             	mov    0x14(%ebp),%eax
  801463:	8b 00                	mov    (%eax),%eax
  801465:	83 f8 0f             	cmp    $0xf,%eax
  801468:	75 07                	jne    801471 <strsplit+0x6c>
		{
			return 0;
  80146a:	b8 00 00 00 00       	mov    $0x0,%eax
  80146f:	eb 66                	jmp    8014d7 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801471:	8b 45 14             	mov    0x14(%ebp),%eax
  801474:	8b 00                	mov    (%eax),%eax
  801476:	8d 48 01             	lea    0x1(%eax),%ecx
  801479:	8b 55 14             	mov    0x14(%ebp),%edx
  80147c:	89 0a                	mov    %ecx,(%edx)
  80147e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801485:	8b 45 10             	mov    0x10(%ebp),%eax
  801488:	01 c2                	add    %eax,%edx
  80148a:	8b 45 08             	mov    0x8(%ebp),%eax
  80148d:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80148f:	eb 03                	jmp    801494 <strsplit+0x8f>
			string++;
  801491:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801494:	8b 45 08             	mov    0x8(%ebp),%eax
  801497:	8a 00                	mov    (%eax),%al
  801499:	84 c0                	test   %al,%al
  80149b:	74 8b                	je     801428 <strsplit+0x23>
  80149d:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a0:	8a 00                	mov    (%eax),%al
  8014a2:	0f be c0             	movsbl %al,%eax
  8014a5:	50                   	push   %eax
  8014a6:	ff 75 0c             	pushl  0xc(%ebp)
  8014a9:	e8 25 fa ff ff       	call   800ed3 <strchr>
  8014ae:	83 c4 08             	add    $0x8,%esp
  8014b1:	85 c0                	test   %eax,%eax
  8014b3:	74 dc                	je     801491 <strsplit+0x8c>
			string++;
	}
  8014b5:	e9 6e ff ff ff       	jmp    801428 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014ba:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014bb:	8b 45 14             	mov    0x14(%ebp),%eax
  8014be:	8b 00                	mov    (%eax),%eax
  8014c0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ca:	01 d0                	add    %edx,%eax
  8014cc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014d2:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014d7:	c9                   	leave  
  8014d8:	c3                   	ret    

008014d9 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014d9:	55                   	push   %ebp
  8014da:	89 e5                	mov    %esp,%ebp
  8014dc:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014df:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014e5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014ec:	eb 4a                	jmp    801538 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014ee:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f4:	01 c2                	add    %eax,%edx
  8014f6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014fc:	01 c8                	add    %ecx,%eax
  8014fe:	8a 00                	mov    (%eax),%al
  801500:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801502:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801505:	8b 45 0c             	mov    0xc(%ebp),%eax
  801508:	01 d0                	add    %edx,%eax
  80150a:	8a 00                	mov    (%eax),%al
  80150c:	3c 40                	cmp    $0x40,%al
  80150e:	7e 25                	jle    801535 <str2lower+0x5c>
  801510:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801513:	8b 45 0c             	mov    0xc(%ebp),%eax
  801516:	01 d0                	add    %edx,%eax
  801518:	8a 00                	mov    (%eax),%al
  80151a:	3c 5a                	cmp    $0x5a,%al
  80151c:	7f 17                	jg     801535 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80151e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801521:	8b 45 08             	mov    0x8(%ebp),%eax
  801524:	01 d0                	add    %edx,%eax
  801526:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801529:	8b 55 08             	mov    0x8(%ebp),%edx
  80152c:	01 ca                	add    %ecx,%edx
  80152e:	8a 12                	mov    (%edx),%dl
  801530:	83 c2 20             	add    $0x20,%edx
  801533:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801535:	ff 45 fc             	incl   -0x4(%ebp)
  801538:	ff 75 0c             	pushl  0xc(%ebp)
  80153b:	e8 01 f8 ff ff       	call   800d41 <strlen>
  801540:	83 c4 04             	add    $0x4,%esp
  801543:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801546:	7f a6                	jg     8014ee <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801548:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80154b:	c9                   	leave  
  80154c:	c3                   	ret    

0080154d <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80154d:	55                   	push   %ebp
  80154e:	89 e5                	mov    %esp,%ebp
  801550:	57                   	push   %edi
  801551:	56                   	push   %esi
  801552:	53                   	push   %ebx
  801553:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801556:	8b 45 08             	mov    0x8(%ebp),%eax
  801559:	8b 55 0c             	mov    0xc(%ebp),%edx
  80155c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80155f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801562:	8b 7d 18             	mov    0x18(%ebp),%edi
  801565:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801568:	cd 30                	int    $0x30
  80156a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80156d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801570:	83 c4 10             	add    $0x10,%esp
  801573:	5b                   	pop    %ebx
  801574:	5e                   	pop    %esi
  801575:	5f                   	pop    %edi
  801576:	5d                   	pop    %ebp
  801577:	c3                   	ret    

00801578 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801578:	55                   	push   %ebp
  801579:	89 e5                	mov    %esp,%ebp
  80157b:	83 ec 04             	sub    $0x4,%esp
  80157e:	8b 45 10             	mov    0x10(%ebp),%eax
  801581:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801584:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801587:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80158b:	8b 45 08             	mov    0x8(%ebp),%eax
  80158e:	6a 00                	push   $0x0
  801590:	51                   	push   %ecx
  801591:	52                   	push   %edx
  801592:	ff 75 0c             	pushl  0xc(%ebp)
  801595:	50                   	push   %eax
  801596:	6a 00                	push   $0x0
  801598:	e8 b0 ff ff ff       	call   80154d <syscall>
  80159d:	83 c4 18             	add    $0x18,%esp
}
  8015a0:	90                   	nop
  8015a1:	c9                   	leave  
  8015a2:	c3                   	ret    

008015a3 <sys_cgetc>:

int
sys_cgetc(void)
{
  8015a3:	55                   	push   %ebp
  8015a4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015a6:	6a 00                	push   $0x0
  8015a8:	6a 00                	push   $0x0
  8015aa:	6a 00                	push   $0x0
  8015ac:	6a 00                	push   $0x0
  8015ae:	6a 00                	push   $0x0
  8015b0:	6a 02                	push   $0x2
  8015b2:	e8 96 ff ff ff       	call   80154d <syscall>
  8015b7:	83 c4 18             	add    $0x18,%esp
}
  8015ba:	c9                   	leave  
  8015bb:	c3                   	ret    

008015bc <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015bc:	55                   	push   %ebp
  8015bd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015bf:	6a 00                	push   $0x0
  8015c1:	6a 00                	push   $0x0
  8015c3:	6a 00                	push   $0x0
  8015c5:	6a 00                	push   $0x0
  8015c7:	6a 00                	push   $0x0
  8015c9:	6a 03                	push   $0x3
  8015cb:	e8 7d ff ff ff       	call   80154d <syscall>
  8015d0:	83 c4 18             	add    $0x18,%esp
}
  8015d3:	90                   	nop
  8015d4:	c9                   	leave  
  8015d5:	c3                   	ret    

008015d6 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015d6:	55                   	push   %ebp
  8015d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015d9:	6a 00                	push   $0x0
  8015db:	6a 00                	push   $0x0
  8015dd:	6a 00                	push   $0x0
  8015df:	6a 00                	push   $0x0
  8015e1:	6a 00                	push   $0x0
  8015e3:	6a 04                	push   $0x4
  8015e5:	e8 63 ff ff ff       	call   80154d <syscall>
  8015ea:	83 c4 18             	add    $0x18,%esp
}
  8015ed:	90                   	nop
  8015ee:	c9                   	leave  
  8015ef:	c3                   	ret    

008015f0 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015f0:	55                   	push   %ebp
  8015f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f9:	6a 00                	push   $0x0
  8015fb:	6a 00                	push   $0x0
  8015fd:	6a 00                	push   $0x0
  8015ff:	52                   	push   %edx
  801600:	50                   	push   %eax
  801601:	6a 08                	push   $0x8
  801603:	e8 45 ff ff ff       	call   80154d <syscall>
  801608:	83 c4 18             	add    $0x18,%esp
}
  80160b:	c9                   	leave  
  80160c:	c3                   	ret    

0080160d <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80160d:	55                   	push   %ebp
  80160e:	89 e5                	mov    %esp,%ebp
  801610:	56                   	push   %esi
  801611:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801612:	8b 75 18             	mov    0x18(%ebp),%esi
  801615:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801618:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80161b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80161e:	8b 45 08             	mov    0x8(%ebp),%eax
  801621:	56                   	push   %esi
  801622:	53                   	push   %ebx
  801623:	51                   	push   %ecx
  801624:	52                   	push   %edx
  801625:	50                   	push   %eax
  801626:	6a 09                	push   $0x9
  801628:	e8 20 ff ff ff       	call   80154d <syscall>
  80162d:	83 c4 18             	add    $0x18,%esp
}
  801630:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801633:	5b                   	pop    %ebx
  801634:	5e                   	pop    %esi
  801635:	5d                   	pop    %ebp
  801636:	c3                   	ret    

00801637 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801637:	55                   	push   %ebp
  801638:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80163a:	6a 00                	push   $0x0
  80163c:	6a 00                	push   $0x0
  80163e:	6a 00                	push   $0x0
  801640:	6a 00                	push   $0x0
  801642:	ff 75 08             	pushl  0x8(%ebp)
  801645:	6a 0a                	push   $0xa
  801647:	e8 01 ff ff ff       	call   80154d <syscall>
  80164c:	83 c4 18             	add    $0x18,%esp
}
  80164f:	c9                   	leave  
  801650:	c3                   	ret    

00801651 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801651:	55                   	push   %ebp
  801652:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801654:	6a 00                	push   $0x0
  801656:	6a 00                	push   $0x0
  801658:	6a 00                	push   $0x0
  80165a:	ff 75 0c             	pushl  0xc(%ebp)
  80165d:	ff 75 08             	pushl  0x8(%ebp)
  801660:	6a 0b                	push   $0xb
  801662:	e8 e6 fe ff ff       	call   80154d <syscall>
  801667:	83 c4 18             	add    $0x18,%esp
}
  80166a:	c9                   	leave  
  80166b:	c3                   	ret    

0080166c <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80166c:	55                   	push   %ebp
  80166d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80166f:	6a 00                	push   $0x0
  801671:	6a 00                	push   $0x0
  801673:	6a 00                	push   $0x0
  801675:	6a 00                	push   $0x0
  801677:	6a 00                	push   $0x0
  801679:	6a 0c                	push   $0xc
  80167b:	e8 cd fe ff ff       	call   80154d <syscall>
  801680:	83 c4 18             	add    $0x18,%esp
}
  801683:	c9                   	leave  
  801684:	c3                   	ret    

00801685 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801685:	55                   	push   %ebp
  801686:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	6a 00                	push   $0x0
  801692:	6a 0d                	push   $0xd
  801694:	e8 b4 fe ff ff       	call   80154d <syscall>
  801699:	83 c4 18             	add    $0x18,%esp
}
  80169c:	c9                   	leave  
  80169d:	c3                   	ret    

0080169e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80169e:	55                   	push   %ebp
  80169f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 0e                	push   $0xe
  8016ad:	e8 9b fe ff ff       	call   80154d <syscall>
  8016b2:	83 c4 18             	add    $0x18,%esp
}
  8016b5:	c9                   	leave  
  8016b6:	c3                   	ret    

008016b7 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016b7:	55                   	push   %ebp
  8016b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016ba:	6a 00                	push   $0x0
  8016bc:	6a 00                	push   $0x0
  8016be:	6a 00                	push   $0x0
  8016c0:	6a 00                	push   $0x0
  8016c2:	6a 00                	push   $0x0
  8016c4:	6a 0f                	push   $0xf
  8016c6:	e8 82 fe ff ff       	call   80154d <syscall>
  8016cb:	83 c4 18             	add    $0x18,%esp
}
  8016ce:	c9                   	leave  
  8016cf:	c3                   	ret    

008016d0 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016d0:	55                   	push   %ebp
  8016d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016d3:	6a 00                	push   $0x0
  8016d5:	6a 00                	push   $0x0
  8016d7:	6a 00                	push   $0x0
  8016d9:	6a 00                	push   $0x0
  8016db:	ff 75 08             	pushl  0x8(%ebp)
  8016de:	6a 10                	push   $0x10
  8016e0:	e8 68 fe ff ff       	call   80154d <syscall>
  8016e5:	83 c4 18             	add    $0x18,%esp
}
  8016e8:	c9                   	leave  
  8016e9:	c3                   	ret    

008016ea <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016ea:	55                   	push   %ebp
  8016eb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016ed:	6a 00                	push   $0x0
  8016ef:	6a 00                	push   $0x0
  8016f1:	6a 00                	push   $0x0
  8016f3:	6a 00                	push   $0x0
  8016f5:	6a 00                	push   $0x0
  8016f7:	6a 11                	push   $0x11
  8016f9:	e8 4f fe ff ff       	call   80154d <syscall>
  8016fe:	83 c4 18             	add    $0x18,%esp
}
  801701:	90                   	nop
  801702:	c9                   	leave  
  801703:	c3                   	ret    

00801704 <sys_cputc>:

void
sys_cputc(const char c)
{
  801704:	55                   	push   %ebp
  801705:	89 e5                	mov    %esp,%ebp
  801707:	83 ec 04             	sub    $0x4,%esp
  80170a:	8b 45 08             	mov    0x8(%ebp),%eax
  80170d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801710:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801714:	6a 00                	push   $0x0
  801716:	6a 00                	push   $0x0
  801718:	6a 00                	push   $0x0
  80171a:	6a 00                	push   $0x0
  80171c:	50                   	push   %eax
  80171d:	6a 01                	push   $0x1
  80171f:	e8 29 fe ff ff       	call   80154d <syscall>
  801724:	83 c4 18             	add    $0x18,%esp
}
  801727:	90                   	nop
  801728:	c9                   	leave  
  801729:	c3                   	ret    

0080172a <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80172a:	55                   	push   %ebp
  80172b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80172d:	6a 00                	push   $0x0
  80172f:	6a 00                	push   $0x0
  801731:	6a 00                	push   $0x0
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	6a 14                	push   $0x14
  801739:	e8 0f fe ff ff       	call   80154d <syscall>
  80173e:	83 c4 18             	add    $0x18,%esp
}
  801741:	90                   	nop
  801742:	c9                   	leave  
  801743:	c3                   	ret    

00801744 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801744:	55                   	push   %ebp
  801745:	89 e5                	mov    %esp,%ebp
  801747:	83 ec 04             	sub    $0x4,%esp
  80174a:	8b 45 10             	mov    0x10(%ebp),%eax
  80174d:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801750:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801753:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801757:	8b 45 08             	mov    0x8(%ebp),%eax
  80175a:	6a 00                	push   $0x0
  80175c:	51                   	push   %ecx
  80175d:	52                   	push   %edx
  80175e:	ff 75 0c             	pushl  0xc(%ebp)
  801761:	50                   	push   %eax
  801762:	6a 15                	push   $0x15
  801764:	e8 e4 fd ff ff       	call   80154d <syscall>
  801769:	83 c4 18             	add    $0x18,%esp
}
  80176c:	c9                   	leave  
  80176d:	c3                   	ret    

0080176e <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80176e:	55                   	push   %ebp
  80176f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801771:	8b 55 10             	mov    0x10(%ebp),%edx
  801774:	8b 45 0c             	mov    0xc(%ebp),%eax
  801777:	6a 00                	push   $0x0
  801779:	6a 00                	push   $0x0
  80177b:	52                   	push   %edx
  80177c:	50                   	push   %eax
  80177d:	ff 75 08             	pushl  0x8(%ebp)
  801780:	6a 16                	push   $0x16
  801782:	e8 c6 fd ff ff       	call   80154d <syscall>
  801787:	83 c4 18             	add    $0x18,%esp
}
  80178a:	c9                   	leave  
  80178b:	c3                   	ret    

0080178c <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80178c:	55                   	push   %ebp
  80178d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80178f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801792:	8b 45 08             	mov    0x8(%ebp),%eax
  801795:	6a 00                	push   $0x0
  801797:	6a 00                	push   $0x0
  801799:	6a 00                	push   $0x0
  80179b:	52                   	push   %edx
  80179c:	50                   	push   %eax
  80179d:	6a 17                	push   $0x17
  80179f:	e8 a9 fd ff ff       	call   80154d <syscall>
  8017a4:	83 c4 18             	add    $0x18,%esp
}
  8017a7:	c9                   	leave  
  8017a8:	c3                   	ret    

008017a9 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8017a9:	55                   	push   %ebp
  8017aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017ac:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017af:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b2:	6a 00                	push   $0x0
  8017b4:	6a 00                	push   $0x0
  8017b6:	6a 00                	push   $0x0
  8017b8:	52                   	push   %edx
  8017b9:	50                   	push   %eax
  8017ba:	6a 18                	push   $0x18
  8017bc:	e8 8c fd ff ff       	call   80154d <syscall>
  8017c1:	83 c4 18             	add    $0x18,%esp
}
  8017c4:	c9                   	leave  
  8017c5:	c3                   	ret    

008017c6 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017c6:	55                   	push   %ebp
  8017c7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cc:	6a 00                	push   $0x0
  8017ce:	ff 75 14             	pushl  0x14(%ebp)
  8017d1:	ff 75 10             	pushl  0x10(%ebp)
  8017d4:	ff 75 0c             	pushl  0xc(%ebp)
  8017d7:	50                   	push   %eax
  8017d8:	6a 19                	push   $0x19
  8017da:	e8 6e fd ff ff       	call   80154d <syscall>
  8017df:	83 c4 18             	add    $0x18,%esp
}
  8017e2:	c9                   	leave  
  8017e3:	c3                   	ret    

008017e4 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017e4:	55                   	push   %ebp
  8017e5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ea:	6a 00                	push   $0x0
  8017ec:	6a 00                	push   $0x0
  8017ee:	6a 00                	push   $0x0
  8017f0:	6a 00                	push   $0x0
  8017f2:	50                   	push   %eax
  8017f3:	6a 1a                	push   $0x1a
  8017f5:	e8 53 fd ff ff       	call   80154d <syscall>
  8017fa:	83 c4 18             	add    $0x18,%esp
}
  8017fd:	90                   	nop
  8017fe:	c9                   	leave  
  8017ff:	c3                   	ret    

00801800 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801800:	55                   	push   %ebp
  801801:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801803:	8b 45 08             	mov    0x8(%ebp),%eax
  801806:	6a 00                	push   $0x0
  801808:	6a 00                	push   $0x0
  80180a:	6a 00                	push   $0x0
  80180c:	6a 00                	push   $0x0
  80180e:	50                   	push   %eax
  80180f:	6a 1b                	push   $0x1b
  801811:	e8 37 fd ff ff       	call   80154d <syscall>
  801816:	83 c4 18             	add    $0x18,%esp
}
  801819:	c9                   	leave  
  80181a:	c3                   	ret    

0080181b <sys_getenvid>:

int32 sys_getenvid(void)
{
  80181b:	55                   	push   %ebp
  80181c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80181e:	6a 00                	push   $0x0
  801820:	6a 00                	push   $0x0
  801822:	6a 00                	push   $0x0
  801824:	6a 00                	push   $0x0
  801826:	6a 00                	push   $0x0
  801828:	6a 05                	push   $0x5
  80182a:	e8 1e fd ff ff       	call   80154d <syscall>
  80182f:	83 c4 18             	add    $0x18,%esp
}
  801832:	c9                   	leave  
  801833:	c3                   	ret    

00801834 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801834:	55                   	push   %ebp
  801835:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801837:	6a 00                	push   $0x0
  801839:	6a 00                	push   $0x0
  80183b:	6a 00                	push   $0x0
  80183d:	6a 00                	push   $0x0
  80183f:	6a 00                	push   $0x0
  801841:	6a 06                	push   $0x6
  801843:	e8 05 fd ff ff       	call   80154d <syscall>
  801848:	83 c4 18             	add    $0x18,%esp
}
  80184b:	c9                   	leave  
  80184c:	c3                   	ret    

0080184d <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80184d:	55                   	push   %ebp
  80184e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801850:	6a 00                	push   $0x0
  801852:	6a 00                	push   $0x0
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	6a 07                	push   $0x7
  80185c:	e8 ec fc ff ff       	call   80154d <syscall>
  801861:	83 c4 18             	add    $0x18,%esp
}
  801864:	c9                   	leave  
  801865:	c3                   	ret    

00801866 <sys_exit_env>:


void sys_exit_env(void)
{
  801866:	55                   	push   %ebp
  801867:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	6a 00                	push   $0x0
  801873:	6a 1c                	push   $0x1c
  801875:	e8 d3 fc ff ff       	call   80154d <syscall>
  80187a:	83 c4 18             	add    $0x18,%esp
}
  80187d:	90                   	nop
  80187e:	c9                   	leave  
  80187f:	c3                   	ret    

00801880 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801880:	55                   	push   %ebp
  801881:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801883:	6a 00                	push   $0x0
  801885:	6a 00                	push   $0x0
  801887:	ff 75 10             	pushl  0x10(%ebp)
  80188a:	ff 75 0c             	pushl  0xc(%ebp)
  80188d:	ff 75 08             	pushl  0x8(%ebp)
  801890:	6a 13                	push   $0x13
  801892:	e8 b6 fc ff ff       	call   80154d <syscall>
  801897:	83 c4 18             	add    $0x18,%esp
	return ;
  80189a:	90                   	nop
}
  80189b:	c9                   	leave  
  80189c:	c3                   	ret    

0080189d <sys_rcr2>:
uint32 sys_rcr2()
{
  80189d:	55                   	push   %ebp
  80189e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8018a0:	6a 00                	push   $0x0
  8018a2:	6a 00                	push   $0x0
  8018a4:	6a 00                	push   $0x0
  8018a6:	6a 00                	push   $0x0
  8018a8:	6a 00                	push   $0x0
  8018aa:	6a 1e                	push   $0x1e
  8018ac:	e8 9c fc ff ff       	call   80154d <syscall>
  8018b1:	83 c4 18             	add    $0x18,%esp
}
  8018b4:	c9                   	leave  
  8018b5:	c3                   	ret    

008018b6 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018b6:	55                   	push   %ebp
  8018b7:	89 e5                	mov    %esp,%ebp
  8018b9:	83 ec 04             	sub    $0x4,%esp
  8018bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8018bf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018c2:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018c6:	6a 00                	push   $0x0
  8018c8:	6a 00                	push   $0x0
  8018ca:	6a 00                	push   $0x0
  8018cc:	6a 00                	push   $0x0
  8018ce:	50                   	push   %eax
  8018cf:	6a 1f                	push   $0x1f
  8018d1:	e8 77 fc ff ff       	call   80154d <syscall>
  8018d6:	83 c4 18             	add    $0x18,%esp
	return ;
  8018d9:	90                   	nop
}
  8018da:	c9                   	leave  
  8018db:	c3                   	ret    

008018dc <rsttst>:
void rsttst()
{
  8018dc:	55                   	push   %ebp
  8018dd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018df:	6a 00                	push   $0x0
  8018e1:	6a 00                	push   $0x0
  8018e3:	6a 00                	push   $0x0
  8018e5:	6a 00                	push   $0x0
  8018e7:	6a 00                	push   $0x0
  8018e9:	6a 21                	push   $0x21
  8018eb:	e8 5d fc ff ff       	call   80154d <syscall>
  8018f0:	83 c4 18             	add    $0x18,%esp
	return ;
  8018f3:	90                   	nop
}
  8018f4:	c9                   	leave  
  8018f5:	c3                   	ret    

008018f6 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018f6:	55                   	push   %ebp
  8018f7:	89 e5                	mov    %esp,%ebp
  8018f9:	83 ec 04             	sub    $0x4,%esp
  8018fc:	8b 45 14             	mov    0x14(%ebp),%eax
  8018ff:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801902:	8b 55 18             	mov    0x18(%ebp),%edx
  801905:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801909:	52                   	push   %edx
  80190a:	50                   	push   %eax
  80190b:	ff 75 10             	pushl  0x10(%ebp)
  80190e:	ff 75 0c             	pushl  0xc(%ebp)
  801911:	ff 75 08             	pushl  0x8(%ebp)
  801914:	6a 20                	push   $0x20
  801916:	e8 32 fc ff ff       	call   80154d <syscall>
  80191b:	83 c4 18             	add    $0x18,%esp
	return ;
  80191e:	90                   	nop
}
  80191f:	c9                   	leave  
  801920:	c3                   	ret    

00801921 <chktst>:
void chktst(uint32 n)
{
  801921:	55                   	push   %ebp
  801922:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801924:	6a 00                	push   $0x0
  801926:	6a 00                	push   $0x0
  801928:	6a 00                	push   $0x0
  80192a:	6a 00                	push   $0x0
  80192c:	ff 75 08             	pushl  0x8(%ebp)
  80192f:	6a 22                	push   $0x22
  801931:	e8 17 fc ff ff       	call   80154d <syscall>
  801936:	83 c4 18             	add    $0x18,%esp
	return ;
  801939:	90                   	nop
}
  80193a:	c9                   	leave  
  80193b:	c3                   	ret    

0080193c <inctst>:

void inctst()
{
  80193c:	55                   	push   %ebp
  80193d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80193f:	6a 00                	push   $0x0
  801941:	6a 00                	push   $0x0
  801943:	6a 00                	push   $0x0
  801945:	6a 00                	push   $0x0
  801947:	6a 00                	push   $0x0
  801949:	6a 23                	push   $0x23
  80194b:	e8 fd fb ff ff       	call   80154d <syscall>
  801950:	83 c4 18             	add    $0x18,%esp
	return ;
  801953:	90                   	nop
}
  801954:	c9                   	leave  
  801955:	c3                   	ret    

00801956 <gettst>:
uint32 gettst()
{
  801956:	55                   	push   %ebp
  801957:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801959:	6a 00                	push   $0x0
  80195b:	6a 00                	push   $0x0
  80195d:	6a 00                	push   $0x0
  80195f:	6a 00                	push   $0x0
  801961:	6a 00                	push   $0x0
  801963:	6a 24                	push   $0x24
  801965:	e8 e3 fb ff ff       	call   80154d <syscall>
  80196a:	83 c4 18             	add    $0x18,%esp
}
  80196d:	c9                   	leave  
  80196e:	c3                   	ret    

0080196f <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80196f:	55                   	push   %ebp
  801970:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801972:	6a 00                	push   $0x0
  801974:	6a 00                	push   $0x0
  801976:	6a 00                	push   $0x0
  801978:	6a 00                	push   $0x0
  80197a:	6a 00                	push   $0x0
  80197c:	6a 25                	push   $0x25
  80197e:	e8 ca fb ff ff       	call   80154d <syscall>
  801983:	83 c4 18             	add    $0x18,%esp
  801986:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  80198b:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801990:	c9                   	leave  
  801991:	c3                   	ret    

00801992 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801992:	55                   	push   %ebp
  801993:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801995:	8b 45 08             	mov    0x8(%ebp),%eax
  801998:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80199d:	6a 00                	push   $0x0
  80199f:	6a 00                	push   $0x0
  8019a1:	6a 00                	push   $0x0
  8019a3:	6a 00                	push   $0x0
  8019a5:	ff 75 08             	pushl  0x8(%ebp)
  8019a8:	6a 26                	push   $0x26
  8019aa:	e8 9e fb ff ff       	call   80154d <syscall>
  8019af:	83 c4 18             	add    $0x18,%esp
	return ;
  8019b2:	90                   	nop
}
  8019b3:	c9                   	leave  
  8019b4:	c3                   	ret    

008019b5 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019b5:	55                   	push   %ebp
  8019b6:	89 e5                	mov    %esp,%ebp
  8019b8:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019b9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019bc:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019bf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c5:	6a 00                	push   $0x0
  8019c7:	53                   	push   %ebx
  8019c8:	51                   	push   %ecx
  8019c9:	52                   	push   %edx
  8019ca:	50                   	push   %eax
  8019cb:	6a 27                	push   $0x27
  8019cd:	e8 7b fb ff ff       	call   80154d <syscall>
  8019d2:	83 c4 18             	add    $0x18,%esp
}
  8019d5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019d8:	c9                   	leave  
  8019d9:	c3                   	ret    

008019da <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019da:	55                   	push   %ebp
  8019db:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019e3:	6a 00                	push   $0x0
  8019e5:	6a 00                	push   $0x0
  8019e7:	6a 00                	push   $0x0
  8019e9:	52                   	push   %edx
  8019ea:	50                   	push   %eax
  8019eb:	6a 28                	push   $0x28
  8019ed:	e8 5b fb ff ff       	call   80154d <syscall>
  8019f2:	83 c4 18             	add    $0x18,%esp
}
  8019f5:	c9                   	leave  
  8019f6:	c3                   	ret    

008019f7 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019f7:	55                   	push   %ebp
  8019f8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019fa:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a00:	8b 45 08             	mov    0x8(%ebp),%eax
  801a03:	6a 00                	push   $0x0
  801a05:	51                   	push   %ecx
  801a06:	ff 75 10             	pushl  0x10(%ebp)
  801a09:	52                   	push   %edx
  801a0a:	50                   	push   %eax
  801a0b:	6a 29                	push   $0x29
  801a0d:	e8 3b fb ff ff       	call   80154d <syscall>
  801a12:	83 c4 18             	add    $0x18,%esp
}
  801a15:	c9                   	leave  
  801a16:	c3                   	ret    

00801a17 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a17:	55                   	push   %ebp
  801a18:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a1a:	6a 00                	push   $0x0
  801a1c:	6a 00                	push   $0x0
  801a1e:	ff 75 10             	pushl  0x10(%ebp)
  801a21:	ff 75 0c             	pushl  0xc(%ebp)
  801a24:	ff 75 08             	pushl  0x8(%ebp)
  801a27:	6a 12                	push   $0x12
  801a29:	e8 1f fb ff ff       	call   80154d <syscall>
  801a2e:	83 c4 18             	add    $0x18,%esp
	return ;
  801a31:	90                   	nop
}
  801a32:	c9                   	leave  
  801a33:	c3                   	ret    

00801a34 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a34:	55                   	push   %ebp
  801a35:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a37:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3d:	6a 00                	push   $0x0
  801a3f:	6a 00                	push   $0x0
  801a41:	6a 00                	push   $0x0
  801a43:	52                   	push   %edx
  801a44:	50                   	push   %eax
  801a45:	6a 2a                	push   $0x2a
  801a47:	e8 01 fb ff ff       	call   80154d <syscall>
  801a4c:	83 c4 18             	add    $0x18,%esp
	return;
  801a4f:	90                   	nop
}
  801a50:	c9                   	leave  
  801a51:	c3                   	ret    

00801a52 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a52:	55                   	push   %ebp
  801a53:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a55:	6a 00                	push   $0x0
  801a57:	6a 00                	push   $0x0
  801a59:	6a 00                	push   $0x0
  801a5b:	6a 00                	push   $0x0
  801a5d:	6a 00                	push   $0x0
  801a5f:	6a 2b                	push   $0x2b
  801a61:	e8 e7 fa ff ff       	call   80154d <syscall>
  801a66:	83 c4 18             	add    $0x18,%esp
}
  801a69:	c9                   	leave  
  801a6a:	c3                   	ret    

00801a6b <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a6b:	55                   	push   %ebp
  801a6c:	89 e5                	mov    %esp,%ebp
  801a6e:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a71:	83 ec 04             	sub    $0x4,%esp
  801a74:	68 08 29 80 00       	push   $0x802908
  801a79:	68 0a 01 00 00       	push   $0x10a
  801a7e:	68 18 29 80 00       	push   $0x802918
  801a83:	e8 12 e9 ff ff       	call   80039a <_panic>

00801a88 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a88:	55                   	push   %ebp
  801a89:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a8b:	6a 00                	push   $0x0
  801a8d:	6a 00                	push   $0x0
  801a8f:	6a 00                	push   $0x0
  801a91:	ff 75 0c             	pushl  0xc(%ebp)
  801a94:	ff 75 08             	pushl  0x8(%ebp)
  801a97:	6a 33                	push   $0x33
  801a99:	e8 af fa ff ff       	call   80154d <syscall>
  801a9e:	83 c4 18             	add    $0x18,%esp
	return;
  801aa1:	90                   	nop
}
  801aa2:	c9                   	leave  
  801aa3:	c3                   	ret    

00801aa4 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801aa4:	55                   	push   %ebp
  801aa5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801aa7:	6a 00                	push   $0x0
  801aa9:	6a 00                	push   $0x0
  801aab:	6a 00                	push   $0x0
  801aad:	ff 75 0c             	pushl  0xc(%ebp)
  801ab0:	ff 75 08             	pushl  0x8(%ebp)
  801ab3:	6a 34                	push   $0x34
  801ab5:	e8 93 fa ff ff       	call   80154d <syscall>
  801aba:	83 c4 18             	add    $0x18,%esp
	return ;
  801abd:	90                   	nop
}
  801abe:	c9                   	leave  
  801abf:	c3                   	ret    

00801ac0 <ipc_create_data_message>:
#include<inc/error.h>

/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message *msg) {
  801ac0:	55                   	push   %ebp
  801ac1:	89 e5                	mov    %esp,%ebp
  801ac3:	83 ec 14             	sub    $0x14,%esp
  801ac6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ac9:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
	//TODO: [PROJECT'26.IM#4] IPC#1 - [1] ipc_create_data_message
	//Your code is here
	//Comment the following line
	//panic("ipc_create_data_message() is not implemented yet...!!");
	//Note: msg is a return param (passed by reference)
	if(msg== NULL)return E_MB_OPER_FAILED;
  801acd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ad1:	75 07                	jne    801ada <ipc_create_data_message+0x1a>
  801ad3:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801ad8:	eb 68                	jmp    801b42 <ipc_create_data_message+0x82>
	if(length > MSG_MAX_SIZE) return E_MB_INV_MSG;
  801ada:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  801ae0:	76 07                	jbe    801ae9 <ipc_create_data_message+0x29>
  801ae2:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801ae7:	eb 59                	jmp    801b42 <ipc_create_data_message+0x82>
	if(length>0 && data==NULL) return E_MB_INV_MSG;
  801ae9:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  801aee:	74 0d                	je     801afd <ipc_create_data_message+0x3d>
  801af0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801af4:	75 07                	jne    801afd <ipc_create_data_message+0x3d>
  801af6:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  801afb:	eb 45                	jmp    801b42 <ipc_create_data_message+0x82>
	msg->type =MSG_DATA;
  801afd:	8b 45 10             	mov    0x10(%ebp),%eax
  801b00:	c6 40 08 01          	movb   $0x1,0x8(%eax)
	msg->length = length;
  801b04:	8b 55 10             	mov    0x10(%ebp),%edx
  801b07:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b0a:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
	for(int i =0; i<length;i++)msg->data[i]=data[i];
  801b11:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b18:	eb 1a                	jmp    801b34 <ipc_create_data_message+0x74>
  801b1a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b20:	01 d0                	add    %edx,%eax
  801b22:	8a 00                	mov    (%eax),%al
  801b24:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b27:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b2a:	01 ca                	add    %ecx,%edx
  801b2c:	83 c2 09             	add    $0x9,%edx
  801b2f:	88 02                	mov    %al,(%edx)
  801b31:	ff 45 fc             	incl   -0x4(%ebp)
  801b34:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  801b38:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b3b:	7f dd                	jg     801b1a <ipc_create_data_message+0x5a>
	return 0;
  801b3d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801b42:	c9                   	leave  
  801b43:	c3                   	ret    

00801b44 <ipc_send>:


int ipc_send(uint32 destMailboxHandle, struct Message *msg) {
  801b44:	55                   	push   %ebp
  801b45:	89 e5                	mov    %esp,%ebp
  801b47:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [4] ipc_send
	//Your code is here
	//Comment the following line
	//panic("ipc_send() is not implemented yet...!!");
	if(msg==NULL)return E_MB_OPER_FAILED;
  801b4a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b4e:	75 07                	jne    801b57 <ipc_send+0x13>
  801b50:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b55:	eb 6b                	jmp    801bc2 <ipc_send+0x7e>
	if(msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801b57:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b5a:	8a 40 08             	mov    0x8(%eax),%al
  801b5d:	3c 01                	cmp    $0x1,%al
  801b5f:	75 17                	jne    801b78 <ipc_send+0x34>
  801b61:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b64:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801b6b:	66 3d 80 00          	cmp    $0x80,%ax
  801b6f:	76 07                	jbe    801b78 <ipc_send+0x34>
  801b71:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b76:	eb 4a                	jmp    801bc2 <ipc_send+0x7e>
	if(msg->senderID!=myEnv->env_id) return E_MB_OPER_FAILED;
  801b78:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b7b:	8b 10                	mov    (%eax),%edx
  801b7d:	a1 20 30 80 00       	mov    0x803020,%eax
  801b82:	8b 00                	mov    (%eax),%eax
  801b84:	39 c2                	cmp    %eax,%edx
  801b86:	74 07                	je     801b8f <ipc_send+0x4b>
  801b88:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801b8d:	eb 33                	jmp    801bc2 <ipc_send+0x7e>
	int Elro;
	Elro=sys_ipc_send(destMailboxHandle,msg);
  801b8f:	83 ec 08             	sub    $0x8,%esp
  801b92:	ff 75 0c             	pushl  0xc(%ebp)
  801b95:	ff 75 08             	pushl  0x8(%ebp)
  801b98:	e8 f6 02 00 00       	call   801e93 <sys_ipc_send>
  801b9d:	83 c4 10             	add    $0x10,%esp
  801ba0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elro<0) panic("ipcSend failed");
  801ba3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ba7:	79 14                	jns    801bbd <ipc_send+0x79>
  801ba9:	83 ec 04             	sub    $0x4,%esp
  801bac:	68 28 29 80 00       	push   $0x802928
  801bb1:	6a 29                	push   $0x29
  801bb3:	68 37 29 80 00       	push   $0x802937
  801bb8:	e8 dd e7 ff ff       	call   80039a <_panic>
	return 0;
  801bbd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801bc2:	c9                   	leave  
  801bc3:	c3                   	ret    

00801bc4 <ipc_receive>:


int ipc_receive(uint32 srcMailboxHandle, struct Message *msg) {
  801bc4:	55                   	push   %ebp
  801bc5:	89 e5                	mov    %esp,%ebp
  801bc7:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#4] IPC#1 - [6] ipc_receive
	//Your code is here
	//Comment the following line
	//panic("ipc_receive() is not implemented yet...!!");
	if(msg == NULL)return E_MB_OPER_FAILED;
  801bca:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801bce:	75 07                	jne    801bd7 <ipc_receive+0x13>
  801bd0:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801bd5:	eb 6d                	jmp    801c44 <ipc_receive+0x80>
	if(msg->length>MSG_MAX_SIZE) return E_MB_OPER_FAILED;
  801bd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bda:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801be1:	66 3d 80 00          	cmp    $0x80,%ax
  801be5:	76 07                	jbe    801bee <ipc_receive+0x2a>
  801be7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801bec:	eb 56                	jmp    801c44 <ipc_receive+0x80>
	if((msg->receiverID!= myEnv->env_id)&&(msg->receiverID!=UINT_MAX)) return E_MB_OPER_FAILED;
  801bee:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf1:	8b 50 04             	mov    0x4(%eax),%edx
  801bf4:	a1 20 30 80 00       	mov    0x803020,%eax
  801bf9:	8b 00                	mov    (%eax),%eax
  801bfb:	39 c2                	cmp    %eax,%edx
  801bfd:	74 12                	je     801c11 <ipc_receive+0x4d>
  801bff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c02:	8b 40 04             	mov    0x4(%eax),%eax
  801c05:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c08:	74 07                	je     801c11 <ipc_receive+0x4d>
  801c0a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c0f:	eb 33                	jmp    801c44 <ipc_receive+0x80>
	int Elroo;
	Elroo=sys_ipc_receive(srcMailboxHandle,msg);
  801c11:	83 ec 08             	sub    $0x8,%esp
  801c14:	ff 75 0c             	pushl  0xc(%ebp)
  801c17:	ff 75 08             	pushl  0x8(%ebp)
  801c1a:	e8 96 02 00 00       	call   801eb5 <sys_ipc_receive>
  801c1f:	83 c4 10             	add    $0x10,%esp
  801c22:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(Elroo < 0) panic("ipcReceive failed");
  801c25:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801c29:	79 14                	jns    801c3f <ipc_receive+0x7b>
  801c2b:	83 ec 04             	sub    $0x4,%esp
  801c2e:	68 41 29 80 00       	push   $0x802941
  801c33:	6a 38                	push   $0x38
  801c35:	68 37 29 80 00       	push   $0x802937
  801c3a:	e8 5b e7 ff ff       	call   80039a <_panic>
	return 0;
  801c3f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801c44:	c9                   	leave  
  801c45:	c3                   	ret    

00801c46 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg) {
  801c46:	55                   	push   %ebp
  801c47:	89 e5                	mov    %esp,%ebp
  801c49:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#5] IPC#2 - [6] ipc_broadcast
	//Your code is here
	//Comment the following line
	//panic("ipc_broadcast() is not implemented yet...!!");
    if(msg==NULL || (msg->type==MSG_DATA && msg->length>MSG_MAX_SIZE)) return E_MB_OPER_FAILED;
  801c4c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c50:	74 1a                	je     801c6c <ipc_broadcast+0x26>
  801c52:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c55:	8a 40 08             	mov    0x8(%eax),%al
  801c58:	3c 01                	cmp    $0x1,%al
  801c5a:	75 17                	jne    801c73 <ipc_broadcast+0x2d>
  801c5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c5f:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  801c66:	66 3d 80 00          	cmp    $0x80,%ax
  801c6a:	76 07                	jbe    801c73 <ipc_broadcast+0x2d>
  801c6c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c71:	eb 53                	jmp    801cc6 <ipc_broadcast+0x80>
    if(msg->senderID!=myEnv->env_id || msg->receiverID!=UINT_MAX) return E_MB_OPER_FAILED;
  801c73:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c76:	8b 10                	mov    (%eax),%edx
  801c78:	a1 20 30 80 00       	mov    0x803020,%eax
  801c7d:	8b 00                	mov    (%eax),%eax
  801c7f:	39 c2                	cmp    %eax,%edx
  801c81:	75 0b                	jne    801c8e <ipc_broadcast+0x48>
  801c83:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c86:	8b 40 04             	mov    0x4(%eax),%eax
  801c89:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c8c:	74 07                	je     801c95 <ipc_broadcast+0x4f>
  801c8e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801c93:	eb 31                	jmp    801cc6 <ipc_broadcast+0x80>
    int x=sys_ipc_broadcast(destMailboxHandle,msg);
  801c95:	83 ec 08             	sub    $0x8,%esp
  801c98:	ff 75 0c             	pushl  0xc(%ebp)
  801c9b:	ff 75 08             	pushl  0x8(%ebp)
  801c9e:	e8 34 02 00 00       	call   801ed7 <sys_ipc_broadcast>
  801ca3:	83 c4 10             	add    $0x10,%esp
  801ca6:	89 45 f4             	mov    %eax,-0xc(%ebp)
    if(x<0) panic("error in broadcast");
  801ca9:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cad:	79 14                	jns    801cc3 <ipc_broadcast+0x7d>
  801caf:	83 ec 04             	sub    $0x4,%esp
  801cb2:	68 53 29 80 00       	push   $0x802953
  801cb7:	6a 44                	push   $0x44
  801cb9:	68 37 29 80 00       	push   $0x802937
  801cbe:	e8 d7 e6 ff ff       	call   80039a <_panic>
    return x;
  801cc3:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801cc6:	c9                   	leave  
  801cc7:	c3                   	ret    

00801cc8 <ipc_create_mailbox>:
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
int ipc_create_mailbox(char *mailboxName)
{
  801cc8:	55                   	push   %ebp
  801cc9:	89 e5                	mov    %esp,%ebp
  801ccb:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801cce:	a1 20 30 80 00       	mov    0x803020,%eax
  801cd3:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801cd9:	83 f8 20             	cmp    $0x20,%eax
  801cdc:	75 21                	jne    801cff <ipc_create_mailbox+0x37>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  801cde:	a1 20 30 80 00       	mov    0x803020,%eax
  801ce3:	8b 00                	mov    (%eax),%eax
  801ce5:	83 ec 04             	sub    $0x4,%esp
  801ce8:	50                   	push   %eax
  801ce9:	68 68 29 80 00       	push   $0x802968
  801cee:	6a 7c                	push   $0x7c
  801cf0:	e8 a0 e9 ff ff       	call   800695 <cprintf_colored>
  801cf5:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801cf8:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801cfd:	eb 21                	jmp    801d20 <ipc_create_mailbox+0x58>
	}
	//2. Call sys_ipc_create_mailbox()
	int ret = sys_ipc_create_mailbox(mailboxName);
  801cff:	83 ec 0c             	sub    $0xc,%esp
  801d02:	ff 75 08             	pushl  0x8(%ebp)
  801d05:	e8 48 01 00 00       	call   801e52 <sys_ipc_create_mailbox>
  801d0a:	83 c4 10             	add    $0x10,%esp
  801d0d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//3. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801d10:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d14:	79 07                	jns    801d1d <ipc_create_mailbox+0x55>
  801d16:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d1b:	eb 03                	jmp    801d20 <ipc_create_mailbox+0x58>
	return ret;
  801d1d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d20:	c9                   	leave  
  801d21:	c3                   	ret    

00801d22 <ipc_delete_mailbox>:
int ipc_delete_mailbox(uint32 mailboxHandle)
{
  801d22:	55                   	push   %ebp
  801d23:	89 e5                	mov    %esp,%ebp
  801d25:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_delete_mailbox()
	int ret = sys_ipc_delete_mailbox(mailboxHandle);
  801d28:	83 ec 0c             	sub    $0xc,%esp
  801d2b:	ff 75 08             	pushl  0x8(%ebp)
  801d2e:	e8 40 01 00 00       	call   801e73 <sys_ipc_delete_mailbox>
  801d33:	83 c4 10             	add    $0x10,%esp
  801d36:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801d39:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d3d:	79 07                	jns    801d46 <ipc_delete_mailbox+0x24>
  801d3f:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d44:	eb 05                	jmp    801d4b <ipc_delete_mailbox+0x29>
	return 0;
  801d46:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d4b:	c9                   	leave  
  801d4c:	c3                   	ret    

00801d4d <ipc_connect>:
int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  801d4d:	55                   	push   %ebp
  801d4e:	89 e5                	mov    %esp,%ebp
  801d50:	83 ec 28             	sub    $0x28,%esp
  801d53:	8b 45 10             	mov    0x10(%ebp),%eax
  801d56:	88 45 e4             	mov    %al,-0x1c(%ebp)
	//panic("not implemented yet!");
	//1. If type = MB_OWNER, print error message and return E_MB_OPER_FAILED
	if (connectType == MB_OWNER)
  801d59:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  801d5d:	75 21                	jne    801d80 <ipc_connect+0x33>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %x mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  801d5f:	a1 20 30 80 00       	mov    0x803020,%eax
  801d64:	8b 00                	mov    (%eax),%eax
  801d66:	ff 75 0c             	pushl  0xc(%ebp)
  801d69:	50                   	push   %eax
  801d6a:	68 9c 29 80 00       	push   $0x80299c
  801d6f:	6a 7c                	push   $0x7c
  801d71:	e8 1f e9 ff ff       	call   800695 <cprintf_colored>
  801d76:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801d79:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801d7e:	eb 5a                	jmp    801dda <ipc_connect+0x8d>
	}
	//2. If env list of handles is full, print error message and return E_MB_OPER_FAILED
	if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  801d80:	a1 20 30 80 00       	mov    0x803020,%eax
  801d85:	8b 80 58 11 00 00    	mov    0x1158(%eax),%eax
  801d8b:	83 f8 20             	cmp    $0x20,%eax
  801d8e:	75 21                	jne    801db1 <ipc_connect+0x64>
	{
		cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  801d90:	a1 20 30 80 00       	mov    0x803020,%eax
  801d95:	8b 00                	mov    (%eax),%eax
  801d97:	83 ec 04             	sub    $0x4,%esp
  801d9a:	50                   	push   %eax
  801d9b:	68 dc 29 80 00       	push   $0x8029dc
  801da0:	6a 7c                	push   $0x7c
  801da2:	e8 ee e8 ff ff       	call   800695 <cprintf_colored>
  801da7:	83 c4 10             	add    $0x10,%esp
		return E_MB_OPER_FAILED;
  801daa:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801daf:	eb 29                	jmp    801dda <ipc_connect+0x8d>
	}
	//3. Call sys_ipc_connect()
	int ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  801db1:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  801db5:	83 ec 04             	sub    $0x4,%esp
  801db8:	50                   	push   %eax
  801db9:	ff 75 0c             	pushl  0xc(%ebp)
  801dbc:	ff 75 08             	pushl  0x8(%ebp)
  801dbf:	e8 43 00 00 00       	call   801e07 <sys_ipc_connect>
  801dc4:	83 c4 10             	add    $0x10,%esp
  801dc7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//4. If it returns error, return E_MB_OPER_FAILED. Else, return the value (i.e. mailboxHandle)
	if (ret < 0) return E_MB_OPER_FAILED;
  801dca:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801dce:	79 07                	jns    801dd7 <ipc_connect+0x8a>
  801dd0:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801dd5:	eb 03                	jmp    801dda <ipc_connect+0x8d>
		return ret;
  801dd7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801dda:	c9                   	leave  
  801ddb:	c3                   	ret    

00801ddc <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  801ddc:	55                   	push   %ebp
  801ddd:	89 e5                	mov    %esp,%ebp
  801ddf:	83 ec 18             	sub    $0x18,%esp
	//panic("not implemented yet!");
	//1. Call sys_ipc_disconnect()
	int ret = sys_ipc_disconnect(mailboxHandle);
  801de2:	83 ec 0c             	sub    $0xc,%esp
  801de5:	ff 75 08             	pushl  0x8(%ebp)
  801de8:	e8 45 00 00 00       	call   801e32 <sys_ipc_disconnect>
  801ded:	83 c4 10             	add    $0x10,%esp
  801df0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	//2. If it returns error, return E_MB_OPER_FAILED. Else, return 0
	if (ret < 0) return E_MB_OPER_FAILED;
  801df3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801df7:	79 07                	jns    801e00 <ipc_disconnect+0x24>
  801df9:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  801dfe:	eb 05                	jmp    801e05 <ipc_disconnect+0x29>
	return 0;
  801e00:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801e05:	c9                   	leave  
  801e06:	c3                   	ret    

00801e07 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  801e07:	55                   	push   %ebp
  801e08:	89 e5                	mov    %esp,%ebp
  801e0a:	83 ec 18             	sub    $0x18,%esp
  801e0d:	8b 45 10             	mov    0x10(%ebp),%eax
  801e10:	88 45 f4             	mov    %al,-0xc(%ebp)
	return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  801e13:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  801e17:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e1a:	83 ec 08             	sub    $0x8,%esp
  801e1d:	6a 00                	push   $0x0
  801e1f:	6a 00                	push   $0x0
  801e21:	52                   	push   %edx
  801e22:	50                   	push   %eax
  801e23:	ff 75 08             	pushl  0x8(%ebp)
  801e26:	6a 2c                	push   $0x2c
  801e28:	e8 20 f7 ff ff       	call   80154d <syscall>
  801e2d:	83 c4 20             	add    $0x20,%esp
}
  801e30:	c9                   	leave  
  801e31:	c3                   	ret    

00801e32 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  801e32:	55                   	push   %ebp
  801e33:	89 e5                	mov    %esp,%ebp
  801e35:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  801e38:	83 ec 08             	sub    $0x8,%esp
  801e3b:	6a 00                	push   $0x0
  801e3d:	6a 00                	push   $0x0
  801e3f:	6a 00                	push   $0x0
  801e41:	6a 00                	push   $0x0
  801e43:	ff 75 08             	pushl  0x8(%ebp)
  801e46:	6a 2d                	push   $0x2d
  801e48:	e8 00 f7 ff ff       	call   80154d <syscall>
  801e4d:	83 c4 20             	add    $0x20,%esp
}
  801e50:	c9                   	leave  
  801e51:	c3                   	ret    

00801e52 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  801e52:	55                   	push   %ebp
  801e53:	89 e5                	mov    %esp,%ebp
  801e55:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  801e58:	8b 45 08             	mov    0x8(%ebp),%eax
  801e5b:	83 ec 08             	sub    $0x8,%esp
  801e5e:	6a 00                	push   $0x0
  801e60:	6a 00                	push   $0x0
  801e62:	6a 00                	push   $0x0
  801e64:	6a 00                	push   $0x0
  801e66:	50                   	push   %eax
  801e67:	6a 2e                	push   $0x2e
  801e69:	e8 df f6 ff ff       	call   80154d <syscall>
  801e6e:	83 c4 20             	add    $0x20,%esp
}
  801e71:	c9                   	leave  
  801e72:	c3                   	ret    

00801e73 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  801e73:	55                   	push   %ebp
  801e74:	89 e5                	mov    %esp,%ebp
  801e76:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  801e79:	83 ec 08             	sub    $0x8,%esp
  801e7c:	6a 00                	push   $0x0
  801e7e:	6a 00                	push   $0x0
  801e80:	6a 00                	push   $0x0
  801e82:	6a 00                	push   $0x0
  801e84:	ff 75 08             	pushl  0x8(%ebp)
  801e87:	6a 2f                	push   $0x2f
  801e89:	e8 bf f6 ff ff       	call   80154d <syscall>
  801e8e:	83 c4 20             	add    $0x20,%esp
}
  801e91:	c9                   	leave  
  801e92:	c3                   	ret    

00801e93 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  801e93:	55                   	push   %ebp
  801e94:	89 e5                	mov    %esp,%ebp
  801e96:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  801e99:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e9c:	83 ec 08             	sub    $0x8,%esp
  801e9f:	6a 00                	push   $0x0
  801ea1:	6a 00                	push   $0x0
  801ea3:	6a 00                	push   $0x0
  801ea5:	50                   	push   %eax
  801ea6:	ff 75 08             	pushl  0x8(%ebp)
  801ea9:	6a 30                	push   $0x30
  801eab:	e8 9d f6 ff ff       	call   80154d <syscall>
  801eb0:	83 c4 20             	add    $0x20,%esp
}
  801eb3:	c9                   	leave  
  801eb4:	c3                   	ret    

00801eb5 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  801eb5:	55                   	push   %ebp
  801eb6:	89 e5                	mov    %esp,%ebp
  801eb8:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  801ebb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ebe:	83 ec 08             	sub    $0x8,%esp
  801ec1:	6a 00                	push   $0x0
  801ec3:	6a 00                	push   $0x0
  801ec5:	6a 00                	push   $0x0
  801ec7:	50                   	push   %eax
  801ec8:	ff 75 08             	pushl  0x8(%ebp)
  801ecb:	6a 31                	push   $0x31
  801ecd:	e8 7b f6 ff ff       	call   80154d <syscall>
  801ed2:	83 c4 20             	add    $0x20,%esp
}
  801ed5:	c9                   	leave  
  801ed6:	c3                   	ret    

00801ed7 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  801ed7:	55                   	push   %ebp
  801ed8:	89 e5                	mov    %esp,%ebp
  801eda:	83 ec 08             	sub    $0x8,%esp
	return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  801edd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ee0:	83 ec 08             	sub    $0x8,%esp
  801ee3:	6a 00                	push   $0x0
  801ee5:	6a 00                	push   $0x0
  801ee7:	6a 00                	push   $0x0
  801ee9:	50                   	push   %eax
  801eea:	ff 75 08             	pushl  0x8(%ebp)
  801eed:	6a 32                	push   $0x32
  801eef:	e8 59 f6 ff ff       	call   80154d <syscall>
  801ef4:	83 c4 20             	add    $0x20,%esp
}
  801ef7:	c9                   	leave  
  801ef8:	c3                   	ret    
  801ef9:	66 90                	xchg   %ax,%ax
  801efb:	90                   	nop

00801efc <__udivdi3>:
  801efc:	55                   	push   %ebp
  801efd:	57                   	push   %edi
  801efe:	56                   	push   %esi
  801eff:	53                   	push   %ebx
  801f00:	83 ec 1c             	sub    $0x1c,%esp
  801f03:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801f07:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801f0b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801f0f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801f13:	89 ca                	mov    %ecx,%edx
  801f15:	89 f8                	mov    %edi,%eax
  801f17:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801f1b:	85 f6                	test   %esi,%esi
  801f1d:	75 2d                	jne    801f4c <__udivdi3+0x50>
  801f1f:	39 cf                	cmp    %ecx,%edi
  801f21:	77 65                	ja     801f88 <__udivdi3+0x8c>
  801f23:	89 fd                	mov    %edi,%ebp
  801f25:	85 ff                	test   %edi,%edi
  801f27:	75 0b                	jne    801f34 <__udivdi3+0x38>
  801f29:	b8 01 00 00 00       	mov    $0x1,%eax
  801f2e:	31 d2                	xor    %edx,%edx
  801f30:	f7 f7                	div    %edi
  801f32:	89 c5                	mov    %eax,%ebp
  801f34:	31 d2                	xor    %edx,%edx
  801f36:	89 c8                	mov    %ecx,%eax
  801f38:	f7 f5                	div    %ebp
  801f3a:	89 c1                	mov    %eax,%ecx
  801f3c:	89 d8                	mov    %ebx,%eax
  801f3e:	f7 f5                	div    %ebp
  801f40:	89 cf                	mov    %ecx,%edi
  801f42:	89 fa                	mov    %edi,%edx
  801f44:	83 c4 1c             	add    $0x1c,%esp
  801f47:	5b                   	pop    %ebx
  801f48:	5e                   	pop    %esi
  801f49:	5f                   	pop    %edi
  801f4a:	5d                   	pop    %ebp
  801f4b:	c3                   	ret    
  801f4c:	39 ce                	cmp    %ecx,%esi
  801f4e:	77 28                	ja     801f78 <__udivdi3+0x7c>
  801f50:	0f bd fe             	bsr    %esi,%edi
  801f53:	83 f7 1f             	xor    $0x1f,%edi
  801f56:	75 40                	jne    801f98 <__udivdi3+0x9c>
  801f58:	39 ce                	cmp    %ecx,%esi
  801f5a:	72 0a                	jb     801f66 <__udivdi3+0x6a>
  801f5c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801f60:	0f 87 9e 00 00 00    	ja     802004 <__udivdi3+0x108>
  801f66:	b8 01 00 00 00       	mov    $0x1,%eax
  801f6b:	89 fa                	mov    %edi,%edx
  801f6d:	83 c4 1c             	add    $0x1c,%esp
  801f70:	5b                   	pop    %ebx
  801f71:	5e                   	pop    %esi
  801f72:	5f                   	pop    %edi
  801f73:	5d                   	pop    %ebp
  801f74:	c3                   	ret    
  801f75:	8d 76 00             	lea    0x0(%esi),%esi
  801f78:	31 ff                	xor    %edi,%edi
  801f7a:	31 c0                	xor    %eax,%eax
  801f7c:	89 fa                	mov    %edi,%edx
  801f7e:	83 c4 1c             	add    $0x1c,%esp
  801f81:	5b                   	pop    %ebx
  801f82:	5e                   	pop    %esi
  801f83:	5f                   	pop    %edi
  801f84:	5d                   	pop    %ebp
  801f85:	c3                   	ret    
  801f86:	66 90                	xchg   %ax,%ax
  801f88:	89 d8                	mov    %ebx,%eax
  801f8a:	f7 f7                	div    %edi
  801f8c:	31 ff                	xor    %edi,%edi
  801f8e:	89 fa                	mov    %edi,%edx
  801f90:	83 c4 1c             	add    $0x1c,%esp
  801f93:	5b                   	pop    %ebx
  801f94:	5e                   	pop    %esi
  801f95:	5f                   	pop    %edi
  801f96:	5d                   	pop    %ebp
  801f97:	c3                   	ret    
  801f98:	bd 20 00 00 00       	mov    $0x20,%ebp
  801f9d:	89 eb                	mov    %ebp,%ebx
  801f9f:	29 fb                	sub    %edi,%ebx
  801fa1:	89 f9                	mov    %edi,%ecx
  801fa3:	d3 e6                	shl    %cl,%esi
  801fa5:	89 c5                	mov    %eax,%ebp
  801fa7:	88 d9                	mov    %bl,%cl
  801fa9:	d3 ed                	shr    %cl,%ebp
  801fab:	89 e9                	mov    %ebp,%ecx
  801fad:	09 f1                	or     %esi,%ecx
  801faf:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801fb3:	89 f9                	mov    %edi,%ecx
  801fb5:	d3 e0                	shl    %cl,%eax
  801fb7:	89 c5                	mov    %eax,%ebp
  801fb9:	89 d6                	mov    %edx,%esi
  801fbb:	88 d9                	mov    %bl,%cl
  801fbd:	d3 ee                	shr    %cl,%esi
  801fbf:	89 f9                	mov    %edi,%ecx
  801fc1:	d3 e2                	shl    %cl,%edx
  801fc3:	8b 44 24 08          	mov    0x8(%esp),%eax
  801fc7:	88 d9                	mov    %bl,%cl
  801fc9:	d3 e8                	shr    %cl,%eax
  801fcb:	09 c2                	or     %eax,%edx
  801fcd:	89 d0                	mov    %edx,%eax
  801fcf:	89 f2                	mov    %esi,%edx
  801fd1:	f7 74 24 0c          	divl   0xc(%esp)
  801fd5:	89 d6                	mov    %edx,%esi
  801fd7:	89 c3                	mov    %eax,%ebx
  801fd9:	f7 e5                	mul    %ebp
  801fdb:	39 d6                	cmp    %edx,%esi
  801fdd:	72 19                	jb     801ff8 <__udivdi3+0xfc>
  801fdf:	74 0b                	je     801fec <__udivdi3+0xf0>
  801fe1:	89 d8                	mov    %ebx,%eax
  801fe3:	31 ff                	xor    %edi,%edi
  801fe5:	e9 58 ff ff ff       	jmp    801f42 <__udivdi3+0x46>
  801fea:	66 90                	xchg   %ax,%ax
  801fec:	8b 54 24 08          	mov    0x8(%esp),%edx
  801ff0:	89 f9                	mov    %edi,%ecx
  801ff2:	d3 e2                	shl    %cl,%edx
  801ff4:	39 c2                	cmp    %eax,%edx
  801ff6:	73 e9                	jae    801fe1 <__udivdi3+0xe5>
  801ff8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801ffb:	31 ff                	xor    %edi,%edi
  801ffd:	e9 40 ff ff ff       	jmp    801f42 <__udivdi3+0x46>
  802002:	66 90                	xchg   %ax,%ax
  802004:	31 c0                	xor    %eax,%eax
  802006:	e9 37 ff ff ff       	jmp    801f42 <__udivdi3+0x46>
  80200b:	90                   	nop

0080200c <__umoddi3>:
  80200c:	55                   	push   %ebp
  80200d:	57                   	push   %edi
  80200e:	56                   	push   %esi
  80200f:	53                   	push   %ebx
  802010:	83 ec 1c             	sub    $0x1c,%esp
  802013:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802017:	8b 74 24 34          	mov    0x34(%esp),%esi
  80201b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80201f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802023:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802027:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80202b:	89 f3                	mov    %esi,%ebx
  80202d:	89 fa                	mov    %edi,%edx
  80202f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802033:	89 34 24             	mov    %esi,(%esp)
  802036:	85 c0                	test   %eax,%eax
  802038:	75 1a                	jne    802054 <__umoddi3+0x48>
  80203a:	39 f7                	cmp    %esi,%edi
  80203c:	0f 86 a2 00 00 00    	jbe    8020e4 <__umoddi3+0xd8>
  802042:	89 c8                	mov    %ecx,%eax
  802044:	89 f2                	mov    %esi,%edx
  802046:	f7 f7                	div    %edi
  802048:	89 d0                	mov    %edx,%eax
  80204a:	31 d2                	xor    %edx,%edx
  80204c:	83 c4 1c             	add    $0x1c,%esp
  80204f:	5b                   	pop    %ebx
  802050:	5e                   	pop    %esi
  802051:	5f                   	pop    %edi
  802052:	5d                   	pop    %ebp
  802053:	c3                   	ret    
  802054:	39 f0                	cmp    %esi,%eax
  802056:	0f 87 ac 00 00 00    	ja     802108 <__umoddi3+0xfc>
  80205c:	0f bd e8             	bsr    %eax,%ebp
  80205f:	83 f5 1f             	xor    $0x1f,%ebp
  802062:	0f 84 ac 00 00 00    	je     802114 <__umoddi3+0x108>
  802068:	bf 20 00 00 00       	mov    $0x20,%edi
  80206d:	29 ef                	sub    %ebp,%edi
  80206f:	89 fe                	mov    %edi,%esi
  802071:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802075:	89 e9                	mov    %ebp,%ecx
  802077:	d3 e0                	shl    %cl,%eax
  802079:	89 d7                	mov    %edx,%edi
  80207b:	89 f1                	mov    %esi,%ecx
  80207d:	d3 ef                	shr    %cl,%edi
  80207f:	09 c7                	or     %eax,%edi
  802081:	89 e9                	mov    %ebp,%ecx
  802083:	d3 e2                	shl    %cl,%edx
  802085:	89 14 24             	mov    %edx,(%esp)
  802088:	89 d8                	mov    %ebx,%eax
  80208a:	d3 e0                	shl    %cl,%eax
  80208c:	89 c2                	mov    %eax,%edx
  80208e:	8b 44 24 08          	mov    0x8(%esp),%eax
  802092:	d3 e0                	shl    %cl,%eax
  802094:	89 44 24 04          	mov    %eax,0x4(%esp)
  802098:	8b 44 24 08          	mov    0x8(%esp),%eax
  80209c:	89 f1                	mov    %esi,%ecx
  80209e:	d3 e8                	shr    %cl,%eax
  8020a0:	09 d0                	or     %edx,%eax
  8020a2:	d3 eb                	shr    %cl,%ebx
  8020a4:	89 da                	mov    %ebx,%edx
  8020a6:	f7 f7                	div    %edi
  8020a8:	89 d3                	mov    %edx,%ebx
  8020aa:	f7 24 24             	mull   (%esp)
  8020ad:	89 c6                	mov    %eax,%esi
  8020af:	89 d1                	mov    %edx,%ecx
  8020b1:	39 d3                	cmp    %edx,%ebx
  8020b3:	0f 82 87 00 00 00    	jb     802140 <__umoddi3+0x134>
  8020b9:	0f 84 91 00 00 00    	je     802150 <__umoddi3+0x144>
  8020bf:	8b 54 24 04          	mov    0x4(%esp),%edx
  8020c3:	29 f2                	sub    %esi,%edx
  8020c5:	19 cb                	sbb    %ecx,%ebx
  8020c7:	89 d8                	mov    %ebx,%eax
  8020c9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8020cd:	d3 e0                	shl    %cl,%eax
  8020cf:	89 e9                	mov    %ebp,%ecx
  8020d1:	d3 ea                	shr    %cl,%edx
  8020d3:	09 d0                	or     %edx,%eax
  8020d5:	89 e9                	mov    %ebp,%ecx
  8020d7:	d3 eb                	shr    %cl,%ebx
  8020d9:	89 da                	mov    %ebx,%edx
  8020db:	83 c4 1c             	add    $0x1c,%esp
  8020de:	5b                   	pop    %ebx
  8020df:	5e                   	pop    %esi
  8020e0:	5f                   	pop    %edi
  8020e1:	5d                   	pop    %ebp
  8020e2:	c3                   	ret    
  8020e3:	90                   	nop
  8020e4:	89 fd                	mov    %edi,%ebp
  8020e6:	85 ff                	test   %edi,%edi
  8020e8:	75 0b                	jne    8020f5 <__umoddi3+0xe9>
  8020ea:	b8 01 00 00 00       	mov    $0x1,%eax
  8020ef:	31 d2                	xor    %edx,%edx
  8020f1:	f7 f7                	div    %edi
  8020f3:	89 c5                	mov    %eax,%ebp
  8020f5:	89 f0                	mov    %esi,%eax
  8020f7:	31 d2                	xor    %edx,%edx
  8020f9:	f7 f5                	div    %ebp
  8020fb:	89 c8                	mov    %ecx,%eax
  8020fd:	f7 f5                	div    %ebp
  8020ff:	89 d0                	mov    %edx,%eax
  802101:	e9 44 ff ff ff       	jmp    80204a <__umoddi3+0x3e>
  802106:	66 90                	xchg   %ax,%ax
  802108:	89 c8                	mov    %ecx,%eax
  80210a:	89 f2                	mov    %esi,%edx
  80210c:	83 c4 1c             	add    $0x1c,%esp
  80210f:	5b                   	pop    %ebx
  802110:	5e                   	pop    %esi
  802111:	5f                   	pop    %edi
  802112:	5d                   	pop    %ebp
  802113:	c3                   	ret    
  802114:	3b 04 24             	cmp    (%esp),%eax
  802117:	72 06                	jb     80211f <__umoddi3+0x113>
  802119:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  80211d:	77 0f                	ja     80212e <__umoddi3+0x122>
  80211f:	89 f2                	mov    %esi,%edx
  802121:	29 f9                	sub    %edi,%ecx
  802123:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802127:	89 14 24             	mov    %edx,(%esp)
  80212a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80212e:	8b 44 24 04          	mov    0x4(%esp),%eax
  802132:	8b 14 24             	mov    (%esp),%edx
  802135:	83 c4 1c             	add    $0x1c,%esp
  802138:	5b                   	pop    %ebx
  802139:	5e                   	pop    %esi
  80213a:	5f                   	pop    %edi
  80213b:	5d                   	pop    %ebp
  80213c:	c3                   	ret    
  80213d:	8d 76 00             	lea    0x0(%esi),%esi
  802140:	2b 04 24             	sub    (%esp),%eax
  802143:	19 fa                	sbb    %edi,%edx
  802145:	89 d1                	mov    %edx,%ecx
  802147:	89 c6                	mov    %eax,%esi
  802149:	e9 71 ff ff ff       	jmp    8020bf <__umoddi3+0xb3>
  80214e:	66 90                	xchg   %ax,%ax
  802150:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802154:	72 ea                	jb     802140 <__umoddi3+0x134>
  802156:	89 d9                	mov    %ebx,%ecx
  802158:	e9 62 ff ff ff       	jmp    8020bf <__umoddi3+0xb3>
