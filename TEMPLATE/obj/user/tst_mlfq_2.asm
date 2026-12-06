
obj/user/tst_mlfq_2:     file format elf32-i386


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
  800031:	e8 d9 00 00 00       	call   80010f <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	83 ec 5c             	sub    $0x5c,%esp
	// To check that the slave environments completed successfully
	rsttst();
  800041:	e8 87 18 00 00       	call   8018cd <rsttst>

	//wait long time to ensure that this program goes to the lower level
	cprintf("\nLoading... please wait!\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 e0 1d 80 00       	push   $0x801de0
  80004e:	e8 06 06 00 00       	call   800659 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
	env_sleep(20000);
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 20 4e 00 00       	push   $0x4e20
  80005e:	e8 4e 1a 00 00       	call   801ab1 <env_sleep>
  800063:	83 c4 10             	add    $0x10,%esp

	//generate ONE instance from the slave program
	int ID;
	ID = sys_create_env("tst_mlfq_2_slave", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  800066:	a1 20 30 80 00       	mov    0x803020,%eax
  80006b:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800071:	a1 20 30 80 00       	mov    0x803020,%eax
  800076:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  80007c:	a1 20 30 80 00       	mov    0x803020,%eax
  800081:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800087:	51                   	push   %ecx
  800088:	52                   	push   %edx
  800089:	50                   	push   %eax
  80008a:	68 fa 1d 80 00       	push   $0x801dfa
  80008f:	e8 23 17 00 00       	call   8017b7 <sys_create_env>
  800094:	83 c4 10             	add    $0x10,%esp
  800097:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (ID == E_ENV_CREATION_ERROR)
  80009a:	83 7d e4 ee          	cmpl   $0xffffffee,-0x1c(%ebp)
  80009e:	75 14                	jne    8000b4 <_main+0x7c>
		panic("RUNNING OUT OF ENV!! terminating...");
  8000a0:	83 ec 04             	sub    $0x4,%esp
  8000a3:	68 0c 1e 80 00       	push   $0x801e0c
  8000a8:	6a 10                	push   $0x10
  8000aa:	68 30 1e 80 00       	push   $0x801e30
  8000af:	e8 d7 02 00 00       	call   80038b <_panic>
	sys_run_env(ID);
  8000b4:	83 ec 0c             	sub    $0xc,%esp
  8000b7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000ba:	e8 16 17 00 00       	call   8017d5 <sys_run_env>
  8000bf:	83 c4 10             	add    $0x10,%esp

	//Ensure that at least 30 instances of the slave program are successfully finished before killing all remaining slaves
	while (gettst() < 30) ;
  8000c2:	90                   	nop
  8000c3:	e8 7f 18 00 00       	call   801947 <gettst>
  8000c8:	83 f8 1d             	cmp    $0x1d,%eax
  8000cb:	76 f6                	jbe    8000c3 <_main+0x8b>

//	char cmd1[NAMELEN] = "__StopOtherProcesses__" ;
//	sys_utilities(cmd1, 0);

	//Exit all remaining slaves
	char cmd2[NAMELEN] = "__ExitAllReadyEnvs__" ;
  8000cd:	8d 45 a4             	lea    -0x5c(%ebp),%eax
  8000d0:	bb 42 1e 80 00       	mov    $0x801e42,%ebx
  8000d5:	ba 15 00 00 00       	mov    $0x15,%edx
  8000da:	89 c7                	mov    %eax,%edi
  8000dc:	89 de                	mov    %ebx,%esi
  8000de:	89 d1                	mov    %edx,%ecx
  8000e0:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e2:	8d 55 b9             	lea    -0x47(%ebp),%edx
  8000e5:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  8000ea:	b0 00                	mov    $0x0,%al
  8000ec:	89 d7                	mov    %edx,%edi
  8000ee:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd2, 0);
  8000f0:	83 ec 08             	sub    $0x8,%esp
  8000f3:	6a 00                	push   $0x0
  8000f5:	8d 45 a4             	lea    -0x5c(%ebp),%eax
  8000f8:	50                   	push   %eax
  8000f9:	e8 27 19 00 00       	call   801a25 <sys_utilities>
  8000fe:	83 c4 10             	add    $0x10,%esp

	inctst();
  800101:	e8 27 18 00 00       	call   80192d <inctst>
}
  800106:	90                   	nop
  800107:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80010a:	5b                   	pop    %ebx
  80010b:	5e                   	pop    %esi
  80010c:	5f                   	pop    %edi
  80010d:	5d                   	pop    %ebp
  80010e:	c3                   	ret    

0080010f <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80010f:	55                   	push   %ebp
  800110:	89 e5                	mov    %esp,%ebp
  800112:	57                   	push   %edi
  800113:	56                   	push   %esi
  800114:	53                   	push   %ebx
  800115:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80011b:	e8 05 17 00 00       	call   801825 <sys_getenvindex>
  800120:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800123:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800126:	89 d0                	mov    %edx,%eax
  800128:	c1 e0 03             	shl    $0x3,%eax
  80012b:	01 d0                	add    %edx,%eax
  80012d:	c1 e0 05             	shl    $0x5,%eax
  800130:	01 d0                	add    %edx,%eax
  800132:	c1 e0 04             	shl    $0x4,%eax
  800135:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80013a:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80013f:	a1 20 30 80 00       	mov    0x803020,%eax
  800144:	8a 40 10             	mov    0x10(%eax),%al
  800147:	84 c0                	test   %al,%al
  800149:	74 0d                	je     800158 <libmain+0x49>
		binaryname = myEnv->prog_name;
  80014b:	a1 20 30 80 00       	mov    0x803020,%eax
  800150:	83 c0 10             	add    $0x10,%eax
  800153:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800158:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80015c:	7e 0a                	jle    800168 <libmain+0x59>
		binaryname = argv[0];
  80015e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800161:	8b 00                	mov    (%eax),%eax
  800163:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800168:	83 ec 08             	sub    $0x8,%esp
  80016b:	ff 75 0c             	pushl  0xc(%ebp)
  80016e:	ff 75 08             	pushl  0x8(%ebp)
  800171:	e8 c2 fe ff ff       	call   800038 <_main>
  800176:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800179:	a1 00 30 80 00       	mov    0x803000,%eax
  80017e:	85 c0                	test   %eax,%eax
  800180:	0f 84 d3 01 00 00    	je     800359 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800186:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80018c:	bb ff 1f 80 00       	mov    $0x801fff,%ebx
  800191:	ba 0e 00 00 00       	mov    $0xe,%edx
  800196:	89 c7                	mov    %eax,%edi
  800198:	89 de                	mov    %ebx,%esi
  80019a:	89 d1                	mov    %edx,%ecx
  80019c:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80019e:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001a4:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001a9:	b0 00                	mov    $0x0,%al
  8001ab:	89 d7                	mov    %edx,%edi
  8001ad:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001af:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8001b6:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8001b9:	83 ec 08             	sub    $0x8,%esp
  8001bc:	50                   	push   %eax
  8001bd:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001c3:	50                   	push   %eax
  8001c4:	e8 5c 18 00 00       	call   801a25 <sys_utilities>
  8001c9:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001cc:	e8 dc 13 00 00       	call   8015ad <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001d1:	83 ec 0c             	sub    $0xc,%esp
  8001d4:	68 9c 1e 80 00       	push   $0x801e9c
  8001d9:	e8 7b 04 00 00       	call   800659 <cprintf>
  8001de:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001e1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001e4:	85 c0                	test   %eax,%eax
  8001e6:	74 58                	je     800240 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001e8:	e8 56 18 00 00       	call   801a43 <sys_get_optimal_num_faults>
  8001ed:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001f0:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001f6:	bb 63 20 80 00       	mov    $0x802063,%ebx
  8001fb:	ba 11 00 00 00       	mov    $0x11,%edx
  800200:	89 c7                	mov    %eax,%edi
  800202:	89 de                	mov    %ebx,%esi
  800204:	89 d1                	mov    %edx,%ecx
  800206:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800208:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80020b:	b9 53 00 00 00       	mov    $0x53,%ecx
  800210:	b0 00                	mov    $0x0,%al
  800212:	89 d7                	mov    %edx,%edi
  800214:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800216:	83 ec 08             	sub    $0x8,%esp
  800219:	ff 75 dc             	pushl  -0x24(%ebp)
  80021c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800222:	50                   	push   %eax
  800223:	e8 fd 17 00 00       	call   801a25 <sys_utilities>
  800228:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80022b:	83 ec 08             	sub    $0x8,%esp
  80022e:	ff 75 dc             	pushl  -0x24(%ebp)
  800231:	68 c4 1e 80 00       	push   $0x801ec4
  800236:	e8 1e 04 00 00       	call   800659 <cprintf>
  80023b:	83 c4 10             	add    $0x10,%esp
  80023e:	eb 59                	jmp    800299 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800240:	a1 20 30 80 00       	mov    0x803020,%eax
  800245:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80024b:	a1 20 30 80 00       	mov    0x803020,%eax
  800250:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800256:	83 ec 04             	sub    $0x4,%esp
  800259:	52                   	push   %edx
  80025a:	50                   	push   %eax
  80025b:	68 e8 1e 80 00       	push   $0x801ee8
  800260:	e8 f4 03 00 00       	call   800659 <cprintf>
  800265:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800268:	a1 20 30 80 00       	mov    0x803020,%eax
  80026d:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800273:	a1 20 30 80 00       	mov    0x803020,%eax
  800278:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80027e:	a1 20 30 80 00       	mov    0x803020,%eax
  800283:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800289:	51                   	push   %ecx
  80028a:	52                   	push   %edx
  80028b:	50                   	push   %eax
  80028c:	68 14 1f 80 00       	push   $0x801f14
  800291:	e8 c3 03 00 00       	call   800659 <cprintf>
  800296:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800299:	a1 20 30 80 00       	mov    0x803020,%eax
  80029e:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002a4:	83 ec 08             	sub    $0x8,%esp
  8002a7:	50                   	push   %eax
  8002a8:	68 71 1f 80 00       	push   $0x801f71
  8002ad:	e8 a7 03 00 00       	call   800659 <cprintf>
  8002b2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002b5:	83 ec 0c             	sub    $0xc,%esp
  8002b8:	68 8a 1f 80 00       	push   $0x801f8a
  8002bd:	e8 97 03 00 00       	call   800659 <cprintf>
  8002c2:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002c5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002cc:	eb 28                	jmp    8002f6 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002ce:	a1 20 30 80 00       	mov    0x803020,%eax
  8002d3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002d6:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002dc:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8002df:	83 ec 04             	sub    $0x4,%esp
  8002e2:	50                   	push   %eax
  8002e3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002e6:	68 a6 1f 80 00       	push   $0x801fa6
  8002eb:	e8 69 03 00 00       	call   800659 <cprintf>
  8002f0:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002f3:	ff 45 e4             	incl   -0x1c(%ebp)
  8002f6:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002fa:	7e d2                	jle    8002ce <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002fc:	83 ec 0c             	sub    $0xc,%esp
  8002ff:	68 b5 1f 80 00       	push   $0x801fb5
  800304:	e8 50 03 00 00       	call   800659 <cprintf>
  800309:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80030c:	a1 20 30 80 00       	mov    0x803020,%eax
  800311:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800317:	83 ec 08             	sub    $0x8,%esp
  80031a:	50                   	push   %eax
  80031b:	68 bc 1f 80 00       	push   $0x801fbc
  800320:	e8 34 03 00 00       	call   800659 <cprintf>
  800325:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800328:	a1 20 30 80 00       	mov    0x803020,%eax
  80032d:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800333:	83 ec 08             	sub    $0x8,%esp
  800336:	50                   	push   %eax
  800337:	68 dc 1f 80 00       	push   $0x801fdc
  80033c:	e8 18 03 00 00       	call   800659 <cprintf>
  800341:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800344:	83 ec 0c             	sub    $0xc,%esp
  800347:	68 9c 1e 80 00       	push   $0x801e9c
  80034c:	e8 08 03 00 00       	call   800659 <cprintf>
  800351:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800354:	e8 6e 12 00 00       	call   8015c7 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800359:	e8 1f 00 00 00       	call   80037d <exit>
}
  80035e:	90                   	nop
  80035f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800362:	5b                   	pop    %ebx
  800363:	5e                   	pop    %esi
  800364:	5f                   	pop    %edi
  800365:	5d                   	pop    %ebp
  800366:	c3                   	ret    

00800367 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800367:	55                   	push   %ebp
  800368:	89 e5                	mov    %esp,%ebp
  80036a:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80036d:	83 ec 0c             	sub    $0xc,%esp
  800370:	6a 00                	push   $0x0
  800372:	e8 7a 14 00 00       	call   8017f1 <sys_destroy_env>
  800377:	83 c4 10             	add    $0x10,%esp
}
  80037a:	90                   	nop
  80037b:	c9                   	leave  
  80037c:	c3                   	ret    

0080037d <exit>:

void
exit(void)
{
  80037d:	55                   	push   %ebp
  80037e:	89 e5                	mov    %esp,%ebp
  800380:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800383:	e8 cf 14 00 00       	call   801857 <sys_exit_env>
}
  800388:	90                   	nop
  800389:	c9                   	leave  
  80038a:	c3                   	ret    

0080038b <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80038b:	55                   	push   %ebp
  80038c:	89 e5                	mov    %esp,%ebp
  80038e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800391:	8d 45 10             	lea    0x10(%ebp),%eax
  800394:	83 c0 04             	add    $0x4,%eax
  800397:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80039a:	a1 28 31 80 00       	mov    0x803128,%eax
  80039f:	85 c0                	test   %eax,%eax
  8003a1:	74 16                	je     8003b9 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003a3:	a1 28 31 80 00       	mov    0x803128,%eax
  8003a8:	83 ec 08             	sub    $0x8,%esp
  8003ab:	50                   	push   %eax
  8003ac:	68 c8 20 80 00       	push   $0x8020c8
  8003b1:	e8 a3 02 00 00       	call   800659 <cprintf>
  8003b6:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8003b9:	a1 04 30 80 00       	mov    0x803004,%eax
  8003be:	83 ec 0c             	sub    $0xc,%esp
  8003c1:	ff 75 0c             	pushl  0xc(%ebp)
  8003c4:	ff 75 08             	pushl  0x8(%ebp)
  8003c7:	50                   	push   %eax
  8003c8:	68 d0 20 80 00       	push   $0x8020d0
  8003cd:	6a 74                	push   $0x74
  8003cf:	e8 b2 02 00 00       	call   800686 <cprintf_colored>
  8003d4:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8003d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8003da:	83 ec 08             	sub    $0x8,%esp
  8003dd:	ff 75 f4             	pushl  -0xc(%ebp)
  8003e0:	50                   	push   %eax
  8003e1:	e8 04 02 00 00       	call   8005ea <vcprintf>
  8003e6:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8003e9:	83 ec 08             	sub    $0x8,%esp
  8003ec:	6a 00                	push   $0x0
  8003ee:	68 f8 20 80 00       	push   $0x8020f8
  8003f3:	e8 f2 01 00 00       	call   8005ea <vcprintf>
  8003f8:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8003fb:	e8 7d ff ff ff       	call   80037d <exit>

	// should not return here
	while (1) ;
  800400:	eb fe                	jmp    800400 <_panic+0x75>

