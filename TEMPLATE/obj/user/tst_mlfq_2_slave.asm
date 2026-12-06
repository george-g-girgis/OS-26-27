
obj/user/tst_mlfq_2_slave:     file format elf32-i386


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
  800031:	e8 01 01 00 00       	call   800137 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

int fibonacci(int n);

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 18             	sub    $0x18,%esp
	printStats = 0;
  80003e:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800045:	00 00 00 
	//cprintf("tst_mlfq_2_slave %d is running now\n", myEnv->env_id);
	//Recursively generate instances from this program
	int ID;
	ID = sys_create_env("tst_mlfq_2_slave", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  800048:	a1 20 30 80 00       	mov    0x803020,%eax
  80004d:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  800053:	a1 20 30 80 00       	mov    0x803020,%eax
  800058:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  80005e:	a1 20 30 80 00       	mov    0x803020,%eax
  800063:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800069:	51                   	push   %ecx
  80006a:	52                   	push   %edx
  80006b:	50                   	push   %eax
  80006c:	68 40 1d 80 00       	push   $0x801d40
  800071:	e8 69 17 00 00       	call   8017df <sys_create_env>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (ID == E_ENV_CREATION_ERROR)
  80007c:	83 7d f4 ee          	cmpl   $0xffffffee,-0xc(%ebp)
  800080:	75 14                	jne    800096 <_main+0x5e>
		panic("RUNNING OUT OF ENV!! terminating...");
  800082:	83 ec 04             	sub    $0x4,%esp
  800085:	68 54 1d 80 00       	push   $0x801d54
  80008a:	6a 11                	push   $0x11
  80008c:	68 78 1d 80 00       	push   $0x801d78
  800091:	e8 1d 03 00 00       	call   8003b3 <_panic>
	sys_run_env(ID);
  800096:	83 ec 0c             	sub    $0xc,%esp
  800099:	ff 75 f4             	pushl  -0xc(%ebp)
  80009c:	e8 5c 17 00 00       	call   8017fd <sys_run_env>
  8000a1:	83 c4 10             	add    $0x10,%esp

	int i1=24;
  8000a4:	c7 45 f0 18 00 00 00 	movl   $0x18,-0x10(%ebp)
	int res = fibonacci(i1) ;
  8000ab:	83 ec 0c             	sub    $0xc,%esp
  8000ae:	ff 75 f0             	pushl  -0x10(%ebp)
  8000b1:	e8 42 00 00 00       	call   8000f8 <fibonacci>
  8000b6:	83 c4 10             	add    $0x10,%esp
  8000b9:	89 45 ec             	mov    %eax,-0x14(%ebp)

	//sys_lock_cons();
	{
		cprintf_colored(TEXT_light_magenta, "Finished\n");
  8000bc:	83 ec 08             	sub    $0x8,%esp
  8000bf:	68 90 1d 80 00       	push   $0x801d90
  8000c4:	6a 0d                	push   $0xd
  8000c6:	e8 e3 05 00 00       	call   8006ae <cprintf_colored>
  8000cb:	83 c4 10             	add    $0x10,%esp
		//cprintf_colored(TEXT_light_magenta, "\n>>>> Fibonacci #%d = %d <<<<\n",i1, res);
	}
	//sys_unlock_cons();

	if (res != 75025)
  8000ce:	81 7d ec 11 25 01 00 	cmpl   $0x12511,-0x14(%ebp)
  8000d5:	74 19                	je     8000f0 <_main+0xb8>
		panic("[envID %d] wrong result!", myEnv->env_id);
  8000d7:	a1 20 30 80 00       	mov    0x803020,%eax
  8000dc:	8b 00                	mov    (%eax),%eax
  8000de:	50                   	push   %eax
  8000df:	68 9a 1d 80 00       	push   $0x801d9a
  8000e4:	6a 1f                	push   $0x1f
  8000e6:	68 78 1d 80 00       	push   $0x801d78
  8000eb:	e8 c3 02 00 00       	call   8003b3 <_panic>

	//To indicate that it's completed successfully
	inctst();
  8000f0:	e8 60 18 00 00       	call   801955 <inctst>

	return;
  8000f5:	90                   	nop
}
  8000f6:	c9                   	leave  
  8000f7:	c3                   	ret    

008000f8 <fibonacci>:


int fibonacci(int n)
{
  8000f8:	55                   	push   %ebp
  8000f9:	89 e5                	mov    %esp,%ebp
  8000fb:	53                   	push   %ebx
  8000fc:	83 ec 04             	sub    $0x4,%esp
	if (n <= 1)
  8000ff:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  800103:	7f 07                	jg     80010c <fibonacci+0x14>
		return 1 ;
  800105:	b8 01 00 00 00       	mov    $0x1,%eax
  80010a:	eb 26                	jmp    800132 <fibonacci+0x3a>
	return fibonacci(n-1) + fibonacci(n-2) ;
  80010c:	8b 45 08             	mov    0x8(%ebp),%eax
  80010f:	48                   	dec    %eax
  800110:	83 ec 0c             	sub    $0xc,%esp
  800113:	50                   	push   %eax
  800114:	e8 df ff ff ff       	call   8000f8 <fibonacci>
  800119:	83 c4 10             	add    $0x10,%esp
  80011c:	89 c3                	mov    %eax,%ebx
  80011e:	8b 45 08             	mov    0x8(%ebp),%eax
  800121:	83 e8 02             	sub    $0x2,%eax
  800124:	83 ec 0c             	sub    $0xc,%esp
  800127:	50                   	push   %eax
  800128:	e8 cb ff ff ff       	call   8000f8 <fibonacci>
  80012d:	83 c4 10             	add    $0x10,%esp
  800130:	01 d8                	add    %ebx,%eax
}
  800132:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800135:	c9                   	leave  
  800136:	c3                   	ret    

00800137 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800137:	55                   	push   %ebp
  800138:	89 e5                	mov    %esp,%ebp
  80013a:	57                   	push   %edi
  80013b:	56                   	push   %esi
  80013c:	53                   	push   %ebx
  80013d:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800143:	e8 05 17 00 00       	call   80184d <sys_getenvindex>
  800148:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80014b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80014e:	89 d0                	mov    %edx,%eax
  800150:	c1 e0 03             	shl    $0x3,%eax
  800153:	01 d0                	add    %edx,%eax
  800155:	c1 e0 05             	shl    $0x5,%eax
  800158:	01 d0                	add    %edx,%eax
  80015a:	c1 e0 04             	shl    $0x4,%eax
  80015d:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800162:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800167:	a1 20 30 80 00       	mov    0x803020,%eax
  80016c:	8a 40 10             	mov    0x10(%eax),%al
  80016f:	84 c0                	test   %al,%al
  800171:	74 0d                	je     800180 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800173:	a1 20 30 80 00       	mov    0x803020,%eax
  800178:	83 c0 10             	add    $0x10,%eax
  80017b:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800180:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800184:	7e 0a                	jle    800190 <libmain+0x59>
		binaryname = argv[0];
  800186:	8b 45 0c             	mov    0xc(%ebp),%eax
  800189:	8b 00                	mov    (%eax),%eax
  80018b:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800190:	83 ec 08             	sub    $0x8,%esp
  800193:	ff 75 0c             	pushl  0xc(%ebp)
  800196:	ff 75 08             	pushl  0x8(%ebp)
  800199:	e8 9a fe ff ff       	call   800038 <_main>
  80019e:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001a1:	a1 00 30 80 00       	mov    0x803000,%eax
  8001a6:	85 c0                	test   %eax,%eax
  8001a8:	0f 84 d3 01 00 00    	je     800381 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001ae:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001b4:	bb 2f 1f 80 00       	mov    $0x801f2f,%ebx
  8001b9:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001be:	89 c7                	mov    %eax,%edi
  8001c0:	89 de                	mov    %ebx,%esi
  8001c2:	89 d1                	mov    %edx,%ecx
  8001c4:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001c6:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001cc:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001d1:	b0 00                	mov    $0x0,%al
  8001d3:	89 d7                	mov    %edx,%edi
  8001d5:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001d7:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8001de:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8001e1:	83 ec 08             	sub    $0x8,%esp
  8001e4:	50                   	push   %eax
  8001e5:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001eb:	50                   	push   %eax
  8001ec:	e8 5c 18 00 00       	call   801a4d <sys_utilities>
  8001f1:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001f4:	e8 dc 13 00 00       	call   8015d5 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001f9:	83 ec 0c             	sub    $0xc,%esp
  8001fc:	68 cc 1d 80 00       	push   $0x801dcc
  800201:	e8 7b 04 00 00       	call   800681 <cprintf>
  800206:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800209:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80020c:	85 c0                	test   %eax,%eax
  80020e:	74 58                	je     800268 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800210:	e8 56 18 00 00       	call   801a6b <sys_get_optimal_num_faults>
  800215:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800218:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80021e:	bb 93 1f 80 00       	mov    $0x801f93,%ebx
  800223:	ba 11 00 00 00       	mov    $0x11,%edx
  800228:	89 c7                	mov    %eax,%edi
  80022a:	89 de                	mov    %ebx,%esi
  80022c:	89 d1                	mov    %edx,%ecx
  80022e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800230:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800233:	b9 53 00 00 00       	mov    $0x53,%ecx
  800238:	b0 00                	mov    $0x0,%al
  80023a:	89 d7                	mov    %edx,%edi
  80023c:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80023e:	83 ec 08             	sub    $0x8,%esp
  800241:	ff 75 dc             	pushl  -0x24(%ebp)
  800244:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80024a:	50                   	push   %eax
  80024b:	e8 fd 17 00 00       	call   801a4d <sys_utilities>
  800250:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800253:	83 ec 08             	sub    $0x8,%esp
  800256:	ff 75 dc             	pushl  -0x24(%ebp)
  800259:	68 f4 1d 80 00       	push   $0x801df4
  80025e:	e8 1e 04 00 00       	call   800681 <cprintf>
  800263:	83 c4 10             	add    $0x10,%esp
  800266:	eb 59                	jmp    8002c1 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800268:	a1 20 30 80 00       	mov    0x803020,%eax
  80026d:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800273:	a1 20 30 80 00       	mov    0x803020,%eax
  800278:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80027e:	83 ec 04             	sub    $0x4,%esp
  800281:	52                   	push   %edx
  800282:	50                   	push   %eax
  800283:	68 18 1e 80 00       	push   $0x801e18
  800288:	e8 f4 03 00 00       	call   800681 <cprintf>
  80028d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800290:	a1 20 30 80 00       	mov    0x803020,%eax
  800295:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80029b:	a1 20 30 80 00       	mov    0x803020,%eax
  8002a0:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002a6:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ab:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002b1:	51                   	push   %ecx
  8002b2:	52                   	push   %edx
  8002b3:	50                   	push   %eax
  8002b4:	68 44 1e 80 00       	push   $0x801e44
  8002b9:	e8 c3 03 00 00       	call   800681 <cprintf>
  8002be:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002c1:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c6:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8002cc:	83 ec 08             	sub    $0x8,%esp
  8002cf:	50                   	push   %eax
  8002d0:	68 a1 1e 80 00       	push   $0x801ea1
  8002d5:	e8 a7 03 00 00       	call   800681 <cprintf>
  8002da:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002dd:	83 ec 0c             	sub    $0xc,%esp
  8002e0:	68 ba 1e 80 00       	push   $0x801eba
  8002e5:	e8 97 03 00 00       	call   800681 <cprintf>
  8002ea:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002ed:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002f4:	eb 28                	jmp    80031e <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002f6:	a1 20 30 80 00       	mov    0x803020,%eax
  8002fb:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002fe:	81 c2 74 04 00 00    	add    $0x474,%edx
  800304:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800307:	83 ec 04             	sub    $0x4,%esp
  80030a:	50                   	push   %eax
  80030b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80030e:	68 d6 1e 80 00       	push   $0x801ed6
  800313:	e8 69 03 00 00       	call   800681 <cprintf>
  800318:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80031b:	ff 45 e4             	incl   -0x1c(%ebp)
  80031e:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800322:	7e d2                	jle    8002f6 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800324:	83 ec 0c             	sub    $0xc,%esp
  800327:	68 e5 1e 80 00       	push   $0x801ee5
  80032c:	e8 50 03 00 00       	call   800681 <cprintf>
  800331:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800334:	a1 20 30 80 00       	mov    0x803020,%eax
  800339:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80033f:	83 ec 08             	sub    $0x8,%esp
  800342:	50                   	push   %eax
  800343:	68 ec 1e 80 00       	push   $0x801eec
  800348:	e8 34 03 00 00       	call   800681 <cprintf>
  80034d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800350:	a1 20 30 80 00       	mov    0x803020,%eax
  800355:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80035b:	83 ec 08             	sub    $0x8,%esp
  80035e:	50                   	push   %eax
  80035f:	68 0c 1f 80 00       	push   $0x801f0c
  800364:	e8 18 03 00 00       	call   800681 <cprintf>
  800369:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80036c:	83 ec 0c             	sub    $0xc,%esp
  80036f:	68 cc 1d 80 00       	push   $0x801dcc
  800374:	e8 08 03 00 00       	call   800681 <cprintf>
  800379:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80037c:	e8 6e 12 00 00       	call   8015ef <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800381:	e8 1f 00 00 00       	call   8003a5 <exit>
}
  800386:	90                   	nop
  800387:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80038a:	5b                   	pop    %ebx
  80038b:	5e                   	pop    %esi
  80038c:	5f                   	pop    %edi
  80038d:	5d                   	pop    %ebp
  80038e:	c3                   	ret    

0080038f <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80038f:	55                   	push   %ebp
  800390:	89 e5                	mov    %esp,%ebp
  800392:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800395:	83 ec 0c             	sub    $0xc,%esp
  800398:	6a 00                	push   $0x0
  80039a:	e8 7a 14 00 00       	call   801819 <sys_destroy_env>
  80039f:	83 c4 10             	add    $0x10,%esp
}
  8003a2:	90                   	nop
  8003a3:	c9                   	leave  
  8003a4:	c3                   	ret    

008003a5 <exit>:

void
exit(void)
{
  8003a5:	55                   	push   %ebp
  8003a6:	89 e5                	mov    %esp,%ebp
  8003a8:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003ab:	e8 cf 14 00 00       	call   80187f <sys_exit_env>
}
  8003b0:	90                   	nop
  8003b1:	c9                   	leave  
  8003b2:	c3                   	ret    

008003b3 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003b3:	55                   	push   %ebp
  8003b4:	89 e5                	mov    %esp,%ebp
  8003b6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003b9:	8d 45 10             	lea    0x10(%ebp),%eax
  8003bc:	83 c0 04             	add    $0x4,%eax
  8003bf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003c2:	a1 28 31 80 00       	mov    0x803128,%eax
  8003c7:	85 c0                	test   %eax,%eax
  8003c9:	74 16                	je     8003e1 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003cb:	a1 28 31 80 00       	mov    0x803128,%eax
  8003d0:	83 ec 08             	sub    $0x8,%esp
  8003d3:	50                   	push   %eax
  8003d4:	68 f8 1f 80 00       	push   $0x801ff8
  8003d9:	e8 a3 02 00 00       	call   800681 <cprintf>
  8003de:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8003e1:	a1 04 30 80 00       	mov    0x803004,%eax
  8003e6:	83 ec 0c             	sub    $0xc,%esp
  8003e9:	ff 75 0c             	pushl  0xc(%ebp)
  8003ec:	ff 75 08             	pushl  0x8(%ebp)
  8003ef:	50                   	push   %eax
  8003f0:	68 00 20 80 00       	push   $0x802000
  8003f5:	6a 74                	push   $0x74
  8003f7:	e8 b2 02 00 00       	call   8006ae <cprintf_colored>
  8003fc:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8003ff:	8b 45 10             	mov    0x10(%ebp),%eax
  800402:	83 ec 08             	sub    $0x8,%esp
  800405:	ff 75 f4             	pushl  -0xc(%ebp)
  800408:	50                   	push   %eax
  800409:	e8 04 02 00 00       	call   800612 <vcprintf>
  80040e:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800411:	83 ec 08             	sub    $0x8,%esp
  800414:	6a 00                	push   $0x0
  800416:	68 28 20 80 00       	push   $0x802028
  80041b:	e8 f2 01 00 00       	call   800612 <vcprintf>
  800420:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800423:	e8 7d ff ff ff       	call   8003a5 <exit>

	// should not return here
	while (1) ;
  800428:	eb fe                	jmp    800428 <_panic+0x75>

