
obj/user/tst_chan_all_master:     file format elf32-i386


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
  800031:	e8 4f 02 00 00       	call   800285 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#define __AUTOGRADE__ 1
extern volatile bool printStats;

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	81 ec fc 00 00 00    	sub    $0xfc,%esp
	printStats = 0;
  800044:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  80004b:	00 00 00 

	cprintf_colored(TEXT_yellow,"==============================================\n");
  80004e:	83 ec 08             	sub    $0x8,%esp
  800051:	68 60 1f 80 00       	push   $0x801f60
  800056:	6a 0e                	push   $0xe
  800058:	e8 9f 07 00 00       	call   8007fc <cprintf_colored>
  80005d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow,"MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  800060:	83 ec 08             	sub    $0x8,%esp
  800063:	68 90 1f 80 00       	push   $0x801f90
  800068:	6a 0e                	push   $0xe
  80006a:	e8 8d 07 00 00       	call   8007fc <cprintf_colored>
  80006f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow,"==============================================\n");
  800072:	83 ec 08             	sub    $0x8,%esp
  800075:	68 60 1f 80 00       	push   $0x801f60
  80007a:	6a 0e                	push   $0xe
  80007c:	e8 7b 07 00 00       	call   8007fc <cprintf_colored>
  800081:	83 c4 10             	add    $0x10,%esp


	int envID = sys_getenvid();
  800084:	e8 f9 18 00 00       	call   801982 <sys_getenvid>
  800089:	89 45 d8             	mov    %eax,-0x28(%ebp)
	char slavesCnt[10];
#if __AUTOGRADE__
	int numOfSlaves = 7 ;
  80008c:	c7 45 e4 07 00 00 00 	movl   $0x7,-0x1c(%ebp)
	cprintf("Enter the number of Slave Programs: %d\n", numOfSlaves);
  800093:	83 ec 08             	sub    $0x8,%esp
  800096:	ff 75 e4             	pushl  -0x1c(%ebp)
  800099:	68 ec 1f 80 00       	push   $0x801fec
  80009e:	e8 2c 07 00 00       	call   8007cf <cprintf>
  8000a3:	83 c4 10             	add    $0x10,%esp
	int numOfSlaves = strtol(slavesCnt, NULL, 10);
#endif

	//Create and run slave programs that should sleep
	int id;
	for (int i = 0; i < numOfSlaves; ++i)
  8000a6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8000ad:	eb 68                	jmp    800117 <_main+0xdf>
	{
		id = sys_create_env("tstChanAllSlave", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  8000af:	a1 20 30 80 00       	mov    0x803020,%eax
  8000b4:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8000ba:	a1 20 30 80 00       	mov    0x803020,%eax
  8000bf:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  8000c5:	a1 20 30 80 00       	mov    0x803020,%eax
  8000ca:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  8000d0:	51                   	push   %ecx
  8000d1:	52                   	push   %edx
  8000d2:	50                   	push   %eax
  8000d3:	68 14 20 80 00       	push   $0x802014
  8000d8:	e8 50 18 00 00       	call   80192d <sys_create_env>
  8000dd:	83 c4 10             	add    $0x10,%esp
  8000e0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (id== E_ENV_CREATION_ERROR)
  8000e3:	83 7d d4 ee          	cmpl   $0xffffffee,-0x2c(%ebp)
  8000e7:	75 1d                	jne    800106 <_main+0xce>
		{
			cprintf_colored(TEXT_TESTERR_CLR, "\n%~insufficient number of processes in the system! only %d slave processes are created\n", i);
  8000e9:	83 ec 04             	sub    $0x4,%esp
  8000ec:	ff 75 e0             	pushl  -0x20(%ebp)
  8000ef:	68 24 20 80 00       	push   $0x802024
  8000f4:	6a 0c                	push   $0xc
  8000f6:	e8 01 07 00 00       	call   8007fc <cprintf_colored>
  8000fb:	83 c4 10             	add    $0x10,%esp
			numOfSlaves = i;
  8000fe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800101:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			break;
  800104:	eb 19                	jmp    80011f <_main+0xe7>
		}
		sys_run_env(id);
  800106:	83 ec 0c             	sub    $0xc,%esp
  800109:	ff 75 d4             	pushl  -0x2c(%ebp)
  80010c:	e8 3a 18 00 00       	call   80194b <sys_run_env>
  800111:	83 c4 10             	add    $0x10,%esp
	int numOfSlaves = strtol(slavesCnt, NULL, 10);
#endif

	//Create and run slave programs that should sleep
	int id;
	for (int i = 0; i < numOfSlaves; ++i)
  800114:	ff 45 e0             	incl   -0x20(%ebp)
  800117:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80011a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80011d:	7c 90                	jl     8000af <_main+0x77>
		}
		sys_run_env(id);
	}

	//Wait until all slaves are blocked
	int numOfBlockedProcesses = 0;
  80011f:	c7 45 c4 00 00 00 00 	movl   $0x0,-0x3c(%ebp)
	char cmd1[64] = "__GetChanQueueSize__";
  800126:	8d 45 84             	lea    -0x7c(%ebp),%eax
  800129:	bb 76 21 80 00       	mov    $0x802176,%ebx
  80012e:	ba 15 00 00 00       	mov    $0x15,%edx
  800133:	89 c7                	mov    %eax,%edi
  800135:	89 de                	mov    %ebx,%esi
  800137:	89 d1                	mov    %edx,%ecx
  800139:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80013b:	8d 55 99             	lea    -0x67(%ebp),%edx
  80013e:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  800143:	b0 00                	mov    $0x0,%al
  800145:	89 d7                	mov    %edx,%edi
  800147:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd1, (uint32)(&numOfBlockedProcesses));
  800149:	8d 45 c4             	lea    -0x3c(%ebp),%eax
  80014c:	83 ec 08             	sub    $0x8,%esp
  80014f:	50                   	push   %eax
  800150:	8d 45 84             	lea    -0x7c(%ebp),%eax
  800153:	50                   	push   %eax
  800154:	e8 42 1a 00 00       	call   801b9b <sys_utilities>
  800159:	83 c4 10             	add    $0x10,%esp
	int cnt = 0;
  80015c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	while (numOfBlockedProcesses != numOfSlaves)
  800163:	eb 75                	jmp    8001da <_main+0x1a2>
	{
		env_sleep(5000);
  800165:	83 ec 0c             	sub    $0xc,%esp
  800168:	68 88 13 00 00       	push   $0x1388
  80016d:	e8 b5 1a 00 00       	call   801c27 <env_sleep>
  800172:	83 c4 10             	add    $0x10,%esp
		if (cnt == numOfSlaves)
  800175:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800178:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80017b:	75 1b                	jne    800198 <_main+0x160>
		{
			panic("%~test channels failed! unexpected number of blocked slaves. Expected = %d, Current = %d", numOfSlaves, numOfBlockedProcesses);
  80017d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  800180:	83 ec 0c             	sub    $0xc,%esp
  800183:	50                   	push   %eax
  800184:	ff 75 e4             	pushl  -0x1c(%ebp)
  800187:	68 7c 20 80 00       	push   $0x80207c
  80018c:	6a 33                	push   $0x33
  80018e:	68 d5 20 80 00       	push   $0x8020d5
  800193:	e8 69 03 00 00       	call   800501 <_panic>
		}
		char cmd2[64] = "__GetChanQueueSize__";
  800198:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  80019e:	bb 76 21 80 00       	mov    $0x802176,%ebx
  8001a3:	ba 15 00 00 00       	mov    $0x15,%edx
  8001a8:	89 c7                	mov    %eax,%edi
  8001aa:	89 de                	mov    %ebx,%esi
  8001ac:	89 d1                	mov    %edx,%ecx
  8001ae:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001b0:	8d 95 19 ff ff ff    	lea    -0xe7(%ebp),%edx
  8001b6:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  8001bb:	b0 00                	mov    $0x0,%al
  8001bd:	89 d7                	mov    %edx,%edi
  8001bf:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(cmd2, (uint32)(&numOfBlockedProcesses));
  8001c1:	8d 45 c4             	lea    -0x3c(%ebp),%eax
  8001c4:	83 ec 08             	sub    $0x8,%esp
  8001c7:	50                   	push   %eax
  8001c8:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  8001ce:	50                   	push   %eax
  8001cf:	e8 c7 19 00 00       	call   801b9b <sys_utilities>
  8001d4:	83 c4 10             	add    $0x10,%esp
		cnt++ ;
  8001d7:	ff 45 dc             	incl   -0x24(%ebp)
	//Wait until all slaves are blocked
	int numOfBlockedProcesses = 0;
	char cmd1[64] = "__GetChanQueueSize__";
	sys_utilities(cmd1, (uint32)(&numOfBlockedProcesses));
	int cnt = 0;
	while (numOfBlockedProcesses != numOfSlaves)
  8001da:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8001dd:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8001e0:	75 83                	jne    800165 <_main+0x12d>
		char cmd2[64] = "__GetChanQueueSize__";
		sys_utilities(cmd2, (uint32)(&numOfBlockedProcesses));
		cnt++ ;
	}

	rsttst();
  8001e2:	e8 5c 18 00 00       	call   801a43 <rsttst>

	//Wakeup all
	char cmd3[64] = "__WakeupAll__";
  8001e7:	8d 85 44 ff ff ff    	lea    -0xbc(%ebp),%eax
  8001ed:	bb b6 21 80 00       	mov    $0x8021b6,%ebx
  8001f2:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001f7:	89 c7                	mov    %eax,%edi
  8001f9:	89 de                	mov    %ebx,%esi
  8001fb:	89 d1                	mov    %edx,%ecx
  8001fd:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001ff:	8d 95 52 ff ff ff    	lea    -0xae(%ebp),%edx
  800205:	b9 32 00 00 00       	mov    $0x32,%ecx
  80020a:	b0 00                	mov    $0x0,%al
  80020c:	89 d7                	mov    %edx,%edi
  80020e:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd3, 0);
  800210:	83 ec 08             	sub    $0x8,%esp
  800213:	6a 00                	push   $0x0
  800215:	8d 85 44 ff ff ff    	lea    -0xbc(%ebp),%eax
  80021b:	50                   	push   %eax
  80021c:	e8 7a 19 00 00       	call   801b9b <sys_utilities>
  800221:	83 c4 10             	add    $0x10,%esp

	//Wait until all slave finished
	cnt = 0;
  800224:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	while (gettst() != numOfSlaves)
  80022b:	eb 2f                	jmp    80025c <_main+0x224>
	{
		env_sleep(5000);
  80022d:	83 ec 0c             	sub    $0xc,%esp
  800230:	68 88 13 00 00       	push   $0x1388
  800235:	e8 ed 19 00 00       	call   801c27 <env_sleep>
  80023a:	83 c4 10             	add    $0x10,%esp
		if (cnt == numOfSlaves)
  80023d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800240:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800243:	75 14                	jne    800259 <_main+0x221>
		{
			panic("%~test channels failed! not all slaves finished");
  800245:	83 ec 04             	sub    $0x4,%esp
  800248:	68 f0 20 80 00       	push   $0x8020f0
  80024d:	6a 47                	push   $0x47
  80024f:	68 d5 20 80 00       	push   $0x8020d5
  800254:	e8 a8 02 00 00       	call   800501 <_panic>
		}
		cnt++ ;
  800259:	ff 45 dc             	incl   -0x24(%ebp)
	char cmd3[64] = "__WakeupAll__";
	sys_utilities(cmd3, 0);

	//Wait until all slave finished
	cnt = 0;
	while (gettst() != numOfSlaves)
  80025c:	e8 5c 18 00 00       	call   801abd <gettst>
  800261:	89 c2                	mov    %eax,%edx
  800263:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800266:	39 c2                	cmp    %eax,%edx
  800268:	75 c3                	jne    80022d <_main+0x1f5>
			panic("%~test channels failed! not all slaves finished");
		}
		cnt++ ;
	}

	cprintf_colored(TEXT_light_green, "%~\n\nCongratulations!! Test of Channel (sleep & wakeup ALL) completed successfully!!\n\n");
  80026a:	83 ec 08             	sub    $0x8,%esp
  80026d:	68 20 21 80 00       	push   $0x802120
  800272:	6a 0a                	push   $0xa
  800274:	e8 83 05 00 00       	call   8007fc <cprintf_colored>
  800279:	83 c4 10             	add    $0x10,%esp

	return;
  80027c:	90                   	nop
}
  80027d:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800280:	5b                   	pop    %ebx
  800281:	5e                   	pop    %esi
  800282:	5f                   	pop    %edi
  800283:	5d                   	pop    %ebp
  800284:	c3                   	ret    

00800285 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800285:	55                   	push   %ebp
  800286:	89 e5                	mov    %esp,%ebp
  800288:	57                   	push   %edi
  800289:	56                   	push   %esi
  80028a:	53                   	push   %ebx
  80028b:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800291:	e8 05 17 00 00       	call   80199b <sys_getenvindex>
  800296:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800299:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80029c:	89 d0                	mov    %edx,%eax
  80029e:	c1 e0 03             	shl    $0x3,%eax
  8002a1:	01 d0                	add    %edx,%eax
  8002a3:	c1 e0 05             	shl    $0x5,%eax
  8002a6:	01 d0                	add    %edx,%eax
  8002a8:	c1 e0 04             	shl    $0x4,%eax
  8002ab:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002b0:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002b5:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ba:	8a 40 10             	mov    0x10(%eax),%al
  8002bd:	84 c0                	test   %al,%al
  8002bf:	74 0d                	je     8002ce <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002c1:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c6:	83 c0 10             	add    $0x10,%eax
  8002c9:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002ce:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002d2:	7e 0a                	jle    8002de <libmain+0x59>
		binaryname = argv[0];
  8002d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002d7:	8b 00                	mov    (%eax),%eax
  8002d9:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8002de:	83 ec 08             	sub    $0x8,%esp
  8002e1:	ff 75 0c             	pushl  0xc(%ebp)
  8002e4:	ff 75 08             	pushl  0x8(%ebp)
  8002e7:	e8 4c fd ff ff       	call   800038 <_main>
  8002ec:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8002ef:	a1 00 30 80 00       	mov    0x803000,%eax
  8002f4:	85 c0                	test   %eax,%eax
  8002f6:	0f 84 d3 01 00 00    	je     8004cf <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8002fc:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800302:	bb 73 23 80 00       	mov    $0x802373,%ebx
  800307:	ba 0e 00 00 00       	mov    $0xe,%edx
  80030c:	89 c7                	mov    %eax,%edi
  80030e:	89 de                	mov    %ebx,%esi
  800310:	89 d1                	mov    %edx,%ecx
  800312:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800314:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80031a:	b9 56 00 00 00       	mov    $0x56,%ecx
  80031f:	b0 00                	mov    $0x0,%al
  800321:	89 d7                	mov    %edx,%edi
  800323:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800325:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80032c:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80032f:	83 ec 08             	sub    $0x8,%esp
  800332:	50                   	push   %eax
  800333:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800339:	50                   	push   %eax
  80033a:	e8 5c 18 00 00       	call   801b9b <sys_utilities>
  80033f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800342:	e8 dc 13 00 00       	call   801723 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800347:	83 ec 0c             	sub    $0xc,%esp
  80034a:	68 10 22 80 00       	push   $0x802210
  80034f:	e8 7b 04 00 00       	call   8007cf <cprintf>
  800354:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800357:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80035a:	85 c0                	test   %eax,%eax
  80035c:	74 58                	je     8003b6 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80035e:	e8 56 18 00 00       	call   801bb9 <sys_get_optimal_num_faults>
  800363:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800366:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80036c:	bb d7 23 80 00       	mov    $0x8023d7,%ebx
  800371:	ba 11 00 00 00       	mov    $0x11,%edx
  800376:	89 c7                	mov    %eax,%edi
  800378:	89 de                	mov    %ebx,%esi
  80037a:	89 d1                	mov    %edx,%ecx
  80037c:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80037e:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800381:	b9 53 00 00 00       	mov    $0x53,%ecx
  800386:	b0 00                	mov    $0x0,%al
  800388:	89 d7                	mov    %edx,%edi
  80038a:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80038c:	83 ec 08             	sub    $0x8,%esp
  80038f:	ff 75 dc             	pushl  -0x24(%ebp)
  800392:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800398:	50                   	push   %eax
  800399:	e8 fd 17 00 00       	call   801b9b <sys_utilities>
  80039e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003a1:	83 ec 08             	sub    $0x8,%esp
  8003a4:	ff 75 dc             	pushl  -0x24(%ebp)
  8003a7:	68 38 22 80 00       	push   $0x802238
  8003ac:	e8 1e 04 00 00       	call   8007cf <cprintf>
  8003b1:	83 c4 10             	add    $0x10,%esp
  8003b4:	eb 59                	jmp    80040f <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003b6:	a1 20 30 80 00       	mov    0x803020,%eax
  8003bb:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8003c1:	a1 20 30 80 00       	mov    0x803020,%eax
  8003c6:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8003cc:	83 ec 04             	sub    $0x4,%esp
  8003cf:	52                   	push   %edx
  8003d0:	50                   	push   %eax
  8003d1:	68 5c 22 80 00       	push   $0x80225c
  8003d6:	e8 f4 03 00 00       	call   8007cf <cprintf>
  8003db:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003de:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e3:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8003e9:	a1 20 30 80 00       	mov    0x803020,%eax
  8003ee:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8003f4:	a1 20 30 80 00       	mov    0x803020,%eax
  8003f9:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8003ff:	51                   	push   %ecx
  800400:	52                   	push   %edx
  800401:	50                   	push   %eax
  800402:	68 88 22 80 00       	push   $0x802288
  800407:	e8 c3 03 00 00       	call   8007cf <cprintf>
  80040c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80040f:	a1 20 30 80 00       	mov    0x803020,%eax
  800414:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80041a:	83 ec 08             	sub    $0x8,%esp
  80041d:	50                   	push   %eax
  80041e:	68 e5 22 80 00       	push   $0x8022e5
  800423:	e8 a7 03 00 00       	call   8007cf <cprintf>
  800428:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80042b:	83 ec 0c             	sub    $0xc,%esp
  80042e:	68 fe 22 80 00       	push   $0x8022fe
  800433:	e8 97 03 00 00       	call   8007cf <cprintf>
  800438:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80043b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800442:	eb 28                	jmp    80046c <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800444:	a1 20 30 80 00       	mov    0x803020,%eax
  800449:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80044c:	81 c2 74 04 00 00    	add    $0x474,%edx
  800452:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800455:	83 ec 04             	sub    $0x4,%esp
  800458:	50                   	push   %eax
  800459:	ff 75 e4             	pushl  -0x1c(%ebp)
  80045c:	68 1a 23 80 00       	push   $0x80231a
  800461:	e8 69 03 00 00       	call   8007cf <cprintf>
  800466:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800469:	ff 45 e4             	incl   -0x1c(%ebp)
  80046c:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800470:	7e d2                	jle    800444 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800472:	83 ec 0c             	sub    $0xc,%esp
  800475:	68 29 23 80 00       	push   $0x802329
  80047a:	e8 50 03 00 00       	call   8007cf <cprintf>
  80047f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800482:	a1 20 30 80 00       	mov    0x803020,%eax
  800487:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80048d:	83 ec 08             	sub    $0x8,%esp
  800490:	50                   	push   %eax
  800491:	68 30 23 80 00       	push   $0x802330
  800496:	e8 34 03 00 00       	call   8007cf <cprintf>
  80049b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80049e:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a3:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004a9:	83 ec 08             	sub    $0x8,%esp
  8004ac:	50                   	push   %eax
  8004ad:	68 50 23 80 00       	push   $0x802350
  8004b2:	e8 18 03 00 00       	call   8007cf <cprintf>
  8004b7:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004ba:	83 ec 0c             	sub    $0xc,%esp
  8004bd:	68 10 22 80 00       	push   $0x802210
  8004c2:	e8 08 03 00 00       	call   8007cf <cprintf>
  8004c7:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004ca:	e8 6e 12 00 00       	call   80173d <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004cf:	e8 1f 00 00 00       	call   8004f3 <exit>
}
  8004d4:	90                   	nop
  8004d5:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004d8:	5b                   	pop    %ebx
  8004d9:	5e                   	pop    %esi
  8004da:	5f                   	pop    %edi
  8004db:	5d                   	pop    %ebp
  8004dc:	c3                   	ret    