00800402 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800402:	55                   	push   %ebp
  800403:	89 e5                	mov    %esp,%ebp
  800405:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800408:	a1 20 30 80 00       	mov    0x803020,%eax
  80040d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800413:	8b 45 0c             	mov    0xc(%ebp),%eax
  800416:	39 c2                	cmp    %eax,%edx
  800418:	74 14                	je     80042e <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80041a:	83 ec 04             	sub    $0x4,%esp
  80041d:	68 fc 20 80 00       	push   $0x8020fc
  800422:	6a 26                	push   $0x26
  800424:	68 48 21 80 00       	push   $0x802148
  800429:	e8 5d ff ff ff       	call   80038b <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80042e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800435:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80043c:	e9 c5 00 00 00       	jmp    800506 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800441:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800444:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80044b:	8b 45 08             	mov    0x8(%ebp),%eax
  80044e:	01 d0                	add    %edx,%eax
  800450:	8b 00                	mov    (%eax),%eax
  800452:	85 c0                	test   %eax,%eax
  800454:	75 08                	jne    80045e <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800456:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800459:	e9 a5 00 00 00       	jmp    800503 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80045e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800465:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80046c:	eb 69                	jmp    8004d7 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80046e:	a1 20 30 80 00       	mov    0x803020,%eax
  800473:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800479:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80047c:	89 d0                	mov    %edx,%eax
  80047e:	01 c0                	add    %eax,%eax
  800480:	01 d0                	add    %edx,%eax
  800482:	c1 e0 03             	shl    $0x3,%eax
  800485:	01 c8                	add    %ecx,%eax
  800487:	8a 40 04             	mov    0x4(%eax),%al
  80048a:	84 c0                	test   %al,%al
  80048c:	75 46                	jne    8004d4 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80048e:	a1 20 30 80 00       	mov    0x803020,%eax
  800493:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800499:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80049c:	89 d0                	mov    %edx,%eax
  80049e:	01 c0                	add    %eax,%eax
  8004a0:	01 d0                	add    %edx,%eax
  8004a2:	c1 e0 03             	shl    $0x3,%eax
  8004a5:	01 c8                	add    %ecx,%eax
  8004a7:	8b 00                	mov    (%eax),%eax
  8004a9:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004ac:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004af:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8004b4:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8004b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004b9:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8004c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8004c3:	01 c8                	add    %ecx,%eax
  8004c5:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004c7:	39 c2                	cmp    %eax,%edx
  8004c9:	75 09                	jne    8004d4 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8004cb:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8004d2:	eb 15                	jmp    8004e9 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004d4:	ff 45 e8             	incl   -0x18(%ebp)
  8004d7:	a1 20 30 80 00       	mov    0x803020,%eax
  8004dc:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004e2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8004e5:	39 c2                	cmp    %eax,%edx
  8004e7:	77 85                	ja     80046e <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8004e9:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8004ed:	75 14                	jne    800503 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8004ef:	83 ec 04             	sub    $0x4,%esp
  8004f2:	68 54 21 80 00       	push   $0x802154
  8004f7:	6a 3a                	push   $0x3a
  8004f9:	68 48 21 80 00       	push   $0x802148
  8004fe:	e8 88 fe ff ff       	call   80038b <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800503:	ff 45 f0             	incl   -0x10(%ebp)
  800506:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800509:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80050c:	0f 8c 2f ff ff ff    	jl     800441 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800512:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800519:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800520:	eb 26                	jmp    800548 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800522:	a1 20 30 80 00       	mov    0x803020,%eax
  800527:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80052d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800530:	89 d0                	mov    %edx,%eax
  800532:	01 c0                	add    %eax,%eax
  800534:	01 d0                	add    %edx,%eax
  800536:	c1 e0 03             	shl    $0x3,%eax
  800539:	01 c8                	add    %ecx,%eax
  80053b:	8a 40 04             	mov    0x4(%eax),%al
  80053e:	3c 01                	cmp    $0x1,%al
  800540:	75 03                	jne    800545 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800542:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800545:	ff 45 e0             	incl   -0x20(%ebp)
  800548:	a1 20 30 80 00       	mov    0x803020,%eax
  80054d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800553:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800556:	39 c2                	cmp    %eax,%edx
  800558:	77 c8                	ja     800522 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80055a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80055d:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800560:	74 14                	je     800576 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800562:	83 ec 04             	sub    $0x4,%esp
  800565:	68 a8 21 80 00       	push   $0x8021a8
  80056a:	6a 44                	push   $0x44
  80056c:	68 48 21 80 00       	push   $0x802148
  800571:	e8 15 fe ff ff       	call   80038b <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800576:	90                   	nop
  800577:	c9                   	leave  
  800578:	c3                   	ret    

00800579 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800579:	55                   	push   %ebp
  80057a:	89 e5                	mov    %esp,%ebp
  80057c:	53                   	push   %ebx
  80057d:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800580:	8b 45 0c             	mov    0xc(%ebp),%eax
  800583:	8b 00                	mov    (%eax),%eax
  800585:	8d 48 01             	lea    0x1(%eax),%ecx
  800588:	8b 55 0c             	mov    0xc(%ebp),%edx
  80058b:	89 0a                	mov    %ecx,(%edx)
  80058d:	8b 55 08             	mov    0x8(%ebp),%edx
  800590:	88 d1                	mov    %dl,%cl
  800592:	8b 55 0c             	mov    0xc(%ebp),%edx
  800595:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800599:	8b 45 0c             	mov    0xc(%ebp),%eax
  80059c:	8b 00                	mov    (%eax),%eax
  80059e:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005a3:	75 30                	jne    8005d5 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005a5:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005ab:	a0 40 30 80 00       	mov    0x803040,%al
  8005b0:	0f b6 c0             	movzbl %al,%eax
  8005b3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005b6:	8b 09                	mov    (%ecx),%ecx
  8005b8:	89 cb                	mov    %ecx,%ebx
  8005ba:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005bd:	83 c1 08             	add    $0x8,%ecx
  8005c0:	52                   	push   %edx
  8005c1:	50                   	push   %eax
  8005c2:	53                   	push   %ebx
  8005c3:	51                   	push   %ecx
  8005c4:	e8 a0 0f 00 00       	call   801569 <sys_cputs>
  8005c9:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005cf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005d8:	8b 40 04             	mov    0x4(%eax),%eax
  8005db:	8d 50 01             	lea    0x1(%eax),%edx
  8005de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e1:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005e4:	90                   	nop
  8005e5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005e8:	c9                   	leave  
  8005e9:	c3                   	ret    

008005ea <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8005ea:	55                   	push   %ebp
  8005eb:	89 e5                	mov    %esp,%ebp
  8005ed:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8005f3:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005fa:	00 00 00 
	b.cnt = 0;
  8005fd:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800604:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800607:	ff 75 0c             	pushl  0xc(%ebp)
  80060a:	ff 75 08             	pushl  0x8(%ebp)
  80060d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800613:	50                   	push   %eax
  800614:	68 79 05 80 00       	push   $0x800579
  800619:	e8 5a 02 00 00       	call   800878 <vprintfmt>
  80061e:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800621:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800627:	a0 40 30 80 00       	mov    0x803040,%al
  80062c:	0f b6 c0             	movzbl %al,%eax
  80062f:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800635:	52                   	push   %edx
  800636:	50                   	push   %eax
  800637:	51                   	push   %ecx
  800638:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80063e:	83 c0 08             	add    $0x8,%eax
  800641:	50                   	push   %eax
  800642:	e8 22 0f 00 00       	call   801569 <sys_cputs>
  800647:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80064a:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800651:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800657:	c9                   	leave  
  800658:	c3                   	ret    

00800659 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800659:	55                   	push   %ebp
  80065a:	89 e5                	mov    %esp,%ebp
  80065c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80065f:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800666:	8d 45 0c             	lea    0xc(%ebp),%eax
  800669:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80066c:	8b 45 08             	mov    0x8(%ebp),%eax
  80066f:	83 ec 08             	sub    $0x8,%esp
  800672:	ff 75 f4             	pushl  -0xc(%ebp)
  800675:	50                   	push   %eax
  800676:	e8 6f ff ff ff       	call   8005ea <vcprintf>
  80067b:	83 c4 10             	add    $0x10,%esp
  80067e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800681:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800684:	c9                   	leave  
  800685:	c3                   	ret    

00800686 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800686:	55                   	push   %ebp
  800687:	89 e5                	mov    %esp,%ebp
  800689:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80068c:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800693:	8b 45 08             	mov    0x8(%ebp),%eax
  800696:	c1 e0 08             	shl    $0x8,%eax
  800699:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  80069e:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006a1:	83 c0 04             	add    $0x4,%eax
  8006a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006aa:	83 ec 08             	sub    $0x8,%esp
  8006ad:	ff 75 f4             	pushl  -0xc(%ebp)
  8006b0:	50                   	push   %eax
  8006b1:	e8 34 ff ff ff       	call   8005ea <vcprintf>
  8006b6:	83 c4 10             	add    $0x10,%esp
  8006b9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006bc:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8006c3:	07 00 00 

	return cnt;
  8006c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006c9:	c9                   	leave  
  8006ca:	c3                   	ret    

008006cb <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006cb:	55                   	push   %ebp
  8006cc:	89 e5                	mov    %esp,%ebp
  8006ce:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006d1:	e8 d7 0e 00 00       	call   8015ad <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006d6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006d9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006df:	83 ec 08             	sub    $0x8,%esp
  8006e2:	ff 75 f4             	pushl  -0xc(%ebp)
  8006e5:	50                   	push   %eax
  8006e6:	e8 ff fe ff ff       	call   8005ea <vcprintf>
  8006eb:	83 c4 10             	add    $0x10,%esp
  8006ee:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8006f1:	e8 d1 0e 00 00       	call   8015c7 <sys_unlock_cons>
	return cnt;
  8006f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006f9:	c9                   	leave  
  8006fa:	c3                   	ret    

008006fb <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006fb:	55                   	push   %ebp
  8006fc:	89 e5                	mov    %esp,%ebp
  8006fe:	53                   	push   %ebx
  8006ff:	83 ec 14             	sub    $0x14,%esp
  800702:	8b 45 10             	mov    0x10(%ebp),%eax
  800705:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800708:	8b 45 14             	mov    0x14(%ebp),%eax
  80070b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80070e:	8b 45 18             	mov    0x18(%ebp),%eax
  800711:	ba 00 00 00 00       	mov    $0x0,%edx
  800716:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800719:	77 55                	ja     800770 <printnum+0x75>
  80071b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80071e:	72 05                	jb     800725 <printnum+0x2a>
  800720:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800723:	77 4b                	ja     800770 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800725:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800728:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80072b:	8b 45 18             	mov    0x18(%ebp),%eax
  80072e:	ba 00 00 00 00       	mov    $0x0,%edx
  800733:	52                   	push   %edx
  800734:	50                   	push   %eax
  800735:	ff 75 f4             	pushl  -0xc(%ebp)
  800738:	ff 75 f0             	pushl  -0x10(%ebp)
  80073b:	e8 30 14 00 00       	call   801b70 <__udivdi3>
  800740:	83 c4 10             	add    $0x10,%esp
  800743:	83 ec 04             	sub    $0x4,%esp
  800746:	ff 75 20             	pushl  0x20(%ebp)
  800749:	53                   	push   %ebx
  80074a:	ff 75 18             	pushl  0x18(%ebp)
  80074d:	52                   	push   %edx
  80074e:	50                   	push   %eax
  80074f:	ff 75 0c             	pushl  0xc(%ebp)
  800752:	ff 75 08             	pushl  0x8(%ebp)
  800755:	e8 a1 ff ff ff       	call   8006fb <printnum>
  80075a:	83 c4 20             	add    $0x20,%esp
  80075d:	eb 1a                	jmp    800779 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80075f:	83 ec 08             	sub    $0x8,%esp
  800762:	ff 75 0c             	pushl  0xc(%ebp)
  800765:	ff 75 20             	pushl  0x20(%ebp)
  800768:	8b 45 08             	mov    0x8(%ebp),%eax
  80076b:	ff d0                	call   *%eax
  80076d:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800770:	ff 4d 1c             	decl   0x1c(%ebp)
  800773:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800777:	7f e6                	jg     80075f <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800779:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80077c:	bb 00 00 00 00       	mov    $0x0,%ebx
  800781:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800784:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800787:	53                   	push   %ebx
  800788:	51                   	push   %ecx
  800789:	52                   	push   %edx
  80078a:	50                   	push   %eax
  80078b:	e8 f0 14 00 00       	call   801c80 <__umoddi3>
  800790:	83 c4 10             	add    $0x10,%esp
  800793:	05 14 24 80 00       	add    $0x802414,%eax
  800798:	8a 00                	mov    (%eax),%al
  80079a:	0f be c0             	movsbl %al,%eax
  80079d:	83 ec 08             	sub    $0x8,%esp
  8007a0:	ff 75 0c             	pushl  0xc(%ebp)
  8007a3:	50                   	push   %eax
  8007a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a7:	ff d0                	call   *%eax
  8007a9:	83 c4 10             	add    $0x10,%esp
}
  8007ac:	90                   	nop
  8007ad:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007b0:	c9                   	leave  
  8007b1:	c3                   	ret    

008007b2 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007b2:	55                   	push   %ebp
  8007b3:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007b5:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007b9:	7e 1c                	jle    8007d7 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007be:	8b 00                	mov    (%eax),%eax
  8007c0:	8d 50 08             	lea    0x8(%eax),%edx
  8007c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c6:	89 10                	mov    %edx,(%eax)
  8007c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cb:	8b 00                	mov    (%eax),%eax
  8007cd:	83 e8 08             	sub    $0x8,%eax
  8007d0:	8b 50 04             	mov    0x4(%eax),%edx
  8007d3:	8b 00                	mov    (%eax),%eax
  8007d5:	eb 40                	jmp    800817 <getuint+0x65>
	else if (lflag)
  8007d7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007db:	74 1e                	je     8007fb <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e0:	8b 00                	mov    (%eax),%eax
  8007e2:	8d 50 04             	lea    0x4(%eax),%edx
  8007e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e8:	89 10                	mov    %edx,(%eax)
  8007ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ed:	8b 00                	mov    (%eax),%eax
  8007ef:	83 e8 04             	sub    $0x4,%eax
  8007f2:	8b 00                	mov    (%eax),%eax
  8007f4:	ba 00 00 00 00       	mov    $0x0,%edx
  8007f9:	eb 1c                	jmp    800817 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fe:	8b 00                	mov    (%eax),%eax
  800800:	8d 50 04             	lea    0x4(%eax),%edx
  800803:	8b 45 08             	mov    0x8(%ebp),%eax
  800806:	89 10                	mov    %edx,(%eax)
  800808:	8b 45 08             	mov    0x8(%ebp),%eax
  80080b:	8b 00                	mov    (%eax),%eax
  80080d:	83 e8 04             	sub    $0x4,%eax
  800810:	8b 00                	mov    (%eax),%eax
  800812:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800817:	5d                   	pop    %ebp
  800818:	c3                   	ret    

00800819 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800819:	55                   	push   %ebp
  80081a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80081c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800820:	7e 1c                	jle    80083e <getint+0x25>
		return va_arg(*ap, long long);
  800822:	8b 45 08             	mov    0x8(%ebp),%eax
  800825:	8b 00                	mov    (%eax),%eax
  800827:	8d 50 08             	lea    0x8(%eax),%edx
  80082a:	8b 45 08             	mov    0x8(%ebp),%eax
  80082d:	89 10                	mov    %edx,(%eax)
  80082f:	8b 45 08             	mov    0x8(%ebp),%eax
  800832:	8b 00                	mov    (%eax),%eax
  800834:	83 e8 08             	sub    $0x8,%eax
  800837:	8b 50 04             	mov    0x4(%eax),%edx
  80083a:	8b 00                	mov    (%eax),%eax
  80083c:	eb 38                	jmp    800876 <getint+0x5d>
	else if (lflag)
  80083e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800842:	74 1a                	je     80085e <getint+0x45>
		return va_arg(*ap, long);
  800844:	8b 45 08             	mov    0x8(%ebp),%eax
  800847:	8b 00                	mov    (%eax),%eax
  800849:	8d 50 04             	lea    0x4(%eax),%edx
  80084c:	8b 45 08             	mov    0x8(%ebp),%eax
  80084f:	89 10                	mov    %edx,(%eax)
  800851:	8b 45 08             	mov    0x8(%ebp),%eax
  800854:	8b 00                	mov    (%eax),%eax
  800856:	83 e8 04             	sub    $0x4,%eax
  800859:	8b 00                	mov    (%eax),%eax
  80085b:	99                   	cltd   
  80085c:	eb 18                	jmp    800876 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80085e:	8b 45 08             	mov    0x8(%ebp),%eax
  800861:	8b 00                	mov    (%eax),%eax
  800863:	8d 50 04             	lea    0x4(%eax),%edx
  800866:	8b 45 08             	mov    0x8(%ebp),%eax
  800869:	89 10                	mov    %edx,(%eax)
  80086b:	8b 45 08             	mov    0x8(%ebp),%eax
  80086e:	8b 00                	mov    (%eax),%eax
  800870:	83 e8 04             	sub    $0x4,%eax
  800873:	8b 00                	mov    (%eax),%eax
  800875:	99                   	cltd   
}
  800876:	5d                   	pop    %ebp
  800877:	c3                   	ret    

