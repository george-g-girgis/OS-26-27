
obj/user/tst_chan_one_master:     file format elf32-i386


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
  800031:	e8 90 02 00 00       	call   8002c6 <libmain>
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
  80003e:	81 ec 3c 01 00 00    	sub    $0x13c,%esp
	printStats = 0;
  800044:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  80004b:	00 00 00 

	cprintf_colored(TEXT_yellow,"==============================================\n");
  80004e:	83 ec 08             	sub    $0x8,%esp
  800051:	68 a0 1f 80 00       	push   $0x801fa0
  800056:	6a 0e                	push   $0xe
  800058:	e8 e0 07 00 00       	call   80083d <cprintf_colored>
  80005d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow,"MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  800060:	83 ec 08             	sub    $0x8,%esp
  800063:	68 d0 1f 80 00       	push   $0x801fd0
  800068:	6a 0e                	push   $0xe
  80006a:	e8 ce 07 00 00       	call   80083d <cprintf_colored>
  80006f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow,"==============================================\n");
  800072:	83 ec 08             	sub    $0x8,%esp
  800075:	68 a0 1f 80 00       	push   $0x801fa0
  80007a:	6a 0e                	push   $0xe
  80007c:	e8 bc 07 00 00       	call   80083d <cprintf_colored>
  800081:	83 c4 10             	add    $0x10,%esp

	int envID = sys_getenvid();
  800084:	e8 3a 19 00 00       	call   8019c3 <sys_getenvid>
  800089:	89 45 dc             	mov    %eax,-0x24(%ebp)
	char slavesCnt[10];
#if __AUTOGRADE__
	int numOfSlaves = 7 ;
  80008c:	c7 45 c8 07 00 00 00 	movl   $0x7,-0x38(%ebp)
	cprintf("Enter the number of Slave Programs: %d\n", numOfSlaves);
  800093:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	50                   	push   %eax
  80009a:	68 2c 20 80 00       	push   $0x80202c
  80009f:	e8 6c 07 00 00       	call   800810 <cprintf>
  8000a4:	83 c4 10             	add    $0x10,%esp
	readline("Enter the number of Slave Programs: ", slavesCnt);
	int numOfSlaves = strtol(slavesCnt, NULL, 10);
#endif

	//Save number of slaved to be checked later
	char cmd1[64] = "__NumOfSlaves@Set";
  8000a7:	8d 45 88             	lea    -0x78(%ebp),%eax
  8000aa:	bb b6 21 80 00       	mov    $0x8021b6,%ebx
  8000af:	ba 12 00 00 00       	mov    $0x12,%edx
  8000b4:	89 c7                	mov    %eax,%edi
  8000b6:	89 de                	mov    %ebx,%esi
  8000b8:	89 d1                	mov    %edx,%ecx
  8000ba:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000bc:	8d 55 9a             	lea    -0x66(%ebp),%edx
  8000bf:	b9 2e 00 00 00       	mov    $0x2e,%ecx
  8000c4:	b0 00                	mov    $0x0,%al
  8000c6:	89 d7                	mov    %edx,%edi
  8000c8:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd1, (uint32)(&numOfSlaves));
  8000ca:	8d 45 c8             	lea    -0x38(%ebp),%eax
  8000cd:	83 ec 08             	sub    $0x8,%esp
  8000d0:	50                   	push   %eax
  8000d1:	8d 45 88             	lea    -0x78(%ebp),%eax
  8000d4:	50                   	push   %eax
  8000d5:	e8 02 1b 00 00       	call   801bdc <sys_utilities>
  8000da:	83 c4 10             	add    $0x10,%esp

	//Create and run slave programs that should sleep
	int id;
	for (int i = 0; i < numOfSlaves; ++i)
  8000dd:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8000e4:	eb 68                	jmp    80014e <_main+0x116>
	{
		id = sys_create_env("tstChanOneSlave", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  8000e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8000eb:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8000f1:	a1 20 30 80 00       	mov    0x803020,%eax
  8000f6:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  8000fc:	a1 20 30 80 00       	mov    0x803020,%eax
  800101:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800107:	51                   	push   %ecx
  800108:	52                   	push   %edx
  800109:	50                   	push   %eax
  80010a:	68 54 20 80 00       	push   $0x802054
  80010f:	e8 5a 18 00 00       	call   80196e <sys_create_env>
  800114:	83 c4 10             	add    $0x10,%esp
  800117:	89 45 d8             	mov    %eax,-0x28(%ebp)
		if (id== E_ENV_CREATION_ERROR)
  80011a:	83 7d d8 ee          	cmpl   $0xffffffee,-0x28(%ebp)
  80011e:	75 1d                	jne    80013d <_main+0x105>
		{
			cprintf_colored(TEXT_TESTERR_CLR, "\n%~insufficient number of processes in the system! only %d slave processes are created\n", i);
  800120:	83 ec 04             	sub    $0x4,%esp
  800123:	ff 75 e4             	pushl  -0x1c(%ebp)
  800126:	68 64 20 80 00       	push   $0x802064
  80012b:	6a 0c                	push   $0xc
  80012d:	e8 0b 07 00 00       	call   80083d <cprintf_colored>
  800132:	83 c4 10             	add    $0x10,%esp
			numOfSlaves = i;
  800135:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800138:	89 45 c8             	mov    %eax,-0x38(%ebp)
			break;
  80013b:	eb 19                	jmp    800156 <_main+0x11e>
		}
		sys_run_env(id);
  80013d:	83 ec 0c             	sub    $0xc,%esp
  800140:	ff 75 d8             	pushl  -0x28(%ebp)
  800143:	e8 44 18 00 00       	call   80198c <sys_run_env>
  800148:	83 c4 10             	add    $0x10,%esp
	char cmd1[64] = "__NumOfSlaves@Set";
	sys_utilities(cmd1, (uint32)(&numOfSlaves));

	//Create and run slave programs that should sleep
	int id;
	for (int i = 0; i < numOfSlaves; ++i)
  80014b:	ff 45 e4             	incl   -0x1c(%ebp)
  80014e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800151:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  800154:	7c 90                	jl     8000e6 <_main+0xae>
		}
		sys_run_env(id);
	}

	//Wait until all slaves are blocked
	int numOfBlockedProcesses = 0;
  800156:	c7 45 84 00 00 00 00 	movl   $0x0,-0x7c(%ebp)
	char cmd2[64] = "__GetChanQueueSize__";
  80015d:	8d 85 44 ff ff ff    	lea    -0xbc(%ebp),%eax
  800163:	bb f6 21 80 00       	mov    $0x8021f6,%ebx
  800168:	ba 15 00 00 00       	mov    $0x15,%edx
  80016d:	89 c7                	mov    %eax,%edi
  80016f:	89 de                	mov    %ebx,%esi
  800171:	89 d1                	mov    %edx,%ecx
  800173:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800175:	8d 95 59 ff ff ff    	lea    -0xa7(%ebp),%edx
  80017b:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  800180:	b0 00                	mov    $0x0,%al
  800182:	89 d7                	mov    %edx,%edi
  800184:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd2, (uint32)(&numOfBlockedProcesses));
  800186:	8d 45 84             	lea    -0x7c(%ebp),%eax
  800189:	83 ec 08             	sub    $0x8,%esp
  80018c:	50                   	push   %eax
  80018d:	8d 85 44 ff ff ff    	lea    -0xbc(%ebp),%eax
  800193:	50                   	push   %eax
  800194:	e8 43 1a 00 00       	call   801bdc <sys_utilities>
  800199:	83 c4 10             	add    $0x10,%esp
	int cnt = 0;
  80019c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	while (numOfBlockedProcesses != numOfSlaves)
  8001a3:	eb 76                	jmp    80021b <_main+0x1e3>
	{
		env_sleep(5000);
  8001a5:	83 ec 0c             	sub    $0xc,%esp
  8001a8:	68 88 13 00 00       	push   $0x1388
  8001ad:	e8 b6 1a 00 00       	call   801c68 <env_sleep>
  8001b2:	83 c4 10             	add    $0x10,%esp
		if (cnt == numOfSlaves)
  8001b5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8001b8:	39 45 e0             	cmp    %eax,-0x20(%ebp)
  8001bb:	75 1c                	jne    8001d9 <_main+0x1a1>
		{
			panic("%~test channels failed! unexpected number of blocked slaves. Expected = %d, Current = %d", numOfSlaves, numOfBlockedProcesses);
  8001bd:	8b 55 84             	mov    -0x7c(%ebp),%edx
  8001c0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8001c3:	83 ec 0c             	sub    $0xc,%esp
  8001c6:	52                   	push   %edx
  8001c7:	50                   	push   %eax
  8001c8:	68 bc 20 80 00       	push   $0x8020bc
  8001cd:	6a 36                	push   $0x36
  8001cf:	68 15 21 80 00       	push   $0x802115
  8001d4:	e8 69 03 00 00       	call   800542 <_panic>
		}
		char cmd3[64] = "__GetChanQueueSize__";
  8001d9:	8d 85 c4 fe ff ff    	lea    -0x13c(%ebp),%eax
  8001df:	bb f6 21 80 00       	mov    $0x8021f6,%ebx
  8001e4:	ba 15 00 00 00       	mov    $0x15,%edx
  8001e9:	89 c7                	mov    %eax,%edi
  8001eb:	89 de                	mov    %ebx,%esi
  8001ed:	89 d1                	mov    %edx,%ecx
  8001ef:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001f1:	8d 95 d9 fe ff ff    	lea    -0x127(%ebp),%edx
  8001f7:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  8001fc:	b0 00                	mov    $0x0,%al
  8001fe:	89 d7                	mov    %edx,%edi
  800200:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(cmd3, (uint32)(&numOfBlockedProcesses));
  800202:	8d 45 84             	lea    -0x7c(%ebp),%eax
  800205:	83 ec 08             	sub    $0x8,%esp
  800208:	50                   	push   %eax
  800209:	8d 85 c4 fe ff ff    	lea    -0x13c(%ebp),%eax
  80020f:	50                   	push   %eax
  800210:	e8 c7 19 00 00       	call   801bdc <sys_utilities>
  800215:	83 c4 10             	add    $0x10,%esp
		cnt++ ;
  800218:	ff 45 e0             	incl   -0x20(%ebp)
	//Wait until all slaves are blocked
	int numOfBlockedProcesses = 0;
	char cmd2[64] = "__GetChanQueueSize__";
	sys_utilities(cmd2, (uint32)(&numOfBlockedProcesses));
	int cnt = 0;
	while (numOfBlockedProcesses != numOfSlaves)
  80021b:	8b 55 84             	mov    -0x7c(%ebp),%edx
  80021e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800221:	39 c2                	cmp    %eax,%edx
  800223:	75 80                	jne    8001a5 <_main+0x16d>
		char cmd3[64] = "__GetChanQueueSize__";
		sys_utilities(cmd3, (uint32)(&numOfBlockedProcesses));
		cnt++ ;
	}

	rsttst();
  800225:	e8 5a 18 00 00       	call   801a84 <rsttst>

	//Wakeup one
	char cmd4[64] = "__WakeupOne__";
  80022a:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  800230:	bb 36 22 80 00       	mov    $0x802236,%ebx
  800235:	ba 0e 00 00 00       	mov    $0xe,%edx
  80023a:	89 c7                	mov    %eax,%edi
  80023c:	89 de                	mov    %ebx,%esi
  80023e:	89 d1                	mov    %edx,%ecx
  800240:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800242:	8d 95 12 ff ff ff    	lea    -0xee(%ebp),%edx
  800248:	b9 32 00 00 00       	mov    $0x32,%ecx
  80024d:	b0 00                	mov    $0x0,%al
  80024f:	89 d7                	mov    %edx,%edi
  800251:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd4, 0);
  800253:	83 ec 08             	sub    $0x8,%esp
  800256:	6a 00                	push   $0x0
  800258:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  80025e:	50                   	push   %eax
  80025f:	e8 78 19 00 00       	call   801bdc <sys_utilities>
  800264:	83 c4 10             	add    $0x10,%esp

	//Wait until all slave finished
	cnt = 0;
  800267:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	while (gettst() != numOfSlaves)
  80026e:	eb 2f                	jmp    80029f <_main+0x267>
	{
		env_sleep(10000);
  800270:	83 ec 0c             	sub    $0xc,%esp
  800273:	68 10 27 00 00       	push   $0x2710
  800278:	e8 eb 19 00 00       	call   801c68 <env_sleep>
  80027d:	83 c4 10             	add    $0x10,%esp
		if (cnt == numOfSlaves)
  800280:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800283:	39 45 e0             	cmp    %eax,-0x20(%ebp)
  800286:	75 14                	jne    80029c <_main+0x264>
		{
			panic("%~test channels failed! not all slaves finished");
  800288:	83 ec 04             	sub    $0x4,%esp
  80028b:	68 30 21 80 00       	push   $0x802130
  800290:	6a 4a                	push   $0x4a
  800292:	68 15 21 80 00       	push   $0x802115
  800297:	e8 a6 02 00 00       	call   800542 <_panic>
		}
		cnt++ ;
  80029c:	ff 45 e0             	incl   -0x20(%ebp)
	char cmd4[64] = "__WakeupOne__";
	sys_utilities(cmd4, 0);

	//Wait until all slave finished
	cnt = 0;
	while (gettst() != numOfSlaves)
  80029f:	e8 5a 18 00 00       	call   801afe <gettst>
  8002a4:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8002a7:	39 d0                	cmp    %edx,%eax
  8002a9:	75 c5                	jne    800270 <_main+0x238>
			panic("%~test channels failed! not all slaves finished");
		}
		cnt++ ;
	}

	cprintf_colored(TEXT_light_green, "%~\n\nCongratulations!! Test of Channel (sleep & wakeup ONE) completed successfully!!\n\n");
  8002ab:	83 ec 08             	sub    $0x8,%esp
  8002ae:	68 60 21 80 00       	push   $0x802160
  8002b3:	6a 0a                	push   $0xa
  8002b5:	e8 83 05 00 00       	call   80083d <cprintf_colored>
  8002ba:	83 c4 10             	add    $0x10,%esp

	return;
  8002bd:	90                   	nop
}
  8002be:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002c1:	5b                   	pop    %ebx
  8002c2:	5e                   	pop    %esi
  8002c3:	5f                   	pop    %edi
  8002c4:	5d                   	pop    %ebp
  8002c5:	c3                   	ret    