0080042a <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80042a:	55                   	push   %ebp
  80042b:	89 e5                	mov    %esp,%ebp
  80042d:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800430:	a1 20 30 80 00       	mov    0x803020,%eax
  800435:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80043b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80043e:	39 c2                	cmp    %eax,%edx
  800440:	74 14                	je     800456 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800442:	83 ec 04             	sub    $0x4,%esp
  800445:	68 2c 20 80 00       	push   $0x80202c
  80044a:	6a 26                	push   $0x26
  80044c:	68 78 20 80 00       	push   $0x802078
  800451:	e8 5d ff ff ff       	call   8003b3 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800456:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80045d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800464:	e9 c5 00 00 00       	jmp    80052e <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800469:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80046c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800473:	8b 45 08             	mov    0x8(%ebp),%eax
  800476:	01 d0                	add    %edx,%eax
  800478:	8b 00                	mov    (%eax),%eax
  80047a:	85 c0                	test   %eax,%eax
  80047c:	75 08                	jne    800486 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80047e:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800481:	e9 a5 00 00 00       	jmp    80052b <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800486:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80048d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800494:	eb 69                	jmp    8004ff <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800496:	a1 20 30 80 00       	mov    0x803020,%eax
  80049b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004a1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004a4:	89 d0                	mov    %edx,%eax
  8004a6:	01 c0                	add    %eax,%eax
  8004a8:	01 d0                	add    %edx,%eax
  8004aa:	c1 e0 03             	shl    $0x3,%eax
  8004ad:	01 c8                	add    %ecx,%eax
  8004af:	8a 40 04             	mov    0x4(%eax),%al
  8004b2:	84 c0                	test   %al,%al
  8004b4:	75 46                	jne    8004fc <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004b6:	a1 20 30 80 00       	mov    0x803020,%eax
  8004bb:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004c1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004c4:	89 d0                	mov    %edx,%eax
  8004c6:	01 c0                	add    %eax,%eax
  8004c8:	01 d0                	add    %edx,%eax
  8004ca:	c1 e0 03             	shl    $0x3,%eax
  8004cd:	01 c8                	add    %ecx,%eax
  8004cf:	8b 00                	mov    (%eax),%eax
  8004d1:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004d4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004d7:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8004dc:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8004de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004e1:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8004e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8004eb:	01 c8                	add    %ecx,%eax
  8004ed:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004ef:	39 c2                	cmp    %eax,%edx
  8004f1:	75 09                	jne    8004fc <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8004f3:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8004fa:	eb 15                	jmp    800511 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004fc:	ff 45 e8             	incl   -0x18(%ebp)
  8004ff:	a1 20 30 80 00       	mov    0x803020,%eax
  800504:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80050a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80050d:	39 c2                	cmp    %eax,%edx
  80050f:	77 85                	ja     800496 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800511:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800515:	75 14                	jne    80052b <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800517:	83 ec 04             	sub    $0x4,%esp
  80051a:	68 84 20 80 00       	push   $0x802084
  80051f:	6a 3a                	push   $0x3a
  800521:	68 78 20 80 00       	push   $0x802078
  800526:	e8 88 fe ff ff       	call   8003b3 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80052b:	ff 45 f0             	incl   -0x10(%ebp)
  80052e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800531:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800534:	0f 8c 2f ff ff ff    	jl     800469 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80053a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800541:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800548:	eb 26                	jmp    800570 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80054a:	a1 20 30 80 00       	mov    0x803020,%eax
  80054f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800555:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800558:	89 d0                	mov    %edx,%eax
  80055a:	01 c0                	add    %eax,%eax
  80055c:	01 d0                	add    %edx,%eax
  80055e:	c1 e0 03             	shl    $0x3,%eax
  800561:	01 c8                	add    %ecx,%eax
  800563:	8a 40 04             	mov    0x4(%eax),%al
  800566:	3c 01                	cmp    $0x1,%al
  800568:	75 03                	jne    80056d <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80056a:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80056d:	ff 45 e0             	incl   -0x20(%ebp)
  800570:	a1 20 30 80 00       	mov    0x803020,%eax
  800575:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80057b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80057e:	39 c2                	cmp    %eax,%edx
  800580:	77 c8                	ja     80054a <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800582:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800585:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800588:	74 14                	je     80059e <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80058a:	83 ec 04             	sub    $0x4,%esp
  80058d:	68 d8 20 80 00       	push   $0x8020d8
  800592:	6a 44                	push   $0x44
  800594:	68 78 20 80 00       	push   $0x802078
  800599:	e8 15 fe ff ff       	call   8003b3 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80059e:	90                   	nop
  80059f:	c9                   	leave  
  8005a0:	c3                   	ret    

008005a1 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005a1:	55                   	push   %ebp
  8005a2:	89 e5                	mov    %esp,%ebp
  8005a4:	53                   	push   %ebx
  8005a5:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ab:	8b 00                	mov    (%eax),%eax
  8005ad:	8d 48 01             	lea    0x1(%eax),%ecx
  8005b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005b3:	89 0a                	mov    %ecx,(%edx)
  8005b5:	8b 55 08             	mov    0x8(%ebp),%edx
  8005b8:	88 d1                	mov    %dl,%cl
  8005ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005bd:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005c4:	8b 00                	mov    (%eax),%eax
  8005c6:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005cb:	75 30                	jne    8005fd <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005cd:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005d3:	a0 40 30 80 00       	mov    0x803040,%al
  8005d8:	0f b6 c0             	movzbl %al,%eax
  8005db:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005de:	8b 09                	mov    (%ecx),%ecx
  8005e0:	89 cb                	mov    %ecx,%ebx
  8005e2:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005e5:	83 c1 08             	add    $0x8,%ecx
  8005e8:	52                   	push   %edx
  8005e9:	50                   	push   %eax
  8005ea:	53                   	push   %ebx
  8005eb:	51                   	push   %ecx
  8005ec:	e8 a0 0f 00 00       	call   801591 <sys_cputs>
  8005f1:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800600:	8b 40 04             	mov    0x4(%eax),%eax
  800603:	8d 50 01             	lea    0x1(%eax),%edx
  800606:	8b 45 0c             	mov    0xc(%ebp),%eax
  800609:	89 50 04             	mov    %edx,0x4(%eax)
}
  80060c:	90                   	nop
  80060d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800610:	c9                   	leave  
  800611:	c3                   	ret    

00800612 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800612:	55                   	push   %ebp
  800613:	89 e5                	mov    %esp,%ebp
  800615:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80061b:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800622:	00 00 00 
	b.cnt = 0;
  800625:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80062c:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80062f:	ff 75 0c             	pushl  0xc(%ebp)
  800632:	ff 75 08             	pushl  0x8(%ebp)
  800635:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80063b:	50                   	push   %eax
  80063c:	68 a1 05 80 00       	push   $0x8005a1
  800641:	e8 5a 02 00 00       	call   8008a0 <vprintfmt>
  800646:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800649:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80064f:	a0 40 30 80 00       	mov    0x803040,%al
  800654:	0f b6 c0             	movzbl %al,%eax
  800657:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80065d:	52                   	push   %edx
  80065e:	50                   	push   %eax
  80065f:	51                   	push   %ecx
  800660:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800666:	83 c0 08             	add    $0x8,%eax
  800669:	50                   	push   %eax
  80066a:	e8 22 0f 00 00       	call   801591 <sys_cputs>
  80066f:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800672:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800679:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80067f:	c9                   	leave  
  800680:	c3                   	ret    

00800681 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800681:	55                   	push   %ebp
  800682:	89 e5                	mov    %esp,%ebp
  800684:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800687:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80068e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800691:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800694:	8b 45 08             	mov    0x8(%ebp),%eax
  800697:	83 ec 08             	sub    $0x8,%esp
  80069a:	ff 75 f4             	pushl  -0xc(%ebp)
  80069d:	50                   	push   %eax
  80069e:	e8 6f ff ff ff       	call   800612 <vcprintf>
  8006a3:	83 c4 10             	add    $0x10,%esp
  8006a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006ac:	c9                   	leave  
  8006ad:	c3                   	ret    

008006ae <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006ae:	55                   	push   %ebp
  8006af:	89 e5                	mov    %esp,%ebp
  8006b1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006b4:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8006be:	c1 e0 08             	shl    $0x8,%eax
  8006c1:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8006c6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006c9:	83 c0 04             	add    $0x4,%eax
  8006cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006d2:	83 ec 08             	sub    $0x8,%esp
  8006d5:	ff 75 f4             	pushl  -0xc(%ebp)
  8006d8:	50                   	push   %eax
  8006d9:	e8 34 ff ff ff       	call   800612 <vcprintf>
  8006de:	83 c4 10             	add    $0x10,%esp
  8006e1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006e4:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8006eb:	07 00 00 

	return cnt;
  8006ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006f1:	c9                   	leave  
  8006f2:	c3                   	ret    

008006f3 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006f3:	55                   	push   %ebp
  8006f4:	89 e5                	mov    %esp,%ebp
  8006f6:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006f9:	e8 d7 0e 00 00       	call   8015d5 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006fe:	8d 45 0c             	lea    0xc(%ebp),%eax
  800701:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800704:	8b 45 08             	mov    0x8(%ebp),%eax
  800707:	83 ec 08             	sub    $0x8,%esp
  80070a:	ff 75 f4             	pushl  -0xc(%ebp)
  80070d:	50                   	push   %eax
  80070e:	e8 ff fe ff ff       	call   800612 <vcprintf>
  800713:	83 c4 10             	add    $0x10,%esp
  800716:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800719:	e8 d1 0e 00 00       	call   8015ef <sys_unlock_cons>
	return cnt;
  80071e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800721:	c9                   	leave  
  800722:	c3                   	ret    

00800723 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800723:	55                   	push   %ebp
  800724:	89 e5                	mov    %esp,%ebp
  800726:	53                   	push   %ebx
  800727:	83 ec 14             	sub    $0x14,%esp
  80072a:	8b 45 10             	mov    0x10(%ebp),%eax
  80072d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800730:	8b 45 14             	mov    0x14(%ebp),%eax
  800733:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800736:	8b 45 18             	mov    0x18(%ebp),%eax
  800739:	ba 00 00 00 00       	mov    $0x0,%edx
  80073e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800741:	77 55                	ja     800798 <printnum+0x75>
  800743:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800746:	72 05                	jb     80074d <printnum+0x2a>
  800748:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80074b:	77 4b                	ja     800798 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80074d:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800750:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800753:	8b 45 18             	mov    0x18(%ebp),%eax
  800756:	ba 00 00 00 00       	mov    $0x0,%edx
  80075b:	52                   	push   %edx
  80075c:	50                   	push   %eax
  80075d:	ff 75 f4             	pushl  -0xc(%ebp)
  800760:	ff 75 f0             	pushl  -0x10(%ebp)
  800763:	e8 74 13 00 00       	call   801adc <__udivdi3>
  800768:	83 c4 10             	add    $0x10,%esp
  80076b:	83 ec 04             	sub    $0x4,%esp
  80076e:	ff 75 20             	pushl  0x20(%ebp)
  800771:	53                   	push   %ebx
  800772:	ff 75 18             	pushl  0x18(%ebp)
  800775:	52                   	push   %edx
  800776:	50                   	push   %eax
  800777:	ff 75 0c             	pushl  0xc(%ebp)
  80077a:	ff 75 08             	pushl  0x8(%ebp)
  80077d:	e8 a1 ff ff ff       	call   800723 <printnum>
  800782:	83 c4 20             	add    $0x20,%esp
  800785:	eb 1a                	jmp    8007a1 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800787:	83 ec 08             	sub    $0x8,%esp
  80078a:	ff 75 0c             	pushl  0xc(%ebp)
  80078d:	ff 75 20             	pushl  0x20(%ebp)
  800790:	8b 45 08             	mov    0x8(%ebp),%eax
  800793:	ff d0                	call   *%eax
  800795:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800798:	ff 4d 1c             	decl   0x1c(%ebp)
  80079b:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80079f:	7f e6                	jg     800787 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007a1:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007a4:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007ac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007af:	53                   	push   %ebx
  8007b0:	51                   	push   %ecx
  8007b1:	52                   	push   %edx
  8007b2:	50                   	push   %eax
  8007b3:	e8 34 14 00 00       	call   801bec <__umoddi3>
  8007b8:	83 c4 10             	add    $0x10,%esp
  8007bb:	05 54 23 80 00       	add    $0x802354,%eax
  8007c0:	8a 00                	mov    (%eax),%al
  8007c2:	0f be c0             	movsbl %al,%eax
  8007c5:	83 ec 08             	sub    $0x8,%esp
  8007c8:	ff 75 0c             	pushl  0xc(%ebp)
  8007cb:	50                   	push   %eax
  8007cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cf:	ff d0                	call   *%eax
  8007d1:	83 c4 10             	add    $0x10,%esp
}
  8007d4:	90                   	nop
  8007d5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007d8:	c9                   	leave  
  8007d9:	c3                   	ret    

008007da <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007da:	55                   	push   %ebp
  8007db:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007dd:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007e1:	7e 1c                	jle    8007ff <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e6:	8b 00                	mov    (%eax),%eax
  8007e8:	8d 50 08             	lea    0x8(%eax),%edx
  8007eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ee:	89 10                	mov    %edx,(%eax)
  8007f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f3:	8b 00                	mov    (%eax),%eax
  8007f5:	83 e8 08             	sub    $0x8,%eax
  8007f8:	8b 50 04             	mov    0x4(%eax),%edx
  8007fb:	8b 00                	mov    (%eax),%eax
  8007fd:	eb 40                	jmp    80083f <getuint+0x65>
	else if (lflag)
  8007ff:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800803:	74 1e                	je     800823 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800805:	8b 45 08             	mov    0x8(%ebp),%eax
  800808:	8b 00                	mov    (%eax),%eax
  80080a:	8d 50 04             	lea    0x4(%eax),%edx
  80080d:	8b 45 08             	mov    0x8(%ebp),%eax
  800810:	89 10                	mov    %edx,(%eax)
  800812:	8b 45 08             	mov    0x8(%ebp),%eax
  800815:	8b 00                	mov    (%eax),%eax
  800817:	83 e8 04             	sub    $0x4,%eax
  80081a:	8b 00                	mov    (%eax),%eax
  80081c:	ba 00 00 00 00       	mov    $0x0,%edx
  800821:	eb 1c                	jmp    80083f <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800823:	8b 45 08             	mov    0x8(%ebp),%eax
  800826:	8b 00                	mov    (%eax),%eax
  800828:	8d 50 04             	lea    0x4(%eax),%edx
  80082b:	8b 45 08             	mov    0x8(%ebp),%eax
  80082e:	89 10                	mov    %edx,(%eax)
  800830:	8b 45 08             	mov    0x8(%ebp),%eax
  800833:	8b 00                	mov    (%eax),%eax
  800835:	83 e8 04             	sub    $0x4,%eax
  800838:	8b 00                	mov    (%eax),%eax
  80083a:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80083f:	5d                   	pop    %ebp
  800840:	c3                   	ret    