00800878 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800878:	55                   	push   %ebp
  800879:	89 e5                	mov    %esp,%ebp
  80087b:	56                   	push   %esi
  80087c:	53                   	push   %ebx
  80087d:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800880:	eb 17                	jmp    800899 <vprintfmt+0x21>
			if (ch == '\0')
  800882:	85 db                	test   %ebx,%ebx
  800884:	0f 84 c1 03 00 00    	je     800c4b <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80088a:	83 ec 08             	sub    $0x8,%esp
  80088d:	ff 75 0c             	pushl  0xc(%ebp)
  800890:	53                   	push   %ebx
  800891:	8b 45 08             	mov    0x8(%ebp),%eax
  800894:	ff d0                	call   *%eax
  800896:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800899:	8b 45 10             	mov    0x10(%ebp),%eax
  80089c:	8d 50 01             	lea    0x1(%eax),%edx
  80089f:	89 55 10             	mov    %edx,0x10(%ebp)
  8008a2:	8a 00                	mov    (%eax),%al
  8008a4:	0f b6 d8             	movzbl %al,%ebx
  8008a7:	83 fb 25             	cmp    $0x25,%ebx
  8008aa:	75 d6                	jne    800882 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008ac:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008b0:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008b7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008be:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008c5:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8008cf:	8d 50 01             	lea    0x1(%eax),%edx
  8008d2:	89 55 10             	mov    %edx,0x10(%ebp)
  8008d5:	8a 00                	mov    (%eax),%al
  8008d7:	0f b6 d8             	movzbl %al,%ebx
  8008da:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008dd:	83 f8 5b             	cmp    $0x5b,%eax
  8008e0:	0f 87 3d 03 00 00    	ja     800c23 <vprintfmt+0x3ab>
  8008e6:	8b 04 85 38 24 80 00 	mov    0x802438(,%eax,4),%eax
  8008ed:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8008ef:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8008f3:	eb d7                	jmp    8008cc <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8008f5:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8008f9:	eb d1                	jmp    8008cc <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008fb:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800902:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800905:	89 d0                	mov    %edx,%eax
  800907:	c1 e0 02             	shl    $0x2,%eax
  80090a:	01 d0                	add    %edx,%eax
  80090c:	01 c0                	add    %eax,%eax
  80090e:	01 d8                	add    %ebx,%eax
  800910:	83 e8 30             	sub    $0x30,%eax
  800913:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800916:	8b 45 10             	mov    0x10(%ebp),%eax
  800919:	8a 00                	mov    (%eax),%al
  80091b:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80091e:	83 fb 2f             	cmp    $0x2f,%ebx
  800921:	7e 3e                	jle    800961 <vprintfmt+0xe9>
  800923:	83 fb 39             	cmp    $0x39,%ebx
  800926:	7f 39                	jg     800961 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800928:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80092b:	eb d5                	jmp    800902 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80092d:	8b 45 14             	mov    0x14(%ebp),%eax
  800930:	83 c0 04             	add    $0x4,%eax
  800933:	89 45 14             	mov    %eax,0x14(%ebp)
  800936:	8b 45 14             	mov    0x14(%ebp),%eax
  800939:	83 e8 04             	sub    $0x4,%eax
  80093c:	8b 00                	mov    (%eax),%eax
  80093e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800941:	eb 1f                	jmp    800962 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800943:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800947:	79 83                	jns    8008cc <vprintfmt+0x54>
				width = 0;
  800949:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800950:	e9 77 ff ff ff       	jmp    8008cc <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800955:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80095c:	e9 6b ff ff ff       	jmp    8008cc <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800961:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800962:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800966:	0f 89 60 ff ff ff    	jns    8008cc <vprintfmt+0x54>
				width = precision, precision = -1;
  80096c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80096f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800972:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800979:	e9 4e ff ff ff       	jmp    8008cc <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80097e:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800981:	e9 46 ff ff ff       	jmp    8008cc <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800986:	8b 45 14             	mov    0x14(%ebp),%eax
  800989:	83 c0 04             	add    $0x4,%eax
  80098c:	89 45 14             	mov    %eax,0x14(%ebp)
  80098f:	8b 45 14             	mov    0x14(%ebp),%eax
  800992:	83 e8 04             	sub    $0x4,%eax
  800995:	8b 00                	mov    (%eax),%eax
  800997:	83 ec 08             	sub    $0x8,%esp
  80099a:	ff 75 0c             	pushl  0xc(%ebp)
  80099d:	50                   	push   %eax
  80099e:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a1:	ff d0                	call   *%eax
  8009a3:	83 c4 10             	add    $0x10,%esp
			break;
  8009a6:	e9 9b 02 00 00       	jmp    800c46 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009ab:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ae:	83 c0 04             	add    $0x4,%eax
  8009b1:	89 45 14             	mov    %eax,0x14(%ebp)
  8009b4:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b7:	83 e8 04             	sub    $0x4,%eax
  8009ba:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009bc:	85 db                	test   %ebx,%ebx
  8009be:	79 02                	jns    8009c2 <vprintfmt+0x14a>
				err = -err;
  8009c0:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009c2:	83 fb 64             	cmp    $0x64,%ebx
  8009c5:	7f 0b                	jg     8009d2 <vprintfmt+0x15a>
  8009c7:	8b 34 9d 80 22 80 00 	mov    0x802280(,%ebx,4),%esi
  8009ce:	85 f6                	test   %esi,%esi
  8009d0:	75 19                	jne    8009eb <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009d2:	53                   	push   %ebx
  8009d3:	68 25 24 80 00       	push   $0x802425
  8009d8:	ff 75 0c             	pushl  0xc(%ebp)
  8009db:	ff 75 08             	pushl  0x8(%ebp)
  8009de:	e8 70 02 00 00       	call   800c53 <printfmt>
  8009e3:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009e6:	e9 5b 02 00 00       	jmp    800c46 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8009eb:	56                   	push   %esi
  8009ec:	68 2e 24 80 00       	push   $0x80242e
  8009f1:	ff 75 0c             	pushl  0xc(%ebp)
  8009f4:	ff 75 08             	pushl  0x8(%ebp)
  8009f7:	e8 57 02 00 00       	call   800c53 <printfmt>
  8009fc:	83 c4 10             	add    $0x10,%esp
			break;
  8009ff:	e9 42 02 00 00       	jmp    800c46 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a04:	8b 45 14             	mov    0x14(%ebp),%eax
  800a07:	83 c0 04             	add    $0x4,%eax
  800a0a:	89 45 14             	mov    %eax,0x14(%ebp)
  800a0d:	8b 45 14             	mov    0x14(%ebp),%eax
  800a10:	83 e8 04             	sub    $0x4,%eax
  800a13:	8b 30                	mov    (%eax),%esi
  800a15:	85 f6                	test   %esi,%esi
  800a17:	75 05                	jne    800a1e <vprintfmt+0x1a6>
				p = "(null)";
  800a19:	be 31 24 80 00       	mov    $0x802431,%esi
			if (width > 0 && padc != '-')
  800a1e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a22:	7e 6d                	jle    800a91 <vprintfmt+0x219>
  800a24:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a28:	74 67                	je     800a91 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a2a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a2d:	83 ec 08             	sub    $0x8,%esp
  800a30:	50                   	push   %eax
  800a31:	56                   	push   %esi
  800a32:	e8 1e 03 00 00       	call   800d55 <strnlen>
  800a37:	83 c4 10             	add    $0x10,%esp
  800a3a:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a3d:	eb 16                	jmp    800a55 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a3f:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a43:	83 ec 08             	sub    $0x8,%esp
  800a46:	ff 75 0c             	pushl  0xc(%ebp)
  800a49:	50                   	push   %eax
  800a4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4d:	ff d0                	call   *%eax
  800a4f:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a52:	ff 4d e4             	decl   -0x1c(%ebp)
  800a55:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a59:	7f e4                	jg     800a3f <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a5b:	eb 34                	jmp    800a91 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a5d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a61:	74 1c                	je     800a7f <vprintfmt+0x207>
  800a63:	83 fb 1f             	cmp    $0x1f,%ebx
  800a66:	7e 05                	jle    800a6d <vprintfmt+0x1f5>
  800a68:	83 fb 7e             	cmp    $0x7e,%ebx
  800a6b:	7e 12                	jle    800a7f <vprintfmt+0x207>
					putch('?', putdat);
  800a6d:	83 ec 08             	sub    $0x8,%esp
  800a70:	ff 75 0c             	pushl  0xc(%ebp)
  800a73:	6a 3f                	push   $0x3f
  800a75:	8b 45 08             	mov    0x8(%ebp),%eax
  800a78:	ff d0                	call   *%eax
  800a7a:	83 c4 10             	add    $0x10,%esp
  800a7d:	eb 0f                	jmp    800a8e <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a7f:	83 ec 08             	sub    $0x8,%esp
  800a82:	ff 75 0c             	pushl  0xc(%ebp)
  800a85:	53                   	push   %ebx
  800a86:	8b 45 08             	mov    0x8(%ebp),%eax
  800a89:	ff d0                	call   *%eax
  800a8b:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a8e:	ff 4d e4             	decl   -0x1c(%ebp)
  800a91:	89 f0                	mov    %esi,%eax
  800a93:	8d 70 01             	lea    0x1(%eax),%esi
  800a96:	8a 00                	mov    (%eax),%al
  800a98:	0f be d8             	movsbl %al,%ebx
  800a9b:	85 db                	test   %ebx,%ebx
  800a9d:	74 24                	je     800ac3 <vprintfmt+0x24b>
  800a9f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800aa3:	78 b8                	js     800a5d <vprintfmt+0x1e5>
  800aa5:	ff 4d e0             	decl   -0x20(%ebp)
  800aa8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800aac:	79 af                	jns    800a5d <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800aae:	eb 13                	jmp    800ac3 <vprintfmt+0x24b>
				putch(' ', putdat);
  800ab0:	83 ec 08             	sub    $0x8,%esp
  800ab3:	ff 75 0c             	pushl  0xc(%ebp)
  800ab6:	6a 20                	push   $0x20
  800ab8:	8b 45 08             	mov    0x8(%ebp),%eax
  800abb:	ff d0                	call   *%eax
  800abd:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ac0:	ff 4d e4             	decl   -0x1c(%ebp)
  800ac3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ac7:	7f e7                	jg     800ab0 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800ac9:	e9 78 01 00 00       	jmp    800c46 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800ace:	83 ec 08             	sub    $0x8,%esp
  800ad1:	ff 75 e8             	pushl  -0x18(%ebp)
  800ad4:	8d 45 14             	lea    0x14(%ebp),%eax
  800ad7:	50                   	push   %eax
  800ad8:	e8 3c fd ff ff       	call   800819 <getint>
  800add:	83 c4 10             	add    $0x10,%esp
  800ae0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ae3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800ae6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ae9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800aec:	85 d2                	test   %edx,%edx
  800aee:	79 23                	jns    800b13 <vprintfmt+0x29b>
				putch('-', putdat);
  800af0:	83 ec 08             	sub    $0x8,%esp
  800af3:	ff 75 0c             	pushl  0xc(%ebp)
  800af6:	6a 2d                	push   $0x2d
  800af8:	8b 45 08             	mov    0x8(%ebp),%eax
  800afb:	ff d0                	call   *%eax
  800afd:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b03:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b06:	f7 d8                	neg    %eax
  800b08:	83 d2 00             	adc    $0x0,%edx
  800b0b:	f7 da                	neg    %edx
  800b0d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b10:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b13:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b1a:	e9 bc 00 00 00       	jmp    800bdb <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b1f:	83 ec 08             	sub    $0x8,%esp
  800b22:	ff 75 e8             	pushl  -0x18(%ebp)
  800b25:	8d 45 14             	lea    0x14(%ebp),%eax
  800b28:	50                   	push   %eax
  800b29:	e8 84 fc ff ff       	call   8007b2 <getuint>
  800b2e:	83 c4 10             	add    $0x10,%esp
  800b31:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b34:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b37:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b3e:	e9 98 00 00 00       	jmp    800bdb <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b43:	83 ec 08             	sub    $0x8,%esp
  800b46:	ff 75 0c             	pushl  0xc(%ebp)
  800b49:	6a 58                	push   $0x58
  800b4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4e:	ff d0                	call   *%eax
  800b50:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b53:	83 ec 08             	sub    $0x8,%esp
  800b56:	ff 75 0c             	pushl  0xc(%ebp)
  800b59:	6a 58                	push   $0x58
  800b5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5e:	ff d0                	call   *%eax
  800b60:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b63:	83 ec 08             	sub    $0x8,%esp
  800b66:	ff 75 0c             	pushl  0xc(%ebp)
  800b69:	6a 58                	push   $0x58
  800b6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6e:	ff d0                	call   *%eax
  800b70:	83 c4 10             	add    $0x10,%esp
			break;
  800b73:	e9 ce 00 00 00       	jmp    800c46 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b78:	83 ec 08             	sub    $0x8,%esp
  800b7b:	ff 75 0c             	pushl  0xc(%ebp)
  800b7e:	6a 30                	push   $0x30
  800b80:	8b 45 08             	mov    0x8(%ebp),%eax
  800b83:	ff d0                	call   *%eax
  800b85:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b88:	83 ec 08             	sub    $0x8,%esp
  800b8b:	ff 75 0c             	pushl  0xc(%ebp)
  800b8e:	6a 78                	push   $0x78
  800b90:	8b 45 08             	mov    0x8(%ebp),%eax
  800b93:	ff d0                	call   *%eax
  800b95:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b98:	8b 45 14             	mov    0x14(%ebp),%eax
  800b9b:	83 c0 04             	add    $0x4,%eax
  800b9e:	89 45 14             	mov    %eax,0x14(%ebp)
  800ba1:	8b 45 14             	mov    0x14(%ebp),%eax
  800ba4:	83 e8 04             	sub    $0x4,%eax
  800ba7:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800ba9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bac:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bb3:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bba:	eb 1f                	jmp    800bdb <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800bbc:	83 ec 08             	sub    $0x8,%esp
  800bbf:	ff 75 e8             	pushl  -0x18(%ebp)
  800bc2:	8d 45 14             	lea    0x14(%ebp),%eax
  800bc5:	50                   	push   %eax
  800bc6:	e8 e7 fb ff ff       	call   8007b2 <getuint>
  800bcb:	83 c4 10             	add    $0x10,%esp
  800bce:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bd1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800bd4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800bdb:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800bdf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800be2:	83 ec 04             	sub    $0x4,%esp
  800be5:	52                   	push   %edx
  800be6:	ff 75 e4             	pushl  -0x1c(%ebp)
  800be9:	50                   	push   %eax
  800bea:	ff 75 f4             	pushl  -0xc(%ebp)
  800bed:	ff 75 f0             	pushl  -0x10(%ebp)
  800bf0:	ff 75 0c             	pushl  0xc(%ebp)
  800bf3:	ff 75 08             	pushl  0x8(%ebp)
  800bf6:	e8 00 fb ff ff       	call   8006fb <printnum>
  800bfb:	83 c4 20             	add    $0x20,%esp
			break;
  800bfe:	eb 46                	jmp    800c46 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c00:	83 ec 08             	sub    $0x8,%esp
  800c03:	ff 75 0c             	pushl  0xc(%ebp)
  800c06:	53                   	push   %ebx
  800c07:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0a:	ff d0                	call   *%eax
  800c0c:	83 c4 10             	add    $0x10,%esp
			break;
  800c0f:	eb 35                	jmp    800c46 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c11:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800c18:	eb 2c                	jmp    800c46 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c1a:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800c21:	eb 23                	jmp    800c46 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c23:	83 ec 08             	sub    $0x8,%esp
  800c26:	ff 75 0c             	pushl  0xc(%ebp)
  800c29:	6a 25                	push   $0x25
  800c2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2e:	ff d0                	call   *%eax
  800c30:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c33:	ff 4d 10             	decl   0x10(%ebp)
  800c36:	eb 03                	jmp    800c3b <vprintfmt+0x3c3>
  800c38:	ff 4d 10             	decl   0x10(%ebp)
  800c3b:	8b 45 10             	mov    0x10(%ebp),%eax
  800c3e:	48                   	dec    %eax
  800c3f:	8a 00                	mov    (%eax),%al
  800c41:	3c 25                	cmp    $0x25,%al
  800c43:	75 f3                	jne    800c38 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c45:	90                   	nop
		}
	}
  800c46:	e9 35 fc ff ff       	jmp    800880 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c4b:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c4c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c4f:	5b                   	pop    %ebx
  800c50:	5e                   	pop    %esi
  800c51:	5d                   	pop    %ebp
  800c52:	c3                   	ret    