008002c6 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002c6:	55                   	push   %ebp
  8002c7:	89 e5                	mov    %esp,%ebp
  8002c9:	57                   	push   %edi
  8002ca:	56                   	push   %esi
  8002cb:	53                   	push   %ebx
  8002cc:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002d2:	e8 05 17 00 00       	call   8019dc <sys_getenvindex>
  8002d7:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002da:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002dd:	89 d0                	mov    %edx,%eax
  8002df:	c1 e0 03             	shl    $0x3,%eax
  8002e2:	01 d0                	add    %edx,%eax
  8002e4:	c1 e0 05             	shl    $0x5,%eax
  8002e7:	01 d0                	add    %edx,%eax
  8002e9:	c1 e0 04             	shl    $0x4,%eax
  8002ec:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002f1:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002f6:	a1 20 30 80 00       	mov    0x803020,%eax
  8002fb:	8a 40 10             	mov    0x10(%eax),%al
  8002fe:	84 c0                	test   %al,%al
  800300:	74 0d                	je     80030f <libmain+0x49>
		binaryname = myEnv->prog_name;
  800302:	a1 20 30 80 00       	mov    0x803020,%eax
  800307:	83 c0 10             	add    $0x10,%eax
  80030a:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80030f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800313:	7e 0a                	jle    80031f <libmain+0x59>
		binaryname = argv[0];
  800315:	8b 45 0c             	mov    0xc(%ebp),%eax
  800318:	8b 00                	mov    (%eax),%eax
  80031a:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80031f:	83 ec 08             	sub    $0x8,%esp
  800322:	ff 75 0c             	pushl  0xc(%ebp)
  800325:	ff 75 08             	pushl  0x8(%ebp)
  800328:	e8 0b fd ff ff       	call   800038 <_main>
  80032d:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800330:	a1 00 30 80 00       	mov    0x803000,%eax
  800335:	85 c0                	test   %eax,%eax
  800337:	0f 84 d3 01 00 00    	je     800510 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80033d:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800343:	bb f3 23 80 00       	mov    $0x8023f3,%ebx
  800348:	ba 0e 00 00 00       	mov    $0xe,%edx
  80034d:	89 c7                	mov    %eax,%edi
  80034f:	89 de                	mov    %ebx,%esi
  800351:	89 d1                	mov    %edx,%ecx
  800353:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800355:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80035b:	b9 56 00 00 00       	mov    $0x56,%ecx
  800360:	b0 00                	mov    $0x0,%al
  800362:	89 d7                	mov    %edx,%edi
  800364:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800366:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80036d:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800370:	83 ec 08             	sub    $0x8,%esp
  800373:	50                   	push   %eax
  800374:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80037a:	50                   	push   %eax
  80037b:	e8 5c 18 00 00       	call   801bdc <sys_utilities>
  800380:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800383:	e8 dc 13 00 00       	call   801764 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800388:	83 ec 0c             	sub    $0xc,%esp
  80038b:	68 90 22 80 00       	push   $0x802290
  800390:	e8 7b 04 00 00       	call   800810 <cprintf>
  800395:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800398:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80039b:	85 c0                	test   %eax,%eax
  80039d:	74 58                	je     8003f7 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80039f:	e8 56 18 00 00       	call   801bfa <sys_get_optimal_num_faults>
  8003a4:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003a7:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003ad:	bb 57 24 80 00       	mov    $0x802457,%ebx
  8003b2:	ba 11 00 00 00       	mov    $0x11,%edx
  8003b7:	89 c7                	mov    %eax,%edi
  8003b9:	89 de                	mov    %ebx,%esi
  8003bb:	89 d1                	mov    %edx,%ecx
  8003bd:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003bf:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8003c2:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003c7:	b0 00                	mov    $0x0,%al
  8003c9:	89 d7                	mov    %edx,%edi
  8003cb:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003cd:	83 ec 08             	sub    $0x8,%esp
  8003d0:	ff 75 dc             	pushl  -0x24(%ebp)
  8003d3:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003d9:	50                   	push   %eax
  8003da:	e8 fd 17 00 00       	call   801bdc <sys_utilities>
  8003df:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003e2:	83 ec 08             	sub    $0x8,%esp
  8003e5:	ff 75 dc             	pushl  -0x24(%ebp)
  8003e8:	68 b8 22 80 00       	push   $0x8022b8
  8003ed:	e8 1e 04 00 00       	call   800810 <cprintf>
  8003f2:	83 c4 10             	add    $0x10,%esp
  8003f5:	eb 59                	jmp    800450 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003f7:	a1 20 30 80 00       	mov    0x803020,%eax
  8003fc:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800402:	a1 20 30 80 00       	mov    0x803020,%eax
  800407:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80040d:	83 ec 04             	sub    $0x4,%esp
  800410:	52                   	push   %edx
  800411:	50                   	push   %eax
  800412:	68 dc 22 80 00       	push   $0x8022dc
  800417:	e8 f4 03 00 00       	call   800810 <cprintf>
  80041c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80041f:	a1 20 30 80 00       	mov    0x803020,%eax
  800424:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80042a:	a1 20 30 80 00       	mov    0x803020,%eax
  80042f:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800435:	a1 20 30 80 00       	mov    0x803020,%eax
  80043a:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800440:	51                   	push   %ecx
  800441:	52                   	push   %edx
  800442:	50                   	push   %eax
  800443:	68 08 23 80 00       	push   $0x802308
  800448:	e8 c3 03 00 00       	call   800810 <cprintf>
  80044d:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800450:	a1 20 30 80 00       	mov    0x803020,%eax
  800455:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80045b:	83 ec 08             	sub    $0x8,%esp
  80045e:	50                   	push   %eax
  80045f:	68 65 23 80 00       	push   $0x802365
  800464:	e8 a7 03 00 00       	call   800810 <cprintf>
  800469:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80046c:	83 ec 0c             	sub    $0xc,%esp
  80046f:	68 7e 23 80 00       	push   $0x80237e
  800474:	e8 97 03 00 00       	call   800810 <cprintf>
  800479:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80047c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800483:	eb 28                	jmp    8004ad <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800485:	a1 20 30 80 00       	mov    0x803020,%eax
  80048a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80048d:	81 c2 74 04 00 00    	add    $0x474,%edx
  800493:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800496:	83 ec 04             	sub    $0x4,%esp
  800499:	50                   	push   %eax
  80049a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80049d:	68 9a 23 80 00       	push   $0x80239a
  8004a2:	e8 69 03 00 00       	call   800810 <cprintf>
  8004a7:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004aa:	ff 45 e4             	incl   -0x1c(%ebp)
  8004ad:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8004b1:	7e d2                	jle    800485 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004b3:	83 ec 0c             	sub    $0xc,%esp
  8004b6:	68 a9 23 80 00       	push   $0x8023a9
  8004bb:	e8 50 03 00 00       	call   800810 <cprintf>
  8004c0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004c3:	a1 20 30 80 00       	mov    0x803020,%eax
  8004c8:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004ce:	83 ec 08             	sub    $0x8,%esp
  8004d1:	50                   	push   %eax
  8004d2:	68 b0 23 80 00       	push   $0x8023b0
  8004d7:	e8 34 03 00 00       	call   800810 <cprintf>
  8004dc:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004df:	a1 20 30 80 00       	mov    0x803020,%eax
  8004e4:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004ea:	83 ec 08             	sub    $0x8,%esp
  8004ed:	50                   	push   %eax
  8004ee:	68 d0 23 80 00       	push   $0x8023d0
  8004f3:	e8 18 03 00 00       	call   800810 <cprintf>
  8004f8:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004fb:	83 ec 0c             	sub    $0xc,%esp
  8004fe:	68 90 22 80 00       	push   $0x802290
  800503:	e8 08 03 00 00       	call   800810 <cprintf>
  800508:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80050b:	e8 6e 12 00 00       	call   80177e <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800510:	e8 1f 00 00 00       	call   800534 <exit>
}
  800515:	90                   	nop
  800516:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800519:	5b                   	pop    %ebx
  80051a:	5e                   	pop    %esi
  80051b:	5f                   	pop    %edi
  80051c:	5d                   	pop    %ebp
  80051d:	c3                   	ret    

0080051e <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80051e:	55                   	push   %ebp
  80051f:	89 e5                	mov    %esp,%ebp
  800521:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800524:	83 ec 0c             	sub    $0xc,%esp
  800527:	6a 00                	push   $0x0
  800529:	e8 7a 14 00 00       	call   8019a8 <sys_destroy_env>
  80052e:	83 c4 10             	add    $0x10,%esp
}
  800531:	90                   	nop
  800532:	c9                   	leave  
  800533:	c3                   	ret    

00800534 <exit>:

void
exit(void)
{
  800534:	55                   	push   %ebp
  800535:	89 e5                	mov    %esp,%ebp
  800537:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80053a:	e8 cf 14 00 00       	call   801a0e <sys_exit_env>
}
  80053f:	90                   	nop
  800540:	c9                   	leave  
  800541:	c3                   	ret    

00800542 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800542:	55                   	push   %ebp
  800543:	89 e5                	mov    %esp,%ebp
  800545:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800548:	8d 45 10             	lea    0x10(%ebp),%eax
  80054b:	83 c0 04             	add    $0x4,%eax
  80054e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800551:	a1 28 31 80 00       	mov    0x803128,%eax
  800556:	85 c0                	test   %eax,%eax
  800558:	74 16                	je     800570 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80055a:	a1 28 31 80 00       	mov    0x803128,%eax
  80055f:	83 ec 08             	sub    $0x8,%esp
  800562:	50                   	push   %eax
  800563:	68 bc 24 80 00       	push   $0x8024bc
  800568:	e8 a3 02 00 00       	call   800810 <cprintf>
  80056d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800570:	a1 04 30 80 00       	mov    0x803004,%eax
  800575:	83 ec 0c             	sub    $0xc,%esp
  800578:	ff 75 0c             	pushl  0xc(%ebp)
  80057b:	ff 75 08             	pushl  0x8(%ebp)
  80057e:	50                   	push   %eax
  80057f:	68 c4 24 80 00       	push   $0x8024c4
  800584:	6a 74                	push   $0x74
  800586:	e8 b2 02 00 00       	call   80083d <cprintf_colored>
  80058b:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80058e:	8b 45 10             	mov    0x10(%ebp),%eax
  800591:	83 ec 08             	sub    $0x8,%esp
  800594:	ff 75 f4             	pushl  -0xc(%ebp)
  800597:	50                   	push   %eax
  800598:	e8 04 02 00 00       	call   8007a1 <vcprintf>
  80059d:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8005a0:	83 ec 08             	sub    $0x8,%esp
  8005a3:	6a 00                	push   $0x0
  8005a5:	68 ec 24 80 00       	push   $0x8024ec
  8005aa:	e8 f2 01 00 00       	call   8007a1 <vcprintf>
  8005af:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8005b2:	e8 7d ff ff ff       	call   800534 <exit>

	// should not return here
	while (1) ;
  8005b7:	eb fe                	jmp    8005b7 <_panic+0x75>

008005b9 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8005b9:	55                   	push   %ebp
  8005ba:	89 e5                	mov    %esp,%ebp
  8005bc:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8005bf:	a1 20 30 80 00       	mov    0x803020,%eax
  8005c4:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005cd:	39 c2                	cmp    %eax,%edx
  8005cf:	74 14                	je     8005e5 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005d1:	83 ec 04             	sub    $0x4,%esp
  8005d4:	68 f0 24 80 00       	push   $0x8024f0
  8005d9:	6a 26                	push   $0x26
  8005db:	68 3c 25 80 00       	push   $0x80253c
  8005e0:	e8 5d ff ff ff       	call   800542 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005ec:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005f3:	e9 c5 00 00 00       	jmp    8006bd <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005fb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800602:	8b 45 08             	mov    0x8(%ebp),%eax
  800605:	01 d0                	add    %edx,%eax
  800607:	8b 00                	mov    (%eax),%eax
  800609:	85 c0                	test   %eax,%eax
  80060b:	75 08                	jne    800615 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80060d:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800610:	e9 a5 00 00 00       	jmp    8006ba <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800615:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80061c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800623:	eb 69                	jmp    80068e <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800625:	a1 20 30 80 00       	mov    0x803020,%eax
  80062a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800630:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800633:	89 d0                	mov    %edx,%eax
  800635:	01 c0                	add    %eax,%eax
  800637:	01 d0                	add    %edx,%eax
  800639:	c1 e0 03             	shl    $0x3,%eax
  80063c:	01 c8                	add    %ecx,%eax
  80063e:	8a 40 04             	mov    0x4(%eax),%al
  800641:	84 c0                	test   %al,%al
  800643:	75 46                	jne    80068b <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800645:	a1 20 30 80 00       	mov    0x803020,%eax
  80064a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800650:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800653:	89 d0                	mov    %edx,%eax
  800655:	01 c0                	add    %eax,%eax
  800657:	01 d0                	add    %edx,%eax
  800659:	c1 e0 03             	shl    $0x3,%eax
  80065c:	01 c8                	add    %ecx,%eax
  80065e:	8b 00                	mov    (%eax),%eax
  800660:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800663:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800666:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80066b:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80066d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800670:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800677:	8b 45 08             	mov    0x8(%ebp),%eax
  80067a:	01 c8                	add    %ecx,%eax
  80067c:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80067e:	39 c2                	cmp    %eax,%edx
  800680:	75 09                	jne    80068b <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800682:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800689:	eb 15                	jmp    8006a0 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80068b:	ff 45 e8             	incl   -0x18(%ebp)
  80068e:	a1 20 30 80 00       	mov    0x803020,%eax
  800693:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800699:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80069c:	39 c2                	cmp    %eax,%edx
  80069e:	77 85                	ja     800625 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8006a0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8006a4:	75 14                	jne    8006ba <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8006a6:	83 ec 04             	sub    $0x4,%esp
  8006a9:	68 48 25 80 00       	push   $0x802548
  8006ae:	6a 3a                	push   $0x3a
  8006b0:	68 3c 25 80 00       	push   $0x80253c
  8006b5:	e8 88 fe ff ff       	call   800542 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8006ba:	ff 45 f0             	incl   -0x10(%ebp)
  8006bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006c0:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8006c3:	0f 8c 2f ff ff ff    	jl     8005f8 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006c9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006d0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006d7:	eb 26                	jmp    8006ff <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006d9:	a1 20 30 80 00       	mov    0x803020,%eax
  8006de:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006e4:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006e7:	89 d0                	mov    %edx,%eax
  8006e9:	01 c0                	add    %eax,%eax
  8006eb:	01 d0                	add    %edx,%eax
  8006ed:	c1 e0 03             	shl    $0x3,%eax
  8006f0:	01 c8                	add    %ecx,%eax
  8006f2:	8a 40 04             	mov    0x4(%eax),%al
  8006f5:	3c 01                	cmp    $0x1,%al
  8006f7:	75 03                	jne    8006fc <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006f9:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006fc:	ff 45 e0             	incl   -0x20(%ebp)
  8006ff:	a1 20 30 80 00       	mov    0x803020,%eax
  800704:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80070a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80070d:	39 c2                	cmp    %eax,%edx
  80070f:	77 c8                	ja     8006d9 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800711:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800714:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800717:	74 14                	je     80072d <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800719:	83 ec 04             	sub    $0x4,%esp
  80071c:	68 9c 25 80 00       	push   $0x80259c
  800721:	6a 44                	push   $0x44
  800723:	68 3c 25 80 00       	push   $0x80253c
  800728:	e8 15 fe ff ff       	call   800542 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80072d:	90                   	nop
  80072e:	c9                   	leave  
  80072f:	c3                   	ret    

00800730 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800730:	55                   	push   %ebp
  800731:	89 e5                	mov    %esp,%ebp
  800733:	53                   	push   %ebx
  800734:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800737:	8b 45 0c             	mov    0xc(%ebp),%eax
  80073a:	8b 00                	mov    (%eax),%eax
  80073c:	8d 48 01             	lea    0x1(%eax),%ecx
  80073f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800742:	89 0a                	mov    %ecx,(%edx)
  800744:	8b 55 08             	mov    0x8(%ebp),%edx
  800747:	88 d1                	mov    %dl,%cl
  800749:	8b 55 0c             	mov    0xc(%ebp),%edx
  80074c:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800750:	8b 45 0c             	mov    0xc(%ebp),%eax
  800753:	8b 00                	mov    (%eax),%eax
  800755:	3d ff 00 00 00       	cmp    $0xff,%eax
  80075a:	75 30                	jne    80078c <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80075c:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800762:	a0 40 30 80 00       	mov    0x803040,%al
  800767:	0f b6 c0             	movzbl %al,%eax
  80076a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80076d:	8b 09                	mov    (%ecx),%ecx
  80076f:	89 cb                	mov    %ecx,%ebx
  800771:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800774:	83 c1 08             	add    $0x8,%ecx
  800777:	52                   	push   %edx
  800778:	50                   	push   %eax
  800779:	53                   	push   %ebx
  80077a:	51                   	push   %ecx
  80077b:	e8 a0 0f 00 00       	call   801720 <sys_cputs>
  800780:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800783:	8b 45 0c             	mov    0xc(%ebp),%eax
  800786:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80078c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80078f:	8b 40 04             	mov    0x4(%eax),%eax
  800792:	8d 50 01             	lea    0x1(%eax),%edx
  800795:	8b 45 0c             	mov    0xc(%ebp),%eax
  800798:	89 50 04             	mov    %edx,0x4(%eax)
}
  80079b:	90                   	nop
  80079c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80079f:	c9                   	leave  
  8007a0:	c3                   	ret    

008007a1 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8007a1:	55                   	push   %ebp
  8007a2:	89 e5                	mov    %esp,%ebp
  8007a4:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8007aa:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8007b1:	00 00 00 
	b.cnt = 0;
  8007b4:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8007bb:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8007be:	ff 75 0c             	pushl  0xc(%ebp)
  8007c1:	ff 75 08             	pushl  0x8(%ebp)
  8007c4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007ca:	50                   	push   %eax
  8007cb:	68 30 07 80 00       	push   $0x800730
  8007d0:	e8 5a 02 00 00       	call   800a2f <vprintfmt>
  8007d5:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007d8:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8007de:	a0 40 30 80 00       	mov    0x803040,%al
  8007e3:	0f b6 c0             	movzbl %al,%eax
  8007e6:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007ec:	52                   	push   %edx
  8007ed:	50                   	push   %eax
  8007ee:	51                   	push   %ecx
  8007ef:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007f5:	83 c0 08             	add    $0x8,%eax
  8007f8:	50                   	push   %eax
  8007f9:	e8 22 0f 00 00       	call   801720 <sys_cputs>
  8007fe:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800801:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800808:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80080e:	c9                   	leave  
  80080f:	c3                   	ret    

00800810 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800810:	55                   	push   %ebp
  800811:	89 e5                	mov    %esp,%ebp
  800813:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800816:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80081d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800820:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800823:	8b 45 08             	mov    0x8(%ebp),%eax
  800826:	83 ec 08             	sub    $0x8,%esp
  800829:	ff 75 f4             	pushl  -0xc(%ebp)
  80082c:	50                   	push   %eax
  80082d:	e8 6f ff ff ff       	call   8007a1 <vcprintf>
  800832:	83 c4 10             	add    $0x10,%esp
  800835:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800838:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80083b:	c9                   	leave  
  80083c:	c3                   	ret    

0080083d <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80083d:	55                   	push   %ebp
  80083e:	89 e5                	mov    %esp,%ebp
  800840:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800843:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80084a:	8b 45 08             	mov    0x8(%ebp),%eax
  80084d:	c1 e0 08             	shl    $0x8,%eax
  800850:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800855:	8d 45 0c             	lea    0xc(%ebp),%eax
  800858:	83 c0 04             	add    $0x4,%eax
  80085b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80085e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800861:	83 ec 08             	sub    $0x8,%esp
  800864:	ff 75 f4             	pushl  -0xc(%ebp)
  800867:	50                   	push   %eax
  800868:	e8 34 ff ff ff       	call   8007a1 <vcprintf>
  80086d:	83 c4 10             	add    $0x10,%esp
  800870:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800873:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  80087a:	07 00 00 

	return cnt;
  80087d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800880:	c9                   	leave  
  800881:	c3                   	ret    

00800882 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800882:	55                   	push   %ebp
  800883:	89 e5                	mov    %esp,%ebp
  800885:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800888:	e8 d7 0e 00 00       	call   801764 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80088d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800890:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800893:	8b 45 08             	mov    0x8(%ebp),%eax
  800896:	83 ec 08             	sub    $0x8,%esp
  800899:	ff 75 f4             	pushl  -0xc(%ebp)
  80089c:	50                   	push   %eax
  80089d:	e8 ff fe ff ff       	call   8007a1 <vcprintf>
  8008a2:	83 c4 10             	add    $0x10,%esp
  8008a5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8008a8:	e8 d1 0e 00 00       	call   80177e <sys_unlock_cons>
	return cnt;
  8008ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008b0:	c9                   	leave  
  8008b1:	c3                   	ret    