00800841 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800841:	55                   	push   %ebp
  800842:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800844:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800848:	7e 1c                	jle    800866 <getint+0x25>
		return va_arg(*ap, long long);
  80084a:	8b 45 08             	mov    0x8(%ebp),%eax
  80084d:	8b 00                	mov    (%eax),%eax
  80084f:	8d 50 08             	lea    0x8(%eax),%edx
  800852:	8b 45 08             	mov    0x8(%ebp),%eax
  800855:	89 10                	mov    %edx,(%eax)
  800857:	8b 45 08             	mov    0x8(%ebp),%eax
  80085a:	8b 00                	mov    (%eax),%eax
  80085c:	83 e8 08             	sub    $0x8,%eax
  80085f:	8b 50 04             	mov    0x4(%eax),%edx
  800862:	8b 00                	mov    (%eax),%eax
  800864:	eb 38                	jmp    80089e <getint+0x5d>
	else if (lflag)
  800866:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80086a:	74 1a                	je     800886 <getint+0x45>
		return va_arg(*ap, long);
  80086c:	8b 45 08             	mov    0x8(%ebp),%eax
  80086f:	8b 00                	mov    (%eax),%eax
  800871:	8d 50 04             	lea    0x4(%eax),%edx
  800874:	8b 45 08             	mov    0x8(%ebp),%eax
  800877:	89 10                	mov    %edx,(%eax)
  800879:	8b 45 08             	mov    0x8(%ebp),%eax
  80087c:	8b 00                	mov    (%eax),%eax
  80087e:	83 e8 04             	sub    $0x4,%eax
  800881:	8b 00                	mov    (%eax),%eax
  800883:	99                   	cltd   
  800884:	eb 18                	jmp    80089e <getint+0x5d>
	else
		return va_arg(*ap, int);
  800886:	8b 45 08             	mov    0x8(%ebp),%eax
  800889:	8b 00                	mov    (%eax),%eax
  80088b:	8d 50 04             	lea    0x4(%eax),%edx
  80088e:	8b 45 08             	mov    0x8(%ebp),%eax
  800891:	89 10                	mov    %edx,(%eax)
  800893:	8b 45 08             	mov    0x8(%ebp),%eax
  800896:	8b 00                	mov    (%eax),%eax
  800898:	83 e8 04             	sub    $0x4,%eax
  80089b:	8b 00                	mov    (%eax),%eax
  80089d:	99                   	cltd   
}
  80089e:	5d                   	pop    %ebp
  80089f:	c3                   	ret    

008008a0 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008a0:	55                   	push   %ebp
  8008a1:	89 e5                	mov    %esp,%ebp
  8008a3:	56                   	push   %esi
  8008a4:	53                   	push   %ebx
  8008a5:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008a8:	eb 17                	jmp    8008c1 <vprintfmt+0x21>
			if (ch == '\0')
  8008aa:	85 db                	test   %ebx,%ebx
  8008ac:	0f 84 c1 03 00 00    	je     800c73 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008b2:	83 ec 08             	sub    $0x8,%esp
  8008b5:	ff 75 0c             	pushl  0xc(%ebp)
  8008b8:	53                   	push   %ebx
  8008b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008bc:	ff d0                	call   *%eax
  8008be:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8008c4:	8d 50 01             	lea    0x1(%eax),%edx
  8008c7:	89 55 10             	mov    %edx,0x10(%ebp)
  8008ca:	8a 00                	mov    (%eax),%al
  8008cc:	0f b6 d8             	movzbl %al,%ebx
  8008cf:	83 fb 25             	cmp    $0x25,%ebx
  8008d2:	75 d6                	jne    8008aa <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008d4:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008d8:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008df:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008e6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008ed:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8008f7:	8d 50 01             	lea    0x1(%eax),%edx
  8008fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8008fd:	8a 00                	mov    (%eax),%al
  8008ff:	0f b6 d8             	movzbl %al,%ebx
  800902:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800905:	83 f8 5b             	cmp    $0x5b,%eax
  800908:	0f 87 3d 03 00 00    	ja     800c4b <vprintfmt+0x3ab>
  80090e:	8b 04 85 78 23 80 00 	mov    0x802378(,%eax,4),%eax
  800915:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800917:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80091b:	eb d7                	jmp    8008f4 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80091d:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800921:	eb d1                	jmp    8008f4 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800923:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80092a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80092d:	89 d0                	mov    %edx,%eax
  80092f:	c1 e0 02             	shl    $0x2,%eax
  800932:	01 d0                	add    %edx,%eax
  800934:	01 c0                	add    %eax,%eax
  800936:	01 d8                	add    %ebx,%eax
  800938:	83 e8 30             	sub    $0x30,%eax
  80093b:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80093e:	8b 45 10             	mov    0x10(%ebp),%eax
  800941:	8a 00                	mov    (%eax),%al
  800943:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800946:	83 fb 2f             	cmp    $0x2f,%ebx
  800949:	7e 3e                	jle    800989 <vprintfmt+0xe9>
  80094b:	83 fb 39             	cmp    $0x39,%ebx
  80094e:	7f 39                	jg     800989 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800950:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800953:	eb d5                	jmp    80092a <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800955:	8b 45 14             	mov    0x14(%ebp),%eax
  800958:	83 c0 04             	add    $0x4,%eax
  80095b:	89 45 14             	mov    %eax,0x14(%ebp)
  80095e:	8b 45 14             	mov    0x14(%ebp),%eax
  800961:	83 e8 04             	sub    $0x4,%eax
  800964:	8b 00                	mov    (%eax),%eax
  800966:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800969:	eb 1f                	jmp    80098a <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80096b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80096f:	79 83                	jns    8008f4 <vprintfmt+0x54>
				width = 0;
  800971:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800978:	e9 77 ff ff ff       	jmp    8008f4 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80097d:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800984:	e9 6b ff ff ff       	jmp    8008f4 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800989:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80098a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80098e:	0f 89 60 ff ff ff    	jns    8008f4 <vprintfmt+0x54>
				width = precision, precision = -1;
  800994:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800997:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80099a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009a1:	e9 4e ff ff ff       	jmp    8008f4 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009a6:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009a9:	e9 46 ff ff ff       	jmp    8008f4 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b1:	83 c0 04             	add    $0x4,%eax
  8009b4:	89 45 14             	mov    %eax,0x14(%ebp)
  8009b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ba:	83 e8 04             	sub    $0x4,%eax
  8009bd:	8b 00                	mov    (%eax),%eax
  8009bf:	83 ec 08             	sub    $0x8,%esp
  8009c2:	ff 75 0c             	pushl  0xc(%ebp)
  8009c5:	50                   	push   %eax
  8009c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c9:	ff d0                	call   *%eax
  8009cb:	83 c4 10             	add    $0x10,%esp
			break;
  8009ce:	e9 9b 02 00 00       	jmp    800c6e <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d6:	83 c0 04             	add    $0x4,%eax
  8009d9:	89 45 14             	mov    %eax,0x14(%ebp)
  8009dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8009df:	83 e8 04             	sub    $0x4,%eax
  8009e2:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009e4:	85 db                	test   %ebx,%ebx
  8009e6:	79 02                	jns    8009ea <vprintfmt+0x14a>
				err = -err;
  8009e8:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009ea:	83 fb 64             	cmp    $0x64,%ebx
  8009ed:	7f 0b                	jg     8009fa <vprintfmt+0x15a>
  8009ef:	8b 34 9d c0 21 80 00 	mov    0x8021c0(,%ebx,4),%esi
  8009f6:	85 f6                	test   %esi,%esi
  8009f8:	75 19                	jne    800a13 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009fa:	53                   	push   %ebx
  8009fb:	68 65 23 80 00       	push   $0x802365
  800a00:	ff 75 0c             	pushl  0xc(%ebp)
  800a03:	ff 75 08             	pushl  0x8(%ebp)
  800a06:	e8 70 02 00 00       	call   800c7b <printfmt>
  800a0b:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a0e:	e9 5b 02 00 00       	jmp    800c6e <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a13:	56                   	push   %esi
  800a14:	68 6e 23 80 00       	push   $0x80236e
  800a19:	ff 75 0c             	pushl  0xc(%ebp)
  800a1c:	ff 75 08             	pushl  0x8(%ebp)
  800a1f:	e8 57 02 00 00       	call   800c7b <printfmt>
  800a24:	83 c4 10             	add    $0x10,%esp
			break;
  800a27:	e9 42 02 00 00       	jmp    800c6e <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a2c:	8b 45 14             	mov    0x14(%ebp),%eax
  800a2f:	83 c0 04             	add    $0x4,%eax
  800a32:	89 45 14             	mov    %eax,0x14(%ebp)
  800a35:	8b 45 14             	mov    0x14(%ebp),%eax
  800a38:	83 e8 04             	sub    $0x4,%eax
  800a3b:	8b 30                	mov    (%eax),%esi
  800a3d:	85 f6                	test   %esi,%esi
  800a3f:	75 05                	jne    800a46 <vprintfmt+0x1a6>
				p = "(null)";
  800a41:	be 71 23 80 00       	mov    $0x802371,%esi
			if (width > 0 && padc != '-')
  800a46:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a4a:	7e 6d                	jle    800ab9 <vprintfmt+0x219>
  800a4c:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a50:	74 67                	je     800ab9 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a52:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a55:	83 ec 08             	sub    $0x8,%esp
  800a58:	50                   	push   %eax
  800a59:	56                   	push   %esi
  800a5a:	e8 1e 03 00 00       	call   800d7d <strnlen>
  800a5f:	83 c4 10             	add    $0x10,%esp
  800a62:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a65:	eb 16                	jmp    800a7d <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a67:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a6b:	83 ec 08             	sub    $0x8,%esp
  800a6e:	ff 75 0c             	pushl  0xc(%ebp)
  800a71:	50                   	push   %eax
  800a72:	8b 45 08             	mov    0x8(%ebp),%eax
  800a75:	ff d0                	call   *%eax
  800a77:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a7a:	ff 4d e4             	decl   -0x1c(%ebp)
  800a7d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a81:	7f e4                	jg     800a67 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a83:	eb 34                	jmp    800ab9 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a85:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a89:	74 1c                	je     800aa7 <vprintfmt+0x207>
  800a8b:	83 fb 1f             	cmp    $0x1f,%ebx
  800a8e:	7e 05                	jle    800a95 <vprintfmt+0x1f5>
  800a90:	83 fb 7e             	cmp    $0x7e,%ebx
  800a93:	7e 12                	jle    800aa7 <vprintfmt+0x207>
					putch('?', putdat);
  800a95:	83 ec 08             	sub    $0x8,%esp
  800a98:	ff 75 0c             	pushl  0xc(%ebp)
  800a9b:	6a 3f                	push   $0x3f
  800a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa0:	ff d0                	call   *%eax
  800aa2:	83 c4 10             	add    $0x10,%esp
  800aa5:	eb 0f                	jmp    800ab6 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800aa7:	83 ec 08             	sub    $0x8,%esp
  800aaa:	ff 75 0c             	pushl  0xc(%ebp)
  800aad:	53                   	push   %ebx
  800aae:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab1:	ff d0                	call   *%eax
  800ab3:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ab6:	ff 4d e4             	decl   -0x1c(%ebp)
  800ab9:	89 f0                	mov    %esi,%eax
  800abb:	8d 70 01             	lea    0x1(%eax),%esi
  800abe:	8a 00                	mov    (%eax),%al
  800ac0:	0f be d8             	movsbl %al,%ebx
  800ac3:	85 db                	test   %ebx,%ebx
  800ac5:	74 24                	je     800aeb <vprintfmt+0x24b>
  800ac7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800acb:	78 b8                	js     800a85 <vprintfmt+0x1e5>
  800acd:	ff 4d e0             	decl   -0x20(%ebp)
  800ad0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ad4:	79 af                	jns    800a85 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ad6:	eb 13                	jmp    800aeb <vprintfmt+0x24b>
				putch(' ', putdat);
  800ad8:	83 ec 08             	sub    $0x8,%esp
  800adb:	ff 75 0c             	pushl  0xc(%ebp)
  800ade:	6a 20                	push   $0x20
  800ae0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae3:	ff d0                	call   *%eax
  800ae5:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ae8:	ff 4d e4             	decl   -0x1c(%ebp)
  800aeb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aef:	7f e7                	jg     800ad8 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800af1:	e9 78 01 00 00       	jmp    800c6e <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800af6:	83 ec 08             	sub    $0x8,%esp
  800af9:	ff 75 e8             	pushl  -0x18(%ebp)
  800afc:	8d 45 14             	lea    0x14(%ebp),%eax
  800aff:	50                   	push   %eax
  800b00:	e8 3c fd ff ff       	call   800841 <getint>
  800b05:	83 c4 10             	add    $0x10,%esp
  800b08:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b0b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b11:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b14:	85 d2                	test   %edx,%edx
  800b16:	79 23                	jns    800b3b <vprintfmt+0x29b>
				putch('-', putdat);
  800b18:	83 ec 08             	sub    $0x8,%esp
  800b1b:	ff 75 0c             	pushl  0xc(%ebp)
  800b1e:	6a 2d                	push   $0x2d
  800b20:	8b 45 08             	mov    0x8(%ebp),%eax
  800b23:	ff d0                	call   *%eax
  800b25:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b2b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b2e:	f7 d8                	neg    %eax
  800b30:	83 d2 00             	adc    $0x0,%edx
  800b33:	f7 da                	neg    %edx
  800b35:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b38:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b3b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b42:	e9 bc 00 00 00       	jmp    800c03 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b47:	83 ec 08             	sub    $0x8,%esp
  800b4a:	ff 75 e8             	pushl  -0x18(%ebp)
  800b4d:	8d 45 14             	lea    0x14(%ebp),%eax
  800b50:	50                   	push   %eax
  800b51:	e8 84 fc ff ff       	call   8007da <getuint>
  800b56:	83 c4 10             	add    $0x10,%esp
  800b59:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b5c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b5f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b66:	e9 98 00 00 00       	jmp    800c03 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b6b:	83 ec 08             	sub    $0x8,%esp
  800b6e:	ff 75 0c             	pushl  0xc(%ebp)
  800b71:	6a 58                	push   $0x58
  800b73:	8b 45 08             	mov    0x8(%ebp),%eax
  800b76:	ff d0                	call   *%eax
  800b78:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b7b:	83 ec 08             	sub    $0x8,%esp
  800b7e:	ff 75 0c             	pushl  0xc(%ebp)
  800b81:	6a 58                	push   $0x58
  800b83:	8b 45 08             	mov    0x8(%ebp),%eax
  800b86:	ff d0                	call   *%eax
  800b88:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b8b:	83 ec 08             	sub    $0x8,%esp
  800b8e:	ff 75 0c             	pushl  0xc(%ebp)
  800b91:	6a 58                	push   $0x58
  800b93:	8b 45 08             	mov    0x8(%ebp),%eax
  800b96:	ff d0                	call   *%eax
  800b98:	83 c4 10             	add    $0x10,%esp
			break;
  800b9b:	e9 ce 00 00 00       	jmp    800c6e <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800ba0:	83 ec 08             	sub    $0x8,%esp
  800ba3:	ff 75 0c             	pushl  0xc(%ebp)
  800ba6:	6a 30                	push   $0x30
  800ba8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bab:	ff d0                	call   *%eax
  800bad:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800bb0:	83 ec 08             	sub    $0x8,%esp
  800bb3:	ff 75 0c             	pushl  0xc(%ebp)
  800bb6:	6a 78                	push   $0x78
  800bb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbb:	ff d0                	call   *%eax
  800bbd:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bc0:	8b 45 14             	mov    0x14(%ebp),%eax
  800bc3:	83 c0 04             	add    $0x4,%eax
  800bc6:	89 45 14             	mov    %eax,0x14(%ebp)
  800bc9:	8b 45 14             	mov    0x14(%ebp),%eax
  800bcc:	83 e8 04             	sub    $0x4,%eax
  800bcf:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bd1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bd4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bdb:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800be2:	eb 1f                	jmp    800c03 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800be4:	83 ec 08             	sub    $0x8,%esp
  800be7:	ff 75 e8             	pushl  -0x18(%ebp)
  800bea:	8d 45 14             	lea    0x14(%ebp),%eax
  800bed:	50                   	push   %eax
  800bee:	e8 e7 fb ff ff       	call   8007da <getuint>
  800bf3:	83 c4 10             	add    $0x10,%esp
  800bf6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bf9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800bfc:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c03:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c07:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c0a:	83 ec 04             	sub    $0x4,%esp
  800c0d:	52                   	push   %edx
  800c0e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c11:	50                   	push   %eax
  800c12:	ff 75 f4             	pushl  -0xc(%ebp)
  800c15:	ff 75 f0             	pushl  -0x10(%ebp)
  800c18:	ff 75 0c             	pushl  0xc(%ebp)
  800c1b:	ff 75 08             	pushl  0x8(%ebp)
  800c1e:	e8 00 fb ff ff       	call   800723 <printnum>
  800c23:	83 c4 20             	add    $0x20,%esp
			break;
  800c26:	eb 46                	jmp    800c6e <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c28:	83 ec 08             	sub    $0x8,%esp
  800c2b:	ff 75 0c             	pushl  0xc(%ebp)
  800c2e:	53                   	push   %ebx
  800c2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c32:	ff d0                	call   *%eax
  800c34:	83 c4 10             	add    $0x10,%esp
			break;
  800c37:	eb 35                	jmp    800c6e <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c39:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800c40:	eb 2c                	jmp    800c6e <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c42:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800c49:	eb 23                	jmp    800c6e <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c4b:	83 ec 08             	sub    $0x8,%esp
  800c4e:	ff 75 0c             	pushl  0xc(%ebp)
  800c51:	6a 25                	push   $0x25
  800c53:	8b 45 08             	mov    0x8(%ebp),%eax
  800c56:	ff d0                	call   *%eax
  800c58:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c5b:	ff 4d 10             	decl   0x10(%ebp)
  800c5e:	eb 03                	jmp    800c63 <vprintfmt+0x3c3>
  800c60:	ff 4d 10             	decl   0x10(%ebp)
  800c63:	8b 45 10             	mov    0x10(%ebp),%eax
  800c66:	48                   	dec    %eax
  800c67:	8a 00                	mov    (%eax),%al
  800c69:	3c 25                	cmp    $0x25,%al
  800c6b:	75 f3                	jne    800c60 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c6d:	90                   	nop
		}
	}
  800c6e:	e9 35 fc ff ff       	jmp    8008a8 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c73:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c74:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c77:	5b                   	pop    %ebx
  800c78:	5e                   	pop    %esi
  800c79:	5d                   	pop    %ebp
  800c7a:	c3                   	ret    