00800c53 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c53:	55                   	push   %ebp
  800c54:	89 e5                	mov    %esp,%ebp
  800c56:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c59:	8d 45 10             	lea    0x10(%ebp),%eax
  800c5c:	83 c0 04             	add    $0x4,%eax
  800c5f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c62:	8b 45 10             	mov    0x10(%ebp),%eax
  800c65:	ff 75 f4             	pushl  -0xc(%ebp)
  800c68:	50                   	push   %eax
  800c69:	ff 75 0c             	pushl  0xc(%ebp)
  800c6c:	ff 75 08             	pushl  0x8(%ebp)
  800c6f:	e8 04 fc ff ff       	call   800878 <vprintfmt>
  800c74:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c77:	90                   	nop
  800c78:	c9                   	leave  
  800c79:	c3                   	ret    

00800c7a <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c7a:	55                   	push   %ebp
  800c7b:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c80:	8b 40 08             	mov    0x8(%eax),%eax
  800c83:	8d 50 01             	lea    0x1(%eax),%edx
  800c86:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c89:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8f:	8b 10                	mov    (%eax),%edx
  800c91:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c94:	8b 40 04             	mov    0x4(%eax),%eax
  800c97:	39 c2                	cmp    %eax,%edx
  800c99:	73 12                	jae    800cad <sprintputch+0x33>
		*b->buf++ = ch;
  800c9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9e:	8b 00                	mov    (%eax),%eax
  800ca0:	8d 48 01             	lea    0x1(%eax),%ecx
  800ca3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ca6:	89 0a                	mov    %ecx,(%edx)
  800ca8:	8b 55 08             	mov    0x8(%ebp),%edx
  800cab:	88 10                	mov    %dl,(%eax)
}
  800cad:	90                   	nop
  800cae:	5d                   	pop    %ebp
  800caf:	c3                   	ret    

00800cb0 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cb0:	55                   	push   %ebp
  800cb1:	89 e5                	mov    %esp,%ebp
  800cb3:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb9:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800cbc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbf:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc5:	01 d0                	add    %edx,%eax
  800cc7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cca:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800cd1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cd5:	74 06                	je     800cdd <vsnprintf+0x2d>
  800cd7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cdb:	7f 07                	jg     800ce4 <vsnprintf+0x34>
		return -E_INVAL;
  800cdd:	b8 03 00 00 00       	mov    $0x3,%eax
  800ce2:	eb 20                	jmp    800d04 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ce4:	ff 75 14             	pushl  0x14(%ebp)
  800ce7:	ff 75 10             	pushl  0x10(%ebp)
  800cea:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ced:	50                   	push   %eax
  800cee:	68 7a 0c 80 00       	push   $0x800c7a
  800cf3:	e8 80 fb ff ff       	call   800878 <vprintfmt>
  800cf8:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800cfb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800cfe:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d01:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d04:	c9                   	leave  
  800d05:	c3                   	ret    

00800d06 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d06:	55                   	push   %ebp
  800d07:	89 e5                	mov    %esp,%ebp
  800d09:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d0c:	8d 45 10             	lea    0x10(%ebp),%eax
  800d0f:	83 c0 04             	add    $0x4,%eax
  800d12:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d15:	8b 45 10             	mov    0x10(%ebp),%eax
  800d18:	ff 75 f4             	pushl  -0xc(%ebp)
  800d1b:	50                   	push   %eax
  800d1c:	ff 75 0c             	pushl  0xc(%ebp)
  800d1f:	ff 75 08             	pushl  0x8(%ebp)
  800d22:	e8 89 ff ff ff       	call   800cb0 <vsnprintf>
  800d27:	83 c4 10             	add    $0x10,%esp
  800d2a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d30:	c9                   	leave  
  800d31:	c3                   	ret    

00800d32 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d32:	55                   	push   %ebp
  800d33:	89 e5                	mov    %esp,%ebp
  800d35:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d38:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d3f:	eb 06                	jmp    800d47 <strlen+0x15>
		n++;
  800d41:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d44:	ff 45 08             	incl   0x8(%ebp)
  800d47:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4a:	8a 00                	mov    (%eax),%al
  800d4c:	84 c0                	test   %al,%al
  800d4e:	75 f1                	jne    800d41 <strlen+0xf>
		n++;
	return n;
  800d50:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d53:	c9                   	leave  
  800d54:	c3                   	ret    

00800d55 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d55:	55                   	push   %ebp
  800d56:	89 e5                	mov    %esp,%ebp
  800d58:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d5b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d62:	eb 09                	jmp    800d6d <strnlen+0x18>
		n++;
  800d64:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d67:	ff 45 08             	incl   0x8(%ebp)
  800d6a:	ff 4d 0c             	decl   0xc(%ebp)
  800d6d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d71:	74 09                	je     800d7c <strnlen+0x27>
  800d73:	8b 45 08             	mov    0x8(%ebp),%eax
  800d76:	8a 00                	mov    (%eax),%al
  800d78:	84 c0                	test   %al,%al
  800d7a:	75 e8                	jne    800d64 <strnlen+0xf>
		n++;
	return n;
  800d7c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d7f:	c9                   	leave  
  800d80:	c3                   	ret    

00800d81 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d81:	55                   	push   %ebp
  800d82:	89 e5                	mov    %esp,%ebp
  800d84:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d87:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d8d:	90                   	nop
  800d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d91:	8d 50 01             	lea    0x1(%eax),%edx
  800d94:	89 55 08             	mov    %edx,0x8(%ebp)
  800d97:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d9a:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d9d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800da0:	8a 12                	mov    (%edx),%dl
  800da2:	88 10                	mov    %dl,(%eax)
  800da4:	8a 00                	mov    (%eax),%al
  800da6:	84 c0                	test   %al,%al
  800da8:	75 e4                	jne    800d8e <strcpy+0xd>
		/* do nothing */;
	return ret;
  800daa:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dad:	c9                   	leave  
  800dae:	c3                   	ret    

00800daf <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800daf:	55                   	push   %ebp
  800db0:	89 e5                	mov    %esp,%ebp
  800db2:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800db5:	8b 45 08             	mov    0x8(%ebp),%eax
  800db8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800dbb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dc2:	eb 1f                	jmp    800de3 <strncpy+0x34>
		*dst++ = *src;
  800dc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc7:	8d 50 01             	lea    0x1(%eax),%edx
  800dca:	89 55 08             	mov    %edx,0x8(%ebp)
  800dcd:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dd0:	8a 12                	mov    (%edx),%dl
  800dd2:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800dd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd7:	8a 00                	mov    (%eax),%al
  800dd9:	84 c0                	test   %al,%al
  800ddb:	74 03                	je     800de0 <strncpy+0x31>
			src++;
  800ddd:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800de0:	ff 45 fc             	incl   -0x4(%ebp)
  800de3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800de6:	3b 45 10             	cmp    0x10(%ebp),%eax
  800de9:	72 d9                	jb     800dc4 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800deb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800dee:	c9                   	leave  
  800def:	c3                   	ret    

00800df0 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800df0:	55                   	push   %ebp
  800df1:	89 e5                	mov    %esp,%ebp
  800df3:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800df6:	8b 45 08             	mov    0x8(%ebp),%eax
  800df9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800dfc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e00:	74 30                	je     800e32 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e02:	eb 16                	jmp    800e1a <strlcpy+0x2a>
			*dst++ = *src++;
  800e04:	8b 45 08             	mov    0x8(%ebp),%eax
  800e07:	8d 50 01             	lea    0x1(%eax),%edx
  800e0a:	89 55 08             	mov    %edx,0x8(%ebp)
  800e0d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e10:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e13:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e16:	8a 12                	mov    (%edx),%dl
  800e18:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e1a:	ff 4d 10             	decl   0x10(%ebp)
  800e1d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e21:	74 09                	je     800e2c <strlcpy+0x3c>
  800e23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e26:	8a 00                	mov    (%eax),%al
  800e28:	84 c0                	test   %al,%al
  800e2a:	75 d8                	jne    800e04 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2f:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e32:	8b 55 08             	mov    0x8(%ebp),%edx
  800e35:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e38:	29 c2                	sub    %eax,%edx
  800e3a:	89 d0                	mov    %edx,%eax
}
  800e3c:	c9                   	leave  
  800e3d:	c3                   	ret    

00800e3e <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e3e:	55                   	push   %ebp
  800e3f:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e41:	eb 06                	jmp    800e49 <strcmp+0xb>
		p++, q++;
  800e43:	ff 45 08             	incl   0x8(%ebp)
  800e46:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e49:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4c:	8a 00                	mov    (%eax),%al
  800e4e:	84 c0                	test   %al,%al
  800e50:	74 0e                	je     800e60 <strcmp+0x22>
  800e52:	8b 45 08             	mov    0x8(%ebp),%eax
  800e55:	8a 10                	mov    (%eax),%dl
  800e57:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5a:	8a 00                	mov    (%eax),%al
  800e5c:	38 c2                	cmp    %al,%dl
  800e5e:	74 e3                	je     800e43 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e60:	8b 45 08             	mov    0x8(%ebp),%eax
  800e63:	8a 00                	mov    (%eax),%al
  800e65:	0f b6 d0             	movzbl %al,%edx
  800e68:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e6b:	8a 00                	mov    (%eax),%al
  800e6d:	0f b6 c0             	movzbl %al,%eax
  800e70:	29 c2                	sub    %eax,%edx
  800e72:	89 d0                	mov    %edx,%eax
}
  800e74:	5d                   	pop    %ebp
  800e75:	c3                   	ret    

00800e76 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e76:	55                   	push   %ebp
  800e77:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e79:	eb 09                	jmp    800e84 <strncmp+0xe>
		n--, p++, q++;
  800e7b:	ff 4d 10             	decl   0x10(%ebp)
  800e7e:	ff 45 08             	incl   0x8(%ebp)
  800e81:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e84:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e88:	74 17                	je     800ea1 <strncmp+0x2b>
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	8a 00                	mov    (%eax),%al
  800e8f:	84 c0                	test   %al,%al
  800e91:	74 0e                	je     800ea1 <strncmp+0x2b>
  800e93:	8b 45 08             	mov    0x8(%ebp),%eax
  800e96:	8a 10                	mov    (%eax),%dl
  800e98:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9b:	8a 00                	mov    (%eax),%al
  800e9d:	38 c2                	cmp    %al,%dl
  800e9f:	74 da                	je     800e7b <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ea1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ea5:	75 07                	jne    800eae <strncmp+0x38>
		return 0;
  800ea7:	b8 00 00 00 00       	mov    $0x0,%eax
  800eac:	eb 14                	jmp    800ec2 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800eae:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb1:	8a 00                	mov    (%eax),%al
  800eb3:	0f b6 d0             	movzbl %al,%edx
  800eb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb9:	8a 00                	mov    (%eax),%al
  800ebb:	0f b6 c0             	movzbl %al,%eax
  800ebe:	29 c2                	sub    %eax,%edx
  800ec0:	89 d0                	mov    %edx,%eax
}
  800ec2:	5d                   	pop    %ebp
  800ec3:	c3                   	ret    

00800ec4 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ec4:	55                   	push   %ebp
  800ec5:	89 e5                	mov    %esp,%ebp
  800ec7:	83 ec 04             	sub    $0x4,%esp
  800eca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ecd:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ed0:	eb 12                	jmp    800ee4 <strchr+0x20>
		if (*s == c)
  800ed2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed5:	8a 00                	mov    (%eax),%al
  800ed7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eda:	75 05                	jne    800ee1 <strchr+0x1d>
			return (char *) s;
  800edc:	8b 45 08             	mov    0x8(%ebp),%eax
  800edf:	eb 11                	jmp    800ef2 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ee1:	ff 45 08             	incl   0x8(%ebp)
  800ee4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee7:	8a 00                	mov    (%eax),%al
  800ee9:	84 c0                	test   %al,%al
  800eeb:	75 e5                	jne    800ed2 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800eed:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ef2:	c9                   	leave  
  800ef3:	c3                   	ret    

00800ef4 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ef4:	55                   	push   %ebp
  800ef5:	89 e5                	mov    %esp,%ebp
  800ef7:	83 ec 04             	sub    $0x4,%esp
  800efa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efd:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f00:	eb 0d                	jmp    800f0f <strfind+0x1b>
		if (*s == c)
  800f02:	8b 45 08             	mov    0x8(%ebp),%eax
  800f05:	8a 00                	mov    (%eax),%al
  800f07:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f0a:	74 0e                	je     800f1a <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f0c:	ff 45 08             	incl   0x8(%ebp)
  800f0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f12:	8a 00                	mov    (%eax),%al
  800f14:	84 c0                	test   %al,%al
  800f16:	75 ea                	jne    800f02 <strfind+0xe>
  800f18:	eb 01                	jmp    800f1b <strfind+0x27>
		if (*s == c)
			break;
  800f1a:	90                   	nop
	return (char *) s;
  800f1b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f1e:	c9                   	leave  
  800f1f:	c3                   	ret    

00800f20 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f20:	55                   	push   %ebp
  800f21:	89 e5                	mov    %esp,%ebp
  800f23:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f26:	8b 45 08             	mov    0x8(%ebp),%eax
  800f29:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f2c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f30:	76 63                	jbe    800f95 <memset+0x75>
		uint64 data_block = c;
  800f32:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f35:	99                   	cltd   
  800f36:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f39:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f3f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f42:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f46:	c1 e0 08             	shl    $0x8,%eax
  800f49:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f4c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f52:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f55:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f59:	c1 e0 10             	shl    $0x10,%eax
  800f5c:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f5f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f65:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f68:	89 c2                	mov    %eax,%edx
  800f6a:	b8 00 00 00 00       	mov    $0x0,%eax
  800f6f:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f72:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f75:	eb 18                	jmp    800f8f <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f77:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f7a:	8d 41 08             	lea    0x8(%ecx),%eax
  800f7d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f80:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f83:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f86:	89 01                	mov    %eax,(%ecx)
  800f88:	89 51 04             	mov    %edx,0x4(%ecx)
  800f8b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f8f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f93:	77 e2                	ja     800f77 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f95:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f99:	74 23                	je     800fbe <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f9b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f9e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fa1:	eb 0e                	jmp    800fb1 <memset+0x91>
			*p8++ = (uint8)c;
  800fa3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fa6:	8d 50 01             	lea    0x1(%eax),%edx
  800fa9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fac:	8b 55 0c             	mov    0xc(%ebp),%edx
  800faf:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fb1:	8b 45 10             	mov    0x10(%ebp),%eax
  800fb4:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fb7:	89 55 10             	mov    %edx,0x10(%ebp)
  800fba:	85 c0                	test   %eax,%eax
  800fbc:	75 e5                	jne    800fa3 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fbe:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fc1:	c9                   	leave  
  800fc2:	c3                   	ret    