008008b2 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8008b2:	55                   	push   %ebp
  8008b3:	89 e5                	mov    %esp,%ebp
  8008b5:	53                   	push   %ebx
  8008b6:	83 ec 14             	sub    $0x14,%esp
  8008b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8008bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8008c2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008c5:	8b 45 18             	mov    0x18(%ebp),%eax
  8008c8:	ba 00 00 00 00       	mov    $0x0,%edx
  8008cd:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008d0:	77 55                	ja     800927 <printnum+0x75>
  8008d2:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008d5:	72 05                	jb     8008dc <printnum+0x2a>
  8008d7:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008da:	77 4b                	ja     800927 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008dc:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008df:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008e2:	8b 45 18             	mov    0x18(%ebp),%eax
  8008e5:	ba 00 00 00 00       	mov    $0x0,%edx
  8008ea:	52                   	push   %edx
  8008eb:	50                   	push   %eax
  8008ec:	ff 75 f4             	pushl  -0xc(%ebp)
  8008ef:	ff 75 f0             	pushl  -0x10(%ebp)
  8008f2:	e8 31 14 00 00       	call   801d28 <__udivdi3>
  8008f7:	83 c4 10             	add    $0x10,%esp
  8008fa:	83 ec 04             	sub    $0x4,%esp
  8008fd:	ff 75 20             	pushl  0x20(%ebp)
  800900:	53                   	push   %ebx
  800901:	ff 75 18             	pushl  0x18(%ebp)
  800904:	52                   	push   %edx
  800905:	50                   	push   %eax
  800906:	ff 75 0c             	pushl  0xc(%ebp)
  800909:	ff 75 08             	pushl  0x8(%ebp)
  80090c:	e8 a1 ff ff ff       	call   8008b2 <printnum>
  800911:	83 c4 20             	add    $0x20,%esp
  800914:	eb 1a                	jmp    800930 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800916:	83 ec 08             	sub    $0x8,%esp
  800919:	ff 75 0c             	pushl  0xc(%ebp)
  80091c:	ff 75 20             	pushl  0x20(%ebp)
  80091f:	8b 45 08             	mov    0x8(%ebp),%eax
  800922:	ff d0                	call   *%eax
  800924:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800927:	ff 4d 1c             	decl   0x1c(%ebp)
  80092a:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80092e:	7f e6                	jg     800916 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800930:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800933:	bb 00 00 00 00       	mov    $0x0,%ebx
  800938:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80093b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80093e:	53                   	push   %ebx
  80093f:	51                   	push   %ecx
  800940:	52                   	push   %edx
  800941:	50                   	push   %eax
  800942:	e8 f1 14 00 00       	call   801e38 <__umoddi3>
  800947:	83 c4 10             	add    $0x10,%esp
  80094a:	05 14 28 80 00       	add    $0x802814,%eax
  80094f:	8a 00                	mov    (%eax),%al
  800951:	0f be c0             	movsbl %al,%eax
  800954:	83 ec 08             	sub    $0x8,%esp
  800957:	ff 75 0c             	pushl  0xc(%ebp)
  80095a:	50                   	push   %eax
  80095b:	8b 45 08             	mov    0x8(%ebp),%eax
  80095e:	ff d0                	call   *%eax
  800960:	83 c4 10             	add    $0x10,%esp
}
  800963:	90                   	nop
  800964:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800967:	c9                   	leave  
  800968:	c3                   	ret    

00800969 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800969:	55                   	push   %ebp
  80096a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80096c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800970:	7e 1c                	jle    80098e <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800972:	8b 45 08             	mov    0x8(%ebp),%eax
  800975:	8b 00                	mov    (%eax),%eax
  800977:	8d 50 08             	lea    0x8(%eax),%edx
  80097a:	8b 45 08             	mov    0x8(%ebp),%eax
  80097d:	89 10                	mov    %edx,(%eax)
  80097f:	8b 45 08             	mov    0x8(%ebp),%eax
  800982:	8b 00                	mov    (%eax),%eax
  800984:	83 e8 08             	sub    $0x8,%eax
  800987:	8b 50 04             	mov    0x4(%eax),%edx
  80098a:	8b 00                	mov    (%eax),%eax
  80098c:	eb 40                	jmp    8009ce <getuint+0x65>
	else if (lflag)
  80098e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800992:	74 1e                	je     8009b2 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800994:	8b 45 08             	mov    0x8(%ebp),%eax
  800997:	8b 00                	mov    (%eax),%eax
  800999:	8d 50 04             	lea    0x4(%eax),%edx
  80099c:	8b 45 08             	mov    0x8(%ebp),%eax
  80099f:	89 10                	mov    %edx,(%eax)
  8009a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a4:	8b 00                	mov    (%eax),%eax
  8009a6:	83 e8 04             	sub    $0x4,%eax
  8009a9:	8b 00                	mov    (%eax),%eax
  8009ab:	ba 00 00 00 00       	mov    $0x0,%edx
  8009b0:	eb 1c                	jmp    8009ce <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8009b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b5:	8b 00                	mov    (%eax),%eax
  8009b7:	8d 50 04             	lea    0x4(%eax),%edx
  8009ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8009bd:	89 10                	mov    %edx,(%eax)
  8009bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c2:	8b 00                	mov    (%eax),%eax
  8009c4:	83 e8 04             	sub    $0x4,%eax
  8009c7:	8b 00                	mov    (%eax),%eax
  8009c9:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009ce:	5d                   	pop    %ebp
  8009cf:	c3                   	ret    

008009d0 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009d0:	55                   	push   %ebp
  8009d1:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009d3:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009d7:	7e 1c                	jle    8009f5 <getint+0x25>
		return va_arg(*ap, long long);
  8009d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009dc:	8b 00                	mov    (%eax),%eax
  8009de:	8d 50 08             	lea    0x8(%eax),%edx
  8009e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e4:	89 10                	mov    %edx,(%eax)
  8009e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e9:	8b 00                	mov    (%eax),%eax
  8009eb:	83 e8 08             	sub    $0x8,%eax
  8009ee:	8b 50 04             	mov    0x4(%eax),%edx
  8009f1:	8b 00                	mov    (%eax),%eax
  8009f3:	eb 38                	jmp    800a2d <getint+0x5d>
	else if (lflag)
  8009f5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009f9:	74 1a                	je     800a15 <getint+0x45>
		return va_arg(*ap, long);
  8009fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fe:	8b 00                	mov    (%eax),%eax
  800a00:	8d 50 04             	lea    0x4(%eax),%edx
  800a03:	8b 45 08             	mov    0x8(%ebp),%eax
  800a06:	89 10                	mov    %edx,(%eax)
  800a08:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0b:	8b 00                	mov    (%eax),%eax
  800a0d:	83 e8 04             	sub    $0x4,%eax
  800a10:	8b 00                	mov    (%eax),%eax
  800a12:	99                   	cltd   
  800a13:	eb 18                	jmp    800a2d <getint+0x5d>
	else
		return va_arg(*ap, int);
  800a15:	8b 45 08             	mov    0x8(%ebp),%eax
  800a18:	8b 00                	mov    (%eax),%eax
  800a1a:	8d 50 04             	lea    0x4(%eax),%edx
  800a1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a20:	89 10                	mov    %edx,(%eax)
  800a22:	8b 45 08             	mov    0x8(%ebp),%eax
  800a25:	8b 00                	mov    (%eax),%eax
  800a27:	83 e8 04             	sub    $0x4,%eax
  800a2a:	8b 00                	mov    (%eax),%eax
  800a2c:	99                   	cltd   
}
  800a2d:	5d                   	pop    %ebp
  800a2e:	c3                   	ret    

00800a2f <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a2f:	55                   	push   %ebp
  800a30:	89 e5                	mov    %esp,%ebp
  800a32:	56                   	push   %esi
  800a33:	53                   	push   %ebx
  800a34:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a37:	eb 17                	jmp    800a50 <vprintfmt+0x21>
			if (ch == '\0')
  800a39:	85 db                	test   %ebx,%ebx
  800a3b:	0f 84 c1 03 00 00    	je     800e02 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a41:	83 ec 08             	sub    $0x8,%esp
  800a44:	ff 75 0c             	pushl  0xc(%ebp)
  800a47:	53                   	push   %ebx
  800a48:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4b:	ff d0                	call   *%eax
  800a4d:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a50:	8b 45 10             	mov    0x10(%ebp),%eax
  800a53:	8d 50 01             	lea    0x1(%eax),%edx
  800a56:	89 55 10             	mov    %edx,0x10(%ebp)
  800a59:	8a 00                	mov    (%eax),%al
  800a5b:	0f b6 d8             	movzbl %al,%ebx
  800a5e:	83 fb 25             	cmp    $0x25,%ebx
  800a61:	75 d6                	jne    800a39 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a63:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a67:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a6e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a75:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a7c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a83:	8b 45 10             	mov    0x10(%ebp),%eax
  800a86:	8d 50 01             	lea    0x1(%eax),%edx
  800a89:	89 55 10             	mov    %edx,0x10(%ebp)
  800a8c:	8a 00                	mov    (%eax),%al
  800a8e:	0f b6 d8             	movzbl %al,%ebx
  800a91:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a94:	83 f8 5b             	cmp    $0x5b,%eax
  800a97:	0f 87 3d 03 00 00    	ja     800dda <vprintfmt+0x3ab>
  800a9d:	8b 04 85 38 28 80 00 	mov    0x802838(,%eax,4),%eax
  800aa4:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800aa6:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800aaa:	eb d7                	jmp    800a83 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800aac:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800ab0:	eb d1                	jmp    800a83 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ab2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800ab9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800abc:	89 d0                	mov    %edx,%eax
  800abe:	c1 e0 02             	shl    $0x2,%eax
  800ac1:	01 d0                	add    %edx,%eax
  800ac3:	01 c0                	add    %eax,%eax
  800ac5:	01 d8                	add    %ebx,%eax
  800ac7:	83 e8 30             	sub    $0x30,%eax
  800aca:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800acd:	8b 45 10             	mov    0x10(%ebp),%eax
  800ad0:	8a 00                	mov    (%eax),%al
  800ad2:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800ad5:	83 fb 2f             	cmp    $0x2f,%ebx
  800ad8:	7e 3e                	jle    800b18 <vprintfmt+0xe9>
  800ada:	83 fb 39             	cmp    $0x39,%ebx
  800add:	7f 39                	jg     800b18 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800adf:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800ae2:	eb d5                	jmp    800ab9 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800ae4:	8b 45 14             	mov    0x14(%ebp),%eax
  800ae7:	83 c0 04             	add    $0x4,%eax
  800aea:	89 45 14             	mov    %eax,0x14(%ebp)
  800aed:	8b 45 14             	mov    0x14(%ebp),%eax
  800af0:	83 e8 04             	sub    $0x4,%eax
  800af3:	8b 00                	mov    (%eax),%eax
  800af5:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800af8:	eb 1f                	jmp    800b19 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800afa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800afe:	79 83                	jns    800a83 <vprintfmt+0x54>
				width = 0;
  800b00:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800b07:	e9 77 ff ff ff       	jmp    800a83 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800b0c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800b13:	e9 6b ff ff ff       	jmp    800a83 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800b18:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800b19:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b1d:	0f 89 60 ff ff ff    	jns    800a83 <vprintfmt+0x54>
				width = precision, precision = -1;
  800b23:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b26:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b29:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b30:	e9 4e ff ff ff       	jmp    800a83 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b35:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b38:	e9 46 ff ff ff       	jmp    800a83 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b40:	83 c0 04             	add    $0x4,%eax
  800b43:	89 45 14             	mov    %eax,0x14(%ebp)
  800b46:	8b 45 14             	mov    0x14(%ebp),%eax
  800b49:	83 e8 04             	sub    $0x4,%eax
  800b4c:	8b 00                	mov    (%eax),%eax
  800b4e:	83 ec 08             	sub    $0x8,%esp
  800b51:	ff 75 0c             	pushl  0xc(%ebp)
  800b54:	50                   	push   %eax
  800b55:	8b 45 08             	mov    0x8(%ebp),%eax
  800b58:	ff d0                	call   *%eax
  800b5a:	83 c4 10             	add    $0x10,%esp
			break;
  800b5d:	e9 9b 02 00 00       	jmp    800dfd <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b62:	8b 45 14             	mov    0x14(%ebp),%eax
  800b65:	83 c0 04             	add    $0x4,%eax
  800b68:	89 45 14             	mov    %eax,0x14(%ebp)
  800b6b:	8b 45 14             	mov    0x14(%ebp),%eax
  800b6e:	83 e8 04             	sub    $0x4,%eax
  800b71:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b73:	85 db                	test   %ebx,%ebx
  800b75:	79 02                	jns    800b79 <vprintfmt+0x14a>
				err = -err;
  800b77:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b79:	83 fb 64             	cmp    $0x64,%ebx
  800b7c:	7f 0b                	jg     800b89 <vprintfmt+0x15a>
  800b7e:	8b 34 9d 80 26 80 00 	mov    0x802680(,%ebx,4),%esi
  800b85:	85 f6                	test   %esi,%esi
  800b87:	75 19                	jne    800ba2 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b89:	53                   	push   %ebx
  800b8a:	68 25 28 80 00       	push   $0x802825
  800b8f:	ff 75 0c             	pushl  0xc(%ebp)
  800b92:	ff 75 08             	pushl  0x8(%ebp)
  800b95:	e8 70 02 00 00       	call   800e0a <printfmt>
  800b9a:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b9d:	e9 5b 02 00 00       	jmp    800dfd <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ba2:	56                   	push   %esi
  800ba3:	68 2e 28 80 00       	push   $0x80282e
  800ba8:	ff 75 0c             	pushl  0xc(%ebp)
  800bab:	ff 75 08             	pushl  0x8(%ebp)
  800bae:	e8 57 02 00 00       	call   800e0a <printfmt>
  800bb3:	83 c4 10             	add    $0x10,%esp
			break;
  800bb6:	e9 42 02 00 00       	jmp    800dfd <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800bbb:	8b 45 14             	mov    0x14(%ebp),%eax
  800bbe:	83 c0 04             	add    $0x4,%eax
  800bc1:	89 45 14             	mov    %eax,0x14(%ebp)
  800bc4:	8b 45 14             	mov    0x14(%ebp),%eax
  800bc7:	83 e8 04             	sub    $0x4,%eax
  800bca:	8b 30                	mov    (%eax),%esi
  800bcc:	85 f6                	test   %esi,%esi
  800bce:	75 05                	jne    800bd5 <vprintfmt+0x1a6>
				p = "(null)";
  800bd0:	be 31 28 80 00       	mov    $0x802831,%esi
			if (width > 0 && padc != '-')
  800bd5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bd9:	7e 6d                	jle    800c48 <vprintfmt+0x219>
  800bdb:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800bdf:	74 67                	je     800c48 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800be1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800be4:	83 ec 08             	sub    $0x8,%esp
  800be7:	50                   	push   %eax
  800be8:	56                   	push   %esi
  800be9:	e8 1e 03 00 00       	call   800f0c <strnlen>
  800bee:	83 c4 10             	add    $0x10,%esp
  800bf1:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800bf4:	eb 16                	jmp    800c0c <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bf6:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bfa:	83 ec 08             	sub    $0x8,%esp
  800bfd:	ff 75 0c             	pushl  0xc(%ebp)
  800c00:	50                   	push   %eax
  800c01:	8b 45 08             	mov    0x8(%ebp),%eax
  800c04:	ff d0                	call   *%eax
  800c06:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800c09:	ff 4d e4             	decl   -0x1c(%ebp)
  800c0c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c10:	7f e4                	jg     800bf6 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c12:	eb 34                	jmp    800c48 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800c14:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800c18:	74 1c                	je     800c36 <vprintfmt+0x207>
  800c1a:	83 fb 1f             	cmp    $0x1f,%ebx
  800c1d:	7e 05                	jle    800c24 <vprintfmt+0x1f5>
  800c1f:	83 fb 7e             	cmp    $0x7e,%ebx
  800c22:	7e 12                	jle    800c36 <vprintfmt+0x207>
					putch('?', putdat);
  800c24:	83 ec 08             	sub    $0x8,%esp
  800c27:	ff 75 0c             	pushl  0xc(%ebp)
  800c2a:	6a 3f                	push   $0x3f
  800c2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2f:	ff d0                	call   *%eax
  800c31:	83 c4 10             	add    $0x10,%esp
  800c34:	eb 0f                	jmp    800c45 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c36:	83 ec 08             	sub    $0x8,%esp
  800c39:	ff 75 0c             	pushl  0xc(%ebp)
  800c3c:	53                   	push   %ebx
  800c3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c40:	ff d0                	call   *%eax
  800c42:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c45:	ff 4d e4             	decl   -0x1c(%ebp)
  800c48:	89 f0                	mov    %esi,%eax
  800c4a:	8d 70 01             	lea    0x1(%eax),%esi
  800c4d:	8a 00                	mov    (%eax),%al
  800c4f:	0f be d8             	movsbl %al,%ebx
  800c52:	85 db                	test   %ebx,%ebx
  800c54:	74 24                	je     800c7a <vprintfmt+0x24b>
  800c56:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c5a:	78 b8                	js     800c14 <vprintfmt+0x1e5>
  800c5c:	ff 4d e0             	decl   -0x20(%ebp)
  800c5f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c63:	79 af                	jns    800c14 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c65:	eb 13                	jmp    800c7a <vprintfmt+0x24b>
				putch(' ', putdat);
  800c67:	83 ec 08             	sub    $0x8,%esp
  800c6a:	ff 75 0c             	pushl  0xc(%ebp)
  800c6d:	6a 20                	push   $0x20
  800c6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c72:	ff d0                	call   *%eax
  800c74:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c77:	ff 4d e4             	decl   -0x1c(%ebp)
  800c7a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c7e:	7f e7                	jg     800c67 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c80:	e9 78 01 00 00       	jmp    800dfd <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c85:	83 ec 08             	sub    $0x8,%esp
  800c88:	ff 75 e8             	pushl  -0x18(%ebp)
  800c8b:	8d 45 14             	lea    0x14(%ebp),%eax
  800c8e:	50                   	push   %eax
  800c8f:	e8 3c fd ff ff       	call   8009d0 <getint>
  800c94:	83 c4 10             	add    $0x10,%esp
  800c97:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c9a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ca0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ca3:	85 d2                	test   %edx,%edx
  800ca5:	79 23                	jns    800cca <vprintfmt+0x29b>
				putch('-', putdat);
  800ca7:	83 ec 08             	sub    $0x8,%esp
  800caa:	ff 75 0c             	pushl  0xc(%ebp)
  800cad:	6a 2d                	push   $0x2d
  800caf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb2:	ff d0                	call   *%eax
  800cb4:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800cb7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cba:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cbd:	f7 d8                	neg    %eax
  800cbf:	83 d2 00             	adc    $0x0,%edx
  800cc2:	f7 da                	neg    %edx
  800cc4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cc7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800cca:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cd1:	e9 bc 00 00 00       	jmp    800d92 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800cd6:	83 ec 08             	sub    $0x8,%esp
  800cd9:	ff 75 e8             	pushl  -0x18(%ebp)
  800cdc:	8d 45 14             	lea    0x14(%ebp),%eax
  800cdf:	50                   	push   %eax
  800ce0:	e8 84 fc ff ff       	call   800969 <getuint>
  800ce5:	83 c4 10             	add    $0x10,%esp
  800ce8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ceb:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800cee:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cf5:	e9 98 00 00 00       	jmp    800d92 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cfa:	83 ec 08             	sub    $0x8,%esp
  800cfd:	ff 75 0c             	pushl  0xc(%ebp)
  800d00:	6a 58                	push   $0x58
  800d02:	8b 45 08             	mov    0x8(%ebp),%eax
  800d05:	ff d0                	call   *%eax
  800d07:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d0a:	83 ec 08             	sub    $0x8,%esp
  800d0d:	ff 75 0c             	pushl  0xc(%ebp)
  800d10:	6a 58                	push   $0x58
  800d12:	8b 45 08             	mov    0x8(%ebp),%eax
  800d15:	ff d0                	call   *%eax
  800d17:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d1a:	83 ec 08             	sub    $0x8,%esp
  800d1d:	ff 75 0c             	pushl  0xc(%ebp)
  800d20:	6a 58                	push   $0x58
  800d22:	8b 45 08             	mov    0x8(%ebp),%eax
  800d25:	ff d0                	call   *%eax
  800d27:	83 c4 10             	add    $0x10,%esp
			break;
  800d2a:	e9 ce 00 00 00       	jmp    800dfd <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d2f:	83 ec 08             	sub    $0x8,%esp
  800d32:	ff 75 0c             	pushl  0xc(%ebp)
  800d35:	6a 30                	push   $0x30
  800d37:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3a:	ff d0                	call   *%eax
  800d3c:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d3f:	83 ec 08             	sub    $0x8,%esp
  800d42:	ff 75 0c             	pushl  0xc(%ebp)
  800d45:	6a 78                	push   $0x78
  800d47:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4a:	ff d0                	call   *%eax
  800d4c:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d4f:	8b 45 14             	mov    0x14(%ebp),%eax
  800d52:	83 c0 04             	add    $0x4,%eax
  800d55:	89 45 14             	mov    %eax,0x14(%ebp)
  800d58:	8b 45 14             	mov    0x14(%ebp),%eax
  800d5b:	83 e8 04             	sub    $0x4,%eax
  800d5e:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d60:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d63:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d6a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d71:	eb 1f                	jmp    800d92 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d73:	83 ec 08             	sub    $0x8,%esp
  800d76:	ff 75 e8             	pushl  -0x18(%ebp)
  800d79:	8d 45 14             	lea    0x14(%ebp),%eax
  800d7c:	50                   	push   %eax
  800d7d:	e8 e7 fb ff ff       	call   800969 <getuint>
  800d82:	83 c4 10             	add    $0x10,%esp
  800d85:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d88:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d8b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d92:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d96:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d99:	83 ec 04             	sub    $0x4,%esp
  800d9c:	52                   	push   %edx
  800d9d:	ff 75 e4             	pushl  -0x1c(%ebp)
  800da0:	50                   	push   %eax
  800da1:	ff 75 f4             	pushl  -0xc(%ebp)
  800da4:	ff 75 f0             	pushl  -0x10(%ebp)
  800da7:	ff 75 0c             	pushl  0xc(%ebp)
  800daa:	ff 75 08             	pushl  0x8(%ebp)
  800dad:	e8 00 fb ff ff       	call   8008b2 <printnum>
  800db2:	83 c4 20             	add    $0x20,%esp
			break;
  800db5:	eb 46                	jmp    800dfd <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800db7:	83 ec 08             	sub    $0x8,%esp
  800dba:	ff 75 0c             	pushl  0xc(%ebp)
  800dbd:	53                   	push   %ebx
  800dbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc1:	ff d0                	call   *%eax
  800dc3:	83 c4 10             	add    $0x10,%esp
			break;
  800dc6:	eb 35                	jmp    800dfd <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800dc8:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800dcf:	eb 2c                	jmp    800dfd <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800dd1:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800dd8:	eb 23                	jmp    800dfd <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800dda:	83 ec 08             	sub    $0x8,%esp
  800ddd:	ff 75 0c             	pushl  0xc(%ebp)
  800de0:	6a 25                	push   $0x25
  800de2:	8b 45 08             	mov    0x8(%ebp),%eax
  800de5:	ff d0                	call   *%eax
  800de7:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800dea:	ff 4d 10             	decl   0x10(%ebp)
  800ded:	eb 03                	jmp    800df2 <vprintfmt+0x3c3>
  800def:	ff 4d 10             	decl   0x10(%ebp)
  800df2:	8b 45 10             	mov    0x10(%ebp),%eax
  800df5:	48                   	dec    %eax
  800df6:	8a 00                	mov    (%eax),%al
  800df8:	3c 25                	cmp    $0x25,%al
  800dfa:	75 f3                	jne    800def <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800dfc:	90                   	nop
		}
	}
  800dfd:	e9 35 fc ff ff       	jmp    800a37 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800e02:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800e03:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800e06:	5b                   	pop    %ebx
  800e07:	5e                   	pop    %esi
  800e08:	5d                   	pop    %ebp
  800e09:	c3                   	ret    