008004dd <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004dd:	55                   	push   %ebp
  8004de:	89 e5                	mov    %esp,%ebp
  8004e0:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004e3:	83 ec 0c             	sub    $0xc,%esp
  8004e6:	6a 00                	push   $0x0
  8004e8:	e8 7a 14 00 00       	call   801967 <sys_destroy_env>
  8004ed:	83 c4 10             	add    $0x10,%esp
}
  8004f0:	90                   	nop
  8004f1:	c9                   	leave  
  8004f2:	c3                   	ret    

008004f3 <exit>:

void
exit(void)
{
  8004f3:	55                   	push   %ebp
  8004f4:	89 e5                	mov    %esp,%ebp
  8004f6:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004f9:	e8 cf 14 00 00       	call   8019cd <sys_exit_env>
}
  8004fe:	90                   	nop
  8004ff:	c9                   	leave  
  800500:	c3                   	ret    

00800501 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800501:	55                   	push   %ebp
  800502:	89 e5                	mov    %esp,%ebp
  800504:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800507:	8d 45 10             	lea    0x10(%ebp),%eax
  80050a:	83 c0 04             	add    $0x4,%eax
  80050d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800510:	a1 28 31 80 00       	mov    0x803128,%eax
  800515:	85 c0                	test   %eax,%eax
  800517:	74 16                	je     80052f <_panic+0x2e>
		cprintf("%s: ", argv0);
  800519:	a1 28 31 80 00       	mov    0x803128,%eax
  80051e:	83 ec 08             	sub    $0x8,%esp
  800521:	50                   	push   %eax
  800522:	68 3c 24 80 00       	push   $0x80243c
  800527:	e8 a3 02 00 00       	call   8007cf <cprintf>
  80052c:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80052f:	a1 04 30 80 00       	mov    0x803004,%eax
  800534:	83 ec 0c             	sub    $0xc,%esp
  800537:	ff 75 0c             	pushl  0xc(%ebp)
  80053a:	ff 75 08             	pushl  0x8(%ebp)
  80053d:	50                   	push   %eax
  80053e:	68 44 24 80 00       	push   $0x802444
  800543:	6a 74                	push   $0x74
  800545:	e8 b2 02 00 00       	call   8007fc <cprintf_colored>
  80054a:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80054d:	8b 45 10             	mov    0x10(%ebp),%eax
  800550:	83 ec 08             	sub    $0x8,%esp
  800553:	ff 75 f4             	pushl  -0xc(%ebp)
  800556:	50                   	push   %eax
  800557:	e8 04 02 00 00       	call   800760 <vcprintf>
  80055c:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80055f:	83 ec 08             	sub    $0x8,%esp
  800562:	6a 00                	push   $0x0
  800564:	68 6c 24 80 00       	push   $0x80246c
  800569:	e8 f2 01 00 00       	call   800760 <vcprintf>
  80056e:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800571:	e8 7d ff ff ff       	call   8004f3 <exit>

	// should not return here
	while (1) ;
  800576:	eb fe                	jmp    800576 <_panic+0x75>

00800578 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800578:	55                   	push   %ebp
  800579:	89 e5                	mov    %esp,%ebp
  80057b:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80057e:	a1 20 30 80 00       	mov    0x803020,%eax
  800583:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800589:	8b 45 0c             	mov    0xc(%ebp),%eax
  80058c:	39 c2                	cmp    %eax,%edx
  80058e:	74 14                	je     8005a4 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800590:	83 ec 04             	sub    $0x4,%esp
  800593:	68 70 24 80 00       	push   $0x802470
  800598:	6a 26                	push   $0x26
  80059a:	68 bc 24 80 00       	push   $0x8024bc
  80059f:	e8 5d ff ff ff       	call   800501 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005a4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005ab:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005b2:	e9 c5 00 00 00       	jmp    80067c <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005ba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c4:	01 d0                	add    %edx,%eax
  8005c6:	8b 00                	mov    (%eax),%eax
  8005c8:	85 c0                	test   %eax,%eax
  8005ca:	75 08                	jne    8005d4 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8005cc:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005cf:	e9 a5 00 00 00       	jmp    800679 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005d4:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005db:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005e2:	eb 69                	jmp    80064d <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005e4:	a1 20 30 80 00       	mov    0x803020,%eax
  8005e9:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005ef:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005f2:	89 d0                	mov    %edx,%eax
  8005f4:	01 c0                	add    %eax,%eax
  8005f6:	01 d0                	add    %edx,%eax
  8005f8:	c1 e0 03             	shl    $0x3,%eax
  8005fb:	01 c8                	add    %ecx,%eax
  8005fd:	8a 40 04             	mov    0x4(%eax),%al
  800600:	84 c0                	test   %al,%al
  800602:	75 46                	jne    80064a <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800604:	a1 20 30 80 00       	mov    0x803020,%eax
  800609:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80060f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800612:	89 d0                	mov    %edx,%eax
  800614:	01 c0                	add    %eax,%eax
  800616:	01 d0                	add    %edx,%eax
  800618:	c1 e0 03             	shl    $0x3,%eax
  80061b:	01 c8                	add    %ecx,%eax
  80061d:	8b 00                	mov    (%eax),%eax
  80061f:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800622:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800625:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80062a:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80062c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80062f:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800636:	8b 45 08             	mov    0x8(%ebp),%eax
  800639:	01 c8                	add    %ecx,%eax
  80063b:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80063d:	39 c2                	cmp    %eax,%edx
  80063f:	75 09                	jne    80064a <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800641:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800648:	eb 15                	jmp    80065f <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80064a:	ff 45 e8             	incl   -0x18(%ebp)
  80064d:	a1 20 30 80 00       	mov    0x803020,%eax
  800652:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800658:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80065b:	39 c2                	cmp    %eax,%edx
  80065d:	77 85                	ja     8005e4 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80065f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800663:	75 14                	jne    800679 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800665:	83 ec 04             	sub    $0x4,%esp
  800668:	68 c8 24 80 00       	push   $0x8024c8
  80066d:	6a 3a                	push   $0x3a
  80066f:	68 bc 24 80 00       	push   $0x8024bc
  800674:	e8 88 fe ff ff       	call   800501 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800679:	ff 45 f0             	incl   -0x10(%ebp)
  80067c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80067f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800682:	0f 8c 2f ff ff ff    	jl     8005b7 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800688:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80068f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800696:	eb 26                	jmp    8006be <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800698:	a1 20 30 80 00       	mov    0x803020,%eax
  80069d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006a3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006a6:	89 d0                	mov    %edx,%eax
  8006a8:	01 c0                	add    %eax,%eax
  8006aa:	01 d0                	add    %edx,%eax
  8006ac:	c1 e0 03             	shl    $0x3,%eax
  8006af:	01 c8                	add    %ecx,%eax
  8006b1:	8a 40 04             	mov    0x4(%eax),%al
  8006b4:	3c 01                	cmp    $0x1,%al
  8006b6:	75 03                	jne    8006bb <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006b8:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006bb:	ff 45 e0             	incl   -0x20(%ebp)
  8006be:	a1 20 30 80 00       	mov    0x803020,%eax
  8006c3:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8006c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006cc:	39 c2                	cmp    %eax,%edx
  8006ce:	77 c8                	ja     800698 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006d3:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006d6:	74 14                	je     8006ec <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006d8:	83 ec 04             	sub    $0x4,%esp
  8006db:	68 1c 25 80 00       	push   $0x80251c
  8006e0:	6a 44                	push   $0x44
  8006e2:	68 bc 24 80 00       	push   $0x8024bc
  8006e7:	e8 15 fe ff ff       	call   800501 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006ec:	90                   	nop
  8006ed:	c9                   	leave  
  8006ee:	c3                   	ret    

008006ef <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006ef:	55                   	push   %ebp
  8006f0:	89 e5                	mov    %esp,%ebp
  8006f2:	53                   	push   %ebx
  8006f3:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006f9:	8b 00                	mov    (%eax),%eax
  8006fb:	8d 48 01             	lea    0x1(%eax),%ecx
  8006fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800701:	89 0a                	mov    %ecx,(%edx)
  800703:	8b 55 08             	mov    0x8(%ebp),%edx
  800706:	88 d1                	mov    %dl,%cl
  800708:	8b 55 0c             	mov    0xc(%ebp),%edx
  80070b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80070f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800712:	8b 00                	mov    (%eax),%eax
  800714:	3d ff 00 00 00       	cmp    $0xff,%eax
  800719:	75 30                	jne    80074b <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80071b:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800721:	a0 40 30 80 00       	mov    0x803040,%al
  800726:	0f b6 c0             	movzbl %al,%eax
  800729:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80072c:	8b 09                	mov    (%ecx),%ecx
  80072e:	89 cb                	mov    %ecx,%ebx
  800730:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800733:	83 c1 08             	add    $0x8,%ecx
  800736:	52                   	push   %edx
  800737:	50                   	push   %eax
  800738:	53                   	push   %ebx
  800739:	51                   	push   %ecx
  80073a:	e8 a0 0f 00 00       	call   8016df <sys_cputs>
  80073f:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800742:	8b 45 0c             	mov    0xc(%ebp),%eax
  800745:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80074b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80074e:	8b 40 04             	mov    0x4(%eax),%eax
  800751:	8d 50 01             	lea    0x1(%eax),%edx
  800754:	8b 45 0c             	mov    0xc(%ebp),%eax
  800757:	89 50 04             	mov    %edx,0x4(%eax)
}
  80075a:	90                   	nop
  80075b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80075e:	c9                   	leave  
  80075f:	c3                   	ret    

00800760 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800760:	55                   	push   %ebp
  800761:	89 e5                	mov    %esp,%ebp
  800763:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800769:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800770:	00 00 00 
	b.cnt = 0;
  800773:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80077a:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80077d:	ff 75 0c             	pushl  0xc(%ebp)
  800780:	ff 75 08             	pushl  0x8(%ebp)
  800783:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800789:	50                   	push   %eax
  80078a:	68 ef 06 80 00       	push   $0x8006ef
  80078f:	e8 5a 02 00 00       	call   8009ee <vprintfmt>
  800794:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800797:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80079d:	a0 40 30 80 00       	mov    0x803040,%al
  8007a2:	0f b6 c0             	movzbl %al,%eax
  8007a5:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007ab:	52                   	push   %edx
  8007ac:	50                   	push   %eax
  8007ad:	51                   	push   %ecx
  8007ae:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007b4:	83 c0 08             	add    $0x8,%eax
  8007b7:	50                   	push   %eax
  8007b8:	e8 22 0f 00 00       	call   8016df <sys_cputs>
  8007bd:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007c0:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8007c7:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007cd:	c9                   	leave  
  8007ce:	c3                   	ret    

008007cf <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007cf:	55                   	push   %ebp
  8007d0:	89 e5                	mov    %esp,%ebp
  8007d2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007d5:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8007dc:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007df:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e5:	83 ec 08             	sub    $0x8,%esp
  8007e8:	ff 75 f4             	pushl  -0xc(%ebp)
  8007eb:	50                   	push   %eax
  8007ec:	e8 6f ff ff ff       	call   800760 <vcprintf>
  8007f1:	83 c4 10             	add    $0x10,%esp
  8007f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8007f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007fa:	c9                   	leave  
  8007fb:	c3                   	ret    

008007fc <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007fc:	55                   	push   %ebp
  8007fd:	89 e5                	mov    %esp,%ebp
  8007ff:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800802:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800809:	8b 45 08             	mov    0x8(%ebp),%eax
  80080c:	c1 e0 08             	shl    $0x8,%eax
  80080f:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800814:	8d 45 0c             	lea    0xc(%ebp),%eax
  800817:	83 c0 04             	add    $0x4,%eax
  80081a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80081d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800820:	83 ec 08             	sub    $0x8,%esp
  800823:	ff 75 f4             	pushl  -0xc(%ebp)
  800826:	50                   	push   %eax
  800827:	e8 34 ff ff ff       	call   800760 <vcprintf>
  80082c:	83 c4 10             	add    $0x10,%esp
  80082f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800832:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800839:	07 00 00 

	return cnt;
  80083c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80083f:	c9                   	leave  
  800840:	c3                   	ret    

00800841 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800841:	55                   	push   %ebp
  800842:	89 e5                	mov    %esp,%ebp
  800844:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800847:	e8 d7 0e 00 00       	call   801723 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80084c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80084f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800852:	8b 45 08             	mov    0x8(%ebp),%eax
  800855:	83 ec 08             	sub    $0x8,%esp
  800858:	ff 75 f4             	pushl  -0xc(%ebp)
  80085b:	50                   	push   %eax
  80085c:	e8 ff fe ff ff       	call   800760 <vcprintf>
  800861:	83 c4 10             	add    $0x10,%esp
  800864:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800867:	e8 d1 0e 00 00       	call   80173d <sys_unlock_cons>
	return cnt;
  80086c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80086f:	c9                   	leave  
  800870:	c3                   	ret    