00800fc3 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fc3:	55                   	push   %ebp
  800fc4:	89 e5                	mov    %esp,%ebp
  800fc6:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fcc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fcf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fd5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fd9:	76 24                	jbe    800fff <memcpy+0x3c>
		while(n >= 8){
  800fdb:	eb 1c                	jmp    800ff9 <memcpy+0x36>
			*d64 = *s64;
  800fdd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fe0:	8b 50 04             	mov    0x4(%eax),%edx
  800fe3:	8b 00                	mov    (%eax),%eax
  800fe5:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fe8:	89 01                	mov    %eax,(%ecx)
  800fea:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fed:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800ff1:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800ff5:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800ff9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ffd:	77 de                	ja     800fdd <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fff:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801003:	74 31                	je     801036 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801005:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801008:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80100b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80100e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801011:	eb 16                	jmp    801029 <memcpy+0x66>
			*d8++ = *s8++;
  801013:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801016:	8d 50 01             	lea    0x1(%eax),%edx
  801019:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80101c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80101f:	8d 4a 01             	lea    0x1(%edx),%ecx
  801022:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801025:	8a 12                	mov    (%edx),%dl
  801027:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801029:	8b 45 10             	mov    0x10(%ebp),%eax
  80102c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80102f:	89 55 10             	mov    %edx,0x10(%ebp)
  801032:	85 c0                	test   %eax,%eax
  801034:	75 dd                	jne    801013 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801036:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801039:	c9                   	leave  
  80103a:	c3                   	ret    

0080103b <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80103b:	55                   	push   %ebp
  80103c:	89 e5                	mov    %esp,%ebp
  80103e:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801041:	8b 45 0c             	mov    0xc(%ebp),%eax
  801044:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801047:	8b 45 08             	mov    0x8(%ebp),%eax
  80104a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80104d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801050:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801053:	73 50                	jae    8010a5 <memmove+0x6a>
  801055:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801058:	8b 45 10             	mov    0x10(%ebp),%eax
  80105b:	01 d0                	add    %edx,%eax
  80105d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801060:	76 43                	jbe    8010a5 <memmove+0x6a>
		s += n;
  801062:	8b 45 10             	mov    0x10(%ebp),%eax
  801065:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801068:	8b 45 10             	mov    0x10(%ebp),%eax
  80106b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80106e:	eb 10                	jmp    801080 <memmove+0x45>
			*--d = *--s;
  801070:	ff 4d f8             	decl   -0x8(%ebp)
  801073:	ff 4d fc             	decl   -0x4(%ebp)
  801076:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801079:	8a 10                	mov    (%eax),%dl
  80107b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80107e:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801080:	8b 45 10             	mov    0x10(%ebp),%eax
  801083:	8d 50 ff             	lea    -0x1(%eax),%edx
  801086:	89 55 10             	mov    %edx,0x10(%ebp)
  801089:	85 c0                	test   %eax,%eax
  80108b:	75 e3                	jne    801070 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80108d:	eb 23                	jmp    8010b2 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80108f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801092:	8d 50 01             	lea    0x1(%eax),%edx
  801095:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801098:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80109b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80109e:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010a1:	8a 12                	mov    (%edx),%dl
  8010a3:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010ab:	89 55 10             	mov    %edx,0x10(%ebp)
  8010ae:	85 c0                	test   %eax,%eax
  8010b0:	75 dd                	jne    80108f <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010b2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010b5:	c9                   	leave  
  8010b6:	c3                   	ret    

008010b7 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010b7:	55                   	push   %ebp
  8010b8:	89 e5                	mov    %esp,%ebp
  8010ba:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c6:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010c9:	eb 2a                	jmp    8010f5 <memcmp+0x3e>
		if (*s1 != *s2)
  8010cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ce:	8a 10                	mov    (%eax),%dl
  8010d0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d3:	8a 00                	mov    (%eax),%al
  8010d5:	38 c2                	cmp    %al,%dl
  8010d7:	74 16                	je     8010ef <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010d9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010dc:	8a 00                	mov    (%eax),%al
  8010de:	0f b6 d0             	movzbl %al,%edx
  8010e1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010e4:	8a 00                	mov    (%eax),%al
  8010e6:	0f b6 c0             	movzbl %al,%eax
  8010e9:	29 c2                	sub    %eax,%edx
  8010eb:	89 d0                	mov    %edx,%eax
  8010ed:	eb 18                	jmp    801107 <memcmp+0x50>
		s1++, s2++;
  8010ef:	ff 45 fc             	incl   -0x4(%ebp)
  8010f2:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010fb:	89 55 10             	mov    %edx,0x10(%ebp)
  8010fe:	85 c0                	test   %eax,%eax
  801100:	75 c9                	jne    8010cb <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801102:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801107:	c9                   	leave  
  801108:	c3                   	ret    

00801109 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801109:	55                   	push   %ebp
  80110a:	89 e5                	mov    %esp,%ebp
  80110c:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80110f:	8b 55 08             	mov    0x8(%ebp),%edx
  801112:	8b 45 10             	mov    0x10(%ebp),%eax
  801115:	01 d0                	add    %edx,%eax
  801117:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80111a:	eb 15                	jmp    801131 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80111c:	8b 45 08             	mov    0x8(%ebp),%eax
  80111f:	8a 00                	mov    (%eax),%al
  801121:	0f b6 d0             	movzbl %al,%edx
  801124:	8b 45 0c             	mov    0xc(%ebp),%eax
  801127:	0f b6 c0             	movzbl %al,%eax
  80112a:	39 c2                	cmp    %eax,%edx
  80112c:	74 0d                	je     80113b <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80112e:	ff 45 08             	incl   0x8(%ebp)
  801131:	8b 45 08             	mov    0x8(%ebp),%eax
  801134:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801137:	72 e3                	jb     80111c <memfind+0x13>
  801139:	eb 01                	jmp    80113c <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80113b:	90                   	nop
	return (void *) s;
  80113c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80113f:	c9                   	leave  
  801140:	c3                   	ret    

00801141 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801141:	55                   	push   %ebp
  801142:	89 e5                	mov    %esp,%ebp
  801144:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801147:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80114e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801155:	eb 03                	jmp    80115a <strtol+0x19>
		s++;
  801157:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80115a:	8b 45 08             	mov    0x8(%ebp),%eax
  80115d:	8a 00                	mov    (%eax),%al
  80115f:	3c 20                	cmp    $0x20,%al
  801161:	74 f4                	je     801157 <strtol+0x16>
  801163:	8b 45 08             	mov    0x8(%ebp),%eax
  801166:	8a 00                	mov    (%eax),%al
  801168:	3c 09                	cmp    $0x9,%al
  80116a:	74 eb                	je     801157 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80116c:	8b 45 08             	mov    0x8(%ebp),%eax
  80116f:	8a 00                	mov    (%eax),%al
  801171:	3c 2b                	cmp    $0x2b,%al
  801173:	75 05                	jne    80117a <strtol+0x39>
		s++;
  801175:	ff 45 08             	incl   0x8(%ebp)
  801178:	eb 13                	jmp    80118d <strtol+0x4c>
	else if (*s == '-')
  80117a:	8b 45 08             	mov    0x8(%ebp),%eax
  80117d:	8a 00                	mov    (%eax),%al
  80117f:	3c 2d                	cmp    $0x2d,%al
  801181:	75 0a                	jne    80118d <strtol+0x4c>
		s++, neg = 1;
  801183:	ff 45 08             	incl   0x8(%ebp)
  801186:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80118d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801191:	74 06                	je     801199 <strtol+0x58>
  801193:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801197:	75 20                	jne    8011b9 <strtol+0x78>
  801199:	8b 45 08             	mov    0x8(%ebp),%eax
  80119c:	8a 00                	mov    (%eax),%al
  80119e:	3c 30                	cmp    $0x30,%al
  8011a0:	75 17                	jne    8011b9 <strtol+0x78>
  8011a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a5:	40                   	inc    %eax
  8011a6:	8a 00                	mov    (%eax),%al
  8011a8:	3c 78                	cmp    $0x78,%al
  8011aa:	75 0d                	jne    8011b9 <strtol+0x78>
		s += 2, base = 16;
  8011ac:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011b0:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011b7:	eb 28                	jmp    8011e1 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011b9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011bd:	75 15                	jne    8011d4 <strtol+0x93>
  8011bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c2:	8a 00                	mov    (%eax),%al
  8011c4:	3c 30                	cmp    $0x30,%al
  8011c6:	75 0c                	jne    8011d4 <strtol+0x93>
		s++, base = 8;
  8011c8:	ff 45 08             	incl   0x8(%ebp)
  8011cb:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011d2:	eb 0d                	jmp    8011e1 <strtol+0xa0>
	else if (base == 0)
  8011d4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d8:	75 07                	jne    8011e1 <strtol+0xa0>
		base = 10;
  8011da:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e4:	8a 00                	mov    (%eax),%al
  8011e6:	3c 2f                	cmp    $0x2f,%al
  8011e8:	7e 19                	jle    801203 <strtol+0xc2>
  8011ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ed:	8a 00                	mov    (%eax),%al
  8011ef:	3c 39                	cmp    $0x39,%al
  8011f1:	7f 10                	jg     801203 <strtol+0xc2>
			dig = *s - '0';
  8011f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f6:	8a 00                	mov    (%eax),%al
  8011f8:	0f be c0             	movsbl %al,%eax
  8011fb:	83 e8 30             	sub    $0x30,%eax
  8011fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801201:	eb 42                	jmp    801245 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801203:	8b 45 08             	mov    0x8(%ebp),%eax
  801206:	8a 00                	mov    (%eax),%al
  801208:	3c 60                	cmp    $0x60,%al
  80120a:	7e 19                	jle    801225 <strtol+0xe4>
  80120c:	8b 45 08             	mov    0x8(%ebp),%eax
  80120f:	8a 00                	mov    (%eax),%al
  801211:	3c 7a                	cmp    $0x7a,%al
  801213:	7f 10                	jg     801225 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801215:	8b 45 08             	mov    0x8(%ebp),%eax
  801218:	8a 00                	mov    (%eax),%al
  80121a:	0f be c0             	movsbl %al,%eax
  80121d:	83 e8 57             	sub    $0x57,%eax
  801220:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801223:	eb 20                	jmp    801245 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801225:	8b 45 08             	mov    0x8(%ebp),%eax
  801228:	8a 00                	mov    (%eax),%al
  80122a:	3c 40                	cmp    $0x40,%al
  80122c:	7e 39                	jle    801267 <strtol+0x126>
  80122e:	8b 45 08             	mov    0x8(%ebp),%eax
  801231:	8a 00                	mov    (%eax),%al
  801233:	3c 5a                	cmp    $0x5a,%al
  801235:	7f 30                	jg     801267 <strtol+0x126>
			dig = *s - 'A' + 10;
  801237:	8b 45 08             	mov    0x8(%ebp),%eax
  80123a:	8a 00                	mov    (%eax),%al
  80123c:	0f be c0             	movsbl %al,%eax
  80123f:	83 e8 37             	sub    $0x37,%eax
  801242:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801245:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801248:	3b 45 10             	cmp    0x10(%ebp),%eax
  80124b:	7d 19                	jge    801266 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80124d:	ff 45 08             	incl   0x8(%ebp)
  801250:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801253:	0f af 45 10          	imul   0x10(%ebp),%eax
  801257:	89 c2                	mov    %eax,%edx
  801259:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80125c:	01 d0                	add    %edx,%eax
  80125e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801261:	e9 7b ff ff ff       	jmp    8011e1 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801266:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801267:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80126b:	74 08                	je     801275 <strtol+0x134>
		*endptr = (char *) s;
  80126d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801270:	8b 55 08             	mov    0x8(%ebp),%edx
  801273:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801275:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801279:	74 07                	je     801282 <strtol+0x141>
  80127b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80127e:	f7 d8                	neg    %eax
  801280:	eb 03                	jmp    801285 <strtol+0x144>
  801282:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801285:	c9                   	leave  
  801286:	c3                   	ret    

00801287 <ltostr>:

void
ltostr(long value, char *str)
{
  801287:	55                   	push   %ebp
  801288:	89 e5                	mov    %esp,%ebp
  80128a:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80128d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801294:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80129b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80129f:	79 13                	jns    8012b4 <ltostr+0x2d>
	{
		neg = 1;
  8012a1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ab:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012ae:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012b1:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b7:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012bc:	99                   	cltd   
  8012bd:	f7 f9                	idiv   %ecx
  8012bf:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012c2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012c5:	8d 50 01             	lea    0x1(%eax),%edx
  8012c8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012cb:	89 c2                	mov    %eax,%edx
  8012cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d0:	01 d0                	add    %edx,%eax
  8012d2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012d5:	83 c2 30             	add    $0x30,%edx
  8012d8:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012da:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012dd:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012e2:	f7 e9                	imul   %ecx
  8012e4:	c1 fa 02             	sar    $0x2,%edx
  8012e7:	89 c8                	mov    %ecx,%eax
  8012e9:	c1 f8 1f             	sar    $0x1f,%eax
  8012ec:	29 c2                	sub    %eax,%edx
  8012ee:	89 d0                	mov    %edx,%eax
  8012f0:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012f3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012f7:	75 bb                	jne    8012b4 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012f9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801300:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801303:	48                   	dec    %eax
  801304:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801307:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80130b:	74 3d                	je     80134a <ltostr+0xc3>
		start = 1 ;
  80130d:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801314:	eb 34                	jmp    80134a <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801316:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801319:	8b 45 0c             	mov    0xc(%ebp),%eax
  80131c:	01 d0                	add    %edx,%eax
  80131e:	8a 00                	mov    (%eax),%al
  801320:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801323:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801326:	8b 45 0c             	mov    0xc(%ebp),%eax
  801329:	01 c2                	add    %eax,%edx
  80132b:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80132e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801331:	01 c8                	add    %ecx,%eax
  801333:	8a 00                	mov    (%eax),%al
  801335:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801337:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80133a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80133d:	01 c2                	add    %eax,%edx
  80133f:	8a 45 eb             	mov    -0x15(%ebp),%al
  801342:	88 02                	mov    %al,(%edx)
		start++ ;
  801344:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801347:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80134a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80134d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801350:	7c c4                	jl     801316 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801352:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801355:	8b 45 0c             	mov    0xc(%ebp),%eax
  801358:	01 d0                	add    %edx,%eax
  80135a:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80135d:	90                   	nop
  80135e:	c9                   	leave  
  80135f:	c3                   	ret    

00801360 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801360:	55                   	push   %ebp
  801361:	89 e5                	mov    %esp,%ebp
  801363:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801366:	ff 75 08             	pushl  0x8(%ebp)
  801369:	e8 c4 f9 ff ff       	call   800d32 <strlen>
  80136e:	83 c4 04             	add    $0x4,%esp
  801371:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801374:	ff 75 0c             	pushl  0xc(%ebp)
  801377:	e8 b6 f9 ff ff       	call   800d32 <strlen>
  80137c:	83 c4 04             	add    $0x4,%esp
  80137f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801382:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801389:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801390:	eb 17                	jmp    8013a9 <strcconcat+0x49>
		final[s] = str1[s] ;
  801392:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801395:	8b 45 10             	mov    0x10(%ebp),%eax
  801398:	01 c2                	add    %eax,%edx
  80139a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80139d:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a0:	01 c8                	add    %ecx,%eax
  8013a2:	8a 00                	mov    (%eax),%al
  8013a4:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013a6:	ff 45 fc             	incl   -0x4(%ebp)
  8013a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013ac:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013af:	7c e1                	jl     801392 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013b1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013b8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013bf:	eb 1f                	jmp    8013e0 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013c4:	8d 50 01             	lea    0x1(%eax),%edx
  8013c7:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013ca:	89 c2                	mov    %eax,%edx
  8013cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8013cf:	01 c2                	add    %eax,%edx
  8013d1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d7:	01 c8                	add    %ecx,%eax
  8013d9:	8a 00                	mov    (%eax),%al
  8013db:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013dd:	ff 45 f8             	incl   -0x8(%ebp)
  8013e0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013e3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013e6:	7c d9                	jl     8013c1 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013e8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ee:	01 d0                	add    %edx,%eax
  8013f0:	c6 00 00             	movb   $0x0,(%eax)
}
  8013f3:	90                   	nop
  8013f4:	c9                   	leave  
  8013f5:	c3                   	ret    

008013f6 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013f6:	55                   	push   %ebp
  8013f7:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8013fc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801402:	8b 45 14             	mov    0x14(%ebp),%eax
  801405:	8b 00                	mov    (%eax),%eax
  801407:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80140e:	8b 45 10             	mov    0x10(%ebp),%eax
  801411:	01 d0                	add    %edx,%eax
  801413:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801419:	eb 0c                	jmp    801427 <strsplit+0x31>
			*string++ = 0;
  80141b:	8b 45 08             	mov    0x8(%ebp),%eax
  80141e:	8d 50 01             	lea    0x1(%eax),%edx
  801421:	89 55 08             	mov    %edx,0x8(%ebp)
  801424:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801427:	8b 45 08             	mov    0x8(%ebp),%eax
  80142a:	8a 00                	mov    (%eax),%al
  80142c:	84 c0                	test   %al,%al
  80142e:	74 18                	je     801448 <strsplit+0x52>
  801430:	8b 45 08             	mov    0x8(%ebp),%eax
  801433:	8a 00                	mov    (%eax),%al
  801435:	0f be c0             	movsbl %al,%eax
  801438:	50                   	push   %eax
  801439:	ff 75 0c             	pushl  0xc(%ebp)
  80143c:	e8 83 fa ff ff       	call   800ec4 <strchr>
  801441:	83 c4 08             	add    $0x8,%esp
  801444:	85 c0                	test   %eax,%eax
  801446:	75 d3                	jne    80141b <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801448:	8b 45 08             	mov    0x8(%ebp),%eax
  80144b:	8a 00                	mov    (%eax),%al
  80144d:	84 c0                	test   %al,%al
  80144f:	74 5a                	je     8014ab <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801451:	8b 45 14             	mov    0x14(%ebp),%eax
  801454:	8b 00                	mov    (%eax),%eax
  801456:	83 f8 0f             	cmp    $0xf,%eax
  801459:	75 07                	jne    801462 <strsplit+0x6c>
		{
			return 0;
  80145b:	b8 00 00 00 00       	mov    $0x0,%eax
  801460:	eb 66                	jmp    8014c8 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801462:	8b 45 14             	mov    0x14(%ebp),%eax
  801465:	8b 00                	mov    (%eax),%eax
  801467:	8d 48 01             	lea    0x1(%eax),%ecx
  80146a:	8b 55 14             	mov    0x14(%ebp),%edx
  80146d:	89 0a                	mov    %ecx,(%edx)
  80146f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801476:	8b 45 10             	mov    0x10(%ebp),%eax
  801479:	01 c2                	add    %eax,%edx
  80147b:	8b 45 08             	mov    0x8(%ebp),%eax
  80147e:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801480:	eb 03                	jmp    801485 <strsplit+0x8f>
			string++;
  801482:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801485:	8b 45 08             	mov    0x8(%ebp),%eax
  801488:	8a 00                	mov    (%eax),%al
  80148a:	84 c0                	test   %al,%al
  80148c:	74 8b                	je     801419 <strsplit+0x23>
  80148e:	8b 45 08             	mov    0x8(%ebp),%eax
  801491:	8a 00                	mov    (%eax),%al
  801493:	0f be c0             	movsbl %al,%eax
  801496:	50                   	push   %eax
  801497:	ff 75 0c             	pushl  0xc(%ebp)
  80149a:	e8 25 fa ff ff       	call   800ec4 <strchr>
  80149f:	83 c4 08             	add    $0x8,%esp
  8014a2:	85 c0                	test   %eax,%eax
  8014a4:	74 dc                	je     801482 <strsplit+0x8c>
			string++;
	}
  8014a6:	e9 6e ff ff ff       	jmp    801419 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014ab:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014ac:	8b 45 14             	mov    0x14(%ebp),%eax
  8014af:	8b 00                	mov    (%eax),%eax
  8014b1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8014bb:	01 d0                	add    %edx,%eax
  8014bd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014c3:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014c8:	c9                   	leave  
  8014c9:	c3                   	ret    

008014ca <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014ca:	55                   	push   %ebp
  8014cb:	89 e5                	mov    %esp,%ebp
  8014cd:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014d6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014dd:	eb 4a                	jmp    801529 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014df:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e5:	01 c2                	add    %eax,%edx
  8014e7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ed:	01 c8                	add    %ecx,%eax
  8014ef:	8a 00                	mov    (%eax),%al
  8014f1:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014f3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f9:	01 d0                	add    %edx,%eax
  8014fb:	8a 00                	mov    (%eax),%al
  8014fd:	3c 40                	cmp    $0x40,%al
  8014ff:	7e 25                	jle    801526 <str2lower+0x5c>
  801501:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801504:	8b 45 0c             	mov    0xc(%ebp),%eax
  801507:	01 d0                	add    %edx,%eax
  801509:	8a 00                	mov    (%eax),%al
  80150b:	3c 5a                	cmp    $0x5a,%al
  80150d:	7f 17                	jg     801526 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80150f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801512:	8b 45 08             	mov    0x8(%ebp),%eax
  801515:	01 d0                	add    %edx,%eax
  801517:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80151a:	8b 55 08             	mov    0x8(%ebp),%edx
  80151d:	01 ca                	add    %ecx,%edx
  80151f:	8a 12                	mov    (%edx),%dl
  801521:	83 c2 20             	add    $0x20,%edx
  801524:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801526:	ff 45 fc             	incl   -0x4(%ebp)
  801529:	ff 75 0c             	pushl  0xc(%ebp)
  80152c:	e8 01 f8 ff ff       	call   800d32 <strlen>
  801531:	83 c4 04             	add    $0x4,%esp
  801534:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801537:	7f a6                	jg     8014df <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801539:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80153c:	c9                   	leave  
  80153d:	c3                   	ret    

0080153e <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80153e:	55                   	push   %ebp
  80153f:	89 e5                	mov    %esp,%ebp
  801541:	57                   	push   %edi
  801542:	56                   	push   %esi
  801543:	53                   	push   %ebx
  801544:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801547:	8b 45 08             	mov    0x8(%ebp),%eax
  80154a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80154d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801550:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801553:	8b 7d 18             	mov    0x18(%ebp),%edi
  801556:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801559:	cd 30                	int    $0x30
  80155b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80155e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801561:	83 c4 10             	add    $0x10,%esp
  801564:	5b                   	pop    %ebx
  801565:	5e                   	pop    %esi
  801566:	5f                   	pop    %edi
  801567:	5d                   	pop    %ebp
  801568:	c3                   	ret    

00801569 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801569:	55                   	push   %ebp
  80156a:	89 e5                	mov    %esp,%ebp
  80156c:	83 ec 04             	sub    $0x4,%esp
  80156f:	8b 45 10             	mov    0x10(%ebp),%eax
  801572:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801575:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801578:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80157c:	8b 45 08             	mov    0x8(%ebp),%eax
  80157f:	6a 00                	push   $0x0
  801581:	51                   	push   %ecx
  801582:	52                   	push   %edx
  801583:	ff 75 0c             	pushl  0xc(%ebp)
  801586:	50                   	push   %eax
  801587:	6a 00                	push   $0x0
  801589:	e8 b0 ff ff ff       	call   80153e <syscall>
  80158e:	83 c4 18             	add    $0x18,%esp
}
  801591:	90                   	nop
  801592:	c9                   	leave  
  801593:	c3                   	ret    

00801594 <sys_cgetc>:

int
sys_cgetc(void)
{
  801594:	55                   	push   %ebp
  801595:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801597:	6a 00                	push   $0x0
  801599:	6a 00                	push   $0x0
  80159b:	6a 00                	push   $0x0
  80159d:	6a 00                	push   $0x0
  80159f:	6a 00                	push   $0x0
  8015a1:	6a 02                	push   $0x2
  8015a3:	e8 96 ff ff ff       	call   80153e <syscall>
  8015a8:	83 c4 18             	add    $0x18,%esp
}
  8015ab:	c9                   	leave  
  8015ac:	c3                   	ret    

008015ad <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015ad:	55                   	push   %ebp
  8015ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015b0:	6a 00                	push   $0x0
  8015b2:	6a 00                	push   $0x0
  8015b4:	6a 00                	push   $0x0
  8015b6:	6a 00                	push   $0x0
  8015b8:	6a 00                	push   $0x0
  8015ba:	6a 03                	push   $0x3
  8015bc:	e8 7d ff ff ff       	call   80153e <syscall>
  8015c1:	83 c4 18             	add    $0x18,%esp
}
  8015c4:	90                   	nop
  8015c5:	c9                   	leave  
  8015c6:	c3                   	ret    