00800e0a <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800e0a:	55                   	push   %ebp
  800e0b:	89 e5                	mov    %esp,%ebp
  800e0d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800e10:	8d 45 10             	lea    0x10(%ebp),%eax
  800e13:	83 c0 04             	add    $0x4,%eax
  800e16:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800e19:	8b 45 10             	mov    0x10(%ebp),%eax
  800e1c:	ff 75 f4             	pushl  -0xc(%ebp)
  800e1f:	50                   	push   %eax
  800e20:	ff 75 0c             	pushl  0xc(%ebp)
  800e23:	ff 75 08             	pushl  0x8(%ebp)
  800e26:	e8 04 fc ff ff       	call   800a2f <vprintfmt>
  800e2b:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e2e:	90                   	nop
  800e2f:	c9                   	leave  
  800e30:	c3                   	ret    

00800e31 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e31:	55                   	push   %ebp
  800e32:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e34:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e37:	8b 40 08             	mov    0x8(%eax),%eax
  800e3a:	8d 50 01             	lea    0x1(%eax),%edx
  800e3d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e40:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e43:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e46:	8b 10                	mov    (%eax),%edx
  800e48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4b:	8b 40 04             	mov    0x4(%eax),%eax
  800e4e:	39 c2                	cmp    %eax,%edx
  800e50:	73 12                	jae    800e64 <sprintputch+0x33>
		*b->buf++ = ch;
  800e52:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e55:	8b 00                	mov    (%eax),%eax
  800e57:	8d 48 01             	lea    0x1(%eax),%ecx
  800e5a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e5d:	89 0a                	mov    %ecx,(%edx)
  800e5f:	8b 55 08             	mov    0x8(%ebp),%edx
  800e62:	88 10                	mov    %dl,(%eax)
}
  800e64:	90                   	nop
  800e65:	5d                   	pop    %ebp
  800e66:	c3                   	ret    

00800e67 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e67:	55                   	push   %ebp
  800e68:	89 e5                	mov    %esp,%ebp
  800e6a:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e70:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e73:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e76:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e79:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7c:	01 d0                	add    %edx,%eax
  800e7e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e81:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e88:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e8c:	74 06                	je     800e94 <vsnprintf+0x2d>
  800e8e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e92:	7f 07                	jg     800e9b <vsnprintf+0x34>
		return -E_INVAL;
  800e94:	b8 03 00 00 00       	mov    $0x3,%eax
  800e99:	eb 20                	jmp    800ebb <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e9b:	ff 75 14             	pushl  0x14(%ebp)
  800e9e:	ff 75 10             	pushl  0x10(%ebp)
  800ea1:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ea4:	50                   	push   %eax
  800ea5:	68 31 0e 80 00       	push   $0x800e31
  800eaa:	e8 80 fb ff ff       	call   800a2f <vprintfmt>
  800eaf:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800eb2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800eb5:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800eb8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ebb:	c9                   	leave  
  800ebc:	c3                   	ret    

00800ebd <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ebd:	55                   	push   %ebp
  800ebe:	89 e5                	mov    %esp,%ebp
  800ec0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ec3:	8d 45 10             	lea    0x10(%ebp),%eax
  800ec6:	83 c0 04             	add    $0x4,%eax
  800ec9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ecc:	8b 45 10             	mov    0x10(%ebp),%eax
  800ecf:	ff 75 f4             	pushl  -0xc(%ebp)
  800ed2:	50                   	push   %eax
  800ed3:	ff 75 0c             	pushl  0xc(%ebp)
  800ed6:	ff 75 08             	pushl  0x8(%ebp)
  800ed9:	e8 89 ff ff ff       	call   800e67 <vsnprintf>
  800ede:	83 c4 10             	add    $0x10,%esp
  800ee1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ee4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ee7:	c9                   	leave  
  800ee8:	c3                   	ret    

00800ee9 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ee9:	55                   	push   %ebp
  800eea:	89 e5                	mov    %esp,%ebp
  800eec:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800eef:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ef6:	eb 06                	jmp    800efe <strlen+0x15>
		n++;
  800ef8:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800efb:	ff 45 08             	incl   0x8(%ebp)
  800efe:	8b 45 08             	mov    0x8(%ebp),%eax
  800f01:	8a 00                	mov    (%eax),%al
  800f03:	84 c0                	test   %al,%al
  800f05:	75 f1                	jne    800ef8 <strlen+0xf>
		n++;
	return n;
  800f07:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f0a:	c9                   	leave  
  800f0b:	c3                   	ret    

00800f0c <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800f0c:	55                   	push   %ebp
  800f0d:	89 e5                	mov    %esp,%ebp
  800f0f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f12:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f19:	eb 09                	jmp    800f24 <strnlen+0x18>
		n++;
  800f1b:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f1e:	ff 45 08             	incl   0x8(%ebp)
  800f21:	ff 4d 0c             	decl   0xc(%ebp)
  800f24:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f28:	74 09                	je     800f33 <strnlen+0x27>
  800f2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2d:	8a 00                	mov    (%eax),%al
  800f2f:	84 c0                	test   %al,%al
  800f31:	75 e8                	jne    800f1b <strnlen+0xf>
		n++;
	return n;
  800f33:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f36:	c9                   	leave  
  800f37:	c3                   	ret    

00800f38 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f38:	55                   	push   %ebp
  800f39:	89 e5                	mov    %esp,%ebp
  800f3b:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f41:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f44:	90                   	nop
  800f45:	8b 45 08             	mov    0x8(%ebp),%eax
  800f48:	8d 50 01             	lea    0x1(%eax),%edx
  800f4b:	89 55 08             	mov    %edx,0x8(%ebp)
  800f4e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f51:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f54:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f57:	8a 12                	mov    (%edx),%dl
  800f59:	88 10                	mov    %dl,(%eax)
  800f5b:	8a 00                	mov    (%eax),%al
  800f5d:	84 c0                	test   %al,%al
  800f5f:	75 e4                	jne    800f45 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f61:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f64:	c9                   	leave  
  800f65:	c3                   	ret    

00800f66 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f66:	55                   	push   %ebp
  800f67:	89 e5                	mov    %esp,%ebp
  800f69:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f72:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f79:	eb 1f                	jmp    800f9a <strncpy+0x34>
		*dst++ = *src;
  800f7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7e:	8d 50 01             	lea    0x1(%eax),%edx
  800f81:	89 55 08             	mov    %edx,0x8(%ebp)
  800f84:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f87:	8a 12                	mov    (%edx),%dl
  800f89:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f8b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f8e:	8a 00                	mov    (%eax),%al
  800f90:	84 c0                	test   %al,%al
  800f92:	74 03                	je     800f97 <strncpy+0x31>
			src++;
  800f94:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f97:	ff 45 fc             	incl   -0x4(%ebp)
  800f9a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f9d:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fa0:	72 d9                	jb     800f7b <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800fa2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fa5:	c9                   	leave  
  800fa6:	c3                   	ret    

00800fa7 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800fa7:	55                   	push   %ebp
  800fa8:	89 e5                	mov    %esp,%ebp
  800faa:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800fad:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800fb3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb7:	74 30                	je     800fe9 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800fb9:	eb 16                	jmp    800fd1 <strlcpy+0x2a>
			*dst++ = *src++;
  800fbb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbe:	8d 50 01             	lea    0x1(%eax),%edx
  800fc1:	89 55 08             	mov    %edx,0x8(%ebp)
  800fc4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fc7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fca:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fcd:	8a 12                	mov    (%edx),%dl
  800fcf:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800fd1:	ff 4d 10             	decl   0x10(%ebp)
  800fd4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fd8:	74 09                	je     800fe3 <strlcpy+0x3c>
  800fda:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fdd:	8a 00                	mov    (%eax),%al
  800fdf:	84 c0                	test   %al,%al
  800fe1:	75 d8                	jne    800fbb <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fe3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe6:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fe9:	8b 55 08             	mov    0x8(%ebp),%edx
  800fec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fef:	29 c2                	sub    %eax,%edx
  800ff1:	89 d0                	mov    %edx,%eax
}
  800ff3:	c9                   	leave  
  800ff4:	c3                   	ret    

00800ff5 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800ff5:	55                   	push   %ebp
  800ff6:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ff8:	eb 06                	jmp    801000 <strcmp+0xb>
		p++, q++;
  800ffa:	ff 45 08             	incl   0x8(%ebp)
  800ffd:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801000:	8b 45 08             	mov    0x8(%ebp),%eax
  801003:	8a 00                	mov    (%eax),%al
  801005:	84 c0                	test   %al,%al
  801007:	74 0e                	je     801017 <strcmp+0x22>
  801009:	8b 45 08             	mov    0x8(%ebp),%eax
  80100c:	8a 10                	mov    (%eax),%dl
  80100e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801011:	8a 00                	mov    (%eax),%al
  801013:	38 c2                	cmp    %al,%dl
  801015:	74 e3                	je     800ffa <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801017:	8b 45 08             	mov    0x8(%ebp),%eax
  80101a:	8a 00                	mov    (%eax),%al
  80101c:	0f b6 d0             	movzbl %al,%edx
  80101f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801022:	8a 00                	mov    (%eax),%al
  801024:	0f b6 c0             	movzbl %al,%eax
  801027:	29 c2                	sub    %eax,%edx
  801029:	89 d0                	mov    %edx,%eax
}
  80102b:	5d                   	pop    %ebp
  80102c:	c3                   	ret    

0080102d <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80102d:	55                   	push   %ebp
  80102e:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801030:	eb 09                	jmp    80103b <strncmp+0xe>
		n--, p++, q++;
  801032:	ff 4d 10             	decl   0x10(%ebp)
  801035:	ff 45 08             	incl   0x8(%ebp)
  801038:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80103b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80103f:	74 17                	je     801058 <strncmp+0x2b>
  801041:	8b 45 08             	mov    0x8(%ebp),%eax
  801044:	8a 00                	mov    (%eax),%al
  801046:	84 c0                	test   %al,%al
  801048:	74 0e                	je     801058 <strncmp+0x2b>
  80104a:	8b 45 08             	mov    0x8(%ebp),%eax
  80104d:	8a 10                	mov    (%eax),%dl
  80104f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801052:	8a 00                	mov    (%eax),%al
  801054:	38 c2                	cmp    %al,%dl
  801056:	74 da                	je     801032 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801058:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80105c:	75 07                	jne    801065 <strncmp+0x38>
		return 0;
  80105e:	b8 00 00 00 00       	mov    $0x0,%eax
  801063:	eb 14                	jmp    801079 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801065:	8b 45 08             	mov    0x8(%ebp),%eax
  801068:	8a 00                	mov    (%eax),%al
  80106a:	0f b6 d0             	movzbl %al,%edx
  80106d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801070:	8a 00                	mov    (%eax),%al
  801072:	0f b6 c0             	movzbl %al,%eax
  801075:	29 c2                	sub    %eax,%edx
  801077:	89 d0                	mov    %edx,%eax
}
  801079:	5d                   	pop    %ebp
  80107a:	c3                   	ret    

0080107b <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80107b:	55                   	push   %ebp
  80107c:	89 e5                	mov    %esp,%ebp
  80107e:	83 ec 04             	sub    $0x4,%esp
  801081:	8b 45 0c             	mov    0xc(%ebp),%eax
  801084:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801087:	eb 12                	jmp    80109b <strchr+0x20>
		if (*s == c)
  801089:	8b 45 08             	mov    0x8(%ebp),%eax
  80108c:	8a 00                	mov    (%eax),%al
  80108e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801091:	75 05                	jne    801098 <strchr+0x1d>
			return (char *) s;
  801093:	8b 45 08             	mov    0x8(%ebp),%eax
  801096:	eb 11                	jmp    8010a9 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801098:	ff 45 08             	incl   0x8(%ebp)
  80109b:	8b 45 08             	mov    0x8(%ebp),%eax
  80109e:	8a 00                	mov    (%eax),%al
  8010a0:	84 c0                	test   %al,%al
  8010a2:	75 e5                	jne    801089 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8010a4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010a9:	c9                   	leave  
  8010aa:	c3                   	ret    