00800871 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800871:	55                   	push   %ebp
  800872:	89 e5                	mov    %esp,%ebp
  800874:	53                   	push   %ebx
  800875:	83 ec 14             	sub    $0x14,%esp
  800878:	8b 45 10             	mov    0x10(%ebp),%eax
  80087b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80087e:	8b 45 14             	mov    0x14(%ebp),%eax
  800881:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800884:	8b 45 18             	mov    0x18(%ebp),%eax
  800887:	ba 00 00 00 00       	mov    $0x0,%edx
  80088c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80088f:	77 55                	ja     8008e6 <printnum+0x75>
  800891:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800894:	72 05                	jb     80089b <printnum+0x2a>
  800896:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800899:	77 4b                	ja     8008e6 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80089b:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80089e:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008a1:	8b 45 18             	mov    0x18(%ebp),%eax
  8008a4:	ba 00 00 00 00       	mov    $0x0,%edx
  8008a9:	52                   	push   %edx
  8008aa:	50                   	push   %eax
  8008ab:	ff 75 f4             	pushl  -0xc(%ebp)
  8008ae:	ff 75 f0             	pushl  -0x10(%ebp)
  8008b1:	e8 32 14 00 00       	call   801ce8 <__udivdi3>
  8008b6:	83 c4 10             	add    $0x10,%esp
  8008b9:	83 ec 04             	sub    $0x4,%esp
  8008bc:	ff 75 20             	pushl  0x20(%ebp)
  8008bf:	53                   	push   %ebx
  8008c0:	ff 75 18             	pushl  0x18(%ebp)
  8008c3:	52                   	push   %edx
  8008c4:	50                   	push   %eax
  8008c5:	ff 75 0c             	pushl  0xc(%ebp)
  8008c8:	ff 75 08             	pushl  0x8(%ebp)
  8008cb:	e8 a1 ff ff ff       	call   800871 <printnum>
  8008d0:	83 c4 20             	add    $0x20,%esp
  8008d3:	eb 1a                	jmp    8008ef <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008d5:	83 ec 08             	sub    $0x8,%esp
  8008d8:	ff 75 0c             	pushl  0xc(%ebp)
  8008db:	ff 75 20             	pushl  0x20(%ebp)
  8008de:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e1:	ff d0                	call   *%eax
  8008e3:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008e6:	ff 4d 1c             	decl   0x1c(%ebp)
  8008e9:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008ed:	7f e6                	jg     8008d5 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008ef:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008f2:	bb 00 00 00 00       	mov    $0x0,%ebx
  8008f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008fa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008fd:	53                   	push   %ebx
  8008fe:	51                   	push   %ecx
  8008ff:	52                   	push   %edx
  800900:	50                   	push   %eax
  800901:	e8 f2 14 00 00       	call   801df8 <__umoddi3>
  800906:	83 c4 10             	add    $0x10,%esp
  800909:	05 94 27 80 00       	add    $0x802794,%eax
  80090e:	8a 00                	mov    (%eax),%al
  800910:	0f be c0             	movsbl %al,%eax
  800913:	83 ec 08             	sub    $0x8,%esp
  800916:	ff 75 0c             	pushl  0xc(%ebp)
  800919:	50                   	push   %eax
  80091a:	8b 45 08             	mov    0x8(%ebp),%eax
  80091d:	ff d0                	call   *%eax
  80091f:	83 c4 10             	add    $0x10,%esp
}
  800922:	90                   	nop
  800923:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800926:	c9                   	leave  
  800927:	c3                   	ret    

00800928 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800928:	55                   	push   %ebp
  800929:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80092b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80092f:	7e 1c                	jle    80094d <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800931:	8b 45 08             	mov    0x8(%ebp),%eax
  800934:	8b 00                	mov    (%eax),%eax
  800936:	8d 50 08             	lea    0x8(%eax),%edx
  800939:	8b 45 08             	mov    0x8(%ebp),%eax
  80093c:	89 10                	mov    %edx,(%eax)
  80093e:	8b 45 08             	mov    0x8(%ebp),%eax
  800941:	8b 00                	mov    (%eax),%eax
  800943:	83 e8 08             	sub    $0x8,%eax
  800946:	8b 50 04             	mov    0x4(%eax),%edx
  800949:	8b 00                	mov    (%eax),%eax
  80094b:	eb 40                	jmp    80098d <getuint+0x65>
	else if (lflag)
  80094d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800951:	74 1e                	je     800971 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800953:	8b 45 08             	mov    0x8(%ebp),%eax
  800956:	8b 00                	mov    (%eax),%eax
  800958:	8d 50 04             	lea    0x4(%eax),%edx
  80095b:	8b 45 08             	mov    0x8(%ebp),%eax
  80095e:	89 10                	mov    %edx,(%eax)
  800960:	8b 45 08             	mov    0x8(%ebp),%eax
  800963:	8b 00                	mov    (%eax),%eax
  800965:	83 e8 04             	sub    $0x4,%eax
  800968:	8b 00                	mov    (%eax),%eax
  80096a:	ba 00 00 00 00       	mov    $0x0,%edx
  80096f:	eb 1c                	jmp    80098d <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800971:	8b 45 08             	mov    0x8(%ebp),%eax
  800974:	8b 00                	mov    (%eax),%eax
  800976:	8d 50 04             	lea    0x4(%eax),%edx
  800979:	8b 45 08             	mov    0x8(%ebp),%eax
  80097c:	89 10                	mov    %edx,(%eax)
  80097e:	8b 45 08             	mov    0x8(%ebp),%eax
  800981:	8b 00                	mov    (%eax),%eax
  800983:	83 e8 04             	sub    $0x4,%eax
  800986:	8b 00                	mov    (%eax),%eax
  800988:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80098d:	5d                   	pop    %ebp
  80098e:	c3                   	ret    

0080098f <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80098f:	55                   	push   %ebp
  800990:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800992:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800996:	7e 1c                	jle    8009b4 <getint+0x25>
		return va_arg(*ap, long long);
  800998:	8b 45 08             	mov    0x8(%ebp),%eax
  80099b:	8b 00                	mov    (%eax),%eax
  80099d:	8d 50 08             	lea    0x8(%eax),%edx
  8009a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a3:	89 10                	mov    %edx,(%eax)
  8009a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a8:	8b 00                	mov    (%eax),%eax
  8009aa:	83 e8 08             	sub    $0x8,%eax
  8009ad:	8b 50 04             	mov    0x4(%eax),%edx
  8009b0:	8b 00                	mov    (%eax),%eax
  8009b2:	eb 38                	jmp    8009ec <getint+0x5d>
	else if (lflag)
  8009b4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009b8:	74 1a                	je     8009d4 <getint+0x45>
		return va_arg(*ap, long);
  8009ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8009bd:	8b 00                	mov    (%eax),%eax
  8009bf:	8d 50 04             	lea    0x4(%eax),%edx
  8009c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c5:	89 10                	mov    %edx,(%eax)
  8009c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ca:	8b 00                	mov    (%eax),%eax
  8009cc:	83 e8 04             	sub    $0x4,%eax
  8009cf:	8b 00                	mov    (%eax),%eax
  8009d1:	99                   	cltd   
  8009d2:	eb 18                	jmp    8009ec <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d7:	8b 00                	mov    (%eax),%eax
  8009d9:	8d 50 04             	lea    0x4(%eax),%edx
  8009dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009df:	89 10                	mov    %edx,(%eax)
  8009e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e4:	8b 00                	mov    (%eax),%eax
  8009e6:	83 e8 04             	sub    $0x4,%eax
  8009e9:	8b 00                	mov    (%eax),%eax
  8009eb:	99                   	cltd   
}
  8009ec:	5d                   	pop    %ebp
  8009ed:	c3                   	ret    

008009ee <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009ee:	55                   	push   %ebp
  8009ef:	89 e5                	mov    %esp,%ebp
  8009f1:	56                   	push   %esi
  8009f2:	53                   	push   %ebx
  8009f3:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009f6:	eb 17                	jmp    800a0f <vprintfmt+0x21>
			if (ch == '\0')
  8009f8:	85 db                	test   %ebx,%ebx
  8009fa:	0f 84 c1 03 00 00    	je     800dc1 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a00:	83 ec 08             	sub    $0x8,%esp
  800a03:	ff 75 0c             	pushl  0xc(%ebp)
  800a06:	53                   	push   %ebx
  800a07:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0a:	ff d0                	call   *%eax
  800a0c:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a0f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a12:	8d 50 01             	lea    0x1(%eax),%edx
  800a15:	89 55 10             	mov    %edx,0x10(%ebp)
  800a18:	8a 00                	mov    (%eax),%al
  800a1a:	0f b6 d8             	movzbl %al,%ebx
  800a1d:	83 fb 25             	cmp    $0x25,%ebx
  800a20:	75 d6                	jne    8009f8 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a22:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a26:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a2d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a34:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a3b:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a42:	8b 45 10             	mov    0x10(%ebp),%eax
  800a45:	8d 50 01             	lea    0x1(%eax),%edx
  800a48:	89 55 10             	mov    %edx,0x10(%ebp)
  800a4b:	8a 00                	mov    (%eax),%al
  800a4d:	0f b6 d8             	movzbl %al,%ebx
  800a50:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a53:	83 f8 5b             	cmp    $0x5b,%eax
  800a56:	0f 87 3d 03 00 00    	ja     800d99 <vprintfmt+0x3ab>
  800a5c:	8b 04 85 b8 27 80 00 	mov    0x8027b8(,%eax,4),%eax
  800a63:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a65:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a69:	eb d7                	jmp    800a42 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a6b:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a6f:	eb d1                	jmp    800a42 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a71:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a78:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a7b:	89 d0                	mov    %edx,%eax
  800a7d:	c1 e0 02             	shl    $0x2,%eax
  800a80:	01 d0                	add    %edx,%eax
  800a82:	01 c0                	add    %eax,%eax
  800a84:	01 d8                	add    %ebx,%eax
  800a86:	83 e8 30             	sub    $0x30,%eax
  800a89:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a8c:	8b 45 10             	mov    0x10(%ebp),%eax
  800a8f:	8a 00                	mov    (%eax),%al
  800a91:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a94:	83 fb 2f             	cmp    $0x2f,%ebx
  800a97:	7e 3e                	jle    800ad7 <vprintfmt+0xe9>
  800a99:	83 fb 39             	cmp    $0x39,%ebx
  800a9c:	7f 39                	jg     800ad7 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a9e:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800aa1:	eb d5                	jmp    800a78 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800aa3:	8b 45 14             	mov    0x14(%ebp),%eax
  800aa6:	83 c0 04             	add    $0x4,%eax
  800aa9:	89 45 14             	mov    %eax,0x14(%ebp)
  800aac:	8b 45 14             	mov    0x14(%ebp),%eax
  800aaf:	83 e8 04             	sub    $0x4,%eax
  800ab2:	8b 00                	mov    (%eax),%eax
  800ab4:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800ab7:	eb 1f                	jmp    800ad8 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800ab9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800abd:	79 83                	jns    800a42 <vprintfmt+0x54>
				width = 0;
  800abf:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800ac6:	e9 77 ff ff ff       	jmp    800a42 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800acb:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800ad2:	e9 6b ff ff ff       	jmp    800a42 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800ad7:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800ad8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800adc:	0f 89 60 ff ff ff    	jns    800a42 <vprintfmt+0x54>
				width = precision, precision = -1;
  800ae2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ae5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800ae8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800aef:	e9 4e ff ff ff       	jmp    800a42 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800af4:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800af7:	e9 46 ff ff ff       	jmp    800a42 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800afc:	8b 45 14             	mov    0x14(%ebp),%eax
  800aff:	83 c0 04             	add    $0x4,%eax
  800b02:	89 45 14             	mov    %eax,0x14(%ebp)
  800b05:	8b 45 14             	mov    0x14(%ebp),%eax
  800b08:	83 e8 04             	sub    $0x4,%eax
  800b0b:	8b 00                	mov    (%eax),%eax
  800b0d:	83 ec 08             	sub    $0x8,%esp
  800b10:	ff 75 0c             	pushl  0xc(%ebp)
  800b13:	50                   	push   %eax
  800b14:	8b 45 08             	mov    0x8(%ebp),%eax
  800b17:	ff d0                	call   *%eax
  800b19:	83 c4 10             	add    $0x10,%esp
			break;
  800b1c:	e9 9b 02 00 00       	jmp    800dbc <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b21:	8b 45 14             	mov    0x14(%ebp),%eax
  800b24:	83 c0 04             	add    $0x4,%eax
  800b27:	89 45 14             	mov    %eax,0x14(%ebp)
  800b2a:	8b 45 14             	mov    0x14(%ebp),%eax
  800b2d:	83 e8 04             	sub    $0x4,%eax
  800b30:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b32:	85 db                	test   %ebx,%ebx
  800b34:	79 02                	jns    800b38 <vprintfmt+0x14a>
				err = -err;
  800b36:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b38:	83 fb 64             	cmp    $0x64,%ebx
  800b3b:	7f 0b                	jg     800b48 <vprintfmt+0x15a>
  800b3d:	8b 34 9d 00 26 80 00 	mov    0x802600(,%ebx,4),%esi
  800b44:	85 f6                	test   %esi,%esi
  800b46:	75 19                	jne    800b61 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b48:	53                   	push   %ebx
  800b49:	68 a5 27 80 00       	push   $0x8027a5
  800b4e:	ff 75 0c             	pushl  0xc(%ebp)
  800b51:	ff 75 08             	pushl  0x8(%ebp)
  800b54:	e8 70 02 00 00       	call   800dc9 <printfmt>
  800b59:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b5c:	e9 5b 02 00 00       	jmp    800dbc <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b61:	56                   	push   %esi
  800b62:	68 ae 27 80 00       	push   $0x8027ae
  800b67:	ff 75 0c             	pushl  0xc(%ebp)
  800b6a:	ff 75 08             	pushl  0x8(%ebp)
  800b6d:	e8 57 02 00 00       	call   800dc9 <printfmt>
  800b72:	83 c4 10             	add    $0x10,%esp
			break;
  800b75:	e9 42 02 00 00       	jmp    800dbc <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b7a:	8b 45 14             	mov    0x14(%ebp),%eax
  800b7d:	83 c0 04             	add    $0x4,%eax
  800b80:	89 45 14             	mov    %eax,0x14(%ebp)
  800b83:	8b 45 14             	mov    0x14(%ebp),%eax
  800b86:	83 e8 04             	sub    $0x4,%eax
  800b89:	8b 30                	mov    (%eax),%esi
  800b8b:	85 f6                	test   %esi,%esi
  800b8d:	75 05                	jne    800b94 <vprintfmt+0x1a6>
				p = "(null)";
  800b8f:	be b1 27 80 00       	mov    $0x8027b1,%esi
			if (width > 0 && padc != '-')
  800b94:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b98:	7e 6d                	jle    800c07 <vprintfmt+0x219>
  800b9a:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b9e:	74 67                	je     800c07 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ba0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ba3:	83 ec 08             	sub    $0x8,%esp
  800ba6:	50                   	push   %eax
  800ba7:	56                   	push   %esi
  800ba8:	e8 1e 03 00 00       	call   800ecb <strnlen>
  800bad:	83 c4 10             	add    $0x10,%esp
  800bb0:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800bb3:	eb 16                	jmp    800bcb <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bb5:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bb9:	83 ec 08             	sub    $0x8,%esp
  800bbc:	ff 75 0c             	pushl  0xc(%ebp)
  800bbf:	50                   	push   %eax
  800bc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc3:	ff d0                	call   *%eax
  800bc5:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800bc8:	ff 4d e4             	decl   -0x1c(%ebp)
  800bcb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bcf:	7f e4                	jg     800bb5 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bd1:	eb 34                	jmp    800c07 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800bd3:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800bd7:	74 1c                	je     800bf5 <vprintfmt+0x207>
  800bd9:	83 fb 1f             	cmp    $0x1f,%ebx
  800bdc:	7e 05                	jle    800be3 <vprintfmt+0x1f5>
  800bde:	83 fb 7e             	cmp    $0x7e,%ebx
  800be1:	7e 12                	jle    800bf5 <vprintfmt+0x207>
					putch('?', putdat);
  800be3:	83 ec 08             	sub    $0x8,%esp
  800be6:	ff 75 0c             	pushl  0xc(%ebp)
  800be9:	6a 3f                	push   $0x3f
  800beb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bee:	ff d0                	call   *%eax
  800bf0:	83 c4 10             	add    $0x10,%esp
  800bf3:	eb 0f                	jmp    800c04 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800bf5:	83 ec 08             	sub    $0x8,%esp
  800bf8:	ff 75 0c             	pushl  0xc(%ebp)
  800bfb:	53                   	push   %ebx
  800bfc:	8b 45 08             	mov    0x8(%ebp),%eax
  800bff:	ff d0                	call   *%eax
  800c01:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c04:	ff 4d e4             	decl   -0x1c(%ebp)
  800c07:	89 f0                	mov    %esi,%eax
  800c09:	8d 70 01             	lea    0x1(%eax),%esi
  800c0c:	8a 00                	mov    (%eax),%al
  800c0e:	0f be d8             	movsbl %al,%ebx
  800c11:	85 db                	test   %ebx,%ebx
  800c13:	74 24                	je     800c39 <vprintfmt+0x24b>
  800c15:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c19:	78 b8                	js     800bd3 <vprintfmt+0x1e5>
  800c1b:	ff 4d e0             	decl   -0x20(%ebp)
  800c1e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c22:	79 af                	jns    800bd3 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c24:	eb 13                	jmp    800c39 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c26:	83 ec 08             	sub    $0x8,%esp
  800c29:	ff 75 0c             	pushl  0xc(%ebp)
  800c2c:	6a 20                	push   $0x20
  800c2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c31:	ff d0                	call   *%eax
  800c33:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c36:	ff 4d e4             	decl   -0x1c(%ebp)
  800c39:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c3d:	7f e7                	jg     800c26 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c3f:	e9 78 01 00 00       	jmp    800dbc <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c44:	83 ec 08             	sub    $0x8,%esp
  800c47:	ff 75 e8             	pushl  -0x18(%ebp)
  800c4a:	8d 45 14             	lea    0x14(%ebp),%eax
  800c4d:	50                   	push   %eax
  800c4e:	e8 3c fd ff ff       	call   80098f <getint>
  800c53:	83 c4 10             	add    $0x10,%esp
  800c56:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c59:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c5c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c5f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c62:	85 d2                	test   %edx,%edx
  800c64:	79 23                	jns    800c89 <vprintfmt+0x29b>
				putch('-', putdat);
  800c66:	83 ec 08             	sub    $0x8,%esp
  800c69:	ff 75 0c             	pushl  0xc(%ebp)
  800c6c:	6a 2d                	push   $0x2d
  800c6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c71:	ff d0                	call   *%eax
  800c73:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c76:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c79:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c7c:	f7 d8                	neg    %eax
  800c7e:	83 d2 00             	adc    $0x0,%edx
  800c81:	f7 da                	neg    %edx
  800c83:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c86:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c89:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c90:	e9 bc 00 00 00       	jmp    800d51 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c95:	83 ec 08             	sub    $0x8,%esp
  800c98:	ff 75 e8             	pushl  -0x18(%ebp)
  800c9b:	8d 45 14             	lea    0x14(%ebp),%eax
  800c9e:	50                   	push   %eax
  800c9f:	e8 84 fc ff ff       	call   800928 <getuint>
  800ca4:	83 c4 10             	add    $0x10,%esp
  800ca7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800caa:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800cad:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cb4:	e9 98 00 00 00       	jmp    800d51 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cb9:	83 ec 08             	sub    $0x8,%esp
  800cbc:	ff 75 0c             	pushl  0xc(%ebp)
  800cbf:	6a 58                	push   $0x58
  800cc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc4:	ff d0                	call   *%eax
  800cc6:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cc9:	83 ec 08             	sub    $0x8,%esp
  800ccc:	ff 75 0c             	pushl  0xc(%ebp)
  800ccf:	6a 58                	push   $0x58
  800cd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd4:	ff d0                	call   *%eax
  800cd6:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cd9:	83 ec 08             	sub    $0x8,%esp
  800cdc:	ff 75 0c             	pushl  0xc(%ebp)
  800cdf:	6a 58                	push   $0x58
  800ce1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce4:	ff d0                	call   *%eax
  800ce6:	83 c4 10             	add    $0x10,%esp
			break;
  800ce9:	e9 ce 00 00 00       	jmp    800dbc <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cee:	83 ec 08             	sub    $0x8,%esp
  800cf1:	ff 75 0c             	pushl  0xc(%ebp)
  800cf4:	6a 30                	push   $0x30
  800cf6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf9:	ff d0                	call   *%eax
  800cfb:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800cfe:	83 ec 08             	sub    $0x8,%esp
  800d01:	ff 75 0c             	pushl  0xc(%ebp)
  800d04:	6a 78                	push   $0x78
  800d06:	8b 45 08             	mov    0x8(%ebp),%eax
  800d09:	ff d0                	call   *%eax
  800d0b:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d0e:	8b 45 14             	mov    0x14(%ebp),%eax
  800d11:	83 c0 04             	add    $0x4,%eax
  800d14:	89 45 14             	mov    %eax,0x14(%ebp)
  800d17:	8b 45 14             	mov    0x14(%ebp),%eax
  800d1a:	83 e8 04             	sub    $0x4,%eax
  800d1d:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d1f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d22:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d29:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d30:	eb 1f                	jmp    800d51 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d32:	83 ec 08             	sub    $0x8,%esp
  800d35:	ff 75 e8             	pushl  -0x18(%ebp)
  800d38:	8d 45 14             	lea    0x14(%ebp),%eax
  800d3b:	50                   	push   %eax
  800d3c:	e8 e7 fb ff ff       	call   800928 <getuint>
  800d41:	83 c4 10             	add    $0x10,%esp
  800d44:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d47:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d4a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d51:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d55:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d58:	83 ec 04             	sub    $0x4,%esp
  800d5b:	52                   	push   %edx
  800d5c:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d5f:	50                   	push   %eax
  800d60:	ff 75 f4             	pushl  -0xc(%ebp)
  800d63:	ff 75 f0             	pushl  -0x10(%ebp)
  800d66:	ff 75 0c             	pushl  0xc(%ebp)
  800d69:	ff 75 08             	pushl  0x8(%ebp)
  800d6c:	e8 00 fb ff ff       	call   800871 <printnum>
  800d71:	83 c4 20             	add    $0x20,%esp
			break;
  800d74:	eb 46                	jmp    800dbc <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d76:	83 ec 08             	sub    $0x8,%esp
  800d79:	ff 75 0c             	pushl  0xc(%ebp)
  800d7c:	53                   	push   %ebx
  800d7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d80:	ff d0                	call   *%eax
  800d82:	83 c4 10             	add    $0x10,%esp
			break;
  800d85:	eb 35                	jmp    800dbc <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d87:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800d8e:	eb 2c                	jmp    800dbc <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d90:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800d97:	eb 23                	jmp    800dbc <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d99:	83 ec 08             	sub    $0x8,%esp
  800d9c:	ff 75 0c             	pushl  0xc(%ebp)
  800d9f:	6a 25                	push   $0x25
  800da1:	8b 45 08             	mov    0x8(%ebp),%eax
  800da4:	ff d0                	call   *%eax
  800da6:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800da9:	ff 4d 10             	decl   0x10(%ebp)
  800dac:	eb 03                	jmp    800db1 <vprintfmt+0x3c3>
  800dae:	ff 4d 10             	decl   0x10(%ebp)
  800db1:	8b 45 10             	mov    0x10(%ebp),%eax
  800db4:	48                   	dec    %eax
  800db5:	8a 00                	mov    (%eax),%al
  800db7:	3c 25                	cmp    $0x25,%al
  800db9:	75 f3                	jne    800dae <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800dbb:	90                   	nop
		}
	}
  800dbc:	e9 35 fc ff ff       	jmp    8009f6 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800dc1:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800dc2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800dc5:	5b                   	pop    %ebx
  800dc6:	5e                   	pop    %esi
  800dc7:	5d                   	pop    %ebp
  800dc8:	c3                   	ret    