00800c7b <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c7b:	55                   	push   %ebp
  800c7c:	89 e5                	mov    %esp,%ebp
  800c7e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c81:	8d 45 10             	lea    0x10(%ebp),%eax
  800c84:	83 c0 04             	add    $0x4,%eax
  800c87:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c8a:	8b 45 10             	mov    0x10(%ebp),%eax
  800c8d:	ff 75 f4             	pushl  -0xc(%ebp)
  800c90:	50                   	push   %eax
  800c91:	ff 75 0c             	pushl  0xc(%ebp)
  800c94:	ff 75 08             	pushl  0x8(%ebp)
  800c97:	e8 04 fc ff ff       	call   8008a0 <vprintfmt>
  800c9c:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c9f:	90                   	nop
  800ca0:	c9                   	leave  
  800ca1:	c3                   	ret    

00800ca2 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800ca2:	55                   	push   %ebp
  800ca3:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800ca5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca8:	8b 40 08             	mov    0x8(%eax),%eax
  800cab:	8d 50 01             	lea    0x1(%eax),%edx
  800cae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb1:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800cb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb7:	8b 10                	mov    (%eax),%edx
  800cb9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbc:	8b 40 04             	mov    0x4(%eax),%eax
  800cbf:	39 c2                	cmp    %eax,%edx
  800cc1:	73 12                	jae    800cd5 <sprintputch+0x33>
		*b->buf++ = ch;
  800cc3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc6:	8b 00                	mov    (%eax),%eax
  800cc8:	8d 48 01             	lea    0x1(%eax),%ecx
  800ccb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cce:	89 0a                	mov    %ecx,(%edx)
  800cd0:	8b 55 08             	mov    0x8(%ebp),%edx
  800cd3:	88 10                	mov    %dl,(%eax)
}
  800cd5:	90                   	nop
  800cd6:	5d                   	pop    %ebp
  800cd7:	c3                   	ret    

00800cd8 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cd8:	55                   	push   %ebp
  800cd9:	89 e5                	mov    %esp,%ebp
  800cdb:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cde:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce1:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800ce4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce7:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cea:	8b 45 08             	mov    0x8(%ebp),%eax
  800ced:	01 d0                	add    %edx,%eax
  800cef:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cf2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800cf9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cfd:	74 06                	je     800d05 <vsnprintf+0x2d>
  800cff:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d03:	7f 07                	jg     800d0c <vsnprintf+0x34>
		return -E_INVAL;
  800d05:	b8 03 00 00 00       	mov    $0x3,%eax
  800d0a:	eb 20                	jmp    800d2c <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d0c:	ff 75 14             	pushl  0x14(%ebp)
  800d0f:	ff 75 10             	pushl  0x10(%ebp)
  800d12:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d15:	50                   	push   %eax
  800d16:	68 a2 0c 80 00       	push   $0x800ca2
  800d1b:	e8 80 fb ff ff       	call   8008a0 <vprintfmt>
  800d20:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d23:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d26:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d29:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d2c:	c9                   	leave  
  800d2d:	c3                   	ret    

00800d2e <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d2e:	55                   	push   %ebp
  800d2f:	89 e5                	mov    %esp,%ebp
  800d31:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d34:	8d 45 10             	lea    0x10(%ebp),%eax
  800d37:	83 c0 04             	add    $0x4,%eax
  800d3a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d3d:	8b 45 10             	mov    0x10(%ebp),%eax
  800d40:	ff 75 f4             	pushl  -0xc(%ebp)
  800d43:	50                   	push   %eax
  800d44:	ff 75 0c             	pushl  0xc(%ebp)
  800d47:	ff 75 08             	pushl  0x8(%ebp)
  800d4a:	e8 89 ff ff ff       	call   800cd8 <vsnprintf>
  800d4f:	83 c4 10             	add    $0x10,%esp
  800d52:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d55:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d58:	c9                   	leave  
  800d59:	c3                   	ret    

00800d5a <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d5a:	55                   	push   %ebp
  800d5b:	89 e5                	mov    %esp,%ebp
  800d5d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d60:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d67:	eb 06                	jmp    800d6f <strlen+0x15>
		n++;
  800d69:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d6c:	ff 45 08             	incl   0x8(%ebp)
  800d6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d72:	8a 00                	mov    (%eax),%al
  800d74:	84 c0                	test   %al,%al
  800d76:	75 f1                	jne    800d69 <strlen+0xf>
		n++;
	return n;
  800d78:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d7b:	c9                   	leave  
  800d7c:	c3                   	ret    

00800d7d <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d7d:	55                   	push   %ebp
  800d7e:	89 e5                	mov    %esp,%ebp
  800d80:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d83:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d8a:	eb 09                	jmp    800d95 <strnlen+0x18>
		n++;
  800d8c:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d8f:	ff 45 08             	incl   0x8(%ebp)
  800d92:	ff 4d 0c             	decl   0xc(%ebp)
  800d95:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d99:	74 09                	je     800da4 <strnlen+0x27>
  800d9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9e:	8a 00                	mov    (%eax),%al
  800da0:	84 c0                	test   %al,%al
  800da2:	75 e8                	jne    800d8c <strnlen+0xf>
		n++;
	return n;
  800da4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800da7:	c9                   	leave  
  800da8:	c3                   	ret    

00800da9 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800da9:	55                   	push   %ebp
  800daa:	89 e5                	mov    %esp,%ebp
  800dac:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800daf:	8b 45 08             	mov    0x8(%ebp),%eax
  800db2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800db5:	90                   	nop
  800db6:	8b 45 08             	mov    0x8(%ebp),%eax
  800db9:	8d 50 01             	lea    0x1(%eax),%edx
  800dbc:	89 55 08             	mov    %edx,0x8(%ebp)
  800dbf:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dc2:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dc5:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dc8:	8a 12                	mov    (%edx),%dl
  800dca:	88 10                	mov    %dl,(%eax)
  800dcc:	8a 00                	mov    (%eax),%al
  800dce:	84 c0                	test   %al,%al
  800dd0:	75 e4                	jne    800db6 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800dd2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dd5:	c9                   	leave  
  800dd6:	c3                   	ret    

00800dd7 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800dd7:	55                   	push   %ebp
  800dd8:	89 e5                	mov    %esp,%ebp
  800dda:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800ddd:	8b 45 08             	mov    0x8(%ebp),%eax
  800de0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800de3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dea:	eb 1f                	jmp    800e0b <strncpy+0x34>
		*dst++ = *src;
  800dec:	8b 45 08             	mov    0x8(%ebp),%eax
  800def:	8d 50 01             	lea    0x1(%eax),%edx
  800df2:	89 55 08             	mov    %edx,0x8(%ebp)
  800df5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800df8:	8a 12                	mov    (%edx),%dl
  800dfa:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800dfc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dff:	8a 00                	mov    (%eax),%al
  800e01:	84 c0                	test   %al,%al
  800e03:	74 03                	je     800e08 <strncpy+0x31>
			src++;
  800e05:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e08:	ff 45 fc             	incl   -0x4(%ebp)
  800e0b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e0e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e11:	72 d9                	jb     800dec <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e13:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e16:	c9                   	leave  
  800e17:	c3                   	ret    

00800e18 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e18:	55                   	push   %ebp
  800e19:	89 e5                	mov    %esp,%ebp
  800e1b:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e21:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e24:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e28:	74 30                	je     800e5a <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e2a:	eb 16                	jmp    800e42 <strlcpy+0x2a>
			*dst++ = *src++;
  800e2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2f:	8d 50 01             	lea    0x1(%eax),%edx
  800e32:	89 55 08             	mov    %edx,0x8(%ebp)
  800e35:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e38:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e3b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e3e:	8a 12                	mov    (%edx),%dl
  800e40:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e42:	ff 4d 10             	decl   0x10(%ebp)
  800e45:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e49:	74 09                	je     800e54 <strlcpy+0x3c>
  800e4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4e:	8a 00                	mov    (%eax),%al
  800e50:	84 c0                	test   %al,%al
  800e52:	75 d8                	jne    800e2c <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e54:	8b 45 08             	mov    0x8(%ebp),%eax
  800e57:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e5a:	8b 55 08             	mov    0x8(%ebp),%edx
  800e5d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e60:	29 c2                	sub    %eax,%edx
  800e62:	89 d0                	mov    %edx,%eax
}
  800e64:	c9                   	leave  
  800e65:	c3                   	ret    

00800e66 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e66:	55                   	push   %ebp
  800e67:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e69:	eb 06                	jmp    800e71 <strcmp+0xb>
		p++, q++;
  800e6b:	ff 45 08             	incl   0x8(%ebp)
  800e6e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e71:	8b 45 08             	mov    0x8(%ebp),%eax
  800e74:	8a 00                	mov    (%eax),%al
  800e76:	84 c0                	test   %al,%al
  800e78:	74 0e                	je     800e88 <strcmp+0x22>
  800e7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7d:	8a 10                	mov    (%eax),%dl
  800e7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e82:	8a 00                	mov    (%eax),%al
  800e84:	38 c2                	cmp    %al,%dl
  800e86:	74 e3                	je     800e6b <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e88:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8b:	8a 00                	mov    (%eax),%al
  800e8d:	0f b6 d0             	movzbl %al,%edx
  800e90:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e93:	8a 00                	mov    (%eax),%al
  800e95:	0f b6 c0             	movzbl %al,%eax
  800e98:	29 c2                	sub    %eax,%edx
  800e9a:	89 d0                	mov    %edx,%eax
}
  800e9c:	5d                   	pop    %ebp
  800e9d:	c3                   	ret    

00800e9e <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e9e:	55                   	push   %ebp
  800e9f:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ea1:	eb 09                	jmp    800eac <strncmp+0xe>
		n--, p++, q++;
  800ea3:	ff 4d 10             	decl   0x10(%ebp)
  800ea6:	ff 45 08             	incl   0x8(%ebp)
  800ea9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800eac:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eb0:	74 17                	je     800ec9 <strncmp+0x2b>
  800eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb5:	8a 00                	mov    (%eax),%al
  800eb7:	84 c0                	test   %al,%al
  800eb9:	74 0e                	je     800ec9 <strncmp+0x2b>
  800ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebe:	8a 10                	mov    (%eax),%dl
  800ec0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec3:	8a 00                	mov    (%eax),%al
  800ec5:	38 c2                	cmp    %al,%dl
  800ec7:	74 da                	je     800ea3 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ec9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ecd:	75 07                	jne    800ed6 <strncmp+0x38>
		return 0;
  800ecf:	b8 00 00 00 00       	mov    $0x0,%eax
  800ed4:	eb 14                	jmp    800eea <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ed6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed9:	8a 00                	mov    (%eax),%al
  800edb:	0f b6 d0             	movzbl %al,%edx
  800ede:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee1:	8a 00                	mov    (%eax),%al
  800ee3:	0f b6 c0             	movzbl %al,%eax
  800ee6:	29 c2                	sub    %eax,%edx
  800ee8:	89 d0                	mov    %edx,%eax
}
  800eea:	5d                   	pop    %ebp
  800eeb:	c3                   	ret    

00800eec <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800eec:	55                   	push   %ebp
  800eed:	89 e5                	mov    %esp,%ebp
  800eef:	83 ec 04             	sub    $0x4,%esp
  800ef2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef5:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ef8:	eb 12                	jmp    800f0c <strchr+0x20>
		if (*s == c)
  800efa:	8b 45 08             	mov    0x8(%ebp),%eax
  800efd:	8a 00                	mov    (%eax),%al
  800eff:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f02:	75 05                	jne    800f09 <strchr+0x1d>
			return (char *) s;
  800f04:	8b 45 08             	mov    0x8(%ebp),%eax
  800f07:	eb 11                	jmp    800f1a <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f09:	ff 45 08             	incl   0x8(%ebp)
  800f0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0f:	8a 00                	mov    (%eax),%al
  800f11:	84 c0                	test   %al,%al
  800f13:	75 e5                	jne    800efa <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f15:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f1a:	c9                   	leave  
  800f1b:	c3                   	ret    

00800f1c <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f1c:	55                   	push   %ebp
  800f1d:	89 e5                	mov    %esp,%ebp
  800f1f:	83 ec 04             	sub    $0x4,%esp
  800f22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f25:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f28:	eb 0d                	jmp    800f37 <strfind+0x1b>
		if (*s == c)
  800f2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2d:	8a 00                	mov    (%eax),%al
  800f2f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f32:	74 0e                	je     800f42 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f34:	ff 45 08             	incl   0x8(%ebp)
  800f37:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3a:	8a 00                	mov    (%eax),%al
  800f3c:	84 c0                	test   %al,%al
  800f3e:	75 ea                	jne    800f2a <strfind+0xe>
  800f40:	eb 01                	jmp    800f43 <strfind+0x27>
		if (*s == c)
			break;
  800f42:	90                   	nop
	return (char *) s;
  800f43:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f46:	c9                   	leave  
  800f47:	c3                   	ret    

00800f48 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f48:	55                   	push   %ebp
  800f49:	89 e5                	mov    %esp,%ebp
  800f4b:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f51:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f54:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f58:	76 63                	jbe    800fbd <memset+0x75>
		uint64 data_block = c;
  800f5a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5d:	99                   	cltd   
  800f5e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f61:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f64:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f67:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f6a:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f6e:	c1 e0 08             	shl    $0x8,%eax
  800f71:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f74:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f7a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f7d:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f81:	c1 e0 10             	shl    $0x10,%eax
  800f84:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f87:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f8d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f90:	89 c2                	mov    %eax,%edx
  800f92:	b8 00 00 00 00       	mov    $0x0,%eax
  800f97:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f9a:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f9d:	eb 18                	jmp    800fb7 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f9f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fa2:	8d 41 08             	lea    0x8(%ecx),%eax
  800fa5:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fa8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fae:	89 01                	mov    %eax,(%ecx)
  800fb0:	89 51 04             	mov    %edx,0x4(%ecx)
  800fb3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fb7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fbb:	77 e2                	ja     800f9f <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fbd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fc1:	74 23                	je     800fe6 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fc3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fc6:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fc9:	eb 0e                	jmp    800fd9 <memset+0x91>
			*p8++ = (uint8)c;
  800fcb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fce:	8d 50 01             	lea    0x1(%eax),%edx
  800fd1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fd4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fd7:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fd9:	8b 45 10             	mov    0x10(%ebp),%eax
  800fdc:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fdf:	89 55 10             	mov    %edx,0x10(%ebp)
  800fe2:	85 c0                	test   %eax,%eax
  800fe4:	75 e5                	jne    800fcb <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fe6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fe9:	c9                   	leave  
  800fea:	c3                   	ret    