008010ab <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8010ab:	55                   	push   %ebp
  8010ac:	89 e5                	mov    %esp,%ebp
  8010ae:	83 ec 04             	sub    $0x4,%esp
  8010b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010b7:	eb 0d                	jmp    8010c6 <strfind+0x1b>
		if (*s == c)
  8010b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bc:	8a 00                	mov    (%eax),%al
  8010be:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010c1:	74 0e                	je     8010d1 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8010c3:	ff 45 08             	incl   0x8(%ebp)
  8010c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c9:	8a 00                	mov    (%eax),%al
  8010cb:	84 c0                	test   %al,%al
  8010cd:	75 ea                	jne    8010b9 <strfind+0xe>
  8010cf:	eb 01                	jmp    8010d2 <strfind+0x27>
		if (*s == c)
			break;
  8010d1:	90                   	nop
	return (char *) s;
  8010d2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010d5:	c9                   	leave  
  8010d6:	c3                   	ret    

008010d7 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010d7:	55                   	push   %ebp
  8010d8:	89 e5                	mov    %esp,%ebp
  8010da:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010e3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010e7:	76 63                	jbe    80114c <memset+0x75>
		uint64 data_block = c;
  8010e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ec:	99                   	cltd   
  8010ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010f0:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010f6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010f9:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010fd:	c1 e0 08             	shl    $0x8,%eax
  801100:	09 45 f0             	or     %eax,-0x10(%ebp)
  801103:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801106:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801109:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80110c:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801110:	c1 e0 10             	shl    $0x10,%eax
  801113:	09 45 f0             	or     %eax,-0x10(%ebp)
  801116:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801119:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80111c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80111f:	89 c2                	mov    %eax,%edx
  801121:	b8 00 00 00 00       	mov    $0x0,%eax
  801126:	09 45 f0             	or     %eax,-0x10(%ebp)
  801129:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80112c:	eb 18                	jmp    801146 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80112e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801131:	8d 41 08             	lea    0x8(%ecx),%eax
  801134:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801137:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80113a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80113d:	89 01                	mov    %eax,(%ecx)
  80113f:	89 51 04             	mov    %edx,0x4(%ecx)
  801142:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801146:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80114a:	77 e2                	ja     80112e <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80114c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801150:	74 23                	je     801175 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801152:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801155:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801158:	eb 0e                	jmp    801168 <memset+0x91>
			*p8++ = (uint8)c;
  80115a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80115d:	8d 50 01             	lea    0x1(%eax),%edx
  801160:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801163:	8b 55 0c             	mov    0xc(%ebp),%edx
  801166:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801168:	8b 45 10             	mov    0x10(%ebp),%eax
  80116b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80116e:	89 55 10             	mov    %edx,0x10(%ebp)
  801171:	85 c0                	test   %eax,%eax
  801173:	75 e5                	jne    80115a <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801175:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801178:	c9                   	leave  
  801179:	c3                   	ret    

0080117a <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80117a:	55                   	push   %ebp
  80117b:	89 e5                	mov    %esp,%ebp
  80117d:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801180:	8b 45 0c             	mov    0xc(%ebp),%eax
  801183:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801186:	8b 45 08             	mov    0x8(%ebp),%eax
  801189:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80118c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801190:	76 24                	jbe    8011b6 <memcpy+0x3c>
		while(n >= 8){
  801192:	eb 1c                	jmp    8011b0 <memcpy+0x36>
			*d64 = *s64;
  801194:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801197:	8b 50 04             	mov    0x4(%eax),%edx
  80119a:	8b 00                	mov    (%eax),%eax
  80119c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80119f:	89 01                	mov    %eax,(%ecx)
  8011a1:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8011a4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8011a8:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8011ac:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8011b0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011b4:	77 de                	ja     801194 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8011b6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011ba:	74 31                	je     8011ed <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8011bc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011bf:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8011c2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011c8:	eb 16                	jmp    8011e0 <memcpy+0x66>
			*d8++ = *s8++;
  8011ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011cd:	8d 50 01             	lea    0x1(%eax),%edx
  8011d0:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011d3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011d6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011d9:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011dc:	8a 12                	mov    (%edx),%dl
  8011de:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011e6:	89 55 10             	mov    %edx,0x10(%ebp)
  8011e9:	85 c0                	test   %eax,%eax
  8011eb:	75 dd                	jne    8011ca <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011ed:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011f0:	c9                   	leave  
  8011f1:	c3                   	ret    

008011f2 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011f2:	55                   	push   %ebp
  8011f3:	89 e5                	mov    %esp,%ebp
  8011f5:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011fb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801201:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801204:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801207:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80120a:	73 50                	jae    80125c <memmove+0x6a>
  80120c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80120f:	8b 45 10             	mov    0x10(%ebp),%eax
  801212:	01 d0                	add    %edx,%eax
  801214:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801217:	76 43                	jbe    80125c <memmove+0x6a>
		s += n;
  801219:	8b 45 10             	mov    0x10(%ebp),%eax
  80121c:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80121f:	8b 45 10             	mov    0x10(%ebp),%eax
  801222:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801225:	eb 10                	jmp    801237 <memmove+0x45>
			*--d = *--s;
  801227:	ff 4d f8             	decl   -0x8(%ebp)
  80122a:	ff 4d fc             	decl   -0x4(%ebp)
  80122d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801230:	8a 10                	mov    (%eax),%dl
  801232:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801235:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801237:	8b 45 10             	mov    0x10(%ebp),%eax
  80123a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80123d:	89 55 10             	mov    %edx,0x10(%ebp)
  801240:	85 c0                	test   %eax,%eax
  801242:	75 e3                	jne    801227 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801244:	eb 23                	jmp    801269 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801246:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801249:	8d 50 01             	lea    0x1(%eax),%edx
  80124c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80124f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801252:	8d 4a 01             	lea    0x1(%edx),%ecx
  801255:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801258:	8a 12                	mov    (%edx),%dl
  80125a:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80125c:	8b 45 10             	mov    0x10(%ebp),%eax
  80125f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801262:	89 55 10             	mov    %edx,0x10(%ebp)
  801265:	85 c0                	test   %eax,%eax
  801267:	75 dd                	jne    801246 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801269:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80126c:	c9                   	leave  
  80126d:	c3                   	ret    

0080126e <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80126e:	55                   	push   %ebp
  80126f:	89 e5                	mov    %esp,%ebp
  801271:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801274:	8b 45 08             	mov    0x8(%ebp),%eax
  801277:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80127a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80127d:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801280:	eb 2a                	jmp    8012ac <memcmp+0x3e>
		if (*s1 != *s2)
  801282:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801285:	8a 10                	mov    (%eax),%dl
  801287:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80128a:	8a 00                	mov    (%eax),%al
  80128c:	38 c2                	cmp    %al,%dl
  80128e:	74 16                	je     8012a6 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801290:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801293:	8a 00                	mov    (%eax),%al
  801295:	0f b6 d0             	movzbl %al,%edx
  801298:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80129b:	8a 00                	mov    (%eax),%al
  80129d:	0f b6 c0             	movzbl %al,%eax
  8012a0:	29 c2                	sub    %eax,%edx
  8012a2:	89 d0                	mov    %edx,%eax
  8012a4:	eb 18                	jmp    8012be <memcmp+0x50>
		s1++, s2++;
  8012a6:	ff 45 fc             	incl   -0x4(%ebp)
  8012a9:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8012ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8012af:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012b2:	89 55 10             	mov    %edx,0x10(%ebp)
  8012b5:	85 c0                	test   %eax,%eax
  8012b7:	75 c9                	jne    801282 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8012b9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8012be:	c9                   	leave  
  8012bf:	c3                   	ret    

008012c0 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8012c0:	55                   	push   %ebp
  8012c1:	89 e5                	mov    %esp,%ebp
  8012c3:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012c6:	8b 55 08             	mov    0x8(%ebp),%edx
  8012c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8012cc:	01 d0                	add    %edx,%eax
  8012ce:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012d1:	eb 15                	jmp    8012e8 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d6:	8a 00                	mov    (%eax),%al
  8012d8:	0f b6 d0             	movzbl %al,%edx
  8012db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012de:	0f b6 c0             	movzbl %al,%eax
  8012e1:	39 c2                	cmp    %eax,%edx
  8012e3:	74 0d                	je     8012f2 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012e5:	ff 45 08             	incl   0x8(%ebp)
  8012e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012eb:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012ee:	72 e3                	jb     8012d3 <memfind+0x13>
  8012f0:	eb 01                	jmp    8012f3 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012f2:	90                   	nop
	return (void *) s;
  8012f3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012f6:	c9                   	leave  
  8012f7:	c3                   	ret    

008012f8 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012f8:	55                   	push   %ebp
  8012f9:	89 e5                	mov    %esp,%ebp
  8012fb:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012fe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801305:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80130c:	eb 03                	jmp    801311 <strtol+0x19>
		s++;
  80130e:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801311:	8b 45 08             	mov    0x8(%ebp),%eax
  801314:	8a 00                	mov    (%eax),%al
  801316:	3c 20                	cmp    $0x20,%al
  801318:	74 f4                	je     80130e <strtol+0x16>
  80131a:	8b 45 08             	mov    0x8(%ebp),%eax
  80131d:	8a 00                	mov    (%eax),%al
  80131f:	3c 09                	cmp    $0x9,%al
  801321:	74 eb                	je     80130e <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801323:	8b 45 08             	mov    0x8(%ebp),%eax
  801326:	8a 00                	mov    (%eax),%al
  801328:	3c 2b                	cmp    $0x2b,%al
  80132a:	75 05                	jne    801331 <strtol+0x39>
		s++;
  80132c:	ff 45 08             	incl   0x8(%ebp)
  80132f:	eb 13                	jmp    801344 <strtol+0x4c>
	else if (*s == '-')
  801331:	8b 45 08             	mov    0x8(%ebp),%eax
  801334:	8a 00                	mov    (%eax),%al
  801336:	3c 2d                	cmp    $0x2d,%al
  801338:	75 0a                	jne    801344 <strtol+0x4c>
		s++, neg = 1;
  80133a:	ff 45 08             	incl   0x8(%ebp)
  80133d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801344:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801348:	74 06                	je     801350 <strtol+0x58>
  80134a:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80134e:	75 20                	jne    801370 <strtol+0x78>
  801350:	8b 45 08             	mov    0x8(%ebp),%eax
  801353:	8a 00                	mov    (%eax),%al
  801355:	3c 30                	cmp    $0x30,%al
  801357:	75 17                	jne    801370 <strtol+0x78>
  801359:	8b 45 08             	mov    0x8(%ebp),%eax
  80135c:	40                   	inc    %eax
  80135d:	8a 00                	mov    (%eax),%al
  80135f:	3c 78                	cmp    $0x78,%al
  801361:	75 0d                	jne    801370 <strtol+0x78>
		s += 2, base = 16;
  801363:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801367:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80136e:	eb 28                	jmp    801398 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801370:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801374:	75 15                	jne    80138b <strtol+0x93>
  801376:	8b 45 08             	mov    0x8(%ebp),%eax
  801379:	8a 00                	mov    (%eax),%al
  80137b:	3c 30                	cmp    $0x30,%al
  80137d:	75 0c                	jne    80138b <strtol+0x93>
		s++, base = 8;
  80137f:	ff 45 08             	incl   0x8(%ebp)
  801382:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801389:	eb 0d                	jmp    801398 <strtol+0xa0>
	else if (base == 0)
  80138b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80138f:	75 07                	jne    801398 <strtol+0xa0>
		base = 10;
  801391:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801398:	8b 45 08             	mov    0x8(%ebp),%eax
  80139b:	8a 00                	mov    (%eax),%al
  80139d:	3c 2f                	cmp    $0x2f,%al
  80139f:	7e 19                	jle    8013ba <strtol+0xc2>
  8013a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a4:	8a 00                	mov    (%eax),%al
  8013a6:	3c 39                	cmp    $0x39,%al
  8013a8:	7f 10                	jg     8013ba <strtol+0xc2>
			dig = *s - '0';
  8013aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ad:	8a 00                	mov    (%eax),%al
  8013af:	0f be c0             	movsbl %al,%eax
  8013b2:	83 e8 30             	sub    $0x30,%eax
  8013b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013b8:	eb 42                	jmp    8013fc <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8013ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bd:	8a 00                	mov    (%eax),%al
  8013bf:	3c 60                	cmp    $0x60,%al
  8013c1:	7e 19                	jle    8013dc <strtol+0xe4>
  8013c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c6:	8a 00                	mov    (%eax),%al
  8013c8:	3c 7a                	cmp    $0x7a,%al
  8013ca:	7f 10                	jg     8013dc <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cf:	8a 00                	mov    (%eax),%al
  8013d1:	0f be c0             	movsbl %al,%eax
  8013d4:	83 e8 57             	sub    $0x57,%eax
  8013d7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013da:	eb 20                	jmp    8013fc <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013df:	8a 00                	mov    (%eax),%al
  8013e1:	3c 40                	cmp    $0x40,%al
  8013e3:	7e 39                	jle    80141e <strtol+0x126>
  8013e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e8:	8a 00                	mov    (%eax),%al
  8013ea:	3c 5a                	cmp    $0x5a,%al
  8013ec:	7f 30                	jg     80141e <strtol+0x126>
			dig = *s - 'A' + 10;
  8013ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f1:	8a 00                	mov    (%eax),%al
  8013f3:	0f be c0             	movsbl %al,%eax
  8013f6:	83 e8 37             	sub    $0x37,%eax
  8013f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ff:	3b 45 10             	cmp    0x10(%ebp),%eax
  801402:	7d 19                	jge    80141d <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801404:	ff 45 08             	incl   0x8(%ebp)
  801407:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80140a:	0f af 45 10          	imul   0x10(%ebp),%eax
  80140e:	89 c2                	mov    %eax,%edx
  801410:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801413:	01 d0                	add    %edx,%eax
  801415:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801418:	e9 7b ff ff ff       	jmp    801398 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80141d:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80141e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801422:	74 08                	je     80142c <strtol+0x134>
		*endptr = (char *) s;
  801424:	8b 45 0c             	mov    0xc(%ebp),%eax
  801427:	8b 55 08             	mov    0x8(%ebp),%edx
  80142a:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80142c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801430:	74 07                	je     801439 <strtol+0x141>
  801432:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801435:	f7 d8                	neg    %eax
  801437:	eb 03                	jmp    80143c <strtol+0x144>
  801439:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80143c:	c9                   	leave  
  80143d:	c3                   	ret    

0080143e <ltostr>:

void
ltostr(long value, char *str)
{
  80143e:	55                   	push   %ebp
  80143f:	89 e5                	mov    %esp,%ebp
  801441:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801444:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80144b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801452:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801456:	79 13                	jns    80146b <ltostr+0x2d>
	{
		neg = 1;
  801458:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80145f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801462:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801465:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801468:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80146b:	8b 45 08             	mov    0x8(%ebp),%eax
  80146e:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801473:	99                   	cltd   
  801474:	f7 f9                	idiv   %ecx
  801476:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801479:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80147c:	8d 50 01             	lea    0x1(%eax),%edx
  80147f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801482:	89 c2                	mov    %eax,%edx
  801484:	8b 45 0c             	mov    0xc(%ebp),%eax
  801487:	01 d0                	add    %edx,%eax
  801489:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80148c:	83 c2 30             	add    $0x30,%edx
  80148f:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801491:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801494:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801499:	f7 e9                	imul   %ecx
  80149b:	c1 fa 02             	sar    $0x2,%edx
  80149e:	89 c8                	mov    %ecx,%eax
  8014a0:	c1 f8 1f             	sar    $0x1f,%eax
  8014a3:	29 c2                	sub    %eax,%edx
  8014a5:	89 d0                	mov    %edx,%eax
  8014a7:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8014aa:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014ae:	75 bb                	jne    80146b <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8014b0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8014b7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014ba:	48                   	dec    %eax
  8014bb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8014be:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014c2:	74 3d                	je     801501 <ltostr+0xc3>
		start = 1 ;
  8014c4:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014cb:	eb 34                	jmp    801501 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014cd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d3:	01 d0                	add    %edx,%eax
  8014d5:	8a 00                	mov    (%eax),%al
  8014d7:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014da:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e0:	01 c2                	add    %eax,%edx
  8014e2:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e8:	01 c8                	add    %ecx,%eax
  8014ea:	8a 00                	mov    (%eax),%al
  8014ec:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014ee:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f4:	01 c2                	add    %eax,%edx
  8014f6:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014f9:	88 02                	mov    %al,(%edx)
		start++ ;
  8014fb:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014fe:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801501:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801504:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801507:	7c c4                	jl     8014cd <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801509:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80150c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150f:	01 d0                	add    %edx,%eax
  801511:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801514:	90                   	nop
  801515:	c9                   	leave  
  801516:	c3                   	ret    

00801517 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801517:	55                   	push   %ebp
  801518:	89 e5                	mov    %esp,%ebp
  80151a:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80151d:	ff 75 08             	pushl  0x8(%ebp)
  801520:	e8 c4 f9 ff ff       	call   800ee9 <strlen>
  801525:	83 c4 04             	add    $0x4,%esp
  801528:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80152b:	ff 75 0c             	pushl  0xc(%ebp)
  80152e:	e8 b6 f9 ff ff       	call   800ee9 <strlen>
  801533:	83 c4 04             	add    $0x4,%esp
  801536:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801539:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801540:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801547:	eb 17                	jmp    801560 <strcconcat+0x49>
		final[s] = str1[s] ;
  801549:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80154c:	8b 45 10             	mov    0x10(%ebp),%eax
  80154f:	01 c2                	add    %eax,%edx
  801551:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801554:	8b 45 08             	mov    0x8(%ebp),%eax
  801557:	01 c8                	add    %ecx,%eax
  801559:	8a 00                	mov    (%eax),%al
  80155b:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80155d:	ff 45 fc             	incl   -0x4(%ebp)
  801560:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801563:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801566:	7c e1                	jl     801549 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801568:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80156f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801576:	eb 1f                	jmp    801597 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801578:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80157b:	8d 50 01             	lea    0x1(%eax),%edx
  80157e:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801581:	89 c2                	mov    %eax,%edx
  801583:	8b 45 10             	mov    0x10(%ebp),%eax
  801586:	01 c2                	add    %eax,%edx
  801588:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80158b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158e:	01 c8                	add    %ecx,%eax
  801590:	8a 00                	mov    (%eax),%al
  801592:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801594:	ff 45 f8             	incl   -0x8(%ebp)
  801597:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80159a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80159d:	7c d9                	jl     801578 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80159f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8015a5:	01 d0                	add    %edx,%eax
  8015a7:	c6 00 00             	movb   $0x0,(%eax)
}
  8015aa:	90                   	nop
  8015ab:	c9                   	leave  
  8015ac:	c3                   	ret    

008015ad <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8015ad:	55                   	push   %ebp
  8015ae:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8015b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8015b3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8015b9:	8b 45 14             	mov    0x14(%ebp),%eax
  8015bc:	8b 00                	mov    (%eax),%eax
  8015be:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8015c8:	01 d0                	add    %edx,%eax
  8015ca:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015d0:	eb 0c                	jmp    8015de <strsplit+0x31>
			*string++ = 0;
  8015d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d5:	8d 50 01             	lea    0x1(%eax),%edx
  8015d8:	89 55 08             	mov    %edx,0x8(%ebp)
  8015db:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015de:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e1:	8a 00                	mov    (%eax),%al
  8015e3:	84 c0                	test   %al,%al
  8015e5:	74 18                	je     8015ff <strsplit+0x52>
  8015e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ea:	8a 00                	mov    (%eax),%al
  8015ec:	0f be c0             	movsbl %al,%eax
  8015ef:	50                   	push   %eax
  8015f0:	ff 75 0c             	pushl  0xc(%ebp)
  8015f3:	e8 83 fa ff ff       	call   80107b <strchr>
  8015f8:	83 c4 08             	add    $0x8,%esp
  8015fb:	85 c0                	test   %eax,%eax
  8015fd:	75 d3                	jne    8015d2 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801602:	8a 00                	mov    (%eax),%al
  801604:	84 c0                	test   %al,%al
  801606:	74 5a                	je     801662 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801608:	8b 45 14             	mov    0x14(%ebp),%eax
  80160b:	8b 00                	mov    (%eax),%eax
  80160d:	83 f8 0f             	cmp    $0xf,%eax
  801610:	75 07                	jne    801619 <strsplit+0x6c>
		{
			return 0;
  801612:	b8 00 00 00 00       	mov    $0x0,%eax
  801617:	eb 66                	jmp    80167f <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801619:	8b 45 14             	mov    0x14(%ebp),%eax
  80161c:	8b 00                	mov    (%eax),%eax
  80161e:	8d 48 01             	lea    0x1(%eax),%ecx
  801621:	8b 55 14             	mov    0x14(%ebp),%edx
  801624:	89 0a                	mov    %ecx,(%edx)
  801626:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80162d:	8b 45 10             	mov    0x10(%ebp),%eax
  801630:	01 c2                	add    %eax,%edx
  801632:	8b 45 08             	mov    0x8(%ebp),%eax
  801635:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801637:	eb 03                	jmp    80163c <strsplit+0x8f>
			string++;
  801639:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80163c:	8b 45 08             	mov    0x8(%ebp),%eax
  80163f:	8a 00                	mov    (%eax),%al
  801641:	84 c0                	test   %al,%al
  801643:	74 8b                	je     8015d0 <strsplit+0x23>
  801645:	8b 45 08             	mov    0x8(%ebp),%eax
  801648:	8a 00                	mov    (%eax),%al
  80164a:	0f be c0             	movsbl %al,%eax
  80164d:	50                   	push   %eax
  80164e:	ff 75 0c             	pushl  0xc(%ebp)
  801651:	e8 25 fa ff ff       	call   80107b <strchr>
  801656:	83 c4 08             	add    $0x8,%esp
  801659:	85 c0                	test   %eax,%eax
  80165b:	74 dc                	je     801639 <strsplit+0x8c>
			string++;
	}
  80165d:	e9 6e ff ff ff       	jmp    8015d0 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801662:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801663:	8b 45 14             	mov    0x14(%ebp),%eax
  801666:	8b 00                	mov    (%eax),%eax
  801668:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80166f:	8b 45 10             	mov    0x10(%ebp),%eax
  801672:	01 d0                	add    %edx,%eax
  801674:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80167a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80167f:	c9                   	leave  
  801680:	c3                   	ret    

00801681 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801681:	55                   	push   %ebp
  801682:	89 e5                	mov    %esp,%ebp
  801684:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801687:	8b 45 08             	mov    0x8(%ebp),%eax
  80168a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80168d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801694:	eb 4a                	jmp    8016e0 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801696:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801699:	8b 45 08             	mov    0x8(%ebp),%eax
  80169c:	01 c2                	add    %eax,%edx
  80169e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a4:	01 c8                	add    %ecx,%eax
  8016a6:	8a 00                	mov    (%eax),%al
  8016a8:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8016aa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b0:	01 d0                	add    %edx,%eax
  8016b2:	8a 00                	mov    (%eax),%al
  8016b4:	3c 40                	cmp    $0x40,%al
  8016b6:	7e 25                	jle    8016dd <str2lower+0x5c>
  8016b8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016be:	01 d0                	add    %edx,%eax
  8016c0:	8a 00                	mov    (%eax),%al
  8016c2:	3c 5a                	cmp    $0x5a,%al
  8016c4:	7f 17                	jg     8016dd <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016c6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cc:	01 d0                	add    %edx,%eax
  8016ce:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016d1:	8b 55 08             	mov    0x8(%ebp),%edx
  8016d4:	01 ca                	add    %ecx,%edx
  8016d6:	8a 12                	mov    (%edx),%dl
  8016d8:	83 c2 20             	add    $0x20,%edx
  8016db:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016dd:	ff 45 fc             	incl   -0x4(%ebp)
  8016e0:	ff 75 0c             	pushl  0xc(%ebp)
  8016e3:	e8 01 f8 ff ff       	call   800ee9 <strlen>
  8016e8:	83 c4 04             	add    $0x4,%esp
  8016eb:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016ee:	7f a6                	jg     801696 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016f3:	c9                   	leave  
  8016f4:	c3                   	ret    

008016f5 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016f5:	55                   	push   %ebp
  8016f6:	89 e5                	mov    %esp,%ebp
  8016f8:	57                   	push   %edi
  8016f9:	56                   	push   %esi
  8016fa:	53                   	push   %ebx
  8016fb:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801701:	8b 55 0c             	mov    0xc(%ebp),%edx
  801704:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801707:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80170a:	8b 7d 18             	mov    0x18(%ebp),%edi
  80170d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801710:	cd 30                	int    $0x30
  801712:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801715:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801718:	83 c4 10             	add    $0x10,%esp
  80171b:	5b                   	pop    %ebx
  80171c:	5e                   	pop    %esi
  80171d:	5f                   	pop    %edi
  80171e:	5d                   	pop    %ebp
  80171f:	c3                   	ret    

00801720 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801720:	55                   	push   %ebp
  801721:	89 e5                	mov    %esp,%ebp
  801723:	83 ec 04             	sub    $0x4,%esp
  801726:	8b 45 10             	mov    0x10(%ebp),%eax
  801729:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80172c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80172f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801733:	8b 45 08             	mov    0x8(%ebp),%eax
  801736:	6a 00                	push   $0x0
  801738:	51                   	push   %ecx
  801739:	52                   	push   %edx
  80173a:	ff 75 0c             	pushl  0xc(%ebp)
  80173d:	50                   	push   %eax
  80173e:	6a 00                	push   $0x0
  801740:	e8 b0 ff ff ff       	call   8016f5 <syscall>
  801745:	83 c4 18             	add    $0x18,%esp
}
  801748:	90                   	nop
  801749:	c9                   	leave  
  80174a:	c3                   	ret    

0080174b <sys_cgetc>:

int
sys_cgetc(void)
{
  80174b:	55                   	push   %ebp
  80174c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80174e:	6a 00                	push   $0x0
  801750:	6a 00                	push   $0x0
  801752:	6a 00                	push   $0x0
  801754:	6a 00                	push   $0x0
  801756:	6a 00                	push   $0x0
  801758:	6a 02                	push   $0x2
  80175a:	e8 96 ff ff ff       	call   8016f5 <syscall>
  80175f:	83 c4 18             	add    $0x18,%esp
}
  801762:	c9                   	leave  
  801763:	c3                   	ret    

00801764 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801764:	55                   	push   %ebp
  801765:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801767:	6a 00                	push   $0x0
  801769:	6a 00                	push   $0x0
  80176b:	6a 00                	push   $0x0
  80176d:	6a 00                	push   $0x0
  80176f:	6a 00                	push   $0x0
  801771:	6a 03                	push   $0x3
  801773:	e8 7d ff ff ff       	call   8016f5 <syscall>
  801778:	83 c4 18             	add    $0x18,%esp
}
  80177b:	90                   	nop
  80177c:	c9                   	leave  
  80177d:	c3                   	ret    