00800dc9 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800dc9:	55                   	push   %ebp
  800dca:	89 e5                	mov    %esp,%ebp
  800dcc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800dcf:	8d 45 10             	lea    0x10(%ebp),%eax
  800dd2:	83 c0 04             	add    $0x4,%eax
  800dd5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800dd8:	8b 45 10             	mov    0x10(%ebp),%eax
  800ddb:	ff 75 f4             	pushl  -0xc(%ebp)
  800dde:	50                   	push   %eax
  800ddf:	ff 75 0c             	pushl  0xc(%ebp)
  800de2:	ff 75 08             	pushl  0x8(%ebp)
  800de5:	e8 04 fc ff ff       	call   8009ee <vprintfmt>
  800dea:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800ded:	90                   	nop
  800dee:	c9                   	leave  
  800def:	c3                   	ret    

00800df0 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800df0:	55                   	push   %ebp
  800df1:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800df3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df6:	8b 40 08             	mov    0x8(%eax),%eax
  800df9:	8d 50 01             	lea    0x1(%eax),%edx
  800dfc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dff:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e02:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e05:	8b 10                	mov    (%eax),%edx
  800e07:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e0a:	8b 40 04             	mov    0x4(%eax),%eax
  800e0d:	39 c2                	cmp    %eax,%edx
  800e0f:	73 12                	jae    800e23 <sprintputch+0x33>
		*b->buf++ = ch;
  800e11:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e14:	8b 00                	mov    (%eax),%eax
  800e16:	8d 48 01             	lea    0x1(%eax),%ecx
  800e19:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e1c:	89 0a                	mov    %ecx,(%edx)
  800e1e:	8b 55 08             	mov    0x8(%ebp),%edx
  800e21:	88 10                	mov    %dl,(%eax)
}
  800e23:	90                   	nop
  800e24:	5d                   	pop    %ebp
  800e25:	c3                   	ret    

00800e26 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e26:	55                   	push   %ebp
  800e27:	89 e5                	mov    %esp,%ebp
  800e29:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e32:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e35:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e38:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3b:	01 d0                	add    %edx,%eax
  800e3d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e40:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e47:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e4b:	74 06                	je     800e53 <vsnprintf+0x2d>
  800e4d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e51:	7f 07                	jg     800e5a <vsnprintf+0x34>
		return -E_INVAL;
  800e53:	b8 03 00 00 00       	mov    $0x3,%eax
  800e58:	eb 20                	jmp    800e7a <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e5a:	ff 75 14             	pushl  0x14(%ebp)
  800e5d:	ff 75 10             	pushl  0x10(%ebp)
  800e60:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e63:	50                   	push   %eax
  800e64:	68 f0 0d 80 00       	push   $0x800df0
  800e69:	e8 80 fb ff ff       	call   8009ee <vprintfmt>
  800e6e:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e71:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e74:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e77:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e7a:	c9                   	leave  
  800e7b:	c3                   	ret    

00800e7c <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e7c:	55                   	push   %ebp
  800e7d:	89 e5                	mov    %esp,%ebp
  800e7f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e82:	8d 45 10             	lea    0x10(%ebp),%eax
  800e85:	83 c0 04             	add    $0x4,%eax
  800e88:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e8b:	8b 45 10             	mov    0x10(%ebp),%eax
  800e8e:	ff 75 f4             	pushl  -0xc(%ebp)
  800e91:	50                   	push   %eax
  800e92:	ff 75 0c             	pushl  0xc(%ebp)
  800e95:	ff 75 08             	pushl  0x8(%ebp)
  800e98:	e8 89 ff ff ff       	call   800e26 <vsnprintf>
  800e9d:	83 c4 10             	add    $0x10,%esp
  800ea0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ea3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ea6:	c9                   	leave  
  800ea7:	c3                   	ret    

00800ea8 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ea8:	55                   	push   %ebp
  800ea9:	89 e5                	mov    %esp,%ebp
  800eab:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800eae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800eb5:	eb 06                	jmp    800ebd <strlen+0x15>
		n++;
  800eb7:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800eba:	ff 45 08             	incl   0x8(%ebp)
  800ebd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec0:	8a 00                	mov    (%eax),%al
  800ec2:	84 c0                	test   %al,%al
  800ec4:	75 f1                	jne    800eb7 <strlen+0xf>
		n++;
	return n;
  800ec6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ec9:	c9                   	leave  
  800eca:	c3                   	ret    

00800ecb <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ecb:	55                   	push   %ebp
  800ecc:	89 e5                	mov    %esp,%ebp
  800ece:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ed1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ed8:	eb 09                	jmp    800ee3 <strnlen+0x18>
		n++;
  800eda:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800edd:	ff 45 08             	incl   0x8(%ebp)
  800ee0:	ff 4d 0c             	decl   0xc(%ebp)
  800ee3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ee7:	74 09                	je     800ef2 <strnlen+0x27>
  800ee9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eec:	8a 00                	mov    (%eax),%al
  800eee:	84 c0                	test   %al,%al
  800ef0:	75 e8                	jne    800eda <strnlen+0xf>
		n++;
	return n;
  800ef2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ef5:	c9                   	leave  
  800ef6:	c3                   	ret    

00800ef7 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ef7:	55                   	push   %ebp
  800ef8:	89 e5                	mov    %esp,%ebp
  800efa:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f03:	90                   	nop
  800f04:	8b 45 08             	mov    0x8(%ebp),%eax
  800f07:	8d 50 01             	lea    0x1(%eax),%edx
  800f0a:	89 55 08             	mov    %edx,0x8(%ebp)
  800f0d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f10:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f13:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f16:	8a 12                	mov    (%edx),%dl
  800f18:	88 10                	mov    %dl,(%eax)
  800f1a:	8a 00                	mov    (%eax),%al
  800f1c:	84 c0                	test   %al,%al
  800f1e:	75 e4                	jne    800f04 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f20:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f23:	c9                   	leave  
  800f24:	c3                   	ret    

00800f25 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f25:	55                   	push   %ebp
  800f26:	89 e5                	mov    %esp,%ebp
  800f28:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f31:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f38:	eb 1f                	jmp    800f59 <strncpy+0x34>
		*dst++ = *src;
  800f3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3d:	8d 50 01             	lea    0x1(%eax),%edx
  800f40:	89 55 08             	mov    %edx,0x8(%ebp)
  800f43:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f46:	8a 12                	mov    (%edx),%dl
  800f48:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4d:	8a 00                	mov    (%eax),%al
  800f4f:	84 c0                	test   %al,%al
  800f51:	74 03                	je     800f56 <strncpy+0x31>
			src++;
  800f53:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f56:	ff 45 fc             	incl   -0x4(%ebp)
  800f59:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f5c:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f5f:	72 d9                	jb     800f3a <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f61:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f64:	c9                   	leave  
  800f65:	c3                   	ret    

00800f66 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f66:	55                   	push   %ebp
  800f67:	89 e5                	mov    %esp,%ebp
  800f69:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f72:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f76:	74 30                	je     800fa8 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f78:	eb 16                	jmp    800f90 <strlcpy+0x2a>
			*dst++ = *src++;
  800f7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7d:	8d 50 01             	lea    0x1(%eax),%edx
  800f80:	89 55 08             	mov    %edx,0x8(%ebp)
  800f83:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f86:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f89:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f8c:	8a 12                	mov    (%edx),%dl
  800f8e:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f90:	ff 4d 10             	decl   0x10(%ebp)
  800f93:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f97:	74 09                	je     800fa2 <strlcpy+0x3c>
  800f99:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f9c:	8a 00                	mov    (%eax),%al
  800f9e:	84 c0                	test   %al,%al
  800fa0:	75 d8                	jne    800f7a <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fa2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa5:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fa8:	8b 55 08             	mov    0x8(%ebp),%edx
  800fab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fae:	29 c2                	sub    %eax,%edx
  800fb0:	89 d0                	mov    %edx,%eax
}
  800fb2:	c9                   	leave  
  800fb3:	c3                   	ret    

00800fb4 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fb4:	55                   	push   %ebp
  800fb5:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fb7:	eb 06                	jmp    800fbf <strcmp+0xb>
		p++, q++;
  800fb9:	ff 45 08             	incl   0x8(%ebp)
  800fbc:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800fbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc2:	8a 00                	mov    (%eax),%al
  800fc4:	84 c0                	test   %al,%al
  800fc6:	74 0e                	je     800fd6 <strcmp+0x22>
  800fc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcb:	8a 10                	mov    (%eax),%dl
  800fcd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd0:	8a 00                	mov    (%eax),%al
  800fd2:	38 c2                	cmp    %al,%dl
  800fd4:	74 e3                	je     800fb9 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800fd6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd9:	8a 00                	mov    (%eax),%al
  800fdb:	0f b6 d0             	movzbl %al,%edx
  800fde:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe1:	8a 00                	mov    (%eax),%al
  800fe3:	0f b6 c0             	movzbl %al,%eax
  800fe6:	29 c2                	sub    %eax,%edx
  800fe8:	89 d0                	mov    %edx,%eax
}
  800fea:	5d                   	pop    %ebp
  800feb:	c3                   	ret    

00800fec <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800fec:	55                   	push   %ebp
  800fed:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800fef:	eb 09                	jmp    800ffa <strncmp+0xe>
		n--, p++, q++;
  800ff1:	ff 4d 10             	decl   0x10(%ebp)
  800ff4:	ff 45 08             	incl   0x8(%ebp)
  800ff7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ffa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ffe:	74 17                	je     801017 <strncmp+0x2b>
  801000:	8b 45 08             	mov    0x8(%ebp),%eax
  801003:	8a 00                	mov    (%eax),%al
  801005:	84 c0                	test   %al,%al
  801007:	74 0e                	je     801017 <strncmp+0x2b>
  801009:	8b 45 08             	mov    0x8(%ebp),%eax
  80100c:	8a 10                	mov    (%eax),%dl
  80100e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801011:	8a 00                	mov    (%eax),%al
  801013:	38 c2                	cmp    %al,%dl
  801015:	74 da                	je     800ff1 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801017:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101b:	75 07                	jne    801024 <strncmp+0x38>
		return 0;
  80101d:	b8 00 00 00 00       	mov    $0x0,%eax
  801022:	eb 14                	jmp    801038 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801024:	8b 45 08             	mov    0x8(%ebp),%eax
  801027:	8a 00                	mov    (%eax),%al
  801029:	0f b6 d0             	movzbl %al,%edx
  80102c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102f:	8a 00                	mov    (%eax),%al
  801031:	0f b6 c0             	movzbl %al,%eax
  801034:	29 c2                	sub    %eax,%edx
  801036:	89 d0                	mov    %edx,%eax
}
  801038:	5d                   	pop    %ebp
  801039:	c3                   	ret    

0080103a <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80103a:	55                   	push   %ebp
  80103b:	89 e5                	mov    %esp,%ebp
  80103d:	83 ec 04             	sub    $0x4,%esp
  801040:	8b 45 0c             	mov    0xc(%ebp),%eax
  801043:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801046:	eb 12                	jmp    80105a <strchr+0x20>
		if (*s == c)
  801048:	8b 45 08             	mov    0x8(%ebp),%eax
  80104b:	8a 00                	mov    (%eax),%al
  80104d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801050:	75 05                	jne    801057 <strchr+0x1d>
			return (char *) s;
  801052:	8b 45 08             	mov    0x8(%ebp),%eax
  801055:	eb 11                	jmp    801068 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801057:	ff 45 08             	incl   0x8(%ebp)
  80105a:	8b 45 08             	mov    0x8(%ebp),%eax
  80105d:	8a 00                	mov    (%eax),%al
  80105f:	84 c0                	test   %al,%al
  801061:	75 e5                	jne    801048 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801063:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801068:	c9                   	leave  
  801069:	c3                   	ret    

0080106a <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80106a:	55                   	push   %ebp
  80106b:	89 e5                	mov    %esp,%ebp
  80106d:	83 ec 04             	sub    $0x4,%esp
  801070:	8b 45 0c             	mov    0xc(%ebp),%eax
  801073:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801076:	eb 0d                	jmp    801085 <strfind+0x1b>
		if (*s == c)
  801078:	8b 45 08             	mov    0x8(%ebp),%eax
  80107b:	8a 00                	mov    (%eax),%al
  80107d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801080:	74 0e                	je     801090 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801082:	ff 45 08             	incl   0x8(%ebp)
  801085:	8b 45 08             	mov    0x8(%ebp),%eax
  801088:	8a 00                	mov    (%eax),%al
  80108a:	84 c0                	test   %al,%al
  80108c:	75 ea                	jne    801078 <strfind+0xe>
  80108e:	eb 01                	jmp    801091 <strfind+0x27>
		if (*s == c)
			break;
  801090:	90                   	nop
	return (char *) s;
  801091:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801094:	c9                   	leave  
  801095:	c3                   	ret    