00800feb <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800feb:	55                   	push   %ebp
  800fec:	89 e5                	mov    %esp,%ebp
  800fee:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800ff1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800ff7:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800ffd:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801001:	76 24                	jbe    801027 <memcpy+0x3c>
		while(n >= 8){
  801003:	eb 1c                	jmp    801021 <memcpy+0x36>
			*d64 = *s64;
  801005:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801008:	8b 50 04             	mov    0x4(%eax),%edx
  80100b:	8b 00                	mov    (%eax),%eax
  80100d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801010:	89 01                	mov    %eax,(%ecx)
  801012:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801015:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801019:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80101d:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801021:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801025:	77 de                	ja     801005 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801027:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80102b:	74 31                	je     80105e <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80102d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801030:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801033:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801036:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801039:	eb 16                	jmp    801051 <memcpy+0x66>
			*d8++ = *s8++;
  80103b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80103e:	8d 50 01             	lea    0x1(%eax),%edx
  801041:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801044:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801047:	8d 4a 01             	lea    0x1(%edx),%ecx
  80104a:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80104d:	8a 12                	mov    (%edx),%dl
  80104f:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801051:	8b 45 10             	mov    0x10(%ebp),%eax
  801054:	8d 50 ff             	lea    -0x1(%eax),%edx
  801057:	89 55 10             	mov    %edx,0x10(%ebp)
  80105a:	85 c0                	test   %eax,%eax
  80105c:	75 dd                	jne    80103b <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80105e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801061:	c9                   	leave  
  801062:	c3                   	ret    

00801063 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801063:	55                   	push   %ebp
  801064:	89 e5                	mov    %esp,%ebp
  801066:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801069:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80106f:	8b 45 08             	mov    0x8(%ebp),%eax
  801072:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801075:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801078:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80107b:	73 50                	jae    8010cd <memmove+0x6a>
  80107d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801080:	8b 45 10             	mov    0x10(%ebp),%eax
  801083:	01 d0                	add    %edx,%eax
  801085:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801088:	76 43                	jbe    8010cd <memmove+0x6a>
		s += n;
  80108a:	8b 45 10             	mov    0x10(%ebp),%eax
  80108d:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801090:	8b 45 10             	mov    0x10(%ebp),%eax
  801093:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801096:	eb 10                	jmp    8010a8 <memmove+0x45>
			*--d = *--s;
  801098:	ff 4d f8             	decl   -0x8(%ebp)
  80109b:	ff 4d fc             	decl   -0x4(%ebp)
  80109e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a1:	8a 10                	mov    (%eax),%dl
  8010a3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010a6:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ab:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010ae:	89 55 10             	mov    %edx,0x10(%ebp)
  8010b1:	85 c0                	test   %eax,%eax
  8010b3:	75 e3                	jne    801098 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010b5:	eb 23                	jmp    8010da <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010b7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ba:	8d 50 01             	lea    0x1(%eax),%edx
  8010bd:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010c0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010c3:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010c6:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010c9:	8a 12                	mov    (%edx),%dl
  8010cb:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010d3:	89 55 10             	mov    %edx,0x10(%ebp)
  8010d6:	85 c0                	test   %eax,%eax
  8010d8:	75 dd                	jne    8010b7 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010da:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010dd:	c9                   	leave  
  8010de:	c3                   	ret    

008010df <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010df:	55                   	push   %ebp
  8010e0:	89 e5                	mov    %esp,%ebp
  8010e2:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ee:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010f1:	eb 2a                	jmp    80111d <memcmp+0x3e>
		if (*s1 != *s2)
  8010f3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010f6:	8a 10                	mov    (%eax),%dl
  8010f8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010fb:	8a 00                	mov    (%eax),%al
  8010fd:	38 c2                	cmp    %al,%dl
  8010ff:	74 16                	je     801117 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801101:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801104:	8a 00                	mov    (%eax),%al
  801106:	0f b6 d0             	movzbl %al,%edx
  801109:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80110c:	8a 00                	mov    (%eax),%al
  80110e:	0f b6 c0             	movzbl %al,%eax
  801111:	29 c2                	sub    %eax,%edx
  801113:	89 d0                	mov    %edx,%eax
  801115:	eb 18                	jmp    80112f <memcmp+0x50>
		s1++, s2++;
  801117:	ff 45 fc             	incl   -0x4(%ebp)
  80111a:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80111d:	8b 45 10             	mov    0x10(%ebp),%eax
  801120:	8d 50 ff             	lea    -0x1(%eax),%edx
  801123:	89 55 10             	mov    %edx,0x10(%ebp)
  801126:	85 c0                	test   %eax,%eax
  801128:	75 c9                	jne    8010f3 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80112a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80112f:	c9                   	leave  
  801130:	c3                   	ret    

00801131 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801131:	55                   	push   %ebp
  801132:	89 e5                	mov    %esp,%ebp
  801134:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801137:	8b 55 08             	mov    0x8(%ebp),%edx
  80113a:	8b 45 10             	mov    0x10(%ebp),%eax
  80113d:	01 d0                	add    %edx,%eax
  80113f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801142:	eb 15                	jmp    801159 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801144:	8b 45 08             	mov    0x8(%ebp),%eax
  801147:	8a 00                	mov    (%eax),%al
  801149:	0f b6 d0             	movzbl %al,%edx
  80114c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80114f:	0f b6 c0             	movzbl %al,%eax
  801152:	39 c2                	cmp    %eax,%edx
  801154:	74 0d                	je     801163 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801156:	ff 45 08             	incl   0x8(%ebp)
  801159:	8b 45 08             	mov    0x8(%ebp),%eax
  80115c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80115f:	72 e3                	jb     801144 <memfind+0x13>
  801161:	eb 01                	jmp    801164 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801163:	90                   	nop
	return (void *) s;
  801164:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801167:	c9                   	leave  
  801168:	c3                   	ret    

00801169 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801169:	55                   	push   %ebp
  80116a:	89 e5                	mov    %esp,%ebp
  80116c:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80116f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801176:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80117d:	eb 03                	jmp    801182 <strtol+0x19>
		s++;
  80117f:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801182:	8b 45 08             	mov    0x8(%ebp),%eax
  801185:	8a 00                	mov    (%eax),%al
  801187:	3c 20                	cmp    $0x20,%al
  801189:	74 f4                	je     80117f <strtol+0x16>
  80118b:	8b 45 08             	mov    0x8(%ebp),%eax
  80118e:	8a 00                	mov    (%eax),%al
  801190:	3c 09                	cmp    $0x9,%al
  801192:	74 eb                	je     80117f <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801194:	8b 45 08             	mov    0x8(%ebp),%eax
  801197:	8a 00                	mov    (%eax),%al
  801199:	3c 2b                	cmp    $0x2b,%al
  80119b:	75 05                	jne    8011a2 <strtol+0x39>
		s++;
  80119d:	ff 45 08             	incl   0x8(%ebp)
  8011a0:	eb 13                	jmp    8011b5 <strtol+0x4c>
	else if (*s == '-')
  8011a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a5:	8a 00                	mov    (%eax),%al
  8011a7:	3c 2d                	cmp    $0x2d,%al
  8011a9:	75 0a                	jne    8011b5 <strtol+0x4c>
		s++, neg = 1;
  8011ab:	ff 45 08             	incl   0x8(%ebp)
  8011ae:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011b5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011b9:	74 06                	je     8011c1 <strtol+0x58>
  8011bb:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011bf:	75 20                	jne    8011e1 <strtol+0x78>
  8011c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c4:	8a 00                	mov    (%eax),%al
  8011c6:	3c 30                	cmp    $0x30,%al
  8011c8:	75 17                	jne    8011e1 <strtol+0x78>
  8011ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cd:	40                   	inc    %eax
  8011ce:	8a 00                	mov    (%eax),%al
  8011d0:	3c 78                	cmp    $0x78,%al
  8011d2:	75 0d                	jne    8011e1 <strtol+0x78>
		s += 2, base = 16;
  8011d4:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011d8:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011df:	eb 28                	jmp    801209 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011e1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011e5:	75 15                	jne    8011fc <strtol+0x93>
  8011e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ea:	8a 00                	mov    (%eax),%al
  8011ec:	3c 30                	cmp    $0x30,%al
  8011ee:	75 0c                	jne    8011fc <strtol+0x93>
		s++, base = 8;
  8011f0:	ff 45 08             	incl   0x8(%ebp)
  8011f3:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011fa:	eb 0d                	jmp    801209 <strtol+0xa0>
	else if (base == 0)
  8011fc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801200:	75 07                	jne    801209 <strtol+0xa0>
		base = 10;
  801202:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801209:	8b 45 08             	mov    0x8(%ebp),%eax
  80120c:	8a 00                	mov    (%eax),%al
  80120e:	3c 2f                	cmp    $0x2f,%al
  801210:	7e 19                	jle    80122b <strtol+0xc2>
  801212:	8b 45 08             	mov    0x8(%ebp),%eax
  801215:	8a 00                	mov    (%eax),%al
  801217:	3c 39                	cmp    $0x39,%al
  801219:	7f 10                	jg     80122b <strtol+0xc2>
			dig = *s - '0';
  80121b:	8b 45 08             	mov    0x8(%ebp),%eax
  80121e:	8a 00                	mov    (%eax),%al
  801220:	0f be c0             	movsbl %al,%eax
  801223:	83 e8 30             	sub    $0x30,%eax
  801226:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801229:	eb 42                	jmp    80126d <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80122b:	8b 45 08             	mov    0x8(%ebp),%eax
  80122e:	8a 00                	mov    (%eax),%al
  801230:	3c 60                	cmp    $0x60,%al
  801232:	7e 19                	jle    80124d <strtol+0xe4>
  801234:	8b 45 08             	mov    0x8(%ebp),%eax
  801237:	8a 00                	mov    (%eax),%al
  801239:	3c 7a                	cmp    $0x7a,%al
  80123b:	7f 10                	jg     80124d <strtol+0xe4>
			dig = *s - 'a' + 10;
  80123d:	8b 45 08             	mov    0x8(%ebp),%eax
  801240:	8a 00                	mov    (%eax),%al
  801242:	0f be c0             	movsbl %al,%eax
  801245:	83 e8 57             	sub    $0x57,%eax
  801248:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80124b:	eb 20                	jmp    80126d <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80124d:	8b 45 08             	mov    0x8(%ebp),%eax
  801250:	8a 00                	mov    (%eax),%al
  801252:	3c 40                	cmp    $0x40,%al
  801254:	7e 39                	jle    80128f <strtol+0x126>
  801256:	8b 45 08             	mov    0x8(%ebp),%eax
  801259:	8a 00                	mov    (%eax),%al
  80125b:	3c 5a                	cmp    $0x5a,%al
  80125d:	7f 30                	jg     80128f <strtol+0x126>
			dig = *s - 'A' + 10;
  80125f:	8b 45 08             	mov    0x8(%ebp),%eax
  801262:	8a 00                	mov    (%eax),%al
  801264:	0f be c0             	movsbl %al,%eax
  801267:	83 e8 37             	sub    $0x37,%eax
  80126a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80126d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801270:	3b 45 10             	cmp    0x10(%ebp),%eax
  801273:	7d 19                	jge    80128e <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801275:	ff 45 08             	incl   0x8(%ebp)
  801278:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80127b:	0f af 45 10          	imul   0x10(%ebp),%eax
  80127f:	89 c2                	mov    %eax,%edx
  801281:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801284:	01 d0                	add    %edx,%eax
  801286:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801289:	e9 7b ff ff ff       	jmp    801209 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80128e:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80128f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801293:	74 08                	je     80129d <strtol+0x134>
		*endptr = (char *) s;
  801295:	8b 45 0c             	mov    0xc(%ebp),%eax
  801298:	8b 55 08             	mov    0x8(%ebp),%edx
  80129b:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80129d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012a1:	74 07                	je     8012aa <strtol+0x141>
  8012a3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a6:	f7 d8                	neg    %eax
  8012a8:	eb 03                	jmp    8012ad <strtol+0x144>
  8012aa:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012ad:	c9                   	leave  
  8012ae:	c3                   	ret    

008012af <ltostr>:

void
ltostr(long value, char *str)
{
  8012af:	55                   	push   %ebp
  8012b0:	89 e5                	mov    %esp,%ebp
  8012b2:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012b5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012bc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012c3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012c7:	79 13                	jns    8012dc <ltostr+0x2d>
	{
		neg = 1;
  8012c9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d3:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012d6:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012d9:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012df:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012e4:	99                   	cltd   
  8012e5:	f7 f9                	idiv   %ecx
  8012e7:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012ea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ed:	8d 50 01             	lea    0x1(%eax),%edx
  8012f0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012f3:	89 c2                	mov    %eax,%edx
  8012f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f8:	01 d0                	add    %edx,%eax
  8012fa:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012fd:	83 c2 30             	add    $0x30,%edx
  801300:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801302:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801305:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80130a:	f7 e9                	imul   %ecx
  80130c:	c1 fa 02             	sar    $0x2,%edx
  80130f:	89 c8                	mov    %ecx,%eax
  801311:	c1 f8 1f             	sar    $0x1f,%eax
  801314:	29 c2                	sub    %eax,%edx
  801316:	89 d0                	mov    %edx,%eax
  801318:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80131b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80131f:	75 bb                	jne    8012dc <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801321:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801328:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80132b:	48                   	dec    %eax
  80132c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80132f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801333:	74 3d                	je     801372 <ltostr+0xc3>
		start = 1 ;
  801335:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80133c:	eb 34                	jmp    801372 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80133e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801341:	8b 45 0c             	mov    0xc(%ebp),%eax
  801344:	01 d0                	add    %edx,%eax
  801346:	8a 00                	mov    (%eax),%al
  801348:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80134b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80134e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801351:	01 c2                	add    %eax,%edx
  801353:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801356:	8b 45 0c             	mov    0xc(%ebp),%eax
  801359:	01 c8                	add    %ecx,%eax
  80135b:	8a 00                	mov    (%eax),%al
  80135d:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80135f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801362:	8b 45 0c             	mov    0xc(%ebp),%eax
  801365:	01 c2                	add    %eax,%edx
  801367:	8a 45 eb             	mov    -0x15(%ebp),%al
  80136a:	88 02                	mov    %al,(%edx)
		start++ ;
  80136c:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80136f:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801372:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801375:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801378:	7c c4                	jl     80133e <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80137a:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80137d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801380:	01 d0                	add    %edx,%eax
  801382:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801385:	90                   	nop
  801386:	c9                   	leave  
  801387:	c3                   	ret    

00801388 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801388:	55                   	push   %ebp
  801389:	89 e5                	mov    %esp,%ebp
  80138b:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80138e:	ff 75 08             	pushl  0x8(%ebp)
  801391:	e8 c4 f9 ff ff       	call   800d5a <strlen>
  801396:	83 c4 04             	add    $0x4,%esp
  801399:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80139c:	ff 75 0c             	pushl  0xc(%ebp)
  80139f:	e8 b6 f9 ff ff       	call   800d5a <strlen>
  8013a4:	83 c4 04             	add    $0x4,%esp
  8013a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013aa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013b1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013b8:	eb 17                	jmp    8013d1 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013ba:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8013c0:	01 c2                	add    %eax,%edx
  8013c2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c8:	01 c8                	add    %ecx,%eax
  8013ca:	8a 00                	mov    (%eax),%al
  8013cc:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013ce:	ff 45 fc             	incl   -0x4(%ebp)
  8013d1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013d4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013d7:	7c e1                	jl     8013ba <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013d9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013e0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013e7:	eb 1f                	jmp    801408 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013ec:	8d 50 01             	lea    0x1(%eax),%edx
  8013ef:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013f2:	89 c2                	mov    %eax,%edx
  8013f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f7:	01 c2                	add    %eax,%edx
  8013f9:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ff:	01 c8                	add    %ecx,%eax
  801401:	8a 00                	mov    (%eax),%al
  801403:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801405:	ff 45 f8             	incl   -0x8(%ebp)
  801408:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80140b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80140e:	7c d9                	jl     8013e9 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801410:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801413:	8b 45 10             	mov    0x10(%ebp),%eax
  801416:	01 d0                	add    %edx,%eax
  801418:	c6 00 00             	movb   $0x0,(%eax)
}
  80141b:	90                   	nop
  80141c:	c9                   	leave  
  80141d:	c3                   	ret    

0080141e <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80141e:	55                   	push   %ebp
  80141f:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801421:	8b 45 14             	mov    0x14(%ebp),%eax
  801424:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80142a:	8b 45 14             	mov    0x14(%ebp),%eax
  80142d:	8b 00                	mov    (%eax),%eax
  80142f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801436:	8b 45 10             	mov    0x10(%ebp),%eax
  801439:	01 d0                	add    %edx,%eax
  80143b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801441:	eb 0c                	jmp    80144f <strsplit+0x31>
			*string++ = 0;
  801443:	8b 45 08             	mov    0x8(%ebp),%eax
  801446:	8d 50 01             	lea    0x1(%eax),%edx
  801449:	89 55 08             	mov    %edx,0x8(%ebp)
  80144c:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80144f:	8b 45 08             	mov    0x8(%ebp),%eax
  801452:	8a 00                	mov    (%eax),%al
  801454:	84 c0                	test   %al,%al
  801456:	74 18                	je     801470 <strsplit+0x52>
  801458:	8b 45 08             	mov    0x8(%ebp),%eax
  80145b:	8a 00                	mov    (%eax),%al
  80145d:	0f be c0             	movsbl %al,%eax
  801460:	50                   	push   %eax
  801461:	ff 75 0c             	pushl  0xc(%ebp)
  801464:	e8 83 fa ff ff       	call   800eec <strchr>
  801469:	83 c4 08             	add    $0x8,%esp
  80146c:	85 c0                	test   %eax,%eax
  80146e:	75 d3                	jne    801443 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801470:	8b 45 08             	mov    0x8(%ebp),%eax
  801473:	8a 00                	mov    (%eax),%al
  801475:	84 c0                	test   %al,%al
  801477:	74 5a                	je     8014d3 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801479:	8b 45 14             	mov    0x14(%ebp),%eax
  80147c:	8b 00                	mov    (%eax),%eax
  80147e:	83 f8 0f             	cmp    $0xf,%eax
  801481:	75 07                	jne    80148a <strsplit+0x6c>
		{
			return 0;
  801483:	b8 00 00 00 00       	mov    $0x0,%eax
  801488:	eb 66                	jmp    8014f0 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80148a:	8b 45 14             	mov    0x14(%ebp),%eax
  80148d:	8b 00                	mov    (%eax),%eax
  80148f:	8d 48 01             	lea    0x1(%eax),%ecx
  801492:	8b 55 14             	mov    0x14(%ebp),%edx
  801495:	89 0a                	mov    %ecx,(%edx)
  801497:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80149e:	8b 45 10             	mov    0x10(%ebp),%eax
  8014a1:	01 c2                	add    %eax,%edx
  8014a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a6:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014a8:	eb 03                	jmp    8014ad <strsplit+0x8f>
			string++;
  8014aa:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b0:	8a 00                	mov    (%eax),%al
  8014b2:	84 c0                	test   %al,%al
  8014b4:	74 8b                	je     801441 <strsplit+0x23>
  8014b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b9:	8a 00                	mov    (%eax),%al
  8014bb:	0f be c0             	movsbl %al,%eax
  8014be:	50                   	push   %eax
  8014bf:	ff 75 0c             	pushl  0xc(%ebp)
  8014c2:	e8 25 fa ff ff       	call   800eec <strchr>
  8014c7:	83 c4 08             	add    $0x8,%esp
  8014ca:	85 c0                	test   %eax,%eax
  8014cc:	74 dc                	je     8014aa <strsplit+0x8c>
			string++;
	}
  8014ce:	e9 6e ff ff ff       	jmp    801441 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014d3:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8014d7:	8b 00                	mov    (%eax),%eax
  8014d9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8014e3:	01 d0                	add    %edx,%eax
  8014e5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014eb:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014f0:	c9                   	leave  
  8014f1:	c3                   	ret    

008014f2 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014f2:	55                   	push   %ebp
  8014f3:	89 e5                	mov    %esp,%ebp
  8014f5:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014fe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801505:	eb 4a                	jmp    801551 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801507:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80150a:	8b 45 08             	mov    0x8(%ebp),%eax
  80150d:	01 c2                	add    %eax,%edx
  80150f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801512:	8b 45 0c             	mov    0xc(%ebp),%eax
  801515:	01 c8                	add    %ecx,%eax
  801517:	8a 00                	mov    (%eax),%al
  801519:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80151b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80151e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801521:	01 d0                	add    %edx,%eax
  801523:	8a 00                	mov    (%eax),%al
  801525:	3c 40                	cmp    $0x40,%al
  801527:	7e 25                	jle    80154e <str2lower+0x5c>
  801529:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80152c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152f:	01 d0                	add    %edx,%eax
  801531:	8a 00                	mov    (%eax),%al
  801533:	3c 5a                	cmp    $0x5a,%al
  801535:	7f 17                	jg     80154e <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801537:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80153a:	8b 45 08             	mov    0x8(%ebp),%eax
  80153d:	01 d0                	add    %edx,%eax
  80153f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801542:	8b 55 08             	mov    0x8(%ebp),%edx
  801545:	01 ca                	add    %ecx,%edx
  801547:	8a 12                	mov    (%edx),%dl
  801549:	83 c2 20             	add    $0x20,%edx
  80154c:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80154e:	ff 45 fc             	incl   -0x4(%ebp)
  801551:	ff 75 0c             	pushl  0xc(%ebp)
  801554:	e8 01 f8 ff ff       	call   800d5a <strlen>
  801559:	83 c4 04             	add    $0x4,%esp
  80155c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80155f:	7f a6                	jg     801507 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801561:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801564:	c9                   	leave  
  801565:	c3                   	ret    

00801566 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801566:	55                   	push   %ebp
  801567:	89 e5                	mov    %esp,%ebp
  801569:	57                   	push   %edi
  80156a:	56                   	push   %esi
  80156b:	53                   	push   %ebx
  80156c:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80156f:	8b 45 08             	mov    0x8(%ebp),%eax
  801572:	8b 55 0c             	mov    0xc(%ebp),%edx
  801575:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801578:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80157b:	8b 7d 18             	mov    0x18(%ebp),%edi
  80157e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801581:	cd 30                	int    $0x30
  801583:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801586:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801589:	83 c4 10             	add    $0x10,%esp
  80158c:	5b                   	pop    %ebx
  80158d:	5e                   	pop    %esi
  80158e:	5f                   	pop    %edi
  80158f:	5d                   	pop    %ebp
  801590:	c3                   	ret    

00801591 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801591:	55                   	push   %ebp
  801592:	89 e5                	mov    %esp,%ebp
  801594:	83 ec 04             	sub    $0x4,%esp
  801597:	8b 45 10             	mov    0x10(%ebp),%eax
  80159a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80159d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8015a0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8015a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a7:	6a 00                	push   $0x0
  8015a9:	51                   	push   %ecx
  8015aa:	52                   	push   %edx
  8015ab:	ff 75 0c             	pushl  0xc(%ebp)
  8015ae:	50                   	push   %eax
  8015af:	6a 00                	push   $0x0
  8015b1:	e8 b0 ff ff ff       	call   801566 <syscall>
  8015b6:	83 c4 18             	add    $0x18,%esp
}
  8015b9:	90                   	nop
  8015ba:	c9                   	leave  
  8015bb:	c3                   	ret    

008015bc <sys_cgetc>:

int
sys_cgetc(void)
{
  8015bc:	55                   	push   %ebp
  8015bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015bf:	6a 00                	push   $0x0
  8015c1:	6a 00                	push   $0x0
  8015c3:	6a 00                	push   $0x0
  8015c5:	6a 00                	push   $0x0
  8015c7:	6a 00                	push   $0x0
  8015c9:	6a 02                	push   $0x2
  8015cb:	e8 96 ff ff ff       	call   801566 <syscall>
  8015d0:	83 c4 18             	add    $0x18,%esp
}
  8015d3:	c9                   	leave  
  8015d4:	c3                   	ret    

008015d5 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015d5:	55                   	push   %ebp
  8015d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015d8:	6a 00                	push   $0x0
  8015da:	6a 00                	push   $0x0
  8015dc:	6a 00                	push   $0x0
  8015de:	6a 00                	push   $0x0
  8015e0:	6a 00                	push   $0x0
  8015e2:	6a 03                	push   $0x3
  8015e4:	e8 7d ff ff ff       	call   801566 <syscall>
  8015e9:	83 c4 18             	add    $0x18,%esp
}
  8015ec:	90                   	nop
  8015ed:	c9                   	leave  
  8015ee:	c3                   	ret    