0080177e <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80177e:	55                   	push   %ebp
  80177f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801781:	6a 00                	push   $0x0
  801783:	6a 00                	push   $0x0
  801785:	6a 00                	push   $0x0
  801787:	6a 00                	push   $0x0
  801789:	6a 00                	push   $0x0
  80178b:	6a 04                	push   $0x4
  80178d:	e8 63 ff ff ff       	call   8016f5 <syscall>
  801792:	83 c4 18             	add    $0x18,%esp
}
  801795:	90                   	nop
  801796:	c9                   	leave  
  801797:	c3                   	ret    

00801798 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801798:	55                   	push   %ebp
  801799:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80179b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80179e:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a1:	6a 00                	push   $0x0
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	52                   	push   %edx
  8017a8:	50                   	push   %eax
  8017a9:	6a 08                	push   $0x8
  8017ab:	e8 45 ff ff ff       	call   8016f5 <syscall>
  8017b0:	83 c4 18             	add    $0x18,%esp
}
  8017b3:	c9                   	leave  
  8017b4:	c3                   	ret    

008017b5 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8017b5:	55                   	push   %ebp
  8017b6:	89 e5                	mov    %esp,%ebp
  8017b8:	56                   	push   %esi
  8017b9:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8017ba:	8b 75 18             	mov    0x18(%ebp),%esi
  8017bd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017c0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c9:	56                   	push   %esi
  8017ca:	53                   	push   %ebx
  8017cb:	51                   	push   %ecx
  8017cc:	52                   	push   %edx
  8017cd:	50                   	push   %eax
  8017ce:	6a 09                	push   $0x9
  8017d0:	e8 20 ff ff ff       	call   8016f5 <syscall>
  8017d5:	83 c4 18             	add    $0x18,%esp
}
  8017d8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017db:	5b                   	pop    %ebx
  8017dc:	5e                   	pop    %esi
  8017dd:	5d                   	pop    %ebp
  8017de:	c3                   	ret    

008017df <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017df:	55                   	push   %ebp
  8017e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017e2:	6a 00                	push   $0x0
  8017e4:	6a 00                	push   $0x0
  8017e6:	6a 00                	push   $0x0
  8017e8:	6a 00                	push   $0x0
  8017ea:	ff 75 08             	pushl  0x8(%ebp)
  8017ed:	6a 0a                	push   $0xa
  8017ef:	e8 01 ff ff ff       	call   8016f5 <syscall>
  8017f4:	83 c4 18             	add    $0x18,%esp
}
  8017f7:	c9                   	leave  
  8017f8:	c3                   	ret    

008017f9 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017f9:	55                   	push   %ebp
  8017fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	6a 00                	push   $0x0
  801802:	ff 75 0c             	pushl  0xc(%ebp)
  801805:	ff 75 08             	pushl  0x8(%ebp)
  801808:	6a 0b                	push   $0xb
  80180a:	e8 e6 fe ff ff       	call   8016f5 <syscall>
  80180f:	83 c4 18             	add    $0x18,%esp
}
  801812:	c9                   	leave  
  801813:	c3                   	ret    

00801814 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801814:	55                   	push   %ebp
  801815:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801817:	6a 00                	push   $0x0
  801819:	6a 00                	push   $0x0
  80181b:	6a 00                	push   $0x0
  80181d:	6a 00                	push   $0x0
  80181f:	6a 00                	push   $0x0
  801821:	6a 0c                	push   $0xc
  801823:	e8 cd fe ff ff       	call   8016f5 <syscall>
  801828:	83 c4 18             	add    $0x18,%esp
}
  80182b:	c9                   	leave  
  80182c:	c3                   	ret    

0080182d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80182d:	55                   	push   %ebp
  80182e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801830:	6a 00                	push   $0x0
  801832:	6a 00                	push   $0x0
  801834:	6a 00                	push   $0x0
  801836:	6a 00                	push   $0x0
  801838:	6a 00                	push   $0x0
  80183a:	6a 0d                	push   $0xd
  80183c:	e8 b4 fe ff ff       	call   8016f5 <syscall>
  801841:	83 c4 18             	add    $0x18,%esp
}
  801844:	c9                   	leave  
  801845:	c3                   	ret    

00801846 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801846:	55                   	push   %ebp
  801847:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801849:	6a 00                	push   $0x0
  80184b:	6a 00                	push   $0x0
  80184d:	6a 00                	push   $0x0
  80184f:	6a 00                	push   $0x0
  801851:	6a 00                	push   $0x0
  801853:	6a 0e                	push   $0xe
  801855:	e8 9b fe ff ff       	call   8016f5 <syscall>
  80185a:	83 c4 18             	add    $0x18,%esp
}
  80185d:	c9                   	leave  
  80185e:	c3                   	ret    

0080185f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80185f:	55                   	push   %ebp
  801860:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801862:	6a 00                	push   $0x0
  801864:	6a 00                	push   $0x0
  801866:	6a 00                	push   $0x0
  801868:	6a 00                	push   $0x0
  80186a:	6a 00                	push   $0x0
  80186c:	6a 0f                	push   $0xf
  80186e:	e8 82 fe ff ff       	call   8016f5 <syscall>
  801873:	83 c4 18             	add    $0x18,%esp
}
  801876:	c9                   	leave  
  801877:	c3                   	ret    

00801878 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801878:	55                   	push   %ebp
  801879:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80187b:	6a 00                	push   $0x0
  80187d:	6a 00                	push   $0x0
  80187f:	6a 00                	push   $0x0
  801881:	6a 00                	push   $0x0
  801883:	ff 75 08             	pushl  0x8(%ebp)
  801886:	6a 10                	push   $0x10
  801888:	e8 68 fe ff ff       	call   8016f5 <syscall>
  80188d:	83 c4 18             	add    $0x18,%esp
}
  801890:	c9                   	leave  
  801891:	c3                   	ret    

00801892 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801892:	55                   	push   %ebp
  801893:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801895:	6a 00                	push   $0x0
  801897:	6a 00                	push   $0x0
  801899:	6a 00                	push   $0x0
  80189b:	6a 00                	push   $0x0
  80189d:	6a 00                	push   $0x0
  80189f:	6a 11                	push   $0x11
  8018a1:	e8 4f fe ff ff       	call   8016f5 <syscall>
  8018a6:	83 c4 18             	add    $0x18,%esp
}
  8018a9:	90                   	nop
  8018aa:	c9                   	leave  
  8018ab:	c3                   	ret    

008018ac <sys_cputc>:

void
sys_cputc(const char c)
{
  8018ac:	55                   	push   %ebp
  8018ad:	89 e5                	mov    %esp,%ebp
  8018af:	83 ec 04             	sub    $0x4,%esp
  8018b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8018b8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018bc:	6a 00                	push   $0x0
  8018be:	6a 00                	push   $0x0
  8018c0:	6a 00                	push   $0x0
  8018c2:	6a 00                	push   $0x0
  8018c4:	50                   	push   %eax
  8018c5:	6a 01                	push   $0x1
  8018c7:	e8 29 fe ff ff       	call   8016f5 <syscall>
  8018cc:	83 c4 18             	add    $0x18,%esp
}
  8018cf:	90                   	nop
  8018d0:	c9                   	leave  
  8018d1:	c3                   	ret    

008018d2 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8018d2:	55                   	push   %ebp
  8018d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8018d5:	6a 00                	push   $0x0
  8018d7:	6a 00                	push   $0x0
  8018d9:	6a 00                	push   $0x0
  8018db:	6a 00                	push   $0x0
  8018dd:	6a 00                	push   $0x0
  8018df:	6a 14                	push   $0x14
  8018e1:	e8 0f fe ff ff       	call   8016f5 <syscall>
  8018e6:	83 c4 18             	add    $0x18,%esp
}
  8018e9:	90                   	nop
  8018ea:	c9                   	leave  
  8018eb:	c3                   	ret    

008018ec <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018ec:	55                   	push   %ebp
  8018ed:	89 e5                	mov    %esp,%ebp
  8018ef:	83 ec 04             	sub    $0x4,%esp
  8018f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8018f5:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018f8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018fb:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801902:	6a 00                	push   $0x0
  801904:	51                   	push   %ecx
  801905:	52                   	push   %edx
  801906:	ff 75 0c             	pushl  0xc(%ebp)
  801909:	50                   	push   %eax
  80190a:	6a 15                	push   $0x15
  80190c:	e8 e4 fd ff ff       	call   8016f5 <syscall>
  801911:	83 c4 18             	add    $0x18,%esp
}
  801914:	c9                   	leave  
  801915:	c3                   	ret    