00801096 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801096:	55                   	push   %ebp
  801097:	89 e5                	mov    %esp,%ebp
  801099:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80109c:	8b 45 08             	mov    0x8(%ebp),%eax
  80109f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010a2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010a6:	76 63                	jbe    80110b <memset+0x75>
		uint64 data_block = c;
  8010a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ab:	99                   	cltd   
  8010ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010af:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010b5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010b8:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010bc:	c1 e0 08             	shl    $0x8,%eax
  8010bf:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010c2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010c8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010cb:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010cf:	c1 e0 10             	shl    $0x10,%eax
  8010d2:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010d5:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010db:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010de:	89 c2                	mov    %eax,%edx
  8010e0:	b8 00 00 00 00       	mov    $0x0,%eax
  8010e5:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010e8:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010eb:	eb 18                	jmp    801105 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010ed:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010f0:	8d 41 08             	lea    0x8(%ecx),%eax
  8010f3:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010f9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010fc:	89 01                	mov    %eax,(%ecx)
  8010fe:	89 51 04             	mov    %edx,0x4(%ecx)
  801101:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801105:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801109:	77 e2                	ja     8010ed <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80110b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80110f:	74 23                	je     801134 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801111:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801114:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801117:	eb 0e                	jmp    801127 <memset+0x91>
			*p8++ = (uint8)c;
  801119:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80111c:	8d 50 01             	lea    0x1(%eax),%edx
  80111f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801122:	8b 55 0c             	mov    0xc(%ebp),%edx
  801125:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801127:	8b 45 10             	mov    0x10(%ebp),%eax
  80112a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80112d:	89 55 10             	mov    %edx,0x10(%ebp)
  801130:	85 c0                	test   %eax,%eax
  801132:	75 e5                	jne    801119 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801134:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801137:	c9                   	leave  
  801138:	c3                   	ret    

00801139 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801139:	55                   	push   %ebp
  80113a:	89 e5                	mov    %esp,%ebp
  80113c:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80113f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801142:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801145:	8b 45 08             	mov    0x8(%ebp),%eax
  801148:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80114b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80114f:	76 24                	jbe    801175 <memcpy+0x3c>
		while(n >= 8){
  801151:	eb 1c                	jmp    80116f <memcpy+0x36>
			*d64 = *s64;
  801153:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801156:	8b 50 04             	mov    0x4(%eax),%edx
  801159:	8b 00                	mov    (%eax),%eax
  80115b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80115e:	89 01                	mov    %eax,(%ecx)
  801160:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801163:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801167:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80116b:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80116f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801173:	77 de                	ja     801153 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801175:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801179:	74 31                	je     8011ac <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80117b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80117e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801181:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801184:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801187:	eb 16                	jmp    80119f <memcpy+0x66>
			*d8++ = *s8++;
  801189:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80118c:	8d 50 01             	lea    0x1(%eax),%edx
  80118f:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801192:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801195:	8d 4a 01             	lea    0x1(%edx),%ecx
  801198:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80119b:	8a 12                	mov    (%edx),%dl
  80119d:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80119f:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011a5:	89 55 10             	mov    %edx,0x10(%ebp)
  8011a8:	85 c0                	test   %eax,%eax
  8011aa:	75 dd                	jne    801189 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011ac:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011af:	c9                   	leave  
  8011b0:	c3                   	ret    

008011b1 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011b1:	55                   	push   %ebp
  8011b2:	89 e5                	mov    %esp,%ebp
  8011b4:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011ba:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011c6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011c9:	73 50                	jae    80121b <memmove+0x6a>
  8011cb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d1:	01 d0                	add    %edx,%eax
  8011d3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011d6:	76 43                	jbe    80121b <memmove+0x6a>
		s += n;
  8011d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8011db:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011de:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e1:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011e4:	eb 10                	jmp    8011f6 <memmove+0x45>
			*--d = *--s;
  8011e6:	ff 4d f8             	decl   -0x8(%ebp)
  8011e9:	ff 4d fc             	decl   -0x4(%ebp)
  8011ec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ef:	8a 10                	mov    (%eax),%dl
  8011f1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f4:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011fc:	89 55 10             	mov    %edx,0x10(%ebp)
  8011ff:	85 c0                	test   %eax,%eax
  801201:	75 e3                	jne    8011e6 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801203:	eb 23                	jmp    801228 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801205:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801208:	8d 50 01             	lea    0x1(%eax),%edx
  80120b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80120e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801211:	8d 4a 01             	lea    0x1(%edx),%ecx
  801214:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801217:	8a 12                	mov    (%edx),%dl
  801219:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80121b:	8b 45 10             	mov    0x10(%ebp),%eax
  80121e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801221:	89 55 10             	mov    %edx,0x10(%ebp)
  801224:	85 c0                	test   %eax,%eax
  801226:	75 dd                	jne    801205 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801228:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80122b:	c9                   	leave  
  80122c:	c3                   	ret    

0080122d <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80122d:	55                   	push   %ebp
  80122e:	89 e5                	mov    %esp,%ebp
  801230:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801233:	8b 45 08             	mov    0x8(%ebp),%eax
  801236:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801239:	8b 45 0c             	mov    0xc(%ebp),%eax
  80123c:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80123f:	eb 2a                	jmp    80126b <memcmp+0x3e>
		if (*s1 != *s2)
  801241:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801244:	8a 10                	mov    (%eax),%dl
  801246:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801249:	8a 00                	mov    (%eax),%al
  80124b:	38 c2                	cmp    %al,%dl
  80124d:	74 16                	je     801265 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80124f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801252:	8a 00                	mov    (%eax),%al
  801254:	0f b6 d0             	movzbl %al,%edx
  801257:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80125a:	8a 00                	mov    (%eax),%al
  80125c:	0f b6 c0             	movzbl %al,%eax
  80125f:	29 c2                	sub    %eax,%edx
  801261:	89 d0                	mov    %edx,%eax
  801263:	eb 18                	jmp    80127d <memcmp+0x50>
		s1++, s2++;
  801265:	ff 45 fc             	incl   -0x4(%ebp)
  801268:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80126b:	8b 45 10             	mov    0x10(%ebp),%eax
  80126e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801271:	89 55 10             	mov    %edx,0x10(%ebp)
  801274:	85 c0                	test   %eax,%eax
  801276:	75 c9                	jne    801241 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801278:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80127d:	c9                   	leave  
  80127e:	c3                   	ret    

0080127f <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80127f:	55                   	push   %ebp
  801280:	89 e5                	mov    %esp,%ebp
  801282:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801285:	8b 55 08             	mov    0x8(%ebp),%edx
  801288:	8b 45 10             	mov    0x10(%ebp),%eax
  80128b:	01 d0                	add    %edx,%eax
  80128d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801290:	eb 15                	jmp    8012a7 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801292:	8b 45 08             	mov    0x8(%ebp),%eax
  801295:	8a 00                	mov    (%eax),%al
  801297:	0f b6 d0             	movzbl %al,%edx
  80129a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129d:	0f b6 c0             	movzbl %al,%eax
  8012a0:	39 c2                	cmp    %eax,%edx
  8012a2:	74 0d                	je     8012b1 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012a4:	ff 45 08             	incl   0x8(%ebp)
  8012a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012aa:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012ad:	72 e3                	jb     801292 <memfind+0x13>
  8012af:	eb 01                	jmp    8012b2 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012b1:	90                   	nop
	return (void *) s;
  8012b2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012b5:	c9                   	leave  
  8012b6:	c3                   	ret    

008012b7 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012b7:	55                   	push   %ebp
  8012b8:	89 e5                	mov    %esp,%ebp
  8012ba:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012bd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012c4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012cb:	eb 03                	jmp    8012d0 <strtol+0x19>
		s++;
  8012cd:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d3:	8a 00                	mov    (%eax),%al
  8012d5:	3c 20                	cmp    $0x20,%al
  8012d7:	74 f4                	je     8012cd <strtol+0x16>
  8012d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012dc:	8a 00                	mov    (%eax),%al
  8012de:	3c 09                	cmp    $0x9,%al
  8012e0:	74 eb                	je     8012cd <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e5:	8a 00                	mov    (%eax),%al
  8012e7:	3c 2b                	cmp    $0x2b,%al
  8012e9:	75 05                	jne    8012f0 <strtol+0x39>
		s++;
  8012eb:	ff 45 08             	incl   0x8(%ebp)
  8012ee:	eb 13                	jmp    801303 <strtol+0x4c>
	else if (*s == '-')
  8012f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f3:	8a 00                	mov    (%eax),%al
  8012f5:	3c 2d                	cmp    $0x2d,%al
  8012f7:	75 0a                	jne    801303 <strtol+0x4c>
		s++, neg = 1;
  8012f9:	ff 45 08             	incl   0x8(%ebp)
  8012fc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801303:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801307:	74 06                	je     80130f <strtol+0x58>
  801309:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80130d:	75 20                	jne    80132f <strtol+0x78>
  80130f:	8b 45 08             	mov    0x8(%ebp),%eax
  801312:	8a 00                	mov    (%eax),%al
  801314:	3c 30                	cmp    $0x30,%al
  801316:	75 17                	jne    80132f <strtol+0x78>
  801318:	8b 45 08             	mov    0x8(%ebp),%eax
  80131b:	40                   	inc    %eax
  80131c:	8a 00                	mov    (%eax),%al
  80131e:	3c 78                	cmp    $0x78,%al
  801320:	75 0d                	jne    80132f <strtol+0x78>
		s += 2, base = 16;
  801322:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801326:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80132d:	eb 28                	jmp    801357 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80132f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801333:	75 15                	jne    80134a <strtol+0x93>
  801335:	8b 45 08             	mov    0x8(%ebp),%eax
  801338:	8a 00                	mov    (%eax),%al
  80133a:	3c 30                	cmp    $0x30,%al
  80133c:	75 0c                	jne    80134a <strtol+0x93>
		s++, base = 8;
  80133e:	ff 45 08             	incl   0x8(%ebp)
  801341:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801348:	eb 0d                	jmp    801357 <strtol+0xa0>
	else if (base == 0)
  80134a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80134e:	75 07                	jne    801357 <strtol+0xa0>
		base = 10;
  801350:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801357:	8b 45 08             	mov    0x8(%ebp),%eax
  80135a:	8a 00                	mov    (%eax),%al
  80135c:	3c 2f                	cmp    $0x2f,%al
  80135e:	7e 19                	jle    801379 <strtol+0xc2>
  801360:	8b 45 08             	mov    0x8(%ebp),%eax
  801363:	8a 00                	mov    (%eax),%al
  801365:	3c 39                	cmp    $0x39,%al
  801367:	7f 10                	jg     801379 <strtol+0xc2>
			dig = *s - '0';
  801369:	8b 45 08             	mov    0x8(%ebp),%eax
  80136c:	8a 00                	mov    (%eax),%al
  80136e:	0f be c0             	movsbl %al,%eax
  801371:	83 e8 30             	sub    $0x30,%eax
  801374:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801377:	eb 42                	jmp    8013bb <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801379:	8b 45 08             	mov    0x8(%ebp),%eax
  80137c:	8a 00                	mov    (%eax),%al
  80137e:	3c 60                	cmp    $0x60,%al
  801380:	7e 19                	jle    80139b <strtol+0xe4>
  801382:	8b 45 08             	mov    0x8(%ebp),%eax
  801385:	8a 00                	mov    (%eax),%al
  801387:	3c 7a                	cmp    $0x7a,%al
  801389:	7f 10                	jg     80139b <strtol+0xe4>
			dig = *s - 'a' + 10;
  80138b:	8b 45 08             	mov    0x8(%ebp),%eax
  80138e:	8a 00                	mov    (%eax),%al
  801390:	0f be c0             	movsbl %al,%eax
  801393:	83 e8 57             	sub    $0x57,%eax
  801396:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801399:	eb 20                	jmp    8013bb <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80139b:	8b 45 08             	mov    0x8(%ebp),%eax
  80139e:	8a 00                	mov    (%eax),%al
  8013a0:	3c 40                	cmp    $0x40,%al
  8013a2:	7e 39                	jle    8013dd <strtol+0x126>
  8013a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a7:	8a 00                	mov    (%eax),%al
  8013a9:	3c 5a                	cmp    $0x5a,%al
  8013ab:	7f 30                	jg     8013dd <strtol+0x126>
			dig = *s - 'A' + 10;
  8013ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b0:	8a 00                	mov    (%eax),%al
  8013b2:	0f be c0             	movsbl %al,%eax
  8013b5:	83 e8 37             	sub    $0x37,%eax
  8013b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013be:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013c1:	7d 19                	jge    8013dc <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013c3:	ff 45 08             	incl   0x8(%ebp)
  8013c6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013c9:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013cd:	89 c2                	mov    %eax,%edx
  8013cf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013d2:	01 d0                	add    %edx,%eax
  8013d4:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013d7:	e9 7b ff ff ff       	jmp    801357 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013dc:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013dd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013e1:	74 08                	je     8013eb <strtol+0x134>
		*endptr = (char *) s;
  8013e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e6:	8b 55 08             	mov    0x8(%ebp),%edx
  8013e9:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013eb:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013ef:	74 07                	je     8013f8 <strtol+0x141>
  8013f1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013f4:	f7 d8                	neg    %eax
  8013f6:	eb 03                	jmp    8013fb <strtol+0x144>
  8013f8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013fb:	c9                   	leave  
  8013fc:	c3                   	ret    

008013fd <ltostr>:

void
ltostr(long value, char *str)
{
  8013fd:	55                   	push   %ebp
  8013fe:	89 e5                	mov    %esp,%ebp
  801400:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801403:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80140a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801411:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801415:	79 13                	jns    80142a <ltostr+0x2d>
	{
		neg = 1;
  801417:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80141e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801421:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801424:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801427:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80142a:	8b 45 08             	mov    0x8(%ebp),%eax
  80142d:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801432:	99                   	cltd   
  801433:	f7 f9                	idiv   %ecx
  801435:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801438:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80143b:	8d 50 01             	lea    0x1(%eax),%edx
  80143e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801441:	89 c2                	mov    %eax,%edx
  801443:	8b 45 0c             	mov    0xc(%ebp),%eax
  801446:	01 d0                	add    %edx,%eax
  801448:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80144b:	83 c2 30             	add    $0x30,%edx
  80144e:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801450:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801453:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801458:	f7 e9                	imul   %ecx
  80145a:	c1 fa 02             	sar    $0x2,%edx
  80145d:	89 c8                	mov    %ecx,%eax
  80145f:	c1 f8 1f             	sar    $0x1f,%eax
  801462:	29 c2                	sub    %eax,%edx
  801464:	89 d0                	mov    %edx,%eax
  801466:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801469:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80146d:	75 bb                	jne    80142a <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80146f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801476:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801479:	48                   	dec    %eax
  80147a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80147d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801481:	74 3d                	je     8014c0 <ltostr+0xc3>
		start = 1 ;
  801483:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80148a:	eb 34                	jmp    8014c0 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80148c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80148f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801492:	01 d0                	add    %edx,%eax
  801494:	8a 00                	mov    (%eax),%al
  801496:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801499:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80149c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149f:	01 c2                	add    %eax,%edx
  8014a1:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a7:	01 c8                	add    %ecx,%eax
  8014a9:	8a 00                	mov    (%eax),%al
  8014ab:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014ad:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b3:	01 c2                	add    %eax,%edx
  8014b5:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014b8:	88 02                	mov    %al,(%edx)
		start++ ;
  8014ba:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014bd:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014c3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014c6:	7c c4                	jl     80148c <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8014c8:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8014cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ce:	01 d0                	add    %edx,%eax
  8014d0:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014d3:	90                   	nop
  8014d4:	c9                   	leave  
  8014d5:	c3                   	ret    

008014d6 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014d6:	55                   	push   %ebp
  8014d7:	89 e5                	mov    %esp,%ebp
  8014d9:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014dc:	ff 75 08             	pushl  0x8(%ebp)
  8014df:	e8 c4 f9 ff ff       	call   800ea8 <strlen>
  8014e4:	83 c4 04             	add    $0x4,%esp
  8014e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014ea:	ff 75 0c             	pushl  0xc(%ebp)
  8014ed:	e8 b6 f9 ff ff       	call   800ea8 <strlen>
  8014f2:	83 c4 04             	add    $0x4,%esp
  8014f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8014f8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8014ff:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801506:	eb 17                	jmp    80151f <strcconcat+0x49>
		final[s] = str1[s] ;
  801508:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80150b:	8b 45 10             	mov    0x10(%ebp),%eax
  80150e:	01 c2                	add    %eax,%edx
  801510:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801513:	8b 45 08             	mov    0x8(%ebp),%eax
  801516:	01 c8                	add    %ecx,%eax
  801518:	8a 00                	mov    (%eax),%al
  80151a:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80151c:	ff 45 fc             	incl   -0x4(%ebp)
  80151f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801522:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801525:	7c e1                	jl     801508 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801527:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80152e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801535:	eb 1f                	jmp    801556 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801537:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80153a:	8d 50 01             	lea    0x1(%eax),%edx
  80153d:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801540:	89 c2                	mov    %eax,%edx
  801542:	8b 45 10             	mov    0x10(%ebp),%eax
  801545:	01 c2                	add    %eax,%edx
  801547:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80154a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154d:	01 c8                	add    %ecx,%eax
  80154f:	8a 00                	mov    (%eax),%al
  801551:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801553:	ff 45 f8             	incl   -0x8(%ebp)
  801556:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801559:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80155c:	7c d9                	jl     801537 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80155e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801561:	8b 45 10             	mov    0x10(%ebp),%eax
  801564:	01 d0                	add    %edx,%eax
  801566:	c6 00 00             	movb   $0x0,(%eax)
}
  801569:	90                   	nop
  80156a:	c9                   	leave  
  80156b:	c3                   	ret    

0080156c <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80156c:	55                   	push   %ebp
  80156d:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80156f:	8b 45 14             	mov    0x14(%ebp),%eax
  801572:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801578:	8b 45 14             	mov    0x14(%ebp),%eax
  80157b:	8b 00                	mov    (%eax),%eax
  80157d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801584:	8b 45 10             	mov    0x10(%ebp),%eax
  801587:	01 d0                	add    %edx,%eax
  801589:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80158f:	eb 0c                	jmp    80159d <strsplit+0x31>
			*string++ = 0;
  801591:	8b 45 08             	mov    0x8(%ebp),%eax
  801594:	8d 50 01             	lea    0x1(%eax),%edx
  801597:	89 55 08             	mov    %edx,0x8(%ebp)
  80159a:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80159d:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a0:	8a 00                	mov    (%eax),%al
  8015a2:	84 c0                	test   %al,%al
  8015a4:	74 18                	je     8015be <strsplit+0x52>
  8015a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a9:	8a 00                	mov    (%eax),%al
  8015ab:	0f be c0             	movsbl %al,%eax
  8015ae:	50                   	push   %eax
  8015af:	ff 75 0c             	pushl  0xc(%ebp)
  8015b2:	e8 83 fa ff ff       	call   80103a <strchr>
  8015b7:	83 c4 08             	add    $0x8,%esp
  8015ba:	85 c0                	test   %eax,%eax
  8015bc:	75 d3                	jne    801591 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015be:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c1:	8a 00                	mov    (%eax),%al
  8015c3:	84 c0                	test   %al,%al
  8015c5:	74 5a                	je     801621 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015c7:	8b 45 14             	mov    0x14(%ebp),%eax
  8015ca:	8b 00                	mov    (%eax),%eax
  8015cc:	83 f8 0f             	cmp    $0xf,%eax
  8015cf:	75 07                	jne    8015d8 <strsplit+0x6c>
		{
			return 0;
  8015d1:	b8 00 00 00 00       	mov    $0x0,%eax
  8015d6:	eb 66                	jmp    80163e <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015d8:	8b 45 14             	mov    0x14(%ebp),%eax
  8015db:	8b 00                	mov    (%eax),%eax
  8015dd:	8d 48 01             	lea    0x1(%eax),%ecx
  8015e0:	8b 55 14             	mov    0x14(%ebp),%edx
  8015e3:	89 0a                	mov    %ecx,(%edx)
  8015e5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8015ef:	01 c2                	add    %eax,%edx
  8015f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f4:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015f6:	eb 03                	jmp    8015fb <strsplit+0x8f>
			string++;
  8015f8:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fe:	8a 00                	mov    (%eax),%al
  801600:	84 c0                	test   %al,%al
  801602:	74 8b                	je     80158f <strsplit+0x23>
  801604:	8b 45 08             	mov    0x8(%ebp),%eax
  801607:	8a 00                	mov    (%eax),%al
  801609:	0f be c0             	movsbl %al,%eax
  80160c:	50                   	push   %eax
  80160d:	ff 75 0c             	pushl  0xc(%ebp)
  801610:	e8 25 fa ff ff       	call   80103a <strchr>
  801615:	83 c4 08             	add    $0x8,%esp
  801618:	85 c0                	test   %eax,%eax
  80161a:	74 dc                	je     8015f8 <strsplit+0x8c>
			string++;
	}
  80161c:	e9 6e ff ff ff       	jmp    80158f <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801621:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801622:	8b 45 14             	mov    0x14(%ebp),%eax
  801625:	8b 00                	mov    (%eax),%eax
  801627:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80162e:	8b 45 10             	mov    0x10(%ebp),%eax
  801631:	01 d0                	add    %edx,%eax
  801633:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801639:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80163e:	c9                   	leave  
  80163f:	c3                   	ret    

00801640 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801640:	55                   	push   %ebp
  801641:	89 e5                	mov    %esp,%ebp
  801643:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801646:	8b 45 08             	mov    0x8(%ebp),%eax
  801649:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80164c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801653:	eb 4a                	jmp    80169f <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801655:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801658:	8b 45 08             	mov    0x8(%ebp),%eax
  80165b:	01 c2                	add    %eax,%edx
  80165d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801660:	8b 45 0c             	mov    0xc(%ebp),%eax
  801663:	01 c8                	add    %ecx,%eax
  801665:	8a 00                	mov    (%eax),%al
  801667:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801669:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80166c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80166f:	01 d0                	add    %edx,%eax
  801671:	8a 00                	mov    (%eax),%al
  801673:	3c 40                	cmp    $0x40,%al
  801675:	7e 25                	jle    80169c <str2lower+0x5c>
  801677:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80167a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80167d:	01 d0                	add    %edx,%eax
  80167f:	8a 00                	mov    (%eax),%al
  801681:	3c 5a                	cmp    $0x5a,%al
  801683:	7f 17                	jg     80169c <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801685:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801688:	8b 45 08             	mov    0x8(%ebp),%eax
  80168b:	01 d0                	add    %edx,%eax
  80168d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801690:	8b 55 08             	mov    0x8(%ebp),%edx
  801693:	01 ca                	add    %ecx,%edx
  801695:	8a 12                	mov    (%edx),%dl
  801697:	83 c2 20             	add    $0x20,%edx
  80169a:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80169c:	ff 45 fc             	incl   -0x4(%ebp)
  80169f:	ff 75 0c             	pushl  0xc(%ebp)
  8016a2:	e8 01 f8 ff ff       	call   800ea8 <strlen>
  8016a7:	83 c4 04             	add    $0x4,%esp
  8016aa:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016ad:	7f a6                	jg     801655 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016af:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016b2:	c9                   	leave  
  8016b3:	c3                   	ret    

008016b4 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016b4:	55                   	push   %ebp
  8016b5:	89 e5                	mov    %esp,%ebp
  8016b7:	57                   	push   %edi
  8016b8:	56                   	push   %esi
  8016b9:	53                   	push   %ebx
  8016ba:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016c3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016c6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016c9:	8b 7d 18             	mov    0x18(%ebp),%edi
  8016cc:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016cf:	cd 30                	int    $0x30
  8016d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016d7:	83 c4 10             	add    $0x10,%esp
  8016da:	5b                   	pop    %ebx
  8016db:	5e                   	pop    %esi
  8016dc:	5f                   	pop    %edi
  8016dd:	5d                   	pop    %ebp
  8016de:	c3                   	ret    

008016df <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016df:	55                   	push   %ebp
  8016e0:	89 e5                	mov    %esp,%ebp
  8016e2:	83 ec 04             	sub    $0x4,%esp
  8016e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8016e8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016eb:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016ee:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f5:	6a 00                	push   $0x0
  8016f7:	51                   	push   %ecx
  8016f8:	52                   	push   %edx
  8016f9:	ff 75 0c             	pushl  0xc(%ebp)
  8016fc:	50                   	push   %eax
  8016fd:	6a 00                	push   $0x0
  8016ff:	e8 b0 ff ff ff       	call   8016b4 <syscall>
  801704:	83 c4 18             	add    $0x18,%esp
}
  801707:	90                   	nop
  801708:	c9                   	leave  
  801709:	c3                   	ret    

0080170a <sys_cgetc>:

int
sys_cgetc(void)
{
  80170a:	55                   	push   %ebp
  80170b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80170d:	6a 00                	push   $0x0
  80170f:	6a 00                	push   $0x0
  801711:	6a 00                	push   $0x0
  801713:	6a 00                	push   $0x0
  801715:	6a 00                	push   $0x0
  801717:	6a 02                	push   $0x2
  801719:	e8 96 ff ff ff       	call   8016b4 <syscall>
  80171e:	83 c4 18             	add    $0x18,%esp
}
  801721:	c9                   	leave  
  801722:	c3                   	ret    

00801723 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801723:	55                   	push   %ebp
  801724:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801726:	6a 00                	push   $0x0
  801728:	6a 00                	push   $0x0
  80172a:	6a 00                	push   $0x0
  80172c:	6a 00                	push   $0x0
  80172e:	6a 00                	push   $0x0
  801730:	6a 03                	push   $0x3
  801732:	e8 7d ff ff ff       	call   8016b4 <syscall>
  801737:	83 c4 18             	add    $0x18,%esp
}
  80173a:	90                   	nop
  80173b:	c9                   	leave  
  80173c:	c3                   	ret    