008015c7 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015c7:	55                   	push   %ebp
  8015c8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015ca:	6a 00                	push   $0x0
  8015cc:	6a 00                	push   $0x0
  8015ce:	6a 00                	push   $0x0
  8015d0:	6a 00                	push   $0x0
  8015d2:	6a 00                	push   $0x0
  8015d4:	6a 04                	push   $0x4
  8015d6:	e8 63 ff ff ff       	call   80153e <syscall>
  8015db:	83 c4 18             	add    $0x18,%esp
}
  8015de:	90                   	nop
  8015df:	c9                   	leave  
  8015e0:	c3                   	ret    

008015e1 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015e1:	55                   	push   %ebp
  8015e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ea:	6a 00                	push   $0x0
  8015ec:	6a 00                	push   $0x0
  8015ee:	6a 00                	push   $0x0
  8015f0:	52                   	push   %edx
  8015f1:	50                   	push   %eax
  8015f2:	6a 08                	push   $0x8
  8015f4:	e8 45 ff ff ff       	call   80153e <syscall>
  8015f9:	83 c4 18             	add    $0x18,%esp
}
  8015fc:	c9                   	leave  
  8015fd:	c3                   	ret    

008015fe <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015fe:	55                   	push   %ebp
  8015ff:	89 e5                	mov    %esp,%ebp
  801601:	56                   	push   %esi
  801602:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801603:	8b 75 18             	mov    0x18(%ebp),%esi
  801606:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801609:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80160c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80160f:	8b 45 08             	mov    0x8(%ebp),%eax
  801612:	56                   	push   %esi
  801613:	53                   	push   %ebx
  801614:	51                   	push   %ecx
  801615:	52                   	push   %edx
  801616:	50                   	push   %eax
  801617:	6a 09                	push   $0x9
  801619:	e8 20 ff ff ff       	call   80153e <syscall>
  80161e:	83 c4 18             	add    $0x18,%esp
}
  801621:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801624:	5b                   	pop    %ebx
  801625:	5e                   	pop    %esi
  801626:	5d                   	pop    %ebp
  801627:	c3                   	ret    

00801628 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801628:	55                   	push   %ebp
  801629:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	6a 00                	push   $0x0
  801631:	6a 00                	push   $0x0
  801633:	ff 75 08             	pushl  0x8(%ebp)
  801636:	6a 0a                	push   $0xa
  801638:	e8 01 ff ff ff       	call   80153e <syscall>
  80163d:	83 c4 18             	add    $0x18,%esp
}
  801640:	c9                   	leave  
  801641:	c3                   	ret    

00801642 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801642:	55                   	push   %ebp
  801643:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801645:	6a 00                	push   $0x0
  801647:	6a 00                	push   $0x0
  801649:	6a 00                	push   $0x0
  80164b:	ff 75 0c             	pushl  0xc(%ebp)
  80164e:	ff 75 08             	pushl  0x8(%ebp)
  801651:	6a 0b                	push   $0xb
  801653:	e8 e6 fe ff ff       	call   80153e <syscall>
  801658:	83 c4 18             	add    $0x18,%esp
}
  80165b:	c9                   	leave  
  80165c:	c3                   	ret    

0080165d <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80165d:	55                   	push   %ebp
  80165e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801660:	6a 00                	push   $0x0
  801662:	6a 00                	push   $0x0
  801664:	6a 00                	push   $0x0
  801666:	6a 00                	push   $0x0
  801668:	6a 00                	push   $0x0
  80166a:	6a 0c                	push   $0xc
  80166c:	e8 cd fe ff ff       	call   80153e <syscall>
  801671:	83 c4 18             	add    $0x18,%esp
}
  801674:	c9                   	leave  
  801675:	c3                   	ret    

00801676 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801676:	55                   	push   %ebp
  801677:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801679:	6a 00                	push   $0x0
  80167b:	6a 00                	push   $0x0
  80167d:	6a 00                	push   $0x0
  80167f:	6a 00                	push   $0x0
  801681:	6a 00                	push   $0x0
  801683:	6a 0d                	push   $0xd
  801685:	e8 b4 fe ff ff       	call   80153e <syscall>
  80168a:	83 c4 18             	add    $0x18,%esp
}
  80168d:	c9                   	leave  
  80168e:	c3                   	ret    

0080168f <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80168f:	55                   	push   %ebp
  801690:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801692:	6a 00                	push   $0x0
  801694:	6a 00                	push   $0x0
  801696:	6a 00                	push   $0x0
  801698:	6a 00                	push   $0x0
  80169a:	6a 00                	push   $0x0
  80169c:	6a 0e                	push   $0xe
  80169e:	e8 9b fe ff ff       	call   80153e <syscall>
  8016a3:	83 c4 18             	add    $0x18,%esp
}
  8016a6:	c9                   	leave  
  8016a7:	c3                   	ret    

008016a8 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016a8:	55                   	push   %ebp
  8016a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 00                	push   $0x0
  8016af:	6a 00                	push   $0x0
  8016b1:	6a 00                	push   $0x0
  8016b3:	6a 00                	push   $0x0
  8016b5:	6a 0f                	push   $0xf
  8016b7:	e8 82 fe ff ff       	call   80153e <syscall>
  8016bc:	83 c4 18             	add    $0x18,%esp
}
  8016bf:	c9                   	leave  
  8016c0:	c3                   	ret    

008016c1 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016c1:	55                   	push   %ebp
  8016c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016c4:	6a 00                	push   $0x0
  8016c6:	6a 00                	push   $0x0
  8016c8:	6a 00                	push   $0x0
  8016ca:	6a 00                	push   $0x0
  8016cc:	ff 75 08             	pushl  0x8(%ebp)
  8016cf:	6a 10                	push   $0x10
  8016d1:	e8 68 fe ff ff       	call   80153e <syscall>
  8016d6:	83 c4 18             	add    $0x18,%esp
}
  8016d9:	c9                   	leave  
  8016da:	c3                   	ret    

008016db <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016db:	55                   	push   %ebp
  8016dc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016de:	6a 00                	push   $0x0
  8016e0:	6a 00                	push   $0x0
  8016e2:	6a 00                	push   $0x0
  8016e4:	6a 00                	push   $0x0
  8016e6:	6a 00                	push   $0x0
  8016e8:	6a 11                	push   $0x11
  8016ea:	e8 4f fe ff ff       	call   80153e <syscall>
  8016ef:	83 c4 18             	add    $0x18,%esp
}
  8016f2:	90                   	nop
  8016f3:	c9                   	leave  
  8016f4:	c3                   	ret    

008016f5 <sys_cputc>:

void
sys_cputc(const char c)
{
  8016f5:	55                   	push   %ebp
  8016f6:	89 e5                	mov    %esp,%ebp
  8016f8:	83 ec 04             	sub    $0x4,%esp
  8016fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fe:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801701:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801705:	6a 00                	push   $0x0
  801707:	6a 00                	push   $0x0
  801709:	6a 00                	push   $0x0
  80170b:	6a 00                	push   $0x0
  80170d:	50                   	push   %eax
  80170e:	6a 01                	push   $0x1
  801710:	e8 29 fe ff ff       	call   80153e <syscall>
  801715:	83 c4 18             	add    $0x18,%esp
}
  801718:	90                   	nop
  801719:	c9                   	leave  
  80171a:	c3                   	ret    

0080171b <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80171b:	55                   	push   %ebp
  80171c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80171e:	6a 00                	push   $0x0
  801720:	6a 00                	push   $0x0
  801722:	6a 00                	push   $0x0
  801724:	6a 00                	push   $0x0
  801726:	6a 00                	push   $0x0
  801728:	6a 14                	push   $0x14
  80172a:	e8 0f fe ff ff       	call   80153e <syscall>
  80172f:	83 c4 18             	add    $0x18,%esp
}
  801732:	90                   	nop
  801733:	c9                   	leave  
  801734:	c3                   	ret    

00801735 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801735:	55                   	push   %ebp
  801736:	89 e5                	mov    %esp,%ebp
  801738:	83 ec 04             	sub    $0x4,%esp
  80173b:	8b 45 10             	mov    0x10(%ebp),%eax
  80173e:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801741:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801744:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801748:	8b 45 08             	mov    0x8(%ebp),%eax
  80174b:	6a 00                	push   $0x0
  80174d:	51                   	push   %ecx
  80174e:	52                   	push   %edx
  80174f:	ff 75 0c             	pushl  0xc(%ebp)
  801752:	50                   	push   %eax
  801753:	6a 15                	push   $0x15
  801755:	e8 e4 fd ff ff       	call   80153e <syscall>
  80175a:	83 c4 18             	add    $0x18,%esp
}
  80175d:	c9                   	leave  
  80175e:	c3                   	ret    

0080175f <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80175f:	55                   	push   %ebp
  801760:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801762:	8b 55 10             	mov    0x10(%ebp),%edx
  801765:	8b 45 0c             	mov    0xc(%ebp),%eax
  801768:	6a 00                	push   $0x0
  80176a:	6a 00                	push   $0x0
  80176c:	52                   	push   %edx
  80176d:	50                   	push   %eax
  80176e:	ff 75 08             	pushl  0x8(%ebp)
  801771:	6a 16                	push   $0x16
  801773:	e8 c6 fd ff ff       	call   80153e <syscall>
  801778:	83 c4 18             	add    $0x18,%esp
}
  80177b:	c9                   	leave  
  80177c:	c3                   	ret    

0080177d <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80177d:	55                   	push   %ebp
  80177e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801780:	8b 55 0c             	mov    0xc(%ebp),%edx
  801783:	8b 45 08             	mov    0x8(%ebp),%eax
  801786:	6a 00                	push   $0x0
  801788:	6a 00                	push   $0x0
  80178a:	6a 00                	push   $0x0
  80178c:	52                   	push   %edx
  80178d:	50                   	push   %eax
  80178e:	6a 17                	push   $0x17
  801790:	e8 a9 fd ff ff       	call   80153e <syscall>
  801795:	83 c4 18             	add    $0x18,%esp
}
  801798:	c9                   	leave  
  801799:	c3                   	ret    