00801916 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801916:	55                   	push   %ebp
  801917:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801919:	8b 55 10             	mov    0x10(%ebp),%edx
  80191c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80191f:	6a 00                	push   $0x0
  801921:	6a 00                	push   $0x0
  801923:	52                   	push   %edx
  801924:	50                   	push   %eax
  801925:	ff 75 08             	pushl  0x8(%ebp)
  801928:	6a 16                	push   $0x16
  80192a:	e8 c6 fd ff ff       	call   8016f5 <syscall>
  80192f:	83 c4 18             	add    $0x18,%esp
}
  801932:	c9                   	leave  
  801933:	c3                   	ret    

00801934 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801934:	55                   	push   %ebp
  801935:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801937:	8b 55 0c             	mov    0xc(%ebp),%edx
  80193a:	8b 45 08             	mov    0x8(%ebp),%eax
  80193d:	6a 00                	push   $0x0
  80193f:	6a 00                	push   $0x0
  801941:	6a 00                	push   $0x0
  801943:	52                   	push   %edx
  801944:	50                   	push   %eax
  801945:	6a 17                	push   $0x17
  801947:	e8 a9 fd ff ff       	call   8016f5 <syscall>
  80194c:	83 c4 18             	add    $0x18,%esp
}
  80194f:	c9                   	leave  
  801950:	c3                   	ret    

00801951 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801951:	55                   	push   %ebp
  801952:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801954:	8b 55 0c             	mov    0xc(%ebp),%edx
  801957:	8b 45 08             	mov    0x8(%ebp),%eax
  80195a:	6a 00                	push   $0x0
  80195c:	6a 00                	push   $0x0
  80195e:	6a 00                	push   $0x0
  801960:	52                   	push   %edx
  801961:	50                   	push   %eax
  801962:	6a 18                	push   $0x18
  801964:	e8 8c fd ff ff       	call   8016f5 <syscall>
  801969:	83 c4 18             	add    $0x18,%esp
}
  80196c:	c9                   	leave  
  80196d:	c3                   	ret    

0080196e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80196e:	55                   	push   %ebp
  80196f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801971:	8b 45 08             	mov    0x8(%ebp),%eax
  801974:	6a 00                	push   $0x0
  801976:	ff 75 14             	pushl  0x14(%ebp)
  801979:	ff 75 10             	pushl  0x10(%ebp)
  80197c:	ff 75 0c             	pushl  0xc(%ebp)
  80197f:	50                   	push   %eax
  801980:	6a 19                	push   $0x19
  801982:	e8 6e fd ff ff       	call   8016f5 <syscall>
  801987:	83 c4 18             	add    $0x18,%esp
}
  80198a:	c9                   	leave  
  80198b:	c3                   	ret    

0080198c <sys_run_env>:

void sys_run_env(int32 envId)
{
  80198c:	55                   	push   %ebp
  80198d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80198f:	8b 45 08             	mov    0x8(%ebp),%eax
  801992:	6a 00                	push   $0x0
  801994:	6a 00                	push   $0x0
  801996:	6a 00                	push   $0x0
  801998:	6a 00                	push   $0x0
  80199a:	50                   	push   %eax
  80199b:	6a 1a                	push   $0x1a
  80199d:	e8 53 fd ff ff       	call   8016f5 <syscall>
  8019a2:	83 c4 18             	add    $0x18,%esp
}
  8019a5:	90                   	nop
  8019a6:	c9                   	leave  
  8019a7:	c3                   	ret    

008019a8 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8019a8:	55                   	push   %ebp
  8019a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8019ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ae:	6a 00                	push   $0x0
  8019b0:	6a 00                	push   $0x0
  8019b2:	6a 00                	push   $0x0
  8019b4:	6a 00                	push   $0x0
  8019b6:	50                   	push   %eax
  8019b7:	6a 1b                	push   $0x1b
  8019b9:	e8 37 fd ff ff       	call   8016f5 <syscall>
  8019be:	83 c4 18             	add    $0x18,%esp
}
  8019c1:	c9                   	leave  
  8019c2:	c3                   	ret    

008019c3 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8019c3:	55                   	push   %ebp
  8019c4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019c6:	6a 00                	push   $0x0
  8019c8:	6a 00                	push   $0x0
  8019ca:	6a 00                	push   $0x0
  8019cc:	6a 00                	push   $0x0
  8019ce:	6a 00                	push   $0x0
  8019d0:	6a 05                	push   $0x5
  8019d2:	e8 1e fd ff ff       	call   8016f5 <syscall>
  8019d7:	83 c4 18             	add    $0x18,%esp
}
  8019da:	c9                   	leave  
  8019db:	c3                   	ret    

008019dc <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019dc:	55                   	push   %ebp
  8019dd:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	6a 00                	push   $0x0
  8019e5:	6a 00                	push   $0x0
  8019e7:	6a 00                	push   $0x0
  8019e9:	6a 06                	push   $0x6
  8019eb:	e8 05 fd ff ff       	call   8016f5 <syscall>
  8019f0:	83 c4 18             	add    $0x18,%esp
}
  8019f3:	c9                   	leave  
  8019f4:	c3                   	ret    

008019f5 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019f5:	55                   	push   %ebp
  8019f6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019f8:	6a 00                	push   $0x0
  8019fa:	6a 00                	push   $0x0
  8019fc:	6a 00                	push   $0x0
  8019fe:	6a 00                	push   $0x0
  801a00:	6a 00                	push   $0x0
  801a02:	6a 07                	push   $0x7
  801a04:	e8 ec fc ff ff       	call   8016f5 <syscall>
  801a09:	83 c4 18             	add    $0x18,%esp
}
  801a0c:	c9                   	leave  
  801a0d:	c3                   	ret    

00801a0e <sys_exit_env>:


void sys_exit_env(void)
{
  801a0e:	55                   	push   %ebp
  801a0f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801a11:	6a 00                	push   $0x0
  801a13:	6a 00                	push   $0x0
  801a15:	6a 00                	push   $0x0
  801a17:	6a 00                	push   $0x0
  801a19:	6a 00                	push   $0x0
  801a1b:	6a 1c                	push   $0x1c
  801a1d:	e8 d3 fc ff ff       	call   8016f5 <syscall>
  801a22:	83 c4 18             	add    $0x18,%esp
}
  801a25:	90                   	nop
  801a26:	c9                   	leave  
  801a27:	c3                   	ret    

00801a28 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a28:	55                   	push   %ebp
  801a29:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 00                	push   $0x0
  801a2f:	ff 75 10             	pushl  0x10(%ebp)
  801a32:	ff 75 0c             	pushl  0xc(%ebp)
  801a35:	ff 75 08             	pushl  0x8(%ebp)
  801a38:	6a 13                	push   $0x13
  801a3a:	e8 b6 fc ff ff       	call   8016f5 <syscall>
  801a3f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a42:	90                   	nop
}
  801a43:	c9                   	leave  
  801a44:	c3                   	ret    

00801a45 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a45:	55                   	push   %ebp
  801a46:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a48:	6a 00                	push   $0x0
  801a4a:	6a 00                	push   $0x0
  801a4c:	6a 00                	push   $0x0
  801a4e:	6a 00                	push   $0x0
  801a50:	6a 00                	push   $0x0
  801a52:	6a 1e                	push   $0x1e
  801a54:	e8 9c fc ff ff       	call   8016f5 <syscall>
  801a59:	83 c4 18             	add    $0x18,%esp
}
  801a5c:	c9                   	leave  
  801a5d:	c3                   	ret    

00801a5e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a5e:	55                   	push   %ebp
  801a5f:	89 e5                	mov    %esp,%ebp
  801a61:	83 ec 04             	sub    $0x4,%esp
  801a64:	8b 45 08             	mov    0x8(%ebp),%eax
  801a67:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a6a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a6e:	6a 00                	push   $0x0
  801a70:	6a 00                	push   $0x0
  801a72:	6a 00                	push   $0x0
  801a74:	6a 00                	push   $0x0
  801a76:	50                   	push   %eax
  801a77:	6a 1f                	push   $0x1f
  801a79:	e8 77 fc ff ff       	call   8016f5 <syscall>
  801a7e:	83 c4 18             	add    $0x18,%esp
	return ;
  801a81:	90                   	nop
}
  801a82:	c9                   	leave  
  801a83:	c3                   	ret    

00801a84 <rsttst>:
void rsttst()
{
  801a84:	55                   	push   %ebp
  801a85:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a87:	6a 00                	push   $0x0
  801a89:	6a 00                	push   $0x0
  801a8b:	6a 00                	push   $0x0
  801a8d:	6a 00                	push   $0x0
  801a8f:	6a 00                	push   $0x0
  801a91:	6a 21                	push   $0x21
  801a93:	e8 5d fc ff ff       	call   8016f5 <syscall>
  801a98:	83 c4 18             	add    $0x18,%esp
	return ;
  801a9b:	90                   	nop
}
  801a9c:	c9                   	leave  
  801a9d:	c3                   	ret    

00801a9e <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a9e:	55                   	push   %ebp
  801a9f:	89 e5                	mov    %esp,%ebp
  801aa1:	83 ec 04             	sub    $0x4,%esp
  801aa4:	8b 45 14             	mov    0x14(%ebp),%eax
  801aa7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801aaa:	8b 55 18             	mov    0x18(%ebp),%edx
  801aad:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ab1:	52                   	push   %edx
  801ab2:	50                   	push   %eax
  801ab3:	ff 75 10             	pushl  0x10(%ebp)
  801ab6:	ff 75 0c             	pushl  0xc(%ebp)
  801ab9:	ff 75 08             	pushl  0x8(%ebp)
  801abc:	6a 20                	push   $0x20
  801abe:	e8 32 fc ff ff       	call   8016f5 <syscall>
  801ac3:	83 c4 18             	add    $0x18,%esp
	return ;
  801ac6:	90                   	nop
}
  801ac7:	c9                   	leave  
  801ac8:	c3                   	ret    

00801ac9 <chktst>:
void chktst(uint32 n)
{
  801ac9:	55                   	push   %ebp
  801aca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801acc:	6a 00                	push   $0x0
  801ace:	6a 00                	push   $0x0
  801ad0:	6a 00                	push   $0x0
  801ad2:	6a 00                	push   $0x0
  801ad4:	ff 75 08             	pushl  0x8(%ebp)
  801ad7:	6a 22                	push   $0x22
  801ad9:	e8 17 fc ff ff       	call   8016f5 <syscall>
  801ade:	83 c4 18             	add    $0x18,%esp
	return ;
  801ae1:	90                   	nop
}
  801ae2:	c9                   	leave  
  801ae3:	c3                   	ret    

00801ae4 <inctst>:

void inctst()
{
  801ae4:	55                   	push   %ebp
  801ae5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801ae7:	6a 00                	push   $0x0
  801ae9:	6a 00                	push   $0x0
  801aeb:	6a 00                	push   $0x0
  801aed:	6a 00                	push   $0x0
  801aef:	6a 00                	push   $0x0
  801af1:	6a 23                	push   $0x23
  801af3:	e8 fd fb ff ff       	call   8016f5 <syscall>
  801af8:	83 c4 18             	add    $0x18,%esp
	return ;
  801afb:	90                   	nop
}
  801afc:	c9                   	leave  
  801afd:	c3                   	ret    

00801afe <gettst>:
uint32 gettst()
{
  801afe:	55                   	push   %ebp
  801aff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801b01:	6a 00                	push   $0x0
  801b03:	6a 00                	push   $0x0
  801b05:	6a 00                	push   $0x0
  801b07:	6a 00                	push   $0x0
  801b09:	6a 00                	push   $0x0
  801b0b:	6a 24                	push   $0x24
  801b0d:	e8 e3 fb ff ff       	call   8016f5 <syscall>
  801b12:	83 c4 18             	add    $0x18,%esp
}
  801b15:	c9                   	leave  
  801b16:	c3                   	ret    

00801b17 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801b17:	55                   	push   %ebp
  801b18:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801b1a:	6a 00                	push   $0x0
  801b1c:	6a 00                	push   $0x0
  801b1e:	6a 00                	push   $0x0
  801b20:	6a 00                	push   $0x0
  801b22:	6a 00                	push   $0x0
  801b24:	6a 25                	push   $0x25
  801b26:	e8 ca fb ff ff       	call   8016f5 <syscall>
  801b2b:	83 c4 18             	add    $0x18,%esp
  801b2e:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801b33:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801b38:	c9                   	leave  
  801b39:	c3                   	ret    

00801b3a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b3a:	55                   	push   %ebp
  801b3b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b40:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b45:	6a 00                	push   $0x0
  801b47:	6a 00                	push   $0x0
  801b49:	6a 00                	push   $0x0
  801b4b:	6a 00                	push   $0x0
  801b4d:	ff 75 08             	pushl  0x8(%ebp)
  801b50:	6a 26                	push   $0x26
  801b52:	e8 9e fb ff ff       	call   8016f5 <syscall>
  801b57:	83 c4 18             	add    $0x18,%esp
	return ;
  801b5a:	90                   	nop
}
  801b5b:	c9                   	leave  
  801b5c:	c3                   	ret    

00801b5d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b5d:	55                   	push   %ebp
  801b5e:	89 e5                	mov    %esp,%ebp
  801b60:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b61:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b64:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b67:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6d:	6a 00                	push   $0x0
  801b6f:	53                   	push   %ebx
  801b70:	51                   	push   %ecx
  801b71:	52                   	push   %edx
  801b72:	50                   	push   %eax
  801b73:	6a 27                	push   $0x27
  801b75:	e8 7b fb ff ff       	call   8016f5 <syscall>
  801b7a:	83 c4 18             	add    $0x18,%esp
}
  801b7d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b80:	c9                   	leave  
  801b81:	c3                   	ret    

00801b82 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b82:	55                   	push   %ebp
  801b83:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b85:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b88:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8b:	6a 00                	push   $0x0
  801b8d:	6a 00                	push   $0x0
  801b8f:	6a 00                	push   $0x0
  801b91:	52                   	push   %edx
  801b92:	50                   	push   %eax
  801b93:	6a 28                	push   $0x28
  801b95:	e8 5b fb ff ff       	call   8016f5 <syscall>
  801b9a:	83 c4 18             	add    $0x18,%esp
}
  801b9d:	c9                   	leave  
  801b9e:	c3                   	ret    

00801b9f <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b9f:	55                   	push   %ebp
  801ba0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801ba2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ba5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ba8:	8b 45 08             	mov    0x8(%ebp),%eax
  801bab:	6a 00                	push   $0x0
  801bad:	51                   	push   %ecx
  801bae:	ff 75 10             	pushl  0x10(%ebp)
  801bb1:	52                   	push   %edx
  801bb2:	50                   	push   %eax
  801bb3:	6a 29                	push   $0x29
  801bb5:	e8 3b fb ff ff       	call   8016f5 <syscall>
  801bba:	83 c4 18             	add    $0x18,%esp
}
  801bbd:	c9                   	leave  
  801bbe:	c3                   	ret    

00801bbf <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801bbf:	55                   	push   %ebp
  801bc0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801bc2:	6a 00                	push   $0x0
  801bc4:	6a 00                	push   $0x0
  801bc6:	ff 75 10             	pushl  0x10(%ebp)
  801bc9:	ff 75 0c             	pushl  0xc(%ebp)
  801bcc:	ff 75 08             	pushl  0x8(%ebp)
  801bcf:	6a 12                	push   $0x12
  801bd1:	e8 1f fb ff ff       	call   8016f5 <syscall>
  801bd6:	83 c4 18             	add    $0x18,%esp
	return ;
  801bd9:	90                   	nop
}
  801bda:	c9                   	leave  
  801bdb:	c3                   	ret    

00801bdc <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801bdc:	55                   	push   %ebp
  801bdd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801bdf:	8b 55 0c             	mov    0xc(%ebp),%edx
  801be2:	8b 45 08             	mov    0x8(%ebp),%eax
  801be5:	6a 00                	push   $0x0
  801be7:	6a 00                	push   $0x0
  801be9:	6a 00                	push   $0x0
  801beb:	52                   	push   %edx
  801bec:	50                   	push   %eax
  801bed:	6a 2a                	push   $0x2a
  801bef:	e8 01 fb ff ff       	call   8016f5 <syscall>
  801bf4:	83 c4 18             	add    $0x18,%esp
	return;
  801bf7:	90                   	nop
}
  801bf8:	c9                   	leave  
  801bf9:	c3                   	ret    

00801bfa <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801bfa:	55                   	push   %ebp
  801bfb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801bfd:	6a 00                	push   $0x0
  801bff:	6a 00                	push   $0x0
  801c01:	6a 00                	push   $0x0
  801c03:	6a 00                	push   $0x0
  801c05:	6a 00                	push   $0x0
  801c07:	6a 2b                	push   $0x2b
  801c09:	e8 e7 fa ff ff       	call   8016f5 <syscall>
  801c0e:	83 c4 18             	add    $0x18,%esp
}
  801c11:	c9                   	leave  
  801c12:	c3                   	ret    

00801c13 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801c13:	55                   	push   %ebp
  801c14:	89 e5                	mov    %esp,%ebp
  801c16:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801c19:	83 ec 04             	sub    $0x4,%esp
  801c1c:	68 a8 29 80 00       	push   $0x8029a8
  801c21:	68 0a 01 00 00       	push   $0x10a
  801c26:	68 b8 29 80 00       	push   $0x8029b8
  801c2b:	e8 12 e9 ff ff       	call   800542 <_panic>

00801c30 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c30:	55                   	push   %ebp
  801c31:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c33:	6a 00                	push   $0x0
  801c35:	6a 00                	push   $0x0
  801c37:	6a 00                	push   $0x0
  801c39:	ff 75 0c             	pushl  0xc(%ebp)
  801c3c:	ff 75 08             	pushl  0x8(%ebp)
  801c3f:	6a 33                	push   $0x33
  801c41:	e8 af fa ff ff       	call   8016f5 <syscall>
  801c46:	83 c4 18             	add    $0x18,%esp
	return;
  801c49:	90                   	nop
}
  801c4a:	c9                   	leave  
  801c4b:	c3                   	ret    