008015ef <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015ef:	55                   	push   %ebp
  8015f0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015f2:	6a 00                	push   $0x0
  8015f4:	6a 00                	push   $0x0
  8015f6:	6a 00                	push   $0x0
  8015f8:	6a 00                	push   $0x0
  8015fa:	6a 00                	push   $0x0
  8015fc:	6a 04                	push   $0x4
  8015fe:	e8 63 ff ff ff       	call   801566 <syscall>
  801603:	83 c4 18             	add    $0x18,%esp
}
  801606:	90                   	nop
  801607:	c9                   	leave  
  801608:	c3                   	ret    

00801609 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801609:	55                   	push   %ebp
  80160a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80160c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80160f:	8b 45 08             	mov    0x8(%ebp),%eax
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	6a 00                	push   $0x0
  801618:	52                   	push   %edx
  801619:	50                   	push   %eax
  80161a:	6a 08                	push   $0x8
  80161c:	e8 45 ff ff ff       	call   801566 <syscall>
  801621:	83 c4 18             	add    $0x18,%esp
}
  801624:	c9                   	leave  
  801625:	c3                   	ret    

00801626 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801626:	55                   	push   %ebp
  801627:	89 e5                	mov    %esp,%ebp
  801629:	56                   	push   %esi
  80162a:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80162b:	8b 75 18             	mov    0x18(%ebp),%esi
  80162e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801631:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801634:	8b 55 0c             	mov    0xc(%ebp),%edx
  801637:	8b 45 08             	mov    0x8(%ebp),%eax
  80163a:	56                   	push   %esi
  80163b:	53                   	push   %ebx
  80163c:	51                   	push   %ecx
  80163d:	52                   	push   %edx
  80163e:	50                   	push   %eax
  80163f:	6a 09                	push   $0x9
  801641:	e8 20 ff ff ff       	call   801566 <syscall>
  801646:	83 c4 18             	add    $0x18,%esp
}
  801649:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80164c:	5b                   	pop    %ebx
  80164d:	5e                   	pop    %esi
  80164e:	5d                   	pop    %ebp
  80164f:	c3                   	ret    

00801650 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801650:	55                   	push   %ebp
  801651:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801653:	6a 00                	push   $0x0
  801655:	6a 00                	push   $0x0
  801657:	6a 00                	push   $0x0
  801659:	6a 00                	push   $0x0
  80165b:	ff 75 08             	pushl  0x8(%ebp)
  80165e:	6a 0a                	push   $0xa
  801660:	e8 01 ff ff ff       	call   801566 <syscall>
  801665:	83 c4 18             	add    $0x18,%esp
}
  801668:	c9                   	leave  
  801669:	c3                   	ret    

0080166a <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80166a:	55                   	push   %ebp
  80166b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80166d:	6a 00                	push   $0x0
  80166f:	6a 00                	push   $0x0
  801671:	6a 00                	push   $0x0
  801673:	ff 75 0c             	pushl  0xc(%ebp)
  801676:	ff 75 08             	pushl  0x8(%ebp)
  801679:	6a 0b                	push   $0xb
  80167b:	e8 e6 fe ff ff       	call   801566 <syscall>
  801680:	83 c4 18             	add    $0x18,%esp
}
  801683:	c9                   	leave  
  801684:	c3                   	ret    

00801685 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801685:	55                   	push   %ebp
  801686:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	6a 00                	push   $0x0
  801692:	6a 0c                	push   $0xc
  801694:	e8 cd fe ff ff       	call   801566 <syscall>
  801699:	83 c4 18             	add    $0x18,%esp
}
  80169c:	c9                   	leave  
  80169d:	c3                   	ret    

0080169e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80169e:	55                   	push   %ebp
  80169f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 0d                	push   $0xd
  8016ad:	e8 b4 fe ff ff       	call   801566 <syscall>
  8016b2:	83 c4 18             	add    $0x18,%esp
}
  8016b5:	c9                   	leave  
  8016b6:	c3                   	ret    

008016b7 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8016b7:	55                   	push   %ebp
  8016b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8016ba:	6a 00                	push   $0x0
  8016bc:	6a 00                	push   $0x0
  8016be:	6a 00                	push   $0x0
  8016c0:	6a 00                	push   $0x0
  8016c2:	6a 00                	push   $0x0
  8016c4:	6a 0e                	push   $0xe
  8016c6:	e8 9b fe ff ff       	call   801566 <syscall>
  8016cb:	83 c4 18             	add    $0x18,%esp
}
  8016ce:	c9                   	leave  
  8016cf:	c3                   	ret    

008016d0 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016d0:	55                   	push   %ebp
  8016d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016d3:	6a 00                	push   $0x0
  8016d5:	6a 00                	push   $0x0
  8016d7:	6a 00                	push   $0x0
  8016d9:	6a 00                	push   $0x0
  8016db:	6a 00                	push   $0x0
  8016dd:	6a 0f                	push   $0xf
  8016df:	e8 82 fe ff ff       	call   801566 <syscall>
  8016e4:	83 c4 18             	add    $0x18,%esp
}
  8016e7:	c9                   	leave  
  8016e8:	c3                   	ret    

008016e9 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016e9:	55                   	push   %ebp
  8016ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016ec:	6a 00                	push   $0x0
  8016ee:	6a 00                	push   $0x0
  8016f0:	6a 00                	push   $0x0
  8016f2:	6a 00                	push   $0x0
  8016f4:	ff 75 08             	pushl  0x8(%ebp)
  8016f7:	6a 10                	push   $0x10
  8016f9:	e8 68 fe ff ff       	call   801566 <syscall>
  8016fe:	83 c4 18             	add    $0x18,%esp
}
  801701:	c9                   	leave  
  801702:	c3                   	ret    

00801703 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801703:	55                   	push   %ebp
  801704:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801706:	6a 00                	push   $0x0
  801708:	6a 00                	push   $0x0
  80170a:	6a 00                	push   $0x0
  80170c:	6a 00                	push   $0x0
  80170e:	6a 00                	push   $0x0
  801710:	6a 11                	push   $0x11
  801712:	e8 4f fe ff ff       	call   801566 <syscall>
  801717:	83 c4 18             	add    $0x18,%esp
}
  80171a:	90                   	nop
  80171b:	c9                   	leave  
  80171c:	c3                   	ret    

0080171d <sys_cputc>:

void
sys_cputc(const char c)
{
  80171d:	55                   	push   %ebp
  80171e:	89 e5                	mov    %esp,%ebp
  801720:	83 ec 04             	sub    $0x4,%esp
  801723:	8b 45 08             	mov    0x8(%ebp),%eax
  801726:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801729:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80172d:	6a 00                	push   $0x0
  80172f:	6a 00                	push   $0x0
  801731:	6a 00                	push   $0x0
  801733:	6a 00                	push   $0x0
  801735:	50                   	push   %eax
  801736:	6a 01                	push   $0x1
  801738:	e8 29 fe ff ff       	call   801566 <syscall>
  80173d:	83 c4 18             	add    $0x18,%esp
}
  801740:	90                   	nop
  801741:	c9                   	leave  
  801742:	c3                   	ret    

00801743 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801743:	55                   	push   %ebp
  801744:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801746:	6a 00                	push   $0x0
  801748:	6a 00                	push   $0x0
  80174a:	6a 00                	push   $0x0
  80174c:	6a 00                	push   $0x0
  80174e:	6a 00                	push   $0x0
  801750:	6a 14                	push   $0x14
  801752:	e8 0f fe ff ff       	call   801566 <syscall>
  801757:	83 c4 18             	add    $0x18,%esp
}
  80175a:	90                   	nop
  80175b:	c9                   	leave  
  80175c:	c3                   	ret    

0080175d <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80175d:	55                   	push   %ebp
  80175e:	89 e5                	mov    %esp,%ebp
  801760:	83 ec 04             	sub    $0x4,%esp
  801763:	8b 45 10             	mov    0x10(%ebp),%eax
  801766:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801769:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80176c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801770:	8b 45 08             	mov    0x8(%ebp),%eax
  801773:	6a 00                	push   $0x0
  801775:	51                   	push   %ecx
  801776:	52                   	push   %edx
  801777:	ff 75 0c             	pushl  0xc(%ebp)
  80177a:	50                   	push   %eax
  80177b:	6a 15                	push   $0x15
  80177d:	e8 e4 fd ff ff       	call   801566 <syscall>
  801782:	83 c4 18             	add    $0x18,%esp
}
  801785:	c9                   	leave  
  801786:	c3                   	ret    