0080173d <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80173d:	55                   	push   %ebp
  80173e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801740:	6a 00                	push   $0x0
  801742:	6a 00                	push   $0x0
  801744:	6a 00                	push   $0x0
  801746:	6a 00                	push   $0x0
  801748:	6a 00                	push   $0x0
  80174a:	6a 04                	push   $0x4
  80174c:	e8 63 ff ff ff       	call   8016b4 <syscall>
  801751:	83 c4 18             	add    $0x18,%esp
}
  801754:	90                   	nop
  801755:	c9                   	leave  
  801756:	c3                   	ret    

00801757 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801757:	55                   	push   %ebp
  801758:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80175a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80175d:	8b 45 08             	mov    0x8(%ebp),%eax
  801760:	6a 00                	push   $0x0
  801762:	6a 00                	push   $0x0
  801764:	6a 00                	push   $0x0
  801766:	52                   	push   %edx
  801767:	50                   	push   %eax
  801768:	6a 08                	push   $0x8
  80176a:	e8 45 ff ff ff       	call   8016b4 <syscall>
  80176f:	83 c4 18             	add    $0x18,%esp
}
  801772:	c9                   	leave  
  801773:	c3                   	ret    

00801774 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801774:	55                   	push   %ebp
  801775:	89 e5                	mov    %esp,%ebp
  801777:	56                   	push   %esi
  801778:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801779:	8b 75 18             	mov    0x18(%ebp),%esi
  80177c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80177f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801782:	8b 55 0c             	mov    0xc(%ebp),%edx
  801785:	8b 45 08             	mov    0x8(%ebp),%eax
  801788:	56                   	push   %esi
  801789:	53                   	push   %ebx
  80178a:	51                   	push   %ecx
  80178b:	52                   	push   %edx
  80178c:	50                   	push   %eax
  80178d:	6a 09                	push   $0x9
  80178f:	e8 20 ff ff ff       	call   8016b4 <syscall>
  801794:	83 c4 18             	add    $0x18,%esp
}
  801797:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80179a:	5b                   	pop    %ebx
  80179b:	5e                   	pop    %esi
  80179c:	5d                   	pop    %ebp
  80179d:	c3                   	ret    

0080179e <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80179e:	55                   	push   %ebp
  80179f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017a1:	6a 00                	push   $0x0
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	ff 75 08             	pushl  0x8(%ebp)
  8017ac:	6a 0a                	push   $0xa
  8017ae:	e8 01 ff ff ff       	call   8016b4 <syscall>
  8017b3:	83 c4 18             	add    $0x18,%esp
}
  8017b6:	c9                   	leave  
  8017b7:	c3                   	ret    

008017b8 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017b8:	55                   	push   %ebp
  8017b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017bb:	6a 00                	push   $0x0
  8017bd:	6a 00                	push   $0x0
  8017bf:	6a 00                	push   $0x0
  8017c1:	ff 75 0c             	pushl  0xc(%ebp)
  8017c4:	ff 75 08             	pushl  0x8(%ebp)
  8017c7:	6a 0b                	push   $0xb
  8017c9:	e8 e6 fe ff ff       	call   8016b4 <syscall>
  8017ce:	83 c4 18             	add    $0x18,%esp
}
  8017d1:	c9                   	leave  
  8017d2:	c3                   	ret    

008017d3 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017d3:	55                   	push   %ebp
  8017d4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 0c                	push   $0xc
  8017e2:	e8 cd fe ff ff       	call   8016b4 <syscall>
  8017e7:	83 c4 18             	add    $0x18,%esp
}
  8017ea:	c9                   	leave  
  8017eb:	c3                   	ret    

008017ec <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017ec:	55                   	push   %ebp
  8017ed:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8017ef:	6a 00                	push   $0x0
  8017f1:	6a 00                	push   $0x0
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 0d                	push   $0xd
  8017fb:	e8 b4 fe ff ff       	call   8016b4 <syscall>
  801800:	83 c4 18             	add    $0x18,%esp
}
  801803:	c9                   	leave  
  801804:	c3                   	ret    

00801805 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801805:	55                   	push   %ebp
  801806:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801808:	6a 00                	push   $0x0
  80180a:	6a 00                	push   $0x0
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 0e                	push   $0xe
  801814:	e8 9b fe ff ff       	call   8016b4 <syscall>
  801819:	83 c4 18             	add    $0x18,%esp
}
  80181c:	c9                   	leave  
  80181d:	c3                   	ret    

0080181e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80181e:	55                   	push   %ebp
  80181f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801821:	6a 00                	push   $0x0
  801823:	6a 00                	push   $0x0
  801825:	6a 00                	push   $0x0
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 0f                	push   $0xf
  80182d:	e8 82 fe ff ff       	call   8016b4 <syscall>
  801832:	83 c4 18             	add    $0x18,%esp
}
  801835:	c9                   	leave  
  801836:	c3                   	ret    

00801837 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801837:	55                   	push   %ebp
  801838:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80183a:	6a 00                	push   $0x0
  80183c:	6a 00                	push   $0x0
  80183e:	6a 00                	push   $0x0
  801840:	6a 00                	push   $0x0
  801842:	ff 75 08             	pushl  0x8(%ebp)
  801845:	6a 10                	push   $0x10
  801847:	e8 68 fe ff ff       	call   8016b4 <syscall>
  80184c:	83 c4 18             	add    $0x18,%esp
}
  80184f:	c9                   	leave  
  801850:	c3                   	ret    

00801851 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801851:	55                   	push   %ebp
  801852:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	6a 00                	push   $0x0
  80185e:	6a 11                	push   $0x11
  801860:	e8 4f fe ff ff       	call   8016b4 <syscall>
  801865:	83 c4 18             	add    $0x18,%esp
}
  801868:	90                   	nop
  801869:	c9                   	leave  
  80186a:	c3                   	ret    

0080186b <sys_cputc>:

void
sys_cputc(const char c)
{
  80186b:	55                   	push   %ebp
  80186c:	89 e5                	mov    %esp,%ebp
  80186e:	83 ec 04             	sub    $0x4,%esp
  801871:	8b 45 08             	mov    0x8(%ebp),%eax
  801874:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801877:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80187b:	6a 00                	push   $0x0
  80187d:	6a 00                	push   $0x0
  80187f:	6a 00                	push   $0x0
  801881:	6a 00                	push   $0x0
  801883:	50                   	push   %eax
  801884:	6a 01                	push   $0x1
  801886:	e8 29 fe ff ff       	call   8016b4 <syscall>
  80188b:	83 c4 18             	add    $0x18,%esp
}
  80188e:	90                   	nop
  80188f:	c9                   	leave  
  801890:	c3                   	ret    

00801891 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801891:	55                   	push   %ebp
  801892:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801894:	6a 00                	push   $0x0
  801896:	6a 00                	push   $0x0
  801898:	6a 00                	push   $0x0
  80189a:	6a 00                	push   $0x0
  80189c:	6a 00                	push   $0x0
  80189e:	6a 14                	push   $0x14
  8018a0:	e8 0f fe ff ff       	call   8016b4 <syscall>
  8018a5:	83 c4 18             	add    $0x18,%esp
}
  8018a8:	90                   	nop
  8018a9:	c9                   	leave  
  8018aa:	c3                   	ret    

008018ab <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018ab:	55                   	push   %ebp
  8018ac:	89 e5                	mov    %esp,%ebp
  8018ae:	83 ec 04             	sub    $0x4,%esp
  8018b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8018b4:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018b7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018ba:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018be:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c1:	6a 00                	push   $0x0
  8018c3:	51                   	push   %ecx
  8018c4:	52                   	push   %edx
  8018c5:	ff 75 0c             	pushl  0xc(%ebp)
  8018c8:	50                   	push   %eax
  8018c9:	6a 15                	push   $0x15
  8018cb:	e8 e4 fd ff ff       	call   8016b4 <syscall>
  8018d0:	83 c4 18             	add    $0x18,%esp
}
  8018d3:	c9                   	leave  
  8018d4:	c3                   	ret    

008018d5 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018d5:	55                   	push   %ebp
  8018d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018d8:	8b 55 10             	mov    0x10(%ebp),%edx
  8018db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018de:	6a 00                	push   $0x0
  8018e0:	6a 00                	push   $0x0
  8018e2:	52                   	push   %edx
  8018e3:	50                   	push   %eax
  8018e4:	ff 75 08             	pushl  0x8(%ebp)
  8018e7:	6a 16                	push   $0x16
  8018e9:	e8 c6 fd ff ff       	call   8016b4 <syscall>
  8018ee:	83 c4 18             	add    $0x18,%esp
}
  8018f1:	c9                   	leave  
  8018f2:	c3                   	ret    