00801c4c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c4c:	55                   	push   %ebp
  801c4d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c4f:	6a 00                	push   $0x0
  801c51:	6a 00                	push   $0x0
  801c53:	6a 00                	push   $0x0
  801c55:	ff 75 0c             	pushl  0xc(%ebp)
  801c58:	ff 75 08             	pushl  0x8(%ebp)
  801c5b:	6a 34                	push   $0x34
  801c5d:	e8 93 fa ff ff       	call   8016f5 <syscall>
  801c62:	83 c4 18             	add    $0x18,%esp
	return ;
  801c65:	90                   	nop
}
  801c66:	c9                   	leave  
  801c67:	c3                   	ret    

00801c68 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801c68:	55                   	push   %ebp
  801c69:	89 e5                	mov    %esp,%ebp
  801c6b:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801c6e:	8b 55 08             	mov    0x8(%ebp),%edx
  801c71:	89 d0                	mov    %edx,%eax
  801c73:	c1 e0 02             	shl    $0x2,%eax
  801c76:	01 d0                	add    %edx,%eax
  801c78:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c7f:	01 d0                	add    %edx,%eax
  801c81:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c88:	01 d0                	add    %edx,%eax
  801c8a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c91:	01 d0                	add    %edx,%eax
  801c93:	c1 e0 04             	shl    $0x4,%eax
  801c96:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801c99:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801ca0:	0f 31                	rdtsc  
  801ca2:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801ca5:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801ca8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cab:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801cae:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801cb1:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801cb4:	eb 46                	jmp    801cfc <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801cb6:	0f 31                	rdtsc  
  801cb8:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801cbb:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801cbe:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801cc1:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801cc4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801cc7:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801cca:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ccd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cd0:	29 c2                	sub    %eax,%edx
  801cd2:	89 d0                	mov    %edx,%eax
  801cd4:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801cd7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801cda:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cdd:	89 d1                	mov    %edx,%ecx
  801cdf:	29 c1                	sub    %eax,%ecx
  801ce1:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801ce4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ce7:	39 c2                	cmp    %eax,%edx
  801ce9:	0f 97 c0             	seta   %al
  801cec:	0f b6 c0             	movzbl %al,%eax
  801cef:	29 c1                	sub    %eax,%ecx
  801cf1:	89 c8                	mov    %ecx,%eax
  801cf3:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801cf6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cf9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801cfc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cff:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801d02:	72 b2                	jb     801cb6 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801d04:	90                   	nop
  801d05:	c9                   	leave  
  801d06:	c3                   	ret    

00801d07 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801d07:	55                   	push   %ebp
  801d08:	89 e5                	mov    %esp,%ebp
  801d0a:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801d0d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801d14:	eb 03                	jmp    801d19 <busy_wait+0x12>
  801d16:	ff 45 fc             	incl   -0x4(%ebp)
  801d19:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d1c:	3b 45 08             	cmp    0x8(%ebp),%eax
  801d1f:	72 f5                	jb     801d16 <busy_wait+0xf>
	return i;
  801d21:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801d24:	c9                   	leave  
  801d25:	c3                   	ret    
  801d26:	66 90                	xchg   %ax,%ax

00801d28 <__udivdi3>:
  801d28:	55                   	push   %ebp
  801d29:	57                   	push   %edi
  801d2a:	56                   	push   %esi
  801d2b:	53                   	push   %ebx
  801d2c:	83 ec 1c             	sub    $0x1c,%esp
  801d2f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801d33:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801d37:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d3b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d3f:	89 ca                	mov    %ecx,%edx
  801d41:	89 f8                	mov    %edi,%eax
  801d43:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d47:	85 f6                	test   %esi,%esi
  801d49:	75 2d                	jne    801d78 <__udivdi3+0x50>
  801d4b:	39 cf                	cmp    %ecx,%edi
  801d4d:	77 65                	ja     801db4 <__udivdi3+0x8c>
  801d4f:	89 fd                	mov    %edi,%ebp
  801d51:	85 ff                	test   %edi,%edi
  801d53:	75 0b                	jne    801d60 <__udivdi3+0x38>
  801d55:	b8 01 00 00 00       	mov    $0x1,%eax
  801d5a:	31 d2                	xor    %edx,%edx
  801d5c:	f7 f7                	div    %edi
  801d5e:	89 c5                	mov    %eax,%ebp
  801d60:	31 d2                	xor    %edx,%edx
  801d62:	89 c8                	mov    %ecx,%eax
  801d64:	f7 f5                	div    %ebp
  801d66:	89 c1                	mov    %eax,%ecx
  801d68:	89 d8                	mov    %ebx,%eax
  801d6a:	f7 f5                	div    %ebp
  801d6c:	89 cf                	mov    %ecx,%edi
  801d6e:	89 fa                	mov    %edi,%edx
  801d70:	83 c4 1c             	add    $0x1c,%esp
  801d73:	5b                   	pop    %ebx
  801d74:	5e                   	pop    %esi
  801d75:	5f                   	pop    %edi
  801d76:	5d                   	pop    %ebp
  801d77:	c3                   	ret    
  801d78:	39 ce                	cmp    %ecx,%esi
  801d7a:	77 28                	ja     801da4 <__udivdi3+0x7c>
  801d7c:	0f bd fe             	bsr    %esi,%edi
  801d7f:	83 f7 1f             	xor    $0x1f,%edi
  801d82:	75 40                	jne    801dc4 <__udivdi3+0x9c>
  801d84:	39 ce                	cmp    %ecx,%esi
  801d86:	72 0a                	jb     801d92 <__udivdi3+0x6a>
  801d88:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d8c:	0f 87 9e 00 00 00    	ja     801e30 <__udivdi3+0x108>
  801d92:	b8 01 00 00 00       	mov    $0x1,%eax
  801d97:	89 fa                	mov    %edi,%edx
  801d99:	83 c4 1c             	add    $0x1c,%esp
  801d9c:	5b                   	pop    %ebx
  801d9d:	5e                   	pop    %esi
  801d9e:	5f                   	pop    %edi
  801d9f:	5d                   	pop    %ebp
  801da0:	c3                   	ret    
  801da1:	8d 76 00             	lea    0x0(%esi),%esi
  801da4:	31 ff                	xor    %edi,%edi
  801da6:	31 c0                	xor    %eax,%eax
  801da8:	89 fa                	mov    %edi,%edx
  801daa:	83 c4 1c             	add    $0x1c,%esp
  801dad:	5b                   	pop    %ebx
  801dae:	5e                   	pop    %esi
  801daf:	5f                   	pop    %edi
  801db0:	5d                   	pop    %ebp
  801db1:	c3                   	ret    
  801db2:	66 90                	xchg   %ax,%ax
  801db4:	89 d8                	mov    %ebx,%eax
  801db6:	f7 f7                	div    %edi
  801db8:	31 ff                	xor    %edi,%edi
  801dba:	89 fa                	mov    %edi,%edx
  801dbc:	83 c4 1c             	add    $0x1c,%esp
  801dbf:	5b                   	pop    %ebx
  801dc0:	5e                   	pop    %esi
  801dc1:	5f                   	pop    %edi
  801dc2:	5d                   	pop    %ebp
  801dc3:	c3                   	ret    
  801dc4:	bd 20 00 00 00       	mov    $0x20,%ebp
  801dc9:	89 eb                	mov    %ebp,%ebx
  801dcb:	29 fb                	sub    %edi,%ebx
  801dcd:	89 f9                	mov    %edi,%ecx
  801dcf:	d3 e6                	shl    %cl,%esi
  801dd1:	89 c5                	mov    %eax,%ebp
  801dd3:	88 d9                	mov    %bl,%cl
  801dd5:	d3 ed                	shr    %cl,%ebp
  801dd7:	89 e9                	mov    %ebp,%ecx
  801dd9:	09 f1                	or     %esi,%ecx
  801ddb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801ddf:	89 f9                	mov    %edi,%ecx
  801de1:	d3 e0                	shl    %cl,%eax
  801de3:	89 c5                	mov    %eax,%ebp
  801de5:	89 d6                	mov    %edx,%esi
  801de7:	88 d9                	mov    %bl,%cl
  801de9:	d3 ee                	shr    %cl,%esi
  801deb:	89 f9                	mov    %edi,%ecx
  801ded:	d3 e2                	shl    %cl,%edx
  801def:	8b 44 24 08          	mov    0x8(%esp),%eax
  801df3:	88 d9                	mov    %bl,%cl
  801df5:	d3 e8                	shr    %cl,%eax
  801df7:	09 c2                	or     %eax,%edx
  801df9:	89 d0                	mov    %edx,%eax
  801dfb:	89 f2                	mov    %esi,%edx
  801dfd:	f7 74 24 0c          	divl   0xc(%esp)
  801e01:	89 d6                	mov    %edx,%esi
  801e03:	89 c3                	mov    %eax,%ebx
  801e05:	f7 e5                	mul    %ebp
  801e07:	39 d6                	cmp    %edx,%esi
  801e09:	72 19                	jb     801e24 <__udivdi3+0xfc>
  801e0b:	74 0b                	je     801e18 <__udivdi3+0xf0>
  801e0d:	89 d8                	mov    %ebx,%eax
  801e0f:	31 ff                	xor    %edi,%edi
  801e11:	e9 58 ff ff ff       	jmp    801d6e <__udivdi3+0x46>
  801e16:	66 90                	xchg   %ax,%ax
  801e18:	8b 54 24 08          	mov    0x8(%esp),%edx
  801e1c:	89 f9                	mov    %edi,%ecx
  801e1e:	d3 e2                	shl    %cl,%edx
  801e20:	39 c2                	cmp    %eax,%edx
  801e22:	73 e9                	jae    801e0d <__udivdi3+0xe5>
  801e24:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801e27:	31 ff                	xor    %edi,%edi
  801e29:	e9 40 ff ff ff       	jmp    801d6e <__udivdi3+0x46>
  801e2e:	66 90                	xchg   %ax,%ax
  801e30:	31 c0                	xor    %eax,%eax
  801e32:	e9 37 ff ff ff       	jmp    801d6e <__udivdi3+0x46>
  801e37:	90                   	nop

00801e38 <__umoddi3>:
  801e38:	55                   	push   %ebp
  801e39:	57                   	push   %edi
  801e3a:	56                   	push   %esi
  801e3b:	53                   	push   %ebx
  801e3c:	83 ec 1c             	sub    $0x1c,%esp
  801e3f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e43:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e47:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e4b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e4f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e53:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e57:	89 f3                	mov    %esi,%ebx
  801e59:	89 fa                	mov    %edi,%edx
  801e5b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e5f:	89 34 24             	mov    %esi,(%esp)
  801e62:	85 c0                	test   %eax,%eax
  801e64:	75 1a                	jne    801e80 <__umoddi3+0x48>
  801e66:	39 f7                	cmp    %esi,%edi
  801e68:	0f 86 a2 00 00 00    	jbe    801f10 <__umoddi3+0xd8>
  801e6e:	89 c8                	mov    %ecx,%eax
  801e70:	89 f2                	mov    %esi,%edx
  801e72:	f7 f7                	div    %edi
  801e74:	89 d0                	mov    %edx,%eax
  801e76:	31 d2                	xor    %edx,%edx
  801e78:	83 c4 1c             	add    $0x1c,%esp
  801e7b:	5b                   	pop    %ebx
  801e7c:	5e                   	pop    %esi
  801e7d:	5f                   	pop    %edi
  801e7e:	5d                   	pop    %ebp
  801e7f:	c3                   	ret    
  801e80:	39 f0                	cmp    %esi,%eax
  801e82:	0f 87 ac 00 00 00    	ja     801f34 <__umoddi3+0xfc>
  801e88:	0f bd e8             	bsr    %eax,%ebp
  801e8b:	83 f5 1f             	xor    $0x1f,%ebp
  801e8e:	0f 84 ac 00 00 00    	je     801f40 <__umoddi3+0x108>
  801e94:	bf 20 00 00 00       	mov    $0x20,%edi
  801e99:	29 ef                	sub    %ebp,%edi
  801e9b:	89 fe                	mov    %edi,%esi
  801e9d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801ea1:	89 e9                	mov    %ebp,%ecx
  801ea3:	d3 e0                	shl    %cl,%eax
  801ea5:	89 d7                	mov    %edx,%edi
  801ea7:	89 f1                	mov    %esi,%ecx
  801ea9:	d3 ef                	shr    %cl,%edi
  801eab:	09 c7                	or     %eax,%edi
  801ead:	89 e9                	mov    %ebp,%ecx
  801eaf:	d3 e2                	shl    %cl,%edx
  801eb1:	89 14 24             	mov    %edx,(%esp)
  801eb4:	89 d8                	mov    %ebx,%eax
  801eb6:	d3 e0                	shl    %cl,%eax
  801eb8:	89 c2                	mov    %eax,%edx
  801eba:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ebe:	d3 e0                	shl    %cl,%eax
  801ec0:	89 44 24 04          	mov    %eax,0x4(%esp)
  801ec4:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ec8:	89 f1                	mov    %esi,%ecx
  801eca:	d3 e8                	shr    %cl,%eax
  801ecc:	09 d0                	or     %edx,%eax
  801ece:	d3 eb                	shr    %cl,%ebx
  801ed0:	89 da                	mov    %ebx,%edx
  801ed2:	f7 f7                	div    %edi
  801ed4:	89 d3                	mov    %edx,%ebx
  801ed6:	f7 24 24             	mull   (%esp)
  801ed9:	89 c6                	mov    %eax,%esi
  801edb:	89 d1                	mov    %edx,%ecx
  801edd:	39 d3                	cmp    %edx,%ebx
  801edf:	0f 82 87 00 00 00    	jb     801f6c <__umoddi3+0x134>
  801ee5:	0f 84 91 00 00 00    	je     801f7c <__umoddi3+0x144>
  801eeb:	8b 54 24 04          	mov    0x4(%esp),%edx
  801eef:	29 f2                	sub    %esi,%edx
  801ef1:	19 cb                	sbb    %ecx,%ebx
  801ef3:	89 d8                	mov    %ebx,%eax
  801ef5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801ef9:	d3 e0                	shl    %cl,%eax
  801efb:	89 e9                	mov    %ebp,%ecx
  801efd:	d3 ea                	shr    %cl,%edx
  801eff:	09 d0                	or     %edx,%eax
  801f01:	89 e9                	mov    %ebp,%ecx
  801f03:	d3 eb                	shr    %cl,%ebx
  801f05:	89 da                	mov    %ebx,%edx
  801f07:	83 c4 1c             	add    $0x1c,%esp
  801f0a:	5b                   	pop    %ebx
  801f0b:	5e                   	pop    %esi
  801f0c:	5f                   	pop    %edi
  801f0d:	5d                   	pop    %ebp
  801f0e:	c3                   	ret    
  801f0f:	90                   	nop
  801f10:	89 fd                	mov    %edi,%ebp
  801f12:	85 ff                	test   %edi,%edi
  801f14:	75 0b                	jne    801f21 <__umoddi3+0xe9>
  801f16:	b8 01 00 00 00       	mov    $0x1,%eax
  801f1b:	31 d2                	xor    %edx,%edx
  801f1d:	f7 f7                	div    %edi
  801f1f:	89 c5                	mov    %eax,%ebp
  801f21:	89 f0                	mov    %esi,%eax
  801f23:	31 d2                	xor    %edx,%edx
  801f25:	f7 f5                	div    %ebp
  801f27:	89 c8                	mov    %ecx,%eax
  801f29:	f7 f5                	div    %ebp
  801f2b:	89 d0                	mov    %edx,%eax
  801f2d:	e9 44 ff ff ff       	jmp    801e76 <__umoddi3+0x3e>
  801f32:	66 90                	xchg   %ax,%ax
  801f34:	89 c8                	mov    %ecx,%eax
  801f36:	89 f2                	mov    %esi,%edx
  801f38:	83 c4 1c             	add    $0x1c,%esp
  801f3b:	5b                   	pop    %ebx
  801f3c:	5e                   	pop    %esi
  801f3d:	5f                   	pop    %edi
  801f3e:	5d                   	pop    %ebp
  801f3f:	c3                   	ret    
  801f40:	3b 04 24             	cmp    (%esp),%eax
  801f43:	72 06                	jb     801f4b <__umoddi3+0x113>
  801f45:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f49:	77 0f                	ja     801f5a <__umoddi3+0x122>
  801f4b:	89 f2                	mov    %esi,%edx
  801f4d:	29 f9                	sub    %edi,%ecx
  801f4f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f53:	89 14 24             	mov    %edx,(%esp)
  801f56:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f5a:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f5e:	8b 14 24             	mov    (%esp),%edx
  801f61:	83 c4 1c             	add    $0x1c,%esp
  801f64:	5b                   	pop    %ebx
  801f65:	5e                   	pop    %esi
  801f66:	5f                   	pop    %edi
  801f67:	5d                   	pop    %ebp
  801f68:	c3                   	ret    
  801f69:	8d 76 00             	lea    0x0(%esi),%esi
  801f6c:	2b 04 24             	sub    (%esp),%eax
  801f6f:	19 fa                	sbb    %edi,%edx
  801f71:	89 d1                	mov    %edx,%ecx
  801f73:	89 c6                	mov    %eax,%esi
  801f75:	e9 71 ff ff ff       	jmp    801eeb <__umoddi3+0xb3>
  801f7a:	66 90                	xchg   %ax,%ax
  801f7c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f80:	72 ea                	jb     801f6c <__umoddi3+0x134>
  801f82:	89 d9                	mov    %ebx,%ecx
  801f84:	e9 62 ff ff ff       	jmp    801eeb <__umoddi3+0xb3>