00801787 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801787:	55                   	push   %ebp
  801788:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80178a:	8b 55 10             	mov    0x10(%ebp),%edx
  80178d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801790:	6a 00                	push   $0x0
  801792:	6a 00                	push   $0x0
  801794:	52                   	push   %edx
  801795:	50                   	push   %eax
  801796:	ff 75 08             	pushl  0x8(%ebp)
  801799:	6a 16                	push   $0x16
  80179b:	e8 c6 fd ff ff       	call   801566 <syscall>
  8017a0:	83 c4 18             	add    $0x18,%esp
}
  8017a3:	c9                   	leave  
  8017a4:	c3                   	ret    

008017a5 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8017a5:	55                   	push   %ebp
  8017a6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ae:	6a 00                	push   $0x0
  8017b0:	6a 00                	push   $0x0
  8017b2:	6a 00                	push   $0x0
  8017b4:	52                   	push   %edx
  8017b5:	50                   	push   %eax
  8017b6:	6a 17                	push   $0x17
  8017b8:	e8 a9 fd ff ff       	call   801566 <syscall>
  8017bd:	83 c4 18             	add    $0x18,%esp
}
  8017c0:	c9                   	leave  
  8017c1:	c3                   	ret    

008017c2 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8017c2:	55                   	push   %ebp
  8017c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cb:	6a 00                	push   $0x0
  8017cd:	6a 00                	push   $0x0
  8017cf:	6a 00                	push   $0x0
  8017d1:	52                   	push   %edx
  8017d2:	50                   	push   %eax
  8017d3:	6a 18                	push   $0x18
  8017d5:	e8 8c fd ff ff       	call   801566 <syscall>
  8017da:	83 c4 18             	add    $0x18,%esp
}
  8017dd:	c9                   	leave  
  8017de:	c3                   	ret    

008017df <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017df:	55                   	push   %ebp
  8017e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e5:	6a 00                	push   $0x0
  8017e7:	ff 75 14             	pushl  0x14(%ebp)
  8017ea:	ff 75 10             	pushl  0x10(%ebp)
  8017ed:	ff 75 0c             	pushl  0xc(%ebp)
  8017f0:	50                   	push   %eax
  8017f1:	6a 19                	push   $0x19
  8017f3:	e8 6e fd ff ff       	call   801566 <syscall>
  8017f8:	83 c4 18             	add    $0x18,%esp
}
  8017fb:	c9                   	leave  
  8017fc:	c3                   	ret    

008017fd <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017fd:	55                   	push   %ebp
  8017fe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801800:	8b 45 08             	mov    0x8(%ebp),%eax
  801803:	6a 00                	push   $0x0
  801805:	6a 00                	push   $0x0
  801807:	6a 00                	push   $0x0
  801809:	6a 00                	push   $0x0
  80180b:	50                   	push   %eax
  80180c:	6a 1a                	push   $0x1a
  80180e:	e8 53 fd ff ff       	call   801566 <syscall>
  801813:	83 c4 18             	add    $0x18,%esp
}
  801816:	90                   	nop
  801817:	c9                   	leave  
  801818:	c3                   	ret    

00801819 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801819:	55                   	push   %ebp
  80181a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80181c:	8b 45 08             	mov    0x8(%ebp),%eax
  80181f:	6a 00                	push   $0x0
  801821:	6a 00                	push   $0x0
  801823:	6a 00                	push   $0x0
  801825:	6a 00                	push   $0x0
  801827:	50                   	push   %eax
  801828:	6a 1b                	push   $0x1b
  80182a:	e8 37 fd ff ff       	call   801566 <syscall>
  80182f:	83 c4 18             	add    $0x18,%esp
}
  801832:	c9                   	leave  
  801833:	c3                   	ret    

00801834 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801834:	55                   	push   %ebp
  801835:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801837:	6a 00                	push   $0x0
  801839:	6a 00                	push   $0x0
  80183b:	6a 00                	push   $0x0
  80183d:	6a 00                	push   $0x0
  80183f:	6a 00                	push   $0x0
  801841:	6a 05                	push   $0x5
  801843:	e8 1e fd ff ff       	call   801566 <syscall>
  801848:	83 c4 18             	add    $0x18,%esp
}
  80184b:	c9                   	leave  
  80184c:	c3                   	ret    

0080184d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80184d:	55                   	push   %ebp
  80184e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801850:	6a 00                	push   $0x0
  801852:	6a 00                	push   $0x0
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	6a 06                	push   $0x6
  80185c:	e8 05 fd ff ff       	call   801566 <syscall>
  801861:	83 c4 18             	add    $0x18,%esp
}
  801864:	c9                   	leave  
  801865:	c3                   	ret    

00801866 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801866:	55                   	push   %ebp
  801867:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801869:	6a 00                	push   $0x0
  80186b:	6a 00                	push   $0x0
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	6a 00                	push   $0x0
  801873:	6a 07                	push   $0x7
  801875:	e8 ec fc ff ff       	call   801566 <syscall>
  80187a:	83 c4 18             	add    $0x18,%esp
}
  80187d:	c9                   	leave  
  80187e:	c3                   	ret    

0080187f <sys_exit_env>:


void sys_exit_env(void)
{
  80187f:	55                   	push   %ebp
  801880:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801882:	6a 00                	push   $0x0
  801884:	6a 00                	push   $0x0
  801886:	6a 00                	push   $0x0
  801888:	6a 00                	push   $0x0
  80188a:	6a 00                	push   $0x0
  80188c:	6a 1c                	push   $0x1c
  80188e:	e8 d3 fc ff ff       	call   801566 <syscall>
  801893:	83 c4 18             	add    $0x18,%esp
}
  801896:	90                   	nop
  801897:	c9                   	leave  
  801898:	c3                   	ret    

00801899 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801899:	55                   	push   %ebp
  80189a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80189c:	6a 00                	push   $0x0
  80189e:	6a 00                	push   $0x0
  8018a0:	ff 75 10             	pushl  0x10(%ebp)
  8018a3:	ff 75 0c             	pushl  0xc(%ebp)
  8018a6:	ff 75 08             	pushl  0x8(%ebp)
  8018a9:	6a 13                	push   $0x13
  8018ab:	e8 b6 fc ff ff       	call   801566 <syscall>
  8018b0:	83 c4 18             	add    $0x18,%esp
	return ;
  8018b3:	90                   	nop
}
  8018b4:	c9                   	leave  
  8018b5:	c3                   	ret    

008018b6 <sys_rcr2>:
uint32 sys_rcr2()
{
  8018b6:	55                   	push   %ebp
  8018b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8018b9:	6a 00                	push   $0x0
  8018bb:	6a 00                	push   $0x0
  8018bd:	6a 00                	push   $0x0
  8018bf:	6a 00                	push   $0x0
  8018c1:	6a 00                	push   $0x0
  8018c3:	6a 1e                	push   $0x1e
  8018c5:	e8 9c fc ff ff       	call   801566 <syscall>
  8018ca:	83 c4 18             	add    $0x18,%esp
}
  8018cd:	c9                   	leave  
  8018ce:	c3                   	ret    

008018cf <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018cf:	55                   	push   %ebp
  8018d0:	89 e5                	mov    %esp,%ebp
  8018d2:	83 ec 04             	sub    $0x4,%esp
  8018d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018db:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018df:	6a 00                	push   $0x0
  8018e1:	6a 00                	push   $0x0
  8018e3:	6a 00                	push   $0x0
  8018e5:	6a 00                	push   $0x0
  8018e7:	50                   	push   %eax
  8018e8:	6a 1f                	push   $0x1f
  8018ea:	e8 77 fc ff ff       	call   801566 <syscall>
  8018ef:	83 c4 18             	add    $0x18,%esp
	return ;
  8018f2:	90                   	nop
}
  8018f3:	c9                   	leave  
  8018f4:	c3                   	ret    

008018f5 <rsttst>:
void rsttst()
{
  8018f5:	55                   	push   %ebp
  8018f6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018f8:	6a 00                	push   $0x0
  8018fa:	6a 00                	push   $0x0
  8018fc:	6a 00                	push   $0x0
  8018fe:	6a 00                	push   $0x0
  801900:	6a 00                	push   $0x0
  801902:	6a 21                	push   $0x21
  801904:	e8 5d fc ff ff       	call   801566 <syscall>
  801909:	83 c4 18             	add    $0x18,%esp
	return ;
  80190c:	90                   	nop
}
  80190d:	c9                   	leave  
  80190e:	c3                   	ret    

0080190f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80190f:	55                   	push   %ebp
  801910:	89 e5                	mov    %esp,%ebp
  801912:	83 ec 04             	sub    $0x4,%esp
  801915:	8b 45 14             	mov    0x14(%ebp),%eax
  801918:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80191b:	8b 55 18             	mov    0x18(%ebp),%edx
  80191e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801922:	52                   	push   %edx
  801923:	50                   	push   %eax
  801924:	ff 75 10             	pushl  0x10(%ebp)
  801927:	ff 75 0c             	pushl  0xc(%ebp)
  80192a:	ff 75 08             	pushl  0x8(%ebp)
  80192d:	6a 20                	push   $0x20
  80192f:	e8 32 fc ff ff       	call   801566 <syscall>
  801934:	83 c4 18             	add    $0x18,%esp
	return ;
  801937:	90                   	nop
}
  801938:	c9                   	leave  
  801939:	c3                   	ret    

0080193a <chktst>:
void chktst(uint32 n)
{
  80193a:	55                   	push   %ebp
  80193b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80193d:	6a 00                	push   $0x0
  80193f:	6a 00                	push   $0x0
  801941:	6a 00                	push   $0x0
  801943:	6a 00                	push   $0x0
  801945:	ff 75 08             	pushl  0x8(%ebp)
  801948:	6a 22                	push   $0x22
  80194a:	e8 17 fc ff ff       	call   801566 <syscall>
  80194f:	83 c4 18             	add    $0x18,%esp
	return ;
  801952:	90                   	nop
}
  801953:	c9                   	leave  
  801954:	c3                   	ret    

00801955 <inctst>:

void inctst()
{
  801955:	55                   	push   %ebp
  801956:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801958:	6a 00                	push   $0x0
  80195a:	6a 00                	push   $0x0
  80195c:	6a 00                	push   $0x0
  80195e:	6a 00                	push   $0x0
  801960:	6a 00                	push   $0x0
  801962:	6a 23                	push   $0x23
  801964:	e8 fd fb ff ff       	call   801566 <syscall>
  801969:	83 c4 18             	add    $0x18,%esp
	return ;
  80196c:	90                   	nop
}
  80196d:	c9                   	leave  
  80196e:	c3                   	ret    

0080196f <gettst>:
uint32 gettst()
{
  80196f:	55                   	push   %ebp
  801970:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801972:	6a 00                	push   $0x0
  801974:	6a 00                	push   $0x0
  801976:	6a 00                	push   $0x0
  801978:	6a 00                	push   $0x0
  80197a:	6a 00                	push   $0x0
  80197c:	6a 24                	push   $0x24
  80197e:	e8 e3 fb ff ff       	call   801566 <syscall>
  801983:	83 c4 18             	add    $0x18,%esp
}
  801986:	c9                   	leave  
  801987:	c3                   	ret    

00801988 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801988:	55                   	push   %ebp
  801989:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80198b:	6a 00                	push   $0x0
  80198d:	6a 00                	push   $0x0
  80198f:	6a 00                	push   $0x0
  801991:	6a 00                	push   $0x0
  801993:	6a 00                	push   $0x0
  801995:	6a 25                	push   $0x25
  801997:	e8 ca fb ff ff       	call   801566 <syscall>
  80199c:	83 c4 18             	add    $0x18,%esp
  80199f:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  8019a4:	a1 48 30 80 00       	mov    0x803048,%eax
}
  8019a9:	c9                   	leave  
  8019aa:	c3                   	ret    

008019ab <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8019ab:	55                   	push   %ebp
  8019ac:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8019ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b1:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8019b6:	6a 00                	push   $0x0
  8019b8:	6a 00                	push   $0x0
  8019ba:	6a 00                	push   $0x0
  8019bc:	6a 00                	push   $0x0
  8019be:	ff 75 08             	pushl  0x8(%ebp)
  8019c1:	6a 26                	push   $0x26
  8019c3:	e8 9e fb ff ff       	call   801566 <syscall>
  8019c8:	83 c4 18             	add    $0x18,%esp
	return ;
  8019cb:	90                   	nop
}
  8019cc:	c9                   	leave  
  8019cd:	c3                   	ret    

008019ce <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019ce:	55                   	push   %ebp
  8019cf:	89 e5                	mov    %esp,%ebp
  8019d1:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019d2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019d5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019db:	8b 45 08             	mov    0x8(%ebp),%eax
  8019de:	6a 00                	push   $0x0
  8019e0:	53                   	push   %ebx
  8019e1:	51                   	push   %ecx
  8019e2:	52                   	push   %edx
  8019e3:	50                   	push   %eax
  8019e4:	6a 27                	push   $0x27
  8019e6:	e8 7b fb ff ff       	call   801566 <syscall>
  8019eb:	83 c4 18             	add    $0x18,%esp
}
  8019ee:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019f1:	c9                   	leave  
  8019f2:	c3                   	ret    

008019f3 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019f3:	55                   	push   %ebp
  8019f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019f6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fc:	6a 00                	push   $0x0
  8019fe:	6a 00                	push   $0x0
  801a00:	6a 00                	push   $0x0
  801a02:	52                   	push   %edx
  801a03:	50                   	push   %eax
  801a04:	6a 28                	push   $0x28
  801a06:	e8 5b fb ff ff       	call   801566 <syscall>
  801a0b:	83 c4 18             	add    $0x18,%esp
}
  801a0e:	c9                   	leave  
  801a0f:	c3                   	ret    

00801a10 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801a10:	55                   	push   %ebp
  801a11:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801a13:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a16:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a19:	8b 45 08             	mov    0x8(%ebp),%eax
  801a1c:	6a 00                	push   $0x0
  801a1e:	51                   	push   %ecx
  801a1f:	ff 75 10             	pushl  0x10(%ebp)
  801a22:	52                   	push   %edx
  801a23:	50                   	push   %eax
  801a24:	6a 29                	push   $0x29
  801a26:	e8 3b fb ff ff       	call   801566 <syscall>
  801a2b:	83 c4 18             	add    $0x18,%esp
}
  801a2e:	c9                   	leave  
  801a2f:	c3                   	ret    

00801a30 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a30:	55                   	push   %ebp
  801a31:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a33:	6a 00                	push   $0x0
  801a35:	6a 00                	push   $0x0
  801a37:	ff 75 10             	pushl  0x10(%ebp)
  801a3a:	ff 75 0c             	pushl  0xc(%ebp)
  801a3d:	ff 75 08             	pushl  0x8(%ebp)
  801a40:	6a 12                	push   $0x12
  801a42:	e8 1f fb ff ff       	call   801566 <syscall>
  801a47:	83 c4 18             	add    $0x18,%esp
	return ;
  801a4a:	90                   	nop
}
  801a4b:	c9                   	leave  
  801a4c:	c3                   	ret    

00801a4d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a4d:	55                   	push   %ebp
  801a4e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a50:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a53:	8b 45 08             	mov    0x8(%ebp),%eax
  801a56:	6a 00                	push   $0x0
  801a58:	6a 00                	push   $0x0
  801a5a:	6a 00                	push   $0x0
  801a5c:	52                   	push   %edx
  801a5d:	50                   	push   %eax
  801a5e:	6a 2a                	push   $0x2a
  801a60:	e8 01 fb ff ff       	call   801566 <syscall>
  801a65:	83 c4 18             	add    $0x18,%esp
	return;
  801a68:	90                   	nop
}
  801a69:	c9                   	leave  
  801a6a:	c3                   	ret    

00801a6b <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a6b:	55                   	push   %ebp
  801a6c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a6e:	6a 00                	push   $0x0
  801a70:	6a 00                	push   $0x0
  801a72:	6a 00                	push   $0x0
  801a74:	6a 00                	push   $0x0
  801a76:	6a 00                	push   $0x0
  801a78:	6a 2b                	push   $0x2b
  801a7a:	e8 e7 fa ff ff       	call   801566 <syscall>
  801a7f:	83 c4 18             	add    $0x18,%esp
}
  801a82:	c9                   	leave  
  801a83:	c3                   	ret    