008018f3 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8018f3:	55                   	push   %ebp
  8018f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018f6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fc:	6a 00                	push   $0x0
  8018fe:	6a 00                	push   $0x0
  801900:	6a 00                	push   $0x0
  801902:	52                   	push   %edx
  801903:	50                   	push   %eax
  801904:	6a 17                	push   $0x17
  801906:	e8 a9 fd ff ff       	call   8016b4 <syscall>
  80190b:	83 c4 18             	add    $0x18,%esp
}
  80190e:	c9                   	leave  
  80190f:	c3                   	ret    

00801910 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801910:	55                   	push   %ebp
  801911:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801913:	8b 55 0c             	mov    0xc(%ebp),%edx
  801916:	8b 45 08             	mov    0x8(%ebp),%eax
  801919:	6a 00                	push   $0x0
  80191b:	6a 00                	push   $0x0
  80191d:	6a 00                	push   $0x0
  80191f:	52                   	push   %edx
  801920:	50                   	push   %eax
  801921:	6a 18                	push   $0x18
  801923:	e8 8c fd ff ff       	call   8016b4 <syscall>
  801928:	83 c4 18             	add    $0x18,%esp
}
  80192b:	c9                   	leave  
  80192c:	c3                   	ret    

0080192d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80192d:	55                   	push   %ebp
  80192e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801930:	8b 45 08             	mov    0x8(%ebp),%eax
  801933:	6a 00                	push   $0x0
  801935:	ff 75 14             	pushl  0x14(%ebp)
  801938:	ff 75 10             	pushl  0x10(%ebp)
  80193b:	ff 75 0c             	pushl  0xc(%ebp)
  80193e:	50                   	push   %eax
  80193f:	6a 19                	push   $0x19
  801941:	e8 6e fd ff ff       	call   8016b4 <syscall>
  801946:	83 c4 18             	add    $0x18,%esp
}
  801949:	c9                   	leave  
  80194a:	c3                   	ret    

0080194b <sys_run_env>:

void sys_run_env(int32 envId)
{
  80194b:	55                   	push   %ebp
  80194c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80194e:	8b 45 08             	mov    0x8(%ebp),%eax
  801951:	6a 00                	push   $0x0
  801953:	6a 00                	push   $0x0
  801955:	6a 00                	push   $0x0
  801957:	6a 00                	push   $0x0
  801959:	50                   	push   %eax
  80195a:	6a 1a                	push   $0x1a
  80195c:	e8 53 fd ff ff       	call   8016b4 <syscall>
  801961:	83 c4 18             	add    $0x18,%esp
}
  801964:	90                   	nop
  801965:	c9                   	leave  
  801966:	c3                   	ret    

00801967 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801967:	55                   	push   %ebp
  801968:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80196a:	8b 45 08             	mov    0x8(%ebp),%eax
  80196d:	6a 00                	push   $0x0
  80196f:	6a 00                	push   $0x0
  801971:	6a 00                	push   $0x0
  801973:	6a 00                	push   $0x0
  801975:	50                   	push   %eax
  801976:	6a 1b                	push   $0x1b
  801978:	e8 37 fd ff ff       	call   8016b4 <syscall>
  80197d:	83 c4 18             	add    $0x18,%esp
}
  801980:	c9                   	leave  
  801981:	c3                   	ret    

00801982 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801982:	55                   	push   %ebp
  801983:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801985:	6a 00                	push   $0x0
  801987:	6a 00                	push   $0x0
  801989:	6a 00                	push   $0x0
  80198b:	6a 00                	push   $0x0
  80198d:	6a 00                	push   $0x0
  80198f:	6a 05                	push   $0x5
  801991:	e8 1e fd ff ff       	call   8016b4 <syscall>
  801996:	83 c4 18             	add    $0x18,%esp
}
  801999:	c9                   	leave  
  80199a:	c3                   	ret    

0080199b <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80199b:	55                   	push   %ebp
  80199c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80199e:	6a 00                	push   $0x0
  8019a0:	6a 00                	push   $0x0
  8019a2:	6a 00                	push   $0x0
  8019a4:	6a 00                	push   $0x0
  8019a6:	6a 00                	push   $0x0
  8019a8:	6a 06                	push   $0x6
  8019aa:	e8 05 fd ff ff       	call   8016b4 <syscall>
  8019af:	83 c4 18             	add    $0x18,%esp
}
  8019b2:	c9                   	leave  
  8019b3:	c3                   	ret    

008019b4 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019b4:	55                   	push   %ebp
  8019b5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019b7:	6a 00                	push   $0x0
  8019b9:	6a 00                	push   $0x0
  8019bb:	6a 00                	push   $0x0
  8019bd:	6a 00                	push   $0x0
  8019bf:	6a 00                	push   $0x0
  8019c1:	6a 07                	push   $0x7
  8019c3:	e8 ec fc ff ff       	call   8016b4 <syscall>
  8019c8:	83 c4 18             	add    $0x18,%esp
}
  8019cb:	c9                   	leave  
  8019cc:	c3                   	ret    

008019cd <sys_exit_env>:


void sys_exit_env(void)
{
  8019cd:	55                   	push   %ebp
  8019ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019d0:	6a 00                	push   $0x0
  8019d2:	6a 00                	push   $0x0
  8019d4:	6a 00                	push   $0x0
  8019d6:	6a 00                	push   $0x0
  8019d8:	6a 00                	push   $0x0
  8019da:	6a 1c                	push   $0x1c
  8019dc:	e8 d3 fc ff ff       	call   8016b4 <syscall>
  8019e1:	83 c4 18             	add    $0x18,%esp
}
  8019e4:	90                   	nop
  8019e5:	c9                   	leave  
  8019e6:	c3                   	ret    

008019e7 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019e7:	55                   	push   %ebp
  8019e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019ea:	6a 00                	push   $0x0
  8019ec:	6a 00                	push   $0x0
  8019ee:	ff 75 10             	pushl  0x10(%ebp)
  8019f1:	ff 75 0c             	pushl  0xc(%ebp)
  8019f4:	ff 75 08             	pushl  0x8(%ebp)
  8019f7:	6a 13                	push   $0x13
  8019f9:	e8 b6 fc ff ff       	call   8016b4 <syscall>
  8019fe:	83 c4 18             	add    $0x18,%esp
	return ;
  801a01:	90                   	nop
}
  801a02:	c9                   	leave  
  801a03:	c3                   	ret    

00801a04 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a04:	55                   	push   %ebp
  801a05:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a07:	6a 00                	push   $0x0
  801a09:	6a 00                	push   $0x0
  801a0b:	6a 00                	push   $0x0
  801a0d:	6a 00                	push   $0x0
  801a0f:	6a 00                	push   $0x0
  801a11:	6a 1e                	push   $0x1e
  801a13:	e8 9c fc ff ff       	call   8016b4 <syscall>
  801a18:	83 c4 18             	add    $0x18,%esp
}
  801a1b:	c9                   	leave  
  801a1c:	c3                   	ret    

00801a1d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a1d:	55                   	push   %ebp
  801a1e:	89 e5                	mov    %esp,%ebp
  801a20:	83 ec 04             	sub    $0x4,%esp
  801a23:	8b 45 08             	mov    0x8(%ebp),%eax
  801a26:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a29:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	6a 00                	push   $0x0
  801a35:	50                   	push   %eax
  801a36:	6a 1f                	push   $0x1f
  801a38:	e8 77 fc ff ff       	call   8016b4 <syscall>
  801a3d:	83 c4 18             	add    $0x18,%esp
	return ;
  801a40:	90                   	nop
}
  801a41:	c9                   	leave  
  801a42:	c3                   	ret    

00801a43 <rsttst>:
void rsttst()
{
  801a43:	55                   	push   %ebp
  801a44:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a46:	6a 00                	push   $0x0
  801a48:	6a 00                	push   $0x0
  801a4a:	6a 00                	push   $0x0
  801a4c:	6a 00                	push   $0x0
  801a4e:	6a 00                	push   $0x0
  801a50:	6a 21                	push   $0x21
  801a52:	e8 5d fc ff ff       	call   8016b4 <syscall>
  801a57:	83 c4 18             	add    $0x18,%esp
	return ;
  801a5a:	90                   	nop
}
  801a5b:	c9                   	leave  
  801a5c:	c3                   	ret    

00801a5d <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a5d:	55                   	push   %ebp
  801a5e:	89 e5                	mov    %esp,%ebp
  801a60:	83 ec 04             	sub    $0x4,%esp
  801a63:	8b 45 14             	mov    0x14(%ebp),%eax
  801a66:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a69:	8b 55 18             	mov    0x18(%ebp),%edx
  801a6c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a70:	52                   	push   %edx
  801a71:	50                   	push   %eax
  801a72:	ff 75 10             	pushl  0x10(%ebp)
  801a75:	ff 75 0c             	pushl  0xc(%ebp)
  801a78:	ff 75 08             	pushl  0x8(%ebp)
  801a7b:	6a 20                	push   $0x20
  801a7d:	e8 32 fc ff ff       	call   8016b4 <syscall>
  801a82:	83 c4 18             	add    $0x18,%esp
	return ;
  801a85:	90                   	nop
}
  801a86:	c9                   	leave  
  801a87:	c3                   	ret    

00801a88 <chktst>:
void chktst(uint32 n)
{
  801a88:	55                   	push   %ebp
  801a89:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a8b:	6a 00                	push   $0x0
  801a8d:	6a 00                	push   $0x0
  801a8f:	6a 00                	push   $0x0
  801a91:	6a 00                	push   $0x0
  801a93:	ff 75 08             	pushl  0x8(%ebp)
  801a96:	6a 22                	push   $0x22
  801a98:	e8 17 fc ff ff       	call   8016b4 <syscall>
  801a9d:	83 c4 18             	add    $0x18,%esp
	return ;
  801aa0:	90                   	nop
}
  801aa1:	c9                   	leave  
  801aa2:	c3                   	ret    

00801aa3 <inctst>:

void inctst()
{
  801aa3:	55                   	push   %ebp
  801aa4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801aa6:	6a 00                	push   $0x0
  801aa8:	6a 00                	push   $0x0
  801aaa:	6a 00                	push   $0x0
  801aac:	6a 00                	push   $0x0
  801aae:	6a 00                	push   $0x0
  801ab0:	6a 23                	push   $0x23
  801ab2:	e8 fd fb ff ff       	call   8016b4 <syscall>
  801ab7:	83 c4 18             	add    $0x18,%esp
	return ;
  801aba:	90                   	nop
}
  801abb:	c9                   	leave  
  801abc:	c3                   	ret    

00801abd <gettst>:
uint32 gettst()
{
  801abd:	55                   	push   %ebp
  801abe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801ac0:	6a 00                	push   $0x0
  801ac2:	6a 00                	push   $0x0
  801ac4:	6a 00                	push   $0x0
  801ac6:	6a 00                	push   $0x0
  801ac8:	6a 00                	push   $0x0
  801aca:	6a 24                	push   $0x24
  801acc:	e8 e3 fb ff ff       	call   8016b4 <syscall>
  801ad1:	83 c4 18             	add    $0x18,%esp
}
  801ad4:	c9                   	leave  
  801ad5:	c3                   	ret    

00801ad6 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801ad6:	55                   	push   %ebp
  801ad7:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801ad9:	6a 00                	push   $0x0
  801adb:	6a 00                	push   $0x0
  801add:	6a 00                	push   $0x0
  801adf:	6a 00                	push   $0x0
  801ae1:	6a 00                	push   $0x0
  801ae3:	6a 25                	push   $0x25
  801ae5:	e8 ca fb ff ff       	call   8016b4 <syscall>
  801aea:	83 c4 18             	add    $0x18,%esp
  801aed:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801af2:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801af7:	c9                   	leave  
  801af8:	c3                   	ret    

00801af9 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801af9:	55                   	push   %ebp
  801afa:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801afc:	8b 45 08             	mov    0x8(%ebp),%eax
  801aff:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b04:	6a 00                	push   $0x0
  801b06:	6a 00                	push   $0x0
  801b08:	6a 00                	push   $0x0
  801b0a:	6a 00                	push   $0x0
  801b0c:	ff 75 08             	pushl  0x8(%ebp)
  801b0f:	6a 26                	push   $0x26
  801b11:	e8 9e fb ff ff       	call   8016b4 <syscall>
  801b16:	83 c4 18             	add    $0x18,%esp
	return ;
  801b19:	90                   	nop
}
  801b1a:	c9                   	leave  
  801b1b:	c3                   	ret    

00801b1c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b1c:	55                   	push   %ebp
  801b1d:	89 e5                	mov    %esp,%ebp
  801b1f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b20:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b23:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b26:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b29:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2c:	6a 00                	push   $0x0
  801b2e:	53                   	push   %ebx
  801b2f:	51                   	push   %ecx
  801b30:	52                   	push   %edx
  801b31:	50                   	push   %eax
  801b32:	6a 27                	push   $0x27
  801b34:	e8 7b fb ff ff       	call   8016b4 <syscall>
  801b39:	83 c4 18             	add    $0x18,%esp
}
  801b3c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b3f:	c9                   	leave  
  801b40:	c3                   	ret    

00801b41 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b41:	55                   	push   %ebp
  801b42:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b44:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b47:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4a:	6a 00                	push   $0x0
  801b4c:	6a 00                	push   $0x0
  801b4e:	6a 00                	push   $0x0
  801b50:	52                   	push   %edx
  801b51:	50                   	push   %eax
  801b52:	6a 28                	push   $0x28
  801b54:	e8 5b fb ff ff       	call   8016b4 <syscall>
  801b59:	83 c4 18             	add    $0x18,%esp
}
  801b5c:	c9                   	leave  
  801b5d:	c3                   	ret    

00801b5e <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b5e:	55                   	push   %ebp
  801b5f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b61:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b64:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b67:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6a:	6a 00                	push   $0x0
  801b6c:	51                   	push   %ecx
  801b6d:	ff 75 10             	pushl  0x10(%ebp)
  801b70:	52                   	push   %edx
  801b71:	50                   	push   %eax
  801b72:	6a 29                	push   $0x29
  801b74:	e8 3b fb ff ff       	call   8016b4 <syscall>
  801b79:	83 c4 18             	add    $0x18,%esp
}
  801b7c:	c9                   	leave  
  801b7d:	c3                   	ret    

00801b7e <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b7e:	55                   	push   %ebp
  801b7f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b81:	6a 00                	push   $0x0
  801b83:	6a 00                	push   $0x0
  801b85:	ff 75 10             	pushl  0x10(%ebp)
  801b88:	ff 75 0c             	pushl  0xc(%ebp)
  801b8b:	ff 75 08             	pushl  0x8(%ebp)
  801b8e:	6a 12                	push   $0x12
  801b90:	e8 1f fb ff ff       	call   8016b4 <syscall>
  801b95:	83 c4 18             	add    $0x18,%esp
	return ;
  801b98:	90                   	nop
}
  801b99:	c9                   	leave  
  801b9a:	c3                   	ret    

00801b9b <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b9b:	55                   	push   %ebp
  801b9c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801b9e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ba1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba4:	6a 00                	push   $0x0
  801ba6:	6a 00                	push   $0x0
  801ba8:	6a 00                	push   $0x0
  801baa:	52                   	push   %edx
  801bab:	50                   	push   %eax
  801bac:	6a 2a                	push   $0x2a
  801bae:	e8 01 fb ff ff       	call   8016b4 <syscall>
  801bb3:	83 c4 18             	add    $0x18,%esp
	return;
  801bb6:	90                   	nop
}
  801bb7:	c9                   	leave  
  801bb8:	c3                   	ret    

00801bb9 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801bb9:	55                   	push   %ebp
  801bba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801bbc:	6a 00                	push   $0x0
  801bbe:	6a 00                	push   $0x0
  801bc0:	6a 00                	push   $0x0
  801bc2:	6a 00                	push   $0x0
  801bc4:	6a 00                	push   $0x0
  801bc6:	6a 2b                	push   $0x2b
  801bc8:	e8 e7 fa ff ff       	call   8016b4 <syscall>
  801bcd:	83 c4 18             	add    $0x18,%esp
}
  801bd0:	c9                   	leave  
  801bd1:	c3                   	ret    

00801bd2 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801bd2:	55                   	push   %ebp
  801bd3:	89 e5                	mov    %esp,%ebp
  801bd5:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801bd8:	83 ec 04             	sub    $0x4,%esp
  801bdb:	68 28 29 80 00       	push   $0x802928
  801be0:	68 0a 01 00 00       	push   $0x10a
  801be5:	68 38 29 80 00       	push   $0x802938
  801bea:	e8 12 e9 ff ff       	call   800501 <_panic>

00801bef <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801bef:	55                   	push   %ebp
  801bf0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801bf2:	6a 00                	push   $0x0
  801bf4:	6a 00                	push   $0x0
  801bf6:	6a 00                	push   $0x0
  801bf8:	ff 75 0c             	pushl  0xc(%ebp)
  801bfb:	ff 75 08             	pushl  0x8(%ebp)
  801bfe:	6a 33                	push   $0x33
  801c00:	e8 af fa ff ff       	call   8016b4 <syscall>
  801c05:	83 c4 18             	add    $0x18,%esp
	return;
  801c08:	90                   	nop
}
  801c09:	c9                   	leave  
  801c0a:	c3                   	ret    