0080179a <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80179a:	55                   	push   %ebp
  80179b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80179d:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	52                   	push   %edx
  8017aa:	50                   	push   %eax
  8017ab:	6a 18                	push   $0x18
  8017ad:	e8 8c fd ff ff       	call   80153e <syscall>
  8017b2:	83 c4 18             	add    $0x18,%esp
}
  8017b5:	c9                   	leave  
  8017b6:	c3                   	ret    

008017b7 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017b7:	55                   	push   %ebp
  8017b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bd:	6a 00                	push   $0x0
  8017bf:	ff 75 14             	pushl  0x14(%ebp)
  8017c2:	ff 75 10             	pushl  0x10(%ebp)
  8017c5:	ff 75 0c             	pushl  0xc(%ebp)
  8017c8:	50                   	push   %eax
  8017c9:	6a 19                	push   $0x19
  8017cb:	e8 6e fd ff ff       	call   80153e <syscall>
  8017d0:	83 c4 18             	add    $0x18,%esp
}
  8017d3:	c9                   	leave  
  8017d4:	c3                   	ret    

008017d5 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017d5:	55                   	push   %ebp
  8017d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 00                	push   $0x0
  8017e1:	6a 00                	push   $0x0
  8017e3:	50                   	push   %eax
  8017e4:	6a 1a                	push   $0x1a
  8017e6:	e8 53 fd ff ff       	call   80153e <syscall>
  8017eb:	83 c4 18             	add    $0x18,%esp
}
  8017ee:	90                   	nop
  8017ef:	c9                   	leave  
  8017f0:	c3                   	ret    

008017f1 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017f1:	55                   	push   %ebp
  8017f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 00                	push   $0x0
  8017ff:	50                   	push   %eax
  801800:	6a 1b                	push   $0x1b
  801802:	e8 37 fd ff ff       	call   80153e <syscall>
  801807:	83 c4 18             	add    $0x18,%esp
}
  80180a:	c9                   	leave  
  80180b:	c3                   	ret    

0080180c <sys_getenvid>:

int32 sys_getenvid(void)
{
  80180c:	55                   	push   %ebp
  80180d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80180f:	6a 00                	push   $0x0
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	6a 05                	push   $0x5
  80181b:	e8 1e fd ff ff       	call   80153e <syscall>
  801820:	83 c4 18             	add    $0x18,%esp
}
  801823:	c9                   	leave  
  801824:	c3                   	ret    

00801825 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801825:	55                   	push   %ebp
  801826:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801828:	6a 00                	push   $0x0
  80182a:	6a 00                	push   $0x0
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	6a 00                	push   $0x0
  801832:	6a 06                	push   $0x6
  801834:	e8 05 fd ff ff       	call   80153e <syscall>
  801839:	83 c4 18             	add    $0x18,%esp
}
  80183c:	c9                   	leave  
  80183d:	c3                   	ret    

0080183e <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80183e:	55                   	push   %ebp
  80183f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801841:	6a 00                	push   $0x0
  801843:	6a 00                	push   $0x0
  801845:	6a 00                	push   $0x0
  801847:	6a 00                	push   $0x0
  801849:	6a 00                	push   $0x0
  80184b:	6a 07                	push   $0x7
  80184d:	e8 ec fc ff ff       	call   80153e <syscall>
  801852:	83 c4 18             	add    $0x18,%esp
}
  801855:	c9                   	leave  
  801856:	c3                   	ret    

00801857 <sys_exit_env>:


void sys_exit_env(void)
{
  801857:	55                   	push   %ebp
  801858:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80185a:	6a 00                	push   $0x0
  80185c:	6a 00                	push   $0x0
  80185e:	6a 00                	push   $0x0
  801860:	6a 00                	push   $0x0
  801862:	6a 00                	push   $0x0
  801864:	6a 1c                	push   $0x1c
  801866:	e8 d3 fc ff ff       	call   80153e <syscall>
  80186b:	83 c4 18             	add    $0x18,%esp
}
  80186e:	90                   	nop
  80186f:	c9                   	leave  
  801870:	c3                   	ret    

00801871 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801871:	55                   	push   %ebp
  801872:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801874:	6a 00                	push   $0x0
  801876:	6a 00                	push   $0x0
  801878:	ff 75 10             	pushl  0x10(%ebp)
  80187b:	ff 75 0c             	pushl  0xc(%ebp)
  80187e:	ff 75 08             	pushl  0x8(%ebp)
  801881:	6a 13                	push   $0x13
  801883:	e8 b6 fc ff ff       	call   80153e <syscall>
  801888:	83 c4 18             	add    $0x18,%esp
	return ;
  80188b:	90                   	nop
}
  80188c:	c9                   	leave  
  80188d:	c3                   	ret    

0080188e <sys_rcr2>:
uint32 sys_rcr2()
{
  80188e:	55                   	push   %ebp
  80188f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801891:	6a 00                	push   $0x0
  801893:	6a 00                	push   $0x0
  801895:	6a 00                	push   $0x0
  801897:	6a 00                	push   $0x0
  801899:	6a 00                	push   $0x0
  80189b:	6a 1e                	push   $0x1e
  80189d:	e8 9c fc ff ff       	call   80153e <syscall>
  8018a2:	83 c4 18             	add    $0x18,%esp
}
  8018a5:	c9                   	leave  
  8018a6:	c3                   	ret    

008018a7 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018a7:	55                   	push   %ebp
  8018a8:	89 e5                	mov    %esp,%ebp
  8018aa:	83 ec 04             	sub    $0x4,%esp
  8018ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018b3:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018b7:	6a 00                	push   $0x0
  8018b9:	6a 00                	push   $0x0
  8018bb:	6a 00                	push   $0x0
  8018bd:	6a 00                	push   $0x0
  8018bf:	50                   	push   %eax
  8018c0:	6a 1f                	push   $0x1f
  8018c2:	e8 77 fc ff ff       	call   80153e <syscall>
  8018c7:	83 c4 18             	add    $0x18,%esp
	return ;
  8018ca:	90                   	nop
}
  8018cb:	c9                   	leave  
  8018cc:	c3                   	ret    

008018cd <rsttst>:
void rsttst()
{
  8018cd:	55                   	push   %ebp
  8018ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018d0:	6a 00                	push   $0x0
  8018d2:	6a 00                	push   $0x0
  8018d4:	6a 00                	push   $0x0
  8018d6:	6a 00                	push   $0x0
  8018d8:	6a 00                	push   $0x0
  8018da:	6a 21                	push   $0x21
  8018dc:	e8 5d fc ff ff       	call   80153e <syscall>
  8018e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8018e4:	90                   	nop
}
  8018e5:	c9                   	leave  
  8018e6:	c3                   	ret    

008018e7 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018e7:	55                   	push   %ebp
  8018e8:	89 e5                	mov    %esp,%ebp
  8018ea:	83 ec 04             	sub    $0x4,%esp
  8018ed:	8b 45 14             	mov    0x14(%ebp),%eax
  8018f0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018f3:	8b 55 18             	mov    0x18(%ebp),%edx
  8018f6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018fa:	52                   	push   %edx
  8018fb:	50                   	push   %eax
  8018fc:	ff 75 10             	pushl  0x10(%ebp)
  8018ff:	ff 75 0c             	pushl  0xc(%ebp)
  801902:	ff 75 08             	pushl  0x8(%ebp)
  801905:	6a 20                	push   $0x20
  801907:	e8 32 fc ff ff       	call   80153e <syscall>
  80190c:	83 c4 18             	add    $0x18,%esp
	return ;
  80190f:	90                   	nop
}
  801910:	c9                   	leave  
  801911:	c3                   	ret    

00801912 <chktst>:
void chktst(uint32 n)
{
  801912:	55                   	push   %ebp
  801913:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801915:	6a 00                	push   $0x0
  801917:	6a 00                	push   $0x0
  801919:	6a 00                	push   $0x0
  80191b:	6a 00                	push   $0x0
  80191d:	ff 75 08             	pushl  0x8(%ebp)
  801920:	6a 22                	push   $0x22
  801922:	e8 17 fc ff ff       	call   80153e <syscall>
  801927:	83 c4 18             	add    $0x18,%esp
	return ;
  80192a:	90                   	nop
}
  80192b:	c9                   	leave  
  80192c:	c3                   	ret    

0080192d <inctst>:

void inctst()
{
  80192d:	55                   	push   %ebp
  80192e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801930:	6a 00                	push   $0x0
  801932:	6a 00                	push   $0x0
  801934:	6a 00                	push   $0x0
  801936:	6a 00                	push   $0x0
  801938:	6a 00                	push   $0x0
  80193a:	6a 23                	push   $0x23
  80193c:	e8 fd fb ff ff       	call   80153e <syscall>
  801941:	83 c4 18             	add    $0x18,%esp
	return ;
  801944:	90                   	nop
}
  801945:	c9                   	leave  
  801946:	c3                   	ret    

00801947 <gettst>:
uint32 gettst()
{
  801947:	55                   	push   %ebp
  801948:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80194a:	6a 00                	push   $0x0
  80194c:	6a 00                	push   $0x0
  80194e:	6a 00                	push   $0x0
  801950:	6a 00                	push   $0x0
  801952:	6a 00                	push   $0x0
  801954:	6a 24                	push   $0x24
  801956:	e8 e3 fb ff ff       	call   80153e <syscall>
  80195b:	83 c4 18             	add    $0x18,%esp
}
  80195e:	c9                   	leave  
  80195f:	c3                   	ret    

00801960 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801960:	55                   	push   %ebp
  801961:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801963:	6a 00                	push   $0x0
  801965:	6a 00                	push   $0x0
  801967:	6a 00                	push   $0x0
  801969:	6a 00                	push   $0x0
  80196b:	6a 00                	push   $0x0
  80196d:	6a 25                	push   $0x25
  80196f:	e8 ca fb ff ff       	call   80153e <syscall>
  801974:	83 c4 18             	add    $0x18,%esp
  801977:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  80197c:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801981:	c9                   	leave  
  801982:	c3                   	ret    

00801983 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801983:	55                   	push   %ebp
  801984:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801986:	8b 45 08             	mov    0x8(%ebp),%eax
  801989:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80198e:	6a 00                	push   $0x0
  801990:	6a 00                	push   $0x0
  801992:	6a 00                	push   $0x0
  801994:	6a 00                	push   $0x0
  801996:	ff 75 08             	pushl  0x8(%ebp)
  801999:	6a 26                	push   $0x26
  80199b:	e8 9e fb ff ff       	call   80153e <syscall>
  8019a0:	83 c4 18             	add    $0x18,%esp
	return ;
  8019a3:	90                   	nop
}
  8019a4:	c9                   	leave  
  8019a5:	c3                   	ret    

008019a6 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019a6:	55                   	push   %ebp
  8019a7:	89 e5                	mov    %esp,%ebp
  8019a9:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019aa:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019ad:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b6:	6a 00                	push   $0x0
  8019b8:	53                   	push   %ebx
  8019b9:	51                   	push   %ecx
  8019ba:	52                   	push   %edx
  8019bb:	50                   	push   %eax
  8019bc:	6a 27                	push   $0x27
  8019be:	e8 7b fb ff ff       	call   80153e <syscall>
  8019c3:	83 c4 18             	add    $0x18,%esp
}
  8019c6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019c9:	c9                   	leave  
  8019ca:	c3                   	ret    

008019cb <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019cb:	55                   	push   %ebp
  8019cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d4:	6a 00                	push   $0x0
  8019d6:	6a 00                	push   $0x0
  8019d8:	6a 00                	push   $0x0
  8019da:	52                   	push   %edx
  8019db:	50                   	push   %eax
  8019dc:	6a 28                	push   $0x28
  8019de:	e8 5b fb ff ff       	call   80153e <syscall>
  8019e3:	83 c4 18             	add    $0x18,%esp
}
  8019e6:	c9                   	leave  
  8019e7:	c3                   	ret    

008019e8 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019e8:	55                   	push   %ebp
  8019e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019eb:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f4:	6a 00                	push   $0x0
  8019f6:	51                   	push   %ecx
  8019f7:	ff 75 10             	pushl  0x10(%ebp)
  8019fa:	52                   	push   %edx
  8019fb:	50                   	push   %eax
  8019fc:	6a 29                	push   $0x29
  8019fe:	e8 3b fb ff ff       	call   80153e <syscall>
  801a03:	83 c4 18             	add    $0x18,%esp
}
  801a06:	c9                   	leave  
  801a07:	c3                   	ret    

00801a08 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a08:	55                   	push   %ebp
  801a09:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a0b:	6a 00                	push   $0x0
  801a0d:	6a 00                	push   $0x0
  801a0f:	ff 75 10             	pushl  0x10(%ebp)
  801a12:	ff 75 0c             	pushl  0xc(%ebp)
  801a15:	ff 75 08             	pushl  0x8(%ebp)
  801a18:	6a 12                	push   $0x12
  801a1a:	e8 1f fb ff ff       	call   80153e <syscall>
  801a1f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a22:	90                   	nop
}
  801a23:	c9                   	leave  
  801a24:	c3                   	ret    

00801a25 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a25:	55                   	push   %ebp
  801a26:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a28:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a2b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2e:	6a 00                	push   $0x0
  801a30:	6a 00                	push   $0x0
  801a32:	6a 00                	push   $0x0
  801a34:	52                   	push   %edx
  801a35:	50                   	push   %eax
  801a36:	6a 2a                	push   $0x2a
  801a38:	e8 01 fb ff ff       	call   80153e <syscall>
  801a3d:	83 c4 18             	add    $0x18,%esp
	return;
  801a40:	90                   	nop
}
  801a41:	c9                   	leave  
  801a42:	c3                   	ret    

00801a43 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a43:	55                   	push   %ebp
  801a44:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a46:	6a 00                	push   $0x0
  801a48:	6a 00                	push   $0x0
  801a4a:	6a 00                	push   $0x0
  801a4c:	6a 00                	push   $0x0
  801a4e:	6a 00                	push   $0x0
  801a50:	6a 2b                	push   $0x2b
  801a52:	e8 e7 fa ff ff       	call   80153e <syscall>
  801a57:	83 c4 18             	add    $0x18,%esp
}
  801a5a:	c9                   	leave  
  801a5b:	c3                   	ret    

00801a5c <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a5c:	55                   	push   %ebp
  801a5d:	89 e5                	mov    %esp,%ebp
  801a5f:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a62:	83 ec 04             	sub    $0x4,%esp
  801a65:	68 a8 25 80 00       	push   $0x8025a8
  801a6a:	68 0a 01 00 00       	push   $0x10a
  801a6f:	68 b8 25 80 00       	push   $0x8025b8
  801a74:	e8 12 e9 ff ff       	call   80038b <_panic>

00801a79 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a79:	55                   	push   %ebp
  801a7a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a7c:	6a 00                	push   $0x0
  801a7e:	6a 00                	push   $0x0
  801a80:	6a 00                	push   $0x0
  801a82:	ff 75 0c             	pushl  0xc(%ebp)
  801a85:	ff 75 08             	pushl  0x8(%ebp)
  801a88:	6a 33                	push   $0x33
  801a8a:	e8 af fa ff ff       	call   80153e <syscall>
  801a8f:	83 c4 18             	add    $0x18,%esp
	return;
  801a92:	90                   	nop
}
  801a93:	c9                   	leave  
  801a94:	c3                   	ret    

00801a95 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a95:	55                   	push   %ebp
  801a96:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a98:	6a 00                	push   $0x0
  801a9a:	6a 00                	push   $0x0
  801a9c:	6a 00                	push   $0x0
  801a9e:	ff 75 0c             	pushl  0xc(%ebp)
  801aa1:	ff 75 08             	pushl  0x8(%ebp)
  801aa4:	6a 34                	push   $0x34
  801aa6:	e8 93 fa ff ff       	call   80153e <syscall>
  801aab:	83 c4 18             	add    $0x18,%esp
	return ;
  801aae:	90                   	nop
}
  801aaf:	c9                   	leave  
  801ab0:	c3                   	ret    