00801a84 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a84:	55                   	push   %ebp
  801a85:	89 e5                	mov    %esp,%ebp
  801a87:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a8a:	83 ec 04             	sub    $0x4,%esp
  801a8d:	68 e8 24 80 00       	push   $0x8024e8
  801a92:	68 0a 01 00 00       	push   $0x10a
  801a97:	68 f8 24 80 00       	push   $0x8024f8
  801a9c:	e8 12 e9 ff ff       	call   8003b3 <_panic>

00801aa1 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801aa1:	55                   	push   %ebp
  801aa2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801aa4:	6a 00                	push   $0x0
  801aa6:	6a 00                	push   $0x0
  801aa8:	6a 00                	push   $0x0
  801aaa:	ff 75 0c             	pushl  0xc(%ebp)
  801aad:	ff 75 08             	pushl  0x8(%ebp)
  801ab0:	6a 33                	push   $0x33
  801ab2:	e8 af fa ff ff       	call   801566 <syscall>
  801ab7:	83 c4 18             	add    $0x18,%esp
	return;
  801aba:	90                   	nop
}
  801abb:	c9                   	leave  
  801abc:	c3                   	ret    

00801abd <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801abd:	55                   	push   %ebp
  801abe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801ac0:	6a 00                	push   $0x0
  801ac2:	6a 00                	push   $0x0
  801ac4:	6a 00                	push   $0x0
  801ac6:	ff 75 0c             	pushl  0xc(%ebp)
  801ac9:	ff 75 08             	pushl  0x8(%ebp)
  801acc:	6a 34                	push   $0x34
  801ace:	e8 93 fa ff ff       	call   801566 <syscall>
  801ad3:	83 c4 18             	add    $0x18,%esp
	return ;
  801ad6:	90                   	nop
}
  801ad7:	c9                   	leave  
  801ad8:	c3                   	ret    
  801ad9:	66 90                	xchg   %ax,%ax
  801adb:	90                   	nop

00801adc <__udivdi3>:
  801adc:	55                   	push   %ebp
  801add:	57                   	push   %edi
  801ade:	56                   	push   %esi
  801adf:	53                   	push   %ebx
  801ae0:	83 ec 1c             	sub    $0x1c,%esp
  801ae3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801ae7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801aeb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801aef:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801af3:	89 ca                	mov    %ecx,%edx
  801af5:	89 f8                	mov    %edi,%eax
  801af7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801afb:	85 f6                	test   %esi,%esi
  801afd:	75 2d                	jne    801b2c <__udivdi3+0x50>
  801aff:	39 cf                	cmp    %ecx,%edi
  801b01:	77 65                	ja     801b68 <__udivdi3+0x8c>
  801b03:	89 fd                	mov    %edi,%ebp
  801b05:	85 ff                	test   %edi,%edi
  801b07:	75 0b                	jne    801b14 <__udivdi3+0x38>
  801b09:	b8 01 00 00 00       	mov    $0x1,%eax
  801b0e:	31 d2                	xor    %edx,%edx
  801b10:	f7 f7                	div    %edi
  801b12:	89 c5                	mov    %eax,%ebp
  801b14:	31 d2                	xor    %edx,%edx
  801b16:	89 c8                	mov    %ecx,%eax
  801b18:	f7 f5                	div    %ebp
  801b1a:	89 c1                	mov    %eax,%ecx
  801b1c:	89 d8                	mov    %ebx,%eax
  801b1e:	f7 f5                	div    %ebp
  801b20:	89 cf                	mov    %ecx,%edi
  801b22:	89 fa                	mov    %edi,%edx
  801b24:	83 c4 1c             	add    $0x1c,%esp
  801b27:	5b                   	pop    %ebx
  801b28:	5e                   	pop    %esi
  801b29:	5f                   	pop    %edi
  801b2a:	5d                   	pop    %ebp
  801b2b:	c3                   	ret    
  801b2c:	39 ce                	cmp    %ecx,%esi
  801b2e:	77 28                	ja     801b58 <__udivdi3+0x7c>
  801b30:	0f bd fe             	bsr    %esi,%edi
  801b33:	83 f7 1f             	xor    $0x1f,%edi
  801b36:	75 40                	jne    801b78 <__udivdi3+0x9c>
  801b38:	39 ce                	cmp    %ecx,%esi
  801b3a:	72 0a                	jb     801b46 <__udivdi3+0x6a>
  801b3c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801b40:	0f 87 9e 00 00 00    	ja     801be4 <__udivdi3+0x108>
  801b46:	b8 01 00 00 00       	mov    $0x1,%eax
  801b4b:	89 fa                	mov    %edi,%edx
  801b4d:	83 c4 1c             	add    $0x1c,%esp
  801b50:	5b                   	pop    %ebx
  801b51:	5e                   	pop    %esi
  801b52:	5f                   	pop    %edi
  801b53:	5d                   	pop    %ebp
  801b54:	c3                   	ret    
  801b55:	8d 76 00             	lea    0x0(%esi),%esi
  801b58:	31 ff                	xor    %edi,%edi
  801b5a:	31 c0                	xor    %eax,%eax
  801b5c:	89 fa                	mov    %edi,%edx
  801b5e:	83 c4 1c             	add    $0x1c,%esp
  801b61:	5b                   	pop    %ebx
  801b62:	5e                   	pop    %esi
  801b63:	5f                   	pop    %edi
  801b64:	5d                   	pop    %ebp
  801b65:	c3                   	ret    
  801b66:	66 90                	xchg   %ax,%ax
  801b68:	89 d8                	mov    %ebx,%eax
  801b6a:	f7 f7                	div    %edi
  801b6c:	31 ff                	xor    %edi,%edi
  801b6e:	89 fa                	mov    %edi,%edx
  801b70:	83 c4 1c             	add    $0x1c,%esp
  801b73:	5b                   	pop    %ebx
  801b74:	5e                   	pop    %esi
  801b75:	5f                   	pop    %edi
  801b76:	5d                   	pop    %ebp
  801b77:	c3                   	ret    
  801b78:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b7d:	89 eb                	mov    %ebp,%ebx
  801b7f:	29 fb                	sub    %edi,%ebx
  801b81:	89 f9                	mov    %edi,%ecx
  801b83:	d3 e6                	shl    %cl,%esi
  801b85:	89 c5                	mov    %eax,%ebp
  801b87:	88 d9                	mov    %bl,%cl
  801b89:	d3 ed                	shr    %cl,%ebp
  801b8b:	89 e9                	mov    %ebp,%ecx
  801b8d:	09 f1                	or     %esi,%ecx
  801b8f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b93:	89 f9                	mov    %edi,%ecx
  801b95:	d3 e0                	shl    %cl,%eax
  801b97:	89 c5                	mov    %eax,%ebp
  801b99:	89 d6                	mov    %edx,%esi
  801b9b:	88 d9                	mov    %bl,%cl
  801b9d:	d3 ee                	shr    %cl,%esi
  801b9f:	89 f9                	mov    %edi,%ecx
  801ba1:	d3 e2                	shl    %cl,%edx
  801ba3:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ba7:	88 d9                	mov    %bl,%cl
  801ba9:	d3 e8                	shr    %cl,%eax
  801bab:	09 c2                	or     %eax,%edx
  801bad:	89 d0                	mov    %edx,%eax
  801baf:	89 f2                	mov    %esi,%edx
  801bb1:	f7 74 24 0c          	divl   0xc(%esp)
  801bb5:	89 d6                	mov    %edx,%esi
  801bb7:	89 c3                	mov    %eax,%ebx
  801bb9:	f7 e5                	mul    %ebp
  801bbb:	39 d6                	cmp    %edx,%esi
  801bbd:	72 19                	jb     801bd8 <__udivdi3+0xfc>
  801bbf:	74 0b                	je     801bcc <__udivdi3+0xf0>
  801bc1:	89 d8                	mov    %ebx,%eax
  801bc3:	31 ff                	xor    %edi,%edi
  801bc5:	e9 58 ff ff ff       	jmp    801b22 <__udivdi3+0x46>
  801bca:	66 90                	xchg   %ax,%ax
  801bcc:	8b 54 24 08          	mov    0x8(%esp),%edx
  801bd0:	89 f9                	mov    %edi,%ecx
  801bd2:	d3 e2                	shl    %cl,%edx
  801bd4:	39 c2                	cmp    %eax,%edx
  801bd6:	73 e9                	jae    801bc1 <__udivdi3+0xe5>
  801bd8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801bdb:	31 ff                	xor    %edi,%edi
  801bdd:	e9 40 ff ff ff       	jmp    801b22 <__udivdi3+0x46>
  801be2:	66 90                	xchg   %ax,%ax
  801be4:	31 c0                	xor    %eax,%eax
  801be6:	e9 37 ff ff ff       	jmp    801b22 <__udivdi3+0x46>
  801beb:	90                   	nop

00801bec <__umoddi3>:
  801bec:	55                   	push   %ebp
  801bed:	57                   	push   %edi
  801bee:	56                   	push   %esi
  801bef:	53                   	push   %ebx
  801bf0:	83 ec 1c             	sub    $0x1c,%esp
  801bf3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801bf7:	8b 74 24 34          	mov    0x34(%esp),%esi
  801bfb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801bff:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801c03:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801c07:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801c0b:	89 f3                	mov    %esi,%ebx
  801c0d:	89 fa                	mov    %edi,%edx
  801c0f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c13:	89 34 24             	mov    %esi,(%esp)
  801c16:	85 c0                	test   %eax,%eax
  801c18:	75 1a                	jne    801c34 <__umoddi3+0x48>
  801c1a:	39 f7                	cmp    %esi,%edi
  801c1c:	0f 86 a2 00 00 00    	jbe    801cc4 <__umoddi3+0xd8>
  801c22:	89 c8                	mov    %ecx,%eax
  801c24:	89 f2                	mov    %esi,%edx
  801c26:	f7 f7                	div    %edi
  801c28:	89 d0                	mov    %edx,%eax
  801c2a:	31 d2                	xor    %edx,%edx
  801c2c:	83 c4 1c             	add    $0x1c,%esp
  801c2f:	5b                   	pop    %ebx
  801c30:	5e                   	pop    %esi
  801c31:	5f                   	pop    %edi
  801c32:	5d                   	pop    %ebp
  801c33:	c3                   	ret    
  801c34:	39 f0                	cmp    %esi,%eax
  801c36:	0f 87 ac 00 00 00    	ja     801ce8 <__umoddi3+0xfc>
  801c3c:	0f bd e8             	bsr    %eax,%ebp
  801c3f:	83 f5 1f             	xor    $0x1f,%ebp
  801c42:	0f 84 ac 00 00 00    	je     801cf4 <__umoddi3+0x108>
  801c48:	bf 20 00 00 00       	mov    $0x20,%edi
  801c4d:	29 ef                	sub    %ebp,%edi
  801c4f:	89 fe                	mov    %edi,%esi
  801c51:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c55:	89 e9                	mov    %ebp,%ecx
  801c57:	d3 e0                	shl    %cl,%eax
  801c59:	89 d7                	mov    %edx,%edi
  801c5b:	89 f1                	mov    %esi,%ecx
  801c5d:	d3 ef                	shr    %cl,%edi
  801c5f:	09 c7                	or     %eax,%edi
  801c61:	89 e9                	mov    %ebp,%ecx
  801c63:	d3 e2                	shl    %cl,%edx
  801c65:	89 14 24             	mov    %edx,(%esp)
  801c68:	89 d8                	mov    %ebx,%eax
  801c6a:	d3 e0                	shl    %cl,%eax
  801c6c:	89 c2                	mov    %eax,%edx
  801c6e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c72:	d3 e0                	shl    %cl,%eax
  801c74:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c78:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c7c:	89 f1                	mov    %esi,%ecx
  801c7e:	d3 e8                	shr    %cl,%eax
  801c80:	09 d0                	or     %edx,%eax
  801c82:	d3 eb                	shr    %cl,%ebx
  801c84:	89 da                	mov    %ebx,%edx
  801c86:	f7 f7                	div    %edi
  801c88:	89 d3                	mov    %edx,%ebx
  801c8a:	f7 24 24             	mull   (%esp)
  801c8d:	89 c6                	mov    %eax,%esi
  801c8f:	89 d1                	mov    %edx,%ecx
  801c91:	39 d3                	cmp    %edx,%ebx
  801c93:	0f 82 87 00 00 00    	jb     801d20 <__umoddi3+0x134>
  801c99:	0f 84 91 00 00 00    	je     801d30 <__umoddi3+0x144>
  801c9f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ca3:	29 f2                	sub    %esi,%edx
  801ca5:	19 cb                	sbb    %ecx,%ebx
  801ca7:	89 d8                	mov    %ebx,%eax
  801ca9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801cad:	d3 e0                	shl    %cl,%eax
  801caf:	89 e9                	mov    %ebp,%ecx
  801cb1:	d3 ea                	shr    %cl,%edx
  801cb3:	09 d0                	or     %edx,%eax
  801cb5:	89 e9                	mov    %ebp,%ecx
  801cb7:	d3 eb                	shr    %cl,%ebx
  801cb9:	89 da                	mov    %ebx,%edx
  801cbb:	83 c4 1c             	add    $0x1c,%esp
  801cbe:	5b                   	pop    %ebx
  801cbf:	5e                   	pop    %esi
  801cc0:	5f                   	pop    %edi
  801cc1:	5d                   	pop    %ebp
  801cc2:	c3                   	ret    
  801cc3:	90                   	nop
  801cc4:	89 fd                	mov    %edi,%ebp
  801cc6:	85 ff                	test   %edi,%edi
  801cc8:	75 0b                	jne    801cd5 <__umoddi3+0xe9>
  801cca:	b8 01 00 00 00       	mov    $0x1,%eax
  801ccf:	31 d2                	xor    %edx,%edx
  801cd1:	f7 f7                	div    %edi
  801cd3:	89 c5                	mov    %eax,%ebp
  801cd5:	89 f0                	mov    %esi,%eax
  801cd7:	31 d2                	xor    %edx,%edx
  801cd9:	f7 f5                	div    %ebp
  801cdb:	89 c8                	mov    %ecx,%eax
  801cdd:	f7 f5                	div    %ebp
  801cdf:	89 d0                	mov    %edx,%eax
  801ce1:	e9 44 ff ff ff       	jmp    801c2a <__umoddi3+0x3e>
  801ce6:	66 90                	xchg   %ax,%ax
  801ce8:	89 c8                	mov    %ecx,%eax
  801cea:	89 f2                	mov    %esi,%edx
  801cec:	83 c4 1c             	add    $0x1c,%esp
  801cef:	5b                   	pop    %ebx
  801cf0:	5e                   	pop    %esi
  801cf1:	5f                   	pop    %edi
  801cf2:	5d                   	pop    %ebp
  801cf3:	c3                   	ret    
  801cf4:	3b 04 24             	cmp    (%esp),%eax
  801cf7:	72 06                	jb     801cff <__umoddi3+0x113>
  801cf9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801cfd:	77 0f                	ja     801d0e <__umoddi3+0x122>
  801cff:	89 f2                	mov    %esi,%edx
  801d01:	29 f9                	sub    %edi,%ecx
  801d03:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801d07:	89 14 24             	mov    %edx,(%esp)
  801d0a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d0e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801d12:	8b 14 24             	mov    (%esp),%edx
  801d15:	83 c4 1c             	add    $0x1c,%esp
  801d18:	5b                   	pop    %ebx
  801d19:	5e                   	pop    %esi
  801d1a:	5f                   	pop    %edi
  801d1b:	5d                   	pop    %ebp
  801d1c:	c3                   	ret    
  801d1d:	8d 76 00             	lea    0x0(%esi),%esi
  801d20:	2b 04 24             	sub    (%esp),%eax
  801d23:	19 fa                	sbb    %edi,%edx
  801d25:	89 d1                	mov    %edx,%ecx
  801d27:	89 c6                	mov    %eax,%esi
  801d29:	e9 71 ff ff ff       	jmp    801c9f <__umoddi3+0xb3>
  801d2e:	66 90                	xchg   %ax,%ax
  801d30:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801d34:	72 ea                	jb     801d20 <__umoddi3+0x134>
  801d36:	89 d9                	mov    %ebx,%ecx
  801d38:	e9 62 ff ff ff       	jmp    801c9f <__umoddi3+0xb3>