00801c0b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c0b:	55                   	push   %ebp
  801c0c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c0e:	6a 00                	push   $0x0
  801c10:	6a 00                	push   $0x0
  801c12:	6a 00                	push   $0x0
  801c14:	ff 75 0c             	pushl  0xc(%ebp)
  801c17:	ff 75 08             	pushl  0x8(%ebp)
  801c1a:	6a 34                	push   $0x34
  801c1c:	e8 93 fa ff ff       	call   8016b4 <syscall>
  801c21:	83 c4 18             	add    $0x18,%esp
	return ;
  801c24:	90                   	nop
}
  801c25:	c9                   	leave  
  801c26:	c3                   	ret    

00801c27 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801c27:	55                   	push   %ebp
  801c28:	89 e5                	mov    %esp,%ebp
  801c2a:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801c2d:	8b 55 08             	mov    0x8(%ebp),%edx
  801c30:	89 d0                	mov    %edx,%eax
  801c32:	c1 e0 02             	shl    $0x2,%eax
  801c35:	01 d0                	add    %edx,%eax
  801c37:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c3e:	01 d0                	add    %edx,%eax
  801c40:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c47:	01 d0                	add    %edx,%eax
  801c49:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c50:	01 d0                	add    %edx,%eax
  801c52:	c1 e0 04             	shl    $0x4,%eax
  801c55:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801c58:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c5f:	0f 31                	rdtsc  
  801c61:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c64:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c67:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c6a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c6d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c70:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c73:	eb 46                	jmp    801cbb <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c75:	0f 31                	rdtsc  
  801c77:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801c7a:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c7d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c80:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801c83:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801c86:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801c89:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c8f:	29 c2                	sub    %eax,%edx
  801c91:	89 d0                	mov    %edx,%eax
  801c93:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801c96:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c99:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c9c:	89 d1                	mov    %edx,%ecx
  801c9e:	29 c1                	sub    %eax,%ecx
  801ca0:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801ca3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ca6:	39 c2                	cmp    %eax,%edx
  801ca8:	0f 97 c0             	seta   %al
  801cab:	0f b6 c0             	movzbl %al,%eax
  801cae:	29 c1                	sub    %eax,%ecx
  801cb0:	89 c8                	mov    %ecx,%eax
  801cb2:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801cb5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cb8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801cbb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cbe:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801cc1:	72 b2                	jb     801c75 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801cc3:	90                   	nop
  801cc4:	c9                   	leave  
  801cc5:	c3                   	ret    

00801cc6 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801cc6:	55                   	push   %ebp
  801cc7:	89 e5                	mov    %esp,%ebp
  801cc9:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801ccc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801cd3:	eb 03                	jmp    801cd8 <busy_wait+0x12>
  801cd5:	ff 45 fc             	incl   -0x4(%ebp)
  801cd8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cdb:	3b 45 08             	cmp    0x8(%ebp),%eax
  801cde:	72 f5                	jb     801cd5 <busy_wait+0xf>
	return i;
  801ce0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801ce3:	c9                   	leave  
  801ce4:	c3                   	ret    
  801ce5:	66 90                	xchg   %ax,%ax
  801ce7:	90                   	nop

00801ce8 <__udivdi3>:
  801ce8:	55                   	push   %ebp
  801ce9:	57                   	push   %edi
  801cea:	56                   	push   %esi
  801ceb:	53                   	push   %ebx
  801cec:	83 ec 1c             	sub    $0x1c,%esp
  801cef:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801cf3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801cf7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801cfb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801cff:	89 ca                	mov    %ecx,%edx
  801d01:	89 f8                	mov    %edi,%eax
  801d03:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d07:	85 f6                	test   %esi,%esi
  801d09:	75 2d                	jne    801d38 <__udivdi3+0x50>
  801d0b:	39 cf                	cmp    %ecx,%edi
  801d0d:	77 65                	ja     801d74 <__udivdi3+0x8c>
  801d0f:	89 fd                	mov    %edi,%ebp
  801d11:	85 ff                	test   %edi,%edi
  801d13:	75 0b                	jne    801d20 <__udivdi3+0x38>
  801d15:	b8 01 00 00 00       	mov    $0x1,%eax
  801d1a:	31 d2                	xor    %edx,%edx
  801d1c:	f7 f7                	div    %edi
  801d1e:	89 c5                	mov    %eax,%ebp
  801d20:	31 d2                	xor    %edx,%edx
  801d22:	89 c8                	mov    %ecx,%eax
  801d24:	f7 f5                	div    %ebp
  801d26:	89 c1                	mov    %eax,%ecx
  801d28:	89 d8                	mov    %ebx,%eax
  801d2a:	f7 f5                	div    %ebp
  801d2c:	89 cf                	mov    %ecx,%edi
  801d2e:	89 fa                	mov    %edi,%edx
  801d30:	83 c4 1c             	add    $0x1c,%esp
  801d33:	5b                   	pop    %ebx
  801d34:	5e                   	pop    %esi
  801d35:	5f                   	pop    %edi
  801d36:	5d                   	pop    %ebp
  801d37:	c3                   	ret    
  801d38:	39 ce                	cmp    %ecx,%esi
  801d3a:	77 28                	ja     801d64 <__udivdi3+0x7c>
  801d3c:	0f bd fe             	bsr    %esi,%edi
  801d3f:	83 f7 1f             	xor    $0x1f,%edi
  801d42:	75 40                	jne    801d84 <__udivdi3+0x9c>
  801d44:	39 ce                	cmp    %ecx,%esi
  801d46:	72 0a                	jb     801d52 <__udivdi3+0x6a>
  801d48:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d4c:	0f 87 9e 00 00 00    	ja     801df0 <__udivdi3+0x108>
  801d52:	b8 01 00 00 00       	mov    $0x1,%eax
  801d57:	89 fa                	mov    %edi,%edx
  801d59:	83 c4 1c             	add    $0x1c,%esp
  801d5c:	5b                   	pop    %ebx
  801d5d:	5e                   	pop    %esi
  801d5e:	5f                   	pop    %edi
  801d5f:	5d                   	pop    %ebp
  801d60:	c3                   	ret    
  801d61:	8d 76 00             	lea    0x0(%esi),%esi
  801d64:	31 ff                	xor    %edi,%edi
  801d66:	31 c0                	xor    %eax,%eax
  801d68:	89 fa                	mov    %edi,%edx
  801d6a:	83 c4 1c             	add    $0x1c,%esp
  801d6d:	5b                   	pop    %ebx
  801d6e:	5e                   	pop    %esi
  801d6f:	5f                   	pop    %edi
  801d70:	5d                   	pop    %ebp
  801d71:	c3                   	ret    
  801d72:	66 90                	xchg   %ax,%ax
  801d74:	89 d8                	mov    %ebx,%eax
  801d76:	f7 f7                	div    %edi
  801d78:	31 ff                	xor    %edi,%edi
  801d7a:	89 fa                	mov    %edi,%edx
  801d7c:	83 c4 1c             	add    $0x1c,%esp
  801d7f:	5b                   	pop    %ebx
  801d80:	5e                   	pop    %esi
  801d81:	5f                   	pop    %edi
  801d82:	5d                   	pop    %ebp
  801d83:	c3                   	ret    
  801d84:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d89:	89 eb                	mov    %ebp,%ebx
  801d8b:	29 fb                	sub    %edi,%ebx
  801d8d:	89 f9                	mov    %edi,%ecx
  801d8f:	d3 e6                	shl    %cl,%esi
  801d91:	89 c5                	mov    %eax,%ebp
  801d93:	88 d9                	mov    %bl,%cl
  801d95:	d3 ed                	shr    %cl,%ebp
  801d97:	89 e9                	mov    %ebp,%ecx
  801d99:	09 f1                	or     %esi,%ecx
  801d9b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d9f:	89 f9                	mov    %edi,%ecx
  801da1:	d3 e0                	shl    %cl,%eax
  801da3:	89 c5                	mov    %eax,%ebp
  801da5:	89 d6                	mov    %edx,%esi
  801da7:	88 d9                	mov    %bl,%cl
  801da9:	d3 ee                	shr    %cl,%esi
  801dab:	89 f9                	mov    %edi,%ecx
  801dad:	d3 e2                	shl    %cl,%edx
  801daf:	8b 44 24 08          	mov    0x8(%esp),%eax
  801db3:	88 d9                	mov    %bl,%cl
  801db5:	d3 e8                	shr    %cl,%eax
  801db7:	09 c2                	or     %eax,%edx
  801db9:	89 d0                	mov    %edx,%eax
  801dbb:	89 f2                	mov    %esi,%edx
  801dbd:	f7 74 24 0c          	divl   0xc(%esp)
  801dc1:	89 d6                	mov    %edx,%esi
  801dc3:	89 c3                	mov    %eax,%ebx
  801dc5:	f7 e5                	mul    %ebp
  801dc7:	39 d6                	cmp    %edx,%esi
  801dc9:	72 19                	jb     801de4 <__udivdi3+0xfc>
  801dcb:	74 0b                	je     801dd8 <__udivdi3+0xf0>
  801dcd:	89 d8                	mov    %ebx,%eax
  801dcf:	31 ff                	xor    %edi,%edi
  801dd1:	e9 58 ff ff ff       	jmp    801d2e <__udivdi3+0x46>
  801dd6:	66 90                	xchg   %ax,%ax
  801dd8:	8b 54 24 08          	mov    0x8(%esp),%edx
  801ddc:	89 f9                	mov    %edi,%ecx
  801dde:	d3 e2                	shl    %cl,%edx
  801de0:	39 c2                	cmp    %eax,%edx
  801de2:	73 e9                	jae    801dcd <__udivdi3+0xe5>
  801de4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801de7:	31 ff                	xor    %edi,%edi
  801de9:	e9 40 ff ff ff       	jmp    801d2e <__udivdi3+0x46>
  801dee:	66 90                	xchg   %ax,%ax
  801df0:	31 c0                	xor    %eax,%eax
  801df2:	e9 37 ff ff ff       	jmp    801d2e <__udivdi3+0x46>
  801df7:	90                   	nop

00801df8 <__umoddi3>:
  801df8:	55                   	push   %ebp
  801df9:	57                   	push   %edi
  801dfa:	56                   	push   %esi
  801dfb:	53                   	push   %ebx
  801dfc:	83 ec 1c             	sub    $0x1c,%esp
  801dff:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e03:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e07:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e0b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e0f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e13:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e17:	89 f3                	mov    %esi,%ebx
  801e19:	89 fa                	mov    %edi,%edx
  801e1b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e1f:	89 34 24             	mov    %esi,(%esp)
  801e22:	85 c0                	test   %eax,%eax
  801e24:	75 1a                	jne    801e40 <__umoddi3+0x48>
  801e26:	39 f7                	cmp    %esi,%edi
  801e28:	0f 86 a2 00 00 00    	jbe    801ed0 <__umoddi3+0xd8>
  801e2e:	89 c8                	mov    %ecx,%eax
  801e30:	89 f2                	mov    %esi,%edx
  801e32:	f7 f7                	div    %edi
  801e34:	89 d0                	mov    %edx,%eax
  801e36:	31 d2                	xor    %edx,%edx
  801e38:	83 c4 1c             	add    $0x1c,%esp
  801e3b:	5b                   	pop    %ebx
  801e3c:	5e                   	pop    %esi
  801e3d:	5f                   	pop    %edi
  801e3e:	5d                   	pop    %ebp
  801e3f:	c3                   	ret    
  801e40:	39 f0                	cmp    %esi,%eax
  801e42:	0f 87 ac 00 00 00    	ja     801ef4 <__umoddi3+0xfc>
  801e48:	0f bd e8             	bsr    %eax,%ebp
  801e4b:	83 f5 1f             	xor    $0x1f,%ebp
  801e4e:	0f 84 ac 00 00 00    	je     801f00 <__umoddi3+0x108>
  801e54:	bf 20 00 00 00       	mov    $0x20,%edi
  801e59:	29 ef                	sub    %ebp,%edi
  801e5b:	89 fe                	mov    %edi,%esi
  801e5d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e61:	89 e9                	mov    %ebp,%ecx
  801e63:	d3 e0                	shl    %cl,%eax
  801e65:	89 d7                	mov    %edx,%edi
  801e67:	89 f1                	mov    %esi,%ecx
  801e69:	d3 ef                	shr    %cl,%edi
  801e6b:	09 c7                	or     %eax,%edi
  801e6d:	89 e9                	mov    %ebp,%ecx
  801e6f:	d3 e2                	shl    %cl,%edx
  801e71:	89 14 24             	mov    %edx,(%esp)
  801e74:	89 d8                	mov    %ebx,%eax
  801e76:	d3 e0                	shl    %cl,%eax
  801e78:	89 c2                	mov    %eax,%edx
  801e7a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e7e:	d3 e0                	shl    %cl,%eax
  801e80:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e84:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e88:	89 f1                	mov    %esi,%ecx
  801e8a:	d3 e8                	shr    %cl,%eax
  801e8c:	09 d0                	or     %edx,%eax
  801e8e:	d3 eb                	shr    %cl,%ebx
  801e90:	89 da                	mov    %ebx,%edx
  801e92:	f7 f7                	div    %edi
  801e94:	89 d3                	mov    %edx,%ebx
  801e96:	f7 24 24             	mull   (%esp)
  801e99:	89 c6                	mov    %eax,%esi
  801e9b:	89 d1                	mov    %edx,%ecx
  801e9d:	39 d3                	cmp    %edx,%ebx
  801e9f:	0f 82 87 00 00 00    	jb     801f2c <__umoddi3+0x134>
  801ea5:	0f 84 91 00 00 00    	je     801f3c <__umoddi3+0x144>
  801eab:	8b 54 24 04          	mov    0x4(%esp),%edx
  801eaf:	29 f2                	sub    %esi,%edx
  801eb1:	19 cb                	sbb    %ecx,%ebx
  801eb3:	89 d8                	mov    %ebx,%eax
  801eb5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801eb9:	d3 e0                	shl    %cl,%eax
  801ebb:	89 e9                	mov    %ebp,%ecx
  801ebd:	d3 ea                	shr    %cl,%edx
  801ebf:	09 d0                	or     %edx,%eax
  801ec1:	89 e9                	mov    %ebp,%ecx
  801ec3:	d3 eb                	shr    %cl,%ebx
  801ec5:	89 da                	mov    %ebx,%edx
  801ec7:	83 c4 1c             	add    $0x1c,%esp
  801eca:	5b                   	pop    %ebx
  801ecb:	5e                   	pop    %esi
  801ecc:	5f                   	pop    %edi
  801ecd:	5d                   	pop    %ebp
  801ece:	c3                   	ret    
  801ecf:	90                   	nop
  801ed0:	89 fd                	mov    %edi,%ebp
  801ed2:	85 ff                	test   %edi,%edi
  801ed4:	75 0b                	jne    801ee1 <__umoddi3+0xe9>
  801ed6:	b8 01 00 00 00       	mov    $0x1,%eax
  801edb:	31 d2                	xor    %edx,%edx
  801edd:	f7 f7                	div    %edi
  801edf:	89 c5                	mov    %eax,%ebp
  801ee1:	89 f0                	mov    %esi,%eax
  801ee3:	31 d2                	xor    %edx,%edx
  801ee5:	f7 f5                	div    %ebp
  801ee7:	89 c8                	mov    %ecx,%eax
  801ee9:	f7 f5                	div    %ebp
  801eeb:	89 d0                	mov    %edx,%eax
  801eed:	e9 44 ff ff ff       	jmp    801e36 <__umoddi3+0x3e>
  801ef2:	66 90                	xchg   %ax,%ax
  801ef4:	89 c8                	mov    %ecx,%eax
  801ef6:	89 f2                	mov    %esi,%edx
  801ef8:	83 c4 1c             	add    $0x1c,%esp
  801efb:	5b                   	pop    %ebx
  801efc:	5e                   	pop    %esi
  801efd:	5f                   	pop    %edi
  801efe:	5d                   	pop    %ebp
  801eff:	c3                   	ret    
  801f00:	3b 04 24             	cmp    (%esp),%eax
  801f03:	72 06                	jb     801f0b <__umoddi3+0x113>
  801f05:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f09:	77 0f                	ja     801f1a <__umoddi3+0x122>
  801f0b:	89 f2                	mov    %esi,%edx
  801f0d:	29 f9                	sub    %edi,%ecx
  801f0f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f13:	89 14 24             	mov    %edx,(%esp)
  801f16:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f1a:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f1e:	8b 14 24             	mov    (%esp),%edx
  801f21:	83 c4 1c             	add    $0x1c,%esp
  801f24:	5b                   	pop    %ebx
  801f25:	5e                   	pop    %esi
  801f26:	5f                   	pop    %edi
  801f27:	5d                   	pop    %ebp
  801f28:	c3                   	ret    
  801f29:	8d 76 00             	lea    0x0(%esi),%esi
  801f2c:	2b 04 24             	sub    (%esp),%eax
  801f2f:	19 fa                	sbb    %edi,%edx
  801f31:	89 d1                	mov    %edx,%ecx
  801f33:	89 c6                	mov    %eax,%esi
  801f35:	e9 71 ff ff ff       	jmp    801eab <__umoddi3+0xb3>
  801f3a:	66 90                	xchg   %ax,%ax
  801f3c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f40:	72 ea                	jb     801f2c <__umoddi3+0x134>
  801f42:	89 d9                	mov    %ebx,%ecx
  801f44:	e9 62 ff ff ff       	jmp    801eab <__umoddi3+0xb3>