00801ab1 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801ab1:	55                   	push   %ebp
  801ab2:	89 e5                	mov    %esp,%ebp
  801ab4:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801ab7:	8b 55 08             	mov    0x8(%ebp),%edx
  801aba:	89 d0                	mov    %edx,%eax
  801abc:	c1 e0 02             	shl    $0x2,%eax
  801abf:	01 d0                	add    %edx,%eax
  801ac1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ac8:	01 d0                	add    %edx,%eax
  801aca:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ad1:	01 d0                	add    %edx,%eax
  801ad3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ada:	01 d0                	add    %edx,%eax
  801adc:	c1 e0 04             	shl    $0x4,%eax
  801adf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801ae2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801ae9:	0f 31                	rdtsc  
  801aeb:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801aee:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801af1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801af4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801af7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801afa:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801afd:	eb 46                	jmp    801b45 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801aff:	0f 31                	rdtsc  
  801b01:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801b04:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801b07:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b0a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801b0d:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801b10:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801b13:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801b16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b19:	29 c2                	sub    %eax,%edx
  801b1b:	89 d0                	mov    %edx,%eax
  801b1d:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801b20:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b23:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b26:	89 d1                	mov    %edx,%ecx
  801b28:	29 c1                	sub    %eax,%ecx
  801b2a:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801b2d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b30:	39 c2                	cmp    %eax,%edx
  801b32:	0f 97 c0             	seta   %al
  801b35:	0f b6 c0             	movzbl %al,%eax
  801b38:	29 c1                	sub    %eax,%ecx
  801b3a:	89 c8                	mov    %ecx,%eax
  801b3c:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801b3f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b42:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801b45:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b48:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801b4b:	72 b2                	jb     801aff <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801b4d:	90                   	nop
  801b4e:	c9                   	leave  
  801b4f:	c3                   	ret    

00801b50 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801b50:	55                   	push   %ebp
  801b51:	89 e5                	mov    %esp,%ebp
  801b53:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801b56:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801b5d:	eb 03                	jmp    801b62 <busy_wait+0x12>
  801b5f:	ff 45 fc             	incl   -0x4(%ebp)
  801b62:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b65:	3b 45 08             	cmp    0x8(%ebp),%eax
  801b68:	72 f5                	jb     801b5f <busy_wait+0xf>
	return i;
  801b6a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801b6d:	c9                   	leave  
  801b6e:	c3                   	ret    
  801b6f:	90                   	nop

00801b70 <__udivdi3>:
  801b70:	55                   	push   %ebp
  801b71:	57                   	push   %edi
  801b72:	56                   	push   %esi
  801b73:	53                   	push   %ebx
  801b74:	83 ec 1c             	sub    $0x1c,%esp
  801b77:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801b7b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801b7f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b83:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801b87:	89 ca                	mov    %ecx,%edx
  801b89:	89 f8                	mov    %edi,%eax
  801b8b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801b8f:	85 f6                	test   %esi,%esi
  801b91:	75 2d                	jne    801bc0 <__udivdi3+0x50>
  801b93:	39 cf                	cmp    %ecx,%edi
  801b95:	77 65                	ja     801bfc <__udivdi3+0x8c>
  801b97:	89 fd                	mov    %edi,%ebp
  801b99:	85 ff                	test   %edi,%edi
  801b9b:	75 0b                	jne    801ba8 <__udivdi3+0x38>
  801b9d:	b8 01 00 00 00       	mov    $0x1,%eax
  801ba2:	31 d2                	xor    %edx,%edx
  801ba4:	f7 f7                	div    %edi
  801ba6:	89 c5                	mov    %eax,%ebp
  801ba8:	31 d2                	xor    %edx,%edx
  801baa:	89 c8                	mov    %ecx,%eax
  801bac:	f7 f5                	div    %ebp
  801bae:	89 c1                	mov    %eax,%ecx
  801bb0:	89 d8                	mov    %ebx,%eax
  801bb2:	f7 f5                	div    %ebp
  801bb4:	89 cf                	mov    %ecx,%edi
  801bb6:	89 fa                	mov    %edi,%edx
  801bb8:	83 c4 1c             	add    $0x1c,%esp
  801bbb:	5b                   	pop    %ebx
  801bbc:	5e                   	pop    %esi
  801bbd:	5f                   	pop    %edi
  801bbe:	5d                   	pop    %ebp
  801bbf:	c3                   	ret    
  801bc0:	39 ce                	cmp    %ecx,%esi
  801bc2:	77 28                	ja     801bec <__udivdi3+0x7c>
  801bc4:	0f bd fe             	bsr    %esi,%edi
  801bc7:	83 f7 1f             	xor    $0x1f,%edi
  801bca:	75 40                	jne    801c0c <__udivdi3+0x9c>
  801bcc:	39 ce                	cmp    %ecx,%esi
  801bce:	72 0a                	jb     801bda <__udivdi3+0x6a>
  801bd0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801bd4:	0f 87 9e 00 00 00    	ja     801c78 <__udivdi3+0x108>
  801bda:	b8 01 00 00 00       	mov    $0x1,%eax
  801bdf:	89 fa                	mov    %edi,%edx
  801be1:	83 c4 1c             	add    $0x1c,%esp
  801be4:	5b                   	pop    %ebx
  801be5:	5e                   	pop    %esi
  801be6:	5f                   	pop    %edi
  801be7:	5d                   	pop    %ebp
  801be8:	c3                   	ret    
  801be9:	8d 76 00             	lea    0x0(%esi),%esi
  801bec:	31 ff                	xor    %edi,%edi
  801bee:	31 c0                	xor    %eax,%eax
  801bf0:	89 fa                	mov    %edi,%edx
  801bf2:	83 c4 1c             	add    $0x1c,%esp
  801bf5:	5b                   	pop    %ebx
  801bf6:	5e                   	pop    %esi
  801bf7:	5f                   	pop    %edi
  801bf8:	5d                   	pop    %ebp
  801bf9:	c3                   	ret    
  801bfa:	66 90                	xchg   %ax,%ax
  801bfc:	89 d8                	mov    %ebx,%eax
  801bfe:	f7 f7                	div    %edi
  801c00:	31 ff                	xor    %edi,%edi
  801c02:	89 fa                	mov    %edi,%edx
  801c04:	83 c4 1c             	add    $0x1c,%esp
  801c07:	5b                   	pop    %ebx
  801c08:	5e                   	pop    %esi
  801c09:	5f                   	pop    %edi
  801c0a:	5d                   	pop    %ebp
  801c0b:	c3                   	ret    
  801c0c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801c11:	89 eb                	mov    %ebp,%ebx
  801c13:	29 fb                	sub    %edi,%ebx
  801c15:	89 f9                	mov    %edi,%ecx
  801c17:	d3 e6                	shl    %cl,%esi
  801c19:	89 c5                	mov    %eax,%ebp
  801c1b:	88 d9                	mov    %bl,%cl
  801c1d:	d3 ed                	shr    %cl,%ebp
  801c1f:	89 e9                	mov    %ebp,%ecx
  801c21:	09 f1                	or     %esi,%ecx
  801c23:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801c27:	89 f9                	mov    %edi,%ecx
  801c29:	d3 e0                	shl    %cl,%eax
  801c2b:	89 c5                	mov    %eax,%ebp
  801c2d:	89 d6                	mov    %edx,%esi
  801c2f:	88 d9                	mov    %bl,%cl
  801c31:	d3 ee                	shr    %cl,%esi
  801c33:	89 f9                	mov    %edi,%ecx
  801c35:	d3 e2                	shl    %cl,%edx
  801c37:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c3b:	88 d9                	mov    %bl,%cl
  801c3d:	d3 e8                	shr    %cl,%eax
  801c3f:	09 c2                	or     %eax,%edx
  801c41:	89 d0                	mov    %edx,%eax
  801c43:	89 f2                	mov    %esi,%edx
  801c45:	f7 74 24 0c          	divl   0xc(%esp)
  801c49:	89 d6                	mov    %edx,%esi
  801c4b:	89 c3                	mov    %eax,%ebx
  801c4d:	f7 e5                	mul    %ebp
  801c4f:	39 d6                	cmp    %edx,%esi
  801c51:	72 19                	jb     801c6c <__udivdi3+0xfc>
  801c53:	74 0b                	je     801c60 <__udivdi3+0xf0>
  801c55:	89 d8                	mov    %ebx,%eax
  801c57:	31 ff                	xor    %edi,%edi
  801c59:	e9 58 ff ff ff       	jmp    801bb6 <__udivdi3+0x46>
  801c5e:	66 90                	xchg   %ax,%ax
  801c60:	8b 54 24 08          	mov    0x8(%esp),%edx
  801c64:	89 f9                	mov    %edi,%ecx
  801c66:	d3 e2                	shl    %cl,%edx
  801c68:	39 c2                	cmp    %eax,%edx
  801c6a:	73 e9                	jae    801c55 <__udivdi3+0xe5>
  801c6c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801c6f:	31 ff                	xor    %edi,%edi
  801c71:	e9 40 ff ff ff       	jmp    801bb6 <__udivdi3+0x46>
  801c76:	66 90                	xchg   %ax,%ax
  801c78:	31 c0                	xor    %eax,%eax
  801c7a:	e9 37 ff ff ff       	jmp    801bb6 <__udivdi3+0x46>
  801c7f:	90                   	nop

00801c80 <__umoddi3>:
  801c80:	55                   	push   %ebp
  801c81:	57                   	push   %edi
  801c82:	56                   	push   %esi
  801c83:	53                   	push   %ebx
  801c84:	83 ec 1c             	sub    $0x1c,%esp
  801c87:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801c8b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801c8f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c93:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801c97:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801c9b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801c9f:	89 f3                	mov    %esi,%ebx
  801ca1:	89 fa                	mov    %edi,%edx
  801ca3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801ca7:	89 34 24             	mov    %esi,(%esp)
  801caa:	85 c0                	test   %eax,%eax
  801cac:	75 1a                	jne    801cc8 <__umoddi3+0x48>
  801cae:	39 f7                	cmp    %esi,%edi
  801cb0:	0f 86 a2 00 00 00    	jbe    801d58 <__umoddi3+0xd8>
  801cb6:	89 c8                	mov    %ecx,%eax
  801cb8:	89 f2                	mov    %esi,%edx
  801cba:	f7 f7                	div    %edi
  801cbc:	89 d0                	mov    %edx,%eax
  801cbe:	31 d2                	xor    %edx,%edx
  801cc0:	83 c4 1c             	add    $0x1c,%esp
  801cc3:	5b                   	pop    %ebx
  801cc4:	5e                   	pop    %esi
  801cc5:	5f                   	pop    %edi
  801cc6:	5d                   	pop    %ebp
  801cc7:	c3                   	ret    
  801cc8:	39 f0                	cmp    %esi,%eax
  801cca:	0f 87 ac 00 00 00    	ja     801d7c <__umoddi3+0xfc>
  801cd0:	0f bd e8             	bsr    %eax,%ebp
  801cd3:	83 f5 1f             	xor    $0x1f,%ebp
  801cd6:	0f 84 ac 00 00 00    	je     801d88 <__umoddi3+0x108>
  801cdc:	bf 20 00 00 00       	mov    $0x20,%edi
  801ce1:	29 ef                	sub    %ebp,%edi
  801ce3:	89 fe                	mov    %edi,%esi
  801ce5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801ce9:	89 e9                	mov    %ebp,%ecx
  801ceb:	d3 e0                	shl    %cl,%eax
  801ced:	89 d7                	mov    %edx,%edi
  801cef:	89 f1                	mov    %esi,%ecx
  801cf1:	d3 ef                	shr    %cl,%edi
  801cf3:	09 c7                	or     %eax,%edi
  801cf5:	89 e9                	mov    %ebp,%ecx
  801cf7:	d3 e2                	shl    %cl,%edx
  801cf9:	89 14 24             	mov    %edx,(%esp)
  801cfc:	89 d8                	mov    %ebx,%eax
  801cfe:	d3 e0                	shl    %cl,%eax
  801d00:	89 c2                	mov    %eax,%edx
  801d02:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d06:	d3 e0                	shl    %cl,%eax
  801d08:	89 44 24 04          	mov    %eax,0x4(%esp)
  801d0c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d10:	89 f1                	mov    %esi,%ecx
  801d12:	d3 e8                	shr    %cl,%eax
  801d14:	09 d0                	or     %edx,%eax
  801d16:	d3 eb                	shr    %cl,%ebx
  801d18:	89 da                	mov    %ebx,%edx
  801d1a:	f7 f7                	div    %edi
  801d1c:	89 d3                	mov    %edx,%ebx
  801d1e:	f7 24 24             	mull   (%esp)
  801d21:	89 c6                	mov    %eax,%esi
  801d23:	89 d1                	mov    %edx,%ecx
  801d25:	39 d3                	cmp    %edx,%ebx
  801d27:	0f 82 87 00 00 00    	jb     801db4 <__umoddi3+0x134>
  801d2d:	0f 84 91 00 00 00    	je     801dc4 <__umoddi3+0x144>
  801d33:	8b 54 24 04          	mov    0x4(%esp),%edx
  801d37:	29 f2                	sub    %esi,%edx
  801d39:	19 cb                	sbb    %ecx,%ebx
  801d3b:	89 d8                	mov    %ebx,%eax
  801d3d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801d41:	d3 e0                	shl    %cl,%eax
  801d43:	89 e9                	mov    %ebp,%ecx
  801d45:	d3 ea                	shr    %cl,%edx
  801d47:	09 d0                	or     %edx,%eax
  801d49:	89 e9                	mov    %ebp,%ecx
  801d4b:	d3 eb                	shr    %cl,%ebx
  801d4d:	89 da                	mov    %ebx,%edx
  801d4f:	83 c4 1c             	add    $0x1c,%esp
  801d52:	5b                   	pop    %ebx
  801d53:	5e                   	pop    %esi
  801d54:	5f                   	pop    %edi
  801d55:	5d                   	pop    %ebp
  801d56:	c3                   	ret    
  801d57:	90                   	nop
  801d58:	89 fd                	mov    %edi,%ebp
  801d5a:	85 ff                	test   %edi,%edi
  801d5c:	75 0b                	jne    801d69 <__umoddi3+0xe9>
  801d5e:	b8 01 00 00 00       	mov    $0x1,%eax
  801d63:	31 d2                	xor    %edx,%edx
  801d65:	f7 f7                	div    %edi
  801d67:	89 c5                	mov    %eax,%ebp
  801d69:	89 f0                	mov    %esi,%eax
  801d6b:	31 d2                	xor    %edx,%edx
  801d6d:	f7 f5                	div    %ebp
  801d6f:	89 c8                	mov    %ecx,%eax
  801d71:	f7 f5                	div    %ebp
  801d73:	89 d0                	mov    %edx,%eax
  801d75:	e9 44 ff ff ff       	jmp    801cbe <__umoddi3+0x3e>
  801d7a:	66 90                	xchg   %ax,%ax
  801d7c:	89 c8                	mov    %ecx,%eax
  801d7e:	89 f2                	mov    %esi,%edx
  801d80:	83 c4 1c             	add    $0x1c,%esp
  801d83:	5b                   	pop    %ebx
  801d84:	5e                   	pop    %esi
  801d85:	5f                   	pop    %edi
  801d86:	5d                   	pop    %ebp
  801d87:	c3                   	ret    
  801d88:	3b 04 24             	cmp    (%esp),%eax
  801d8b:	72 06                	jb     801d93 <__umoddi3+0x113>
  801d8d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801d91:	77 0f                	ja     801da2 <__umoddi3+0x122>
  801d93:	89 f2                	mov    %esi,%edx
  801d95:	29 f9                	sub    %edi,%ecx
  801d97:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801d9b:	89 14 24             	mov    %edx,(%esp)
  801d9e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801da2:	8b 44 24 04          	mov    0x4(%esp),%eax
  801da6:	8b 14 24             	mov    (%esp),%edx
  801da9:	83 c4 1c             	add    $0x1c,%esp
  801dac:	5b                   	pop    %ebx
  801dad:	5e                   	pop    %esi
  801dae:	5f                   	pop    %edi
  801daf:	5d                   	pop    %ebp
  801db0:	c3                   	ret    
  801db1:	8d 76 00             	lea    0x0(%esi),%esi
  801db4:	2b 04 24             	sub    (%esp),%eax
  801db7:	19 fa                	sbb    %edi,%edx
  801db9:	89 d1                	mov    %edx,%ecx
  801dbb:	89 c6                	mov    %eax,%esi
  801dbd:	e9 71 ff ff ff       	jmp    801d33 <__umoddi3+0xb3>
  801dc2:	66 90                	xchg   %ax,%ax
  801dc4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801dc8:	72 ea                	jb     801db4 <__umoddi3+0x134>
  801dca:	89 d9                	mov    %ebx,%ecx
  801dcc:	e9 62 ff ff ff       	jmp    801d33 <__umoddi3+0xb3>
