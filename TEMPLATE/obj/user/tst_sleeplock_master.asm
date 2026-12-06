
obj/user/tst_sleeplock_master:     file format elf32-i386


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
  800031:	e8 6c 02 00 00       	call   8002a2 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#define __AUTOGRADE__ 1
extern volatile bool printStats ;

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
  800051:	68 80 1f 80 00       	push   $0x801f80
  800056:	6a 0e                	push   $0xe
  800058:	e8 bc 07 00 00       	call   800819 <cprintf_colored>
  80005d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow,"MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  800060:	83 ec 08             	sub    $0x8,%esp
  800063:	68 b0 1f 80 00       	push   $0x801fb0
  800068:	6a 0e                	push   $0xe
  80006a:	e8 aa 07 00 00       	call   800819 <cprintf_colored>
  80006f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow,"==============================================\n");
  800072:	83 ec 08             	sub    $0x8,%esp
  800075:	68 80 1f 80 00       	push   $0x801f80
  80007a:	6a 0e                	push   $0xe
  80007c:	e8 98 07 00 00       	call   800819 <cprintf_colored>
  800081:	83 c4 10             	add    $0x10,%esp

	int envID = sys_getenvid();
  800084:	e8 16 19 00 00       	call   80199f <sys_getenvid>
  800089:	89 45 dc             	mov    %eax,-0x24(%ebp)
	char slavesCnt[10];
#if __AUTOGRADE__
	int numOfSlaves = 7 ;
  80008c:	c7 45 c8 07 00 00 00 	movl   $0x7,-0x38(%ebp)
	cprintf("Enter the number of Slave Programs: %d\n", numOfSlaves);
  800093:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	50                   	push   %eax
  80009a:	68 0c 20 80 00       	push   $0x80200c
  80009f:	e8 48 07 00 00       	call   8007ec <cprintf>
  8000a4:	83 c4 10             	add    $0x10,%esp
#else
	readline("Enter the number of Slave Programs: ", slavesCnt);
	int numOfSlaves = strtol(slavesCnt, NULL, 10);
#endif
	//Save number of slaved to be checked later
	char cmd1[64] = "__NumOfSlaves@Set";
  8000a7:	8d 45 88             	lea    -0x78(%ebp),%eax
  8000aa:	bb a8 21 80 00       	mov    $0x8021a8,%ebx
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
  8000d5:	e8 de 1a 00 00       	call   801bb8 <sys_utilities>
  8000da:	83 c4 10             	add    $0x10,%esp

	rsttst();
  8000dd:	e8 7e 19 00 00       	call   801a60 <rsttst>

	//Create and run slave programs that should sleep
	int id;
	for (int i = 0; i < numOfSlaves; ++i)
  8000e2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8000e9:	eb 68                	jmp    800153 <_main+0x11b>
	{
		id = sys_create_env("tstSleepLockSlave", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  8000eb:	a1 20 30 80 00       	mov    0x803020,%eax
  8000f0:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8000f6:	a1 20 30 80 00       	mov    0x803020,%eax
  8000fb:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800101:	a1 20 30 80 00       	mov    0x803020,%eax
  800106:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80010c:	51                   	push   %ecx
  80010d:	52                   	push   %edx
  80010e:	50                   	push   %eax
  80010f:	68 34 20 80 00       	push   $0x802034
  800114:	e8 31 18 00 00       	call   80194a <sys_create_env>
  800119:	83 c4 10             	add    $0x10,%esp
  80011c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		if (id== E_ENV_CREATION_ERROR)
  80011f:	83 7d d8 ee          	cmpl   $0xffffffee,-0x28(%ebp)
  800123:	75 1d                	jne    800142 <_main+0x10a>
		{
			cprintf_colored(TEXT_TESTERR_CLR,"\n%~insufficient number of processes in the system! only %d slave processes are created\n", i);
  800125:	83 ec 04             	sub    $0x4,%esp
  800128:	ff 75 e4             	pushl  -0x1c(%ebp)
  80012b:	68 48 20 80 00       	push   $0x802048
  800130:	6a 0c                	push   $0xc
  800132:	e8 e2 06 00 00       	call   800819 <cprintf_colored>
  800137:	83 c4 10             	add    $0x10,%esp
			numOfSlaves = i;
  80013a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80013d:	89 45 c8             	mov    %eax,-0x38(%ebp)
			break;
  800140:	eb 19                	jmp    80015b <_main+0x123>
		}
		sys_run_env(id);
  800142:	83 ec 0c             	sub    $0xc,%esp
  800145:	ff 75 d8             	pushl  -0x28(%ebp)
  800148:	e8 1b 18 00 00       	call   801968 <sys_run_env>
  80014d:	83 c4 10             	add    $0x10,%esp

	rsttst();

	//Create and run slave programs that should sleep
	int id;
	for (int i = 0; i < numOfSlaves; ++i)
  800150:	ff 45 e4             	incl   -0x1c(%ebp)
  800153:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800156:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  800159:	7c 90                	jl     8000eb <_main+0xb3>
		}
		sys_run_env(id);
	}

	//Wait until all slaves, except the one inside C.S., are blocked
	int numOfBlockedProcesses = 0;
  80015b:	c7 45 84 00 00 00 00 	movl   $0x0,-0x7c(%ebp)
	char cmd2[64] = "__GetLockQueueSize__";
  800162:	8d 85 44 ff ff ff    	lea    -0xbc(%ebp),%eax
  800168:	bb e8 21 80 00       	mov    $0x8021e8,%ebx
  80016d:	ba 15 00 00 00       	mov    $0x15,%edx
  800172:	89 c7                	mov    %eax,%edi
  800174:	89 de                	mov    %ebx,%esi
  800176:	89 d1                	mov    %edx,%ecx
  800178:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80017a:	8d 95 59 ff ff ff    	lea    -0xa7(%ebp),%edx
  800180:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  800185:	b0 00                	mov    $0x0,%al
  800187:	89 d7                	mov    %edx,%edi
  800189:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd2, (uint32)(&numOfBlockedProcesses));
  80018b:	8d 45 84             	lea    -0x7c(%ebp),%eax
  80018e:	83 ec 08             	sub    $0x8,%esp
  800191:	50                   	push   %eax
  800192:	8d 85 44 ff ff ff    	lea    -0xbc(%ebp),%eax
  800198:	50                   	push   %eax
  800199:	e8 1a 1a 00 00       	call   801bb8 <sys_utilities>
  80019e:	83 c4 10             	add    $0x10,%esp
	int cnt = 0;
  8001a1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	while (numOfBlockedProcesses != numOfSlaves-1)
  8001a8:	eb 77                	jmp    800221 <_main+0x1e9>
	{
		env_sleep(5000);
  8001aa:	83 ec 0c             	sub    $0xc,%esp
  8001ad:	68 88 13 00 00       	push   $0x1388
  8001b2:	e8 8d 1a 00 00       	call   801c44 <env_sleep>
  8001b7:	83 c4 10             	add    $0x10,%esp
		if (cnt == numOfSlaves)
  8001ba:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8001bd:	39 45 e0             	cmp    %eax,-0x20(%ebp)
  8001c0:	75 1d                	jne    8001df <_main+0x1a7>
		{
			panic("%~test sleeplock failed! unexpected number of blocked slaves. Expected = %d, Current = %d", numOfSlaves-1, numOfBlockedProcesses);
  8001c2:	8b 45 84             	mov    -0x7c(%ebp),%eax
  8001c5:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8001c8:	4a                   	dec    %edx
  8001c9:	83 ec 0c             	sub    $0xc,%esp
  8001cc:	50                   	push   %eax
  8001cd:	52                   	push   %edx
  8001ce:	68 a0 20 80 00       	push   $0x8020a0
  8001d3:	6a 37                	push   $0x37
  8001d5:	68 fa 20 80 00       	push   $0x8020fa
  8001da:	e8 3f 03 00 00       	call   80051e <_panic>
		}
		char cmd3[64] = "__GetLockQueueSize__";
  8001df:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  8001e5:	bb e8 21 80 00       	mov    $0x8021e8,%ebx
  8001ea:	ba 15 00 00 00       	mov    $0x15,%edx
  8001ef:	89 c7                	mov    %eax,%edi
  8001f1:	89 de                	mov    %ebx,%esi
  8001f3:	89 d1                	mov    %edx,%ecx
  8001f5:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001f7:	8d 95 19 ff ff ff    	lea    -0xe7(%ebp),%edx
  8001fd:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  800202:	b0 00                	mov    $0x0,%al
  800204:	89 d7                	mov    %edx,%edi
  800206:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(cmd3, (uint32)(&numOfBlockedProcesses));
  800208:	8d 45 84             	lea    -0x7c(%ebp),%eax
  80020b:	83 ec 08             	sub    $0x8,%esp
  80020e:	50                   	push   %eax
  80020f:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  800215:	50                   	push   %eax
  800216:	e8 9d 19 00 00       	call   801bb8 <sys_utilities>
  80021b:	83 c4 10             	add    $0x10,%esp
		cnt++ ;
  80021e:	ff 45 e0             	incl   -0x20(%ebp)
	//Wait until all slaves, except the one inside C.S., are blocked
	int numOfBlockedProcesses = 0;
	char cmd2[64] = "__GetLockQueueSize__";
	sys_utilities(cmd2, (uint32)(&numOfBlockedProcesses));
	int cnt = 0;
	while (numOfBlockedProcesses != numOfSlaves-1)
  800221:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800224:	8d 50 ff             	lea    -0x1(%eax),%edx
  800227:	8b 45 84             	mov    -0x7c(%ebp),%eax
  80022a:	39 c2                	cmp    %eax,%edx
  80022c:	0f 85 78 ff ff ff    	jne    8001aa <_main+0x172>
		cnt++ ;
	}
	//cprintf("\numOfBlockedProcesses = %d\n", numOfBlockedProcesses);

	//signal the slave inside the critical section to leave it
	inctst();
  800232:	e8 89 18 00 00       	call   801ac0 <inctst>

	//Wait until all slave finished
	cnt = 0;
  800237:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	while (gettst() != numOfSlaves +1/*since master already increment it by 1*/)
  80023e:	eb 3a                	jmp    80027a <_main+0x242>
	{
		env_sleep(15000);
  800240:	83 ec 0c             	sub    $0xc,%esp
  800243:	68 98 3a 00 00       	push   $0x3a98
  800248:	e8 f7 19 00 00       	call   801c44 <env_sleep>
  80024d:	83 c4 10             	add    $0x10,%esp
		if (cnt == numOfSlaves)
  800250:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800253:	39 45 e0             	cmp    %eax,-0x20(%ebp)
  800256:	75 1f                	jne    800277 <_main+0x23f>
		{
			panic("%~test sleeplock failed! not all processes finished. Expected %d, Actual %d", numOfSlaves +1, gettst());
  800258:	e8 7d 18 00 00       	call   801ada <gettst>
  80025d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  800260:	42                   	inc    %edx
  800261:	83 ec 0c             	sub    $0xc,%esp
  800264:	50                   	push   %eax
  800265:	52                   	push   %edx
  800266:	68 18 21 80 00       	push   $0x802118
  80026b:	6a 49                	push   $0x49
  80026d:	68 fa 20 80 00       	push   $0x8020fa
  800272:	e8 a7 02 00 00       	call   80051e <_panic>
		}
		cnt++ ;
  800277:	ff 45 e0             	incl   -0x20(%ebp)
	//signal the slave inside the critical section to leave it
	inctst();

	//Wait until all slave finished
	cnt = 0;
	while (gettst() != numOfSlaves +1/*since master already increment it by 1*/)
  80027a:	e8 5b 18 00 00       	call   801ada <gettst>
  80027f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  800282:	42                   	inc    %edx
  800283:	39 d0                	cmp    %edx,%eax
  800285:	75 b9                	jne    800240 <_main+0x208>
			panic("%~test sleeplock failed! not all processes finished. Expected %d, Actual %d", numOfSlaves +1, gettst());
		}
		cnt++ ;
	}

	cprintf_colored(TEXT_light_green, "%~\n\nCongratulations!! Test of Sleep Lock completed successfully!!\n\n");
  800287:	83 ec 08             	sub    $0x8,%esp
  80028a:	68 64 21 80 00       	push   $0x802164
  80028f:	6a 0a                	push   $0xa
  800291:	e8 83 05 00 00       	call   800819 <cprintf_colored>
  800296:	83 c4 10             	add    $0x10,%esp
}
  800299:	90                   	nop
  80029a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80029d:	5b                   	pop    %ebx
  80029e:	5e                   	pop    %esi
  80029f:	5f                   	pop    %edi
  8002a0:	5d                   	pop    %ebp
  8002a1:	c3                   	ret    

008002a2 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002a2:	55                   	push   %ebp
  8002a3:	89 e5                	mov    %esp,%ebp
  8002a5:	57                   	push   %edi
  8002a6:	56                   	push   %esi
  8002a7:	53                   	push   %ebx
  8002a8:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002ae:	e8 05 17 00 00       	call   8019b8 <sys_getenvindex>
  8002b3:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002b6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002b9:	89 d0                	mov    %edx,%eax
  8002bb:	c1 e0 03             	shl    $0x3,%eax
  8002be:	01 d0                	add    %edx,%eax
  8002c0:	c1 e0 05             	shl    $0x5,%eax
  8002c3:	01 d0                	add    %edx,%eax
  8002c5:	c1 e0 04             	shl    $0x4,%eax
  8002c8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002cd:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002d2:	a1 20 30 80 00       	mov    0x803020,%eax
  8002d7:	8a 40 10             	mov    0x10(%eax),%al
  8002da:	84 c0                	test   %al,%al
  8002dc:	74 0d                	je     8002eb <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002de:	a1 20 30 80 00       	mov    0x803020,%eax
  8002e3:	83 c0 10             	add    $0x10,%eax
  8002e6:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002eb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002ef:	7e 0a                	jle    8002fb <libmain+0x59>
		binaryname = argv[0];
  8002f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f4:	8b 00                	mov    (%eax),%eax
  8002f6:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8002fb:	83 ec 08             	sub    $0x8,%esp
  8002fe:	ff 75 0c             	pushl  0xc(%ebp)
  800301:	ff 75 08             	pushl  0x8(%ebp)
  800304:	e8 2f fd ff ff       	call   800038 <_main>
  800309:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80030c:	a1 00 30 80 00       	mov    0x803000,%eax
  800311:	85 c0                	test   %eax,%eax
  800313:	0f 84 d3 01 00 00    	je     8004ec <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800319:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80031f:	bb a3 23 80 00       	mov    $0x8023a3,%ebx
  800324:	ba 0e 00 00 00       	mov    $0xe,%edx
  800329:	89 c7                	mov    %eax,%edi
  80032b:	89 de                	mov    %ebx,%esi
  80032d:	89 d1                	mov    %edx,%ecx
  80032f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800331:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800337:	b9 56 00 00 00       	mov    $0x56,%ecx
  80033c:	b0 00                	mov    $0x0,%al
  80033e:	89 d7                	mov    %edx,%edi
  800340:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800342:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800349:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80034c:	83 ec 08             	sub    $0x8,%esp
  80034f:	50                   	push   %eax
  800350:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800356:	50                   	push   %eax
  800357:	e8 5c 18 00 00       	call   801bb8 <sys_utilities>
  80035c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80035f:	e8 dc 13 00 00       	call   801740 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800364:	83 ec 0c             	sub    $0xc,%esp
  800367:	68 40 22 80 00       	push   $0x802240
  80036c:	e8 7b 04 00 00       	call   8007ec <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800374:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800377:	85 c0                	test   %eax,%eax
  800379:	74 58                	je     8003d3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037b:	e8 56 18 00 00       	call   801bd6 <sys_get_optimal_num_faults>
  800380:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800383:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800389:	bb 07 24 80 00       	mov    $0x802407,%ebx
  80038e:	ba 11 00 00 00       	mov    $0x11,%edx
  800393:	89 c7                	mov    %eax,%edi
  800395:	89 de                	mov    %ebx,%esi
  800397:	89 d1                	mov    %edx,%ecx
  800399:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80039b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80039e:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003a3:	b0 00                	mov    $0x0,%al
  8003a5:	89 d7                	mov    %edx,%edi
  8003a7:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003a9:	83 ec 08             	sub    $0x8,%esp
  8003ac:	ff 75 dc             	pushl  -0x24(%ebp)
  8003af:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003b5:	50                   	push   %eax
  8003b6:	e8 fd 17 00 00       	call   801bb8 <sys_utilities>
  8003bb:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c4:	68 68 22 80 00       	push   $0x802268
  8003c9:	e8 1e 04 00 00       	call   8007ec <cprintf>
  8003ce:	83 c4 10             	add    $0x10,%esp
  8003d1:	eb 59                	jmp    80042c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003d3:	a1 20 30 80 00       	mov    0x803020,%eax
  8003d8:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8003de:	a1 20 30 80 00       	mov    0x803020,%eax
  8003e3:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8003e9:	83 ec 04             	sub    $0x4,%esp
  8003ec:	52                   	push   %edx
  8003ed:	50                   	push   %eax
  8003ee:	68 8c 22 80 00       	push   $0x80228c
  8003f3:	e8 f4 03 00 00       	call   8007ec <cprintf>
  8003f8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003fb:	a1 20 30 80 00       	mov    0x803020,%eax
  800400:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800406:	a1 20 30 80 00       	mov    0x803020,%eax
  80040b:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800411:	a1 20 30 80 00       	mov    0x803020,%eax
  800416:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80041c:	51                   	push   %ecx
  80041d:	52                   	push   %edx
  80041e:	50                   	push   %eax
  80041f:	68 b8 22 80 00       	push   $0x8022b8
  800424:	e8 c3 03 00 00       	call   8007ec <cprintf>
  800429:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80042c:	a1 20 30 80 00       	mov    0x803020,%eax
  800431:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800437:	83 ec 08             	sub    $0x8,%esp
  80043a:	50                   	push   %eax
  80043b:	68 15 23 80 00       	push   $0x802315
  800440:	e8 a7 03 00 00       	call   8007ec <cprintf>
  800445:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800448:	83 ec 0c             	sub    $0xc,%esp
  80044b:	68 2e 23 80 00       	push   $0x80232e
  800450:	e8 97 03 00 00       	call   8007ec <cprintf>
  800455:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800458:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80045f:	eb 28                	jmp    800489 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800461:	a1 20 30 80 00       	mov    0x803020,%eax
  800466:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800469:	81 c2 74 04 00 00    	add    $0x474,%edx
  80046f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800472:	83 ec 04             	sub    $0x4,%esp
  800475:	50                   	push   %eax
  800476:	ff 75 e4             	pushl  -0x1c(%ebp)
  800479:	68 4a 23 80 00       	push   $0x80234a
  80047e:	e8 69 03 00 00       	call   8007ec <cprintf>
  800483:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800486:	ff 45 e4             	incl   -0x1c(%ebp)
  800489:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80048d:	7e d2                	jle    800461 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80048f:	83 ec 0c             	sub    $0xc,%esp
  800492:	68 59 23 80 00       	push   $0x802359
  800497:	e8 50 03 00 00       	call   8007ec <cprintf>
  80049c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80049f:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a4:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004aa:	83 ec 08             	sub    $0x8,%esp
  8004ad:	50                   	push   %eax
  8004ae:	68 60 23 80 00       	push   $0x802360
  8004b3:	e8 34 03 00 00       	call   8007ec <cprintf>
  8004b8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004bb:	a1 20 30 80 00       	mov    0x803020,%eax
  8004c0:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004c6:	83 ec 08             	sub    $0x8,%esp
  8004c9:	50                   	push   %eax
  8004ca:	68 80 23 80 00       	push   $0x802380
  8004cf:	e8 18 03 00 00       	call   8007ec <cprintf>
  8004d4:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004d7:	83 ec 0c             	sub    $0xc,%esp
  8004da:	68 40 22 80 00       	push   $0x802240
  8004df:	e8 08 03 00 00       	call   8007ec <cprintf>
  8004e4:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e7:	e8 6e 12 00 00       	call   80175a <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004ec:	e8 1f 00 00 00       	call   800510 <exit>
}
  8004f1:	90                   	nop
  8004f2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004f5:	5b                   	pop    %ebx
  8004f6:	5e                   	pop    %esi
  8004f7:	5f                   	pop    %edi
  8004f8:	5d                   	pop    %ebp
  8004f9:	c3                   	ret    

008004fa <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004fa:	55                   	push   %ebp
  8004fb:	89 e5                	mov    %esp,%ebp
  8004fd:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800500:	83 ec 0c             	sub    $0xc,%esp
  800503:	6a 00                	push   $0x0
  800505:	e8 7a 14 00 00       	call   801984 <sys_destroy_env>
  80050a:	83 c4 10             	add    $0x10,%esp
}
  80050d:	90                   	nop
  80050e:	c9                   	leave  
  80050f:	c3                   	ret    

00800510 <exit>:

void
exit(void)
{
  800510:	55                   	push   %ebp
  800511:	89 e5                	mov    %esp,%ebp
  800513:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800516:	e8 cf 14 00 00       	call   8019ea <sys_exit_env>
}
  80051b:	90                   	nop
  80051c:	c9                   	leave  
  80051d:	c3                   	ret    

0080051e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80051e:	55                   	push   %ebp
  80051f:	89 e5                	mov    %esp,%ebp
  800521:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800524:	8d 45 10             	lea    0x10(%ebp),%eax
  800527:	83 c0 04             	add    $0x4,%eax
  80052a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80052d:	a1 28 31 80 00       	mov    0x803128,%eax
  800532:	85 c0                	test   %eax,%eax
  800534:	74 16                	je     80054c <_panic+0x2e>
		cprintf("%s: ", argv0);
  800536:	a1 28 31 80 00       	mov    0x803128,%eax
  80053b:	83 ec 08             	sub    $0x8,%esp
  80053e:	50                   	push   %eax
  80053f:	68 6c 24 80 00       	push   $0x80246c
  800544:	e8 a3 02 00 00       	call   8007ec <cprintf>
  800549:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80054c:	a1 04 30 80 00       	mov    0x803004,%eax
  800551:	83 ec 0c             	sub    $0xc,%esp
  800554:	ff 75 0c             	pushl  0xc(%ebp)
  800557:	ff 75 08             	pushl  0x8(%ebp)
  80055a:	50                   	push   %eax
  80055b:	68 74 24 80 00       	push   $0x802474
  800560:	6a 74                	push   $0x74
  800562:	e8 b2 02 00 00       	call   800819 <cprintf_colored>
  800567:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80056a:	8b 45 10             	mov    0x10(%ebp),%eax
  80056d:	83 ec 08             	sub    $0x8,%esp
  800570:	ff 75 f4             	pushl  -0xc(%ebp)
  800573:	50                   	push   %eax
  800574:	e8 04 02 00 00       	call   80077d <vcprintf>
  800579:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80057c:	83 ec 08             	sub    $0x8,%esp
  80057f:	6a 00                	push   $0x0
  800581:	68 9c 24 80 00       	push   $0x80249c
  800586:	e8 f2 01 00 00       	call   80077d <vcprintf>
  80058b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80058e:	e8 7d ff ff ff       	call   800510 <exit>

	// should not return here
	while (1) ;
  800593:	eb fe                	jmp    800593 <_panic+0x75>

00800595 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800595:	55                   	push   %ebp
  800596:	89 e5                	mov    %esp,%ebp
  800598:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80059b:	a1 20 30 80 00       	mov    0x803020,%eax
  8005a0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a9:	39 c2                	cmp    %eax,%edx
  8005ab:	74 14                	je     8005c1 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005ad:	83 ec 04             	sub    $0x4,%esp
  8005b0:	68 a0 24 80 00       	push   $0x8024a0
  8005b5:	6a 26                	push   $0x26
  8005b7:	68 ec 24 80 00       	push   $0x8024ec
  8005bc:	e8 5d ff ff ff       	call   80051e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005c1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005c8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005cf:	e9 c5 00 00 00       	jmp    800699 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005d7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005de:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e1:	01 d0                	add    %edx,%eax
  8005e3:	8b 00                	mov    (%eax),%eax
  8005e5:	85 c0                	test   %eax,%eax
  8005e7:	75 08                	jne    8005f1 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8005e9:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005ec:	e9 a5 00 00 00       	jmp    800696 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005f1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005f8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005ff:	eb 69                	jmp    80066a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800601:	a1 20 30 80 00       	mov    0x803020,%eax
  800606:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80060c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80060f:	89 d0                	mov    %edx,%eax
  800611:	01 c0                	add    %eax,%eax
  800613:	01 d0                	add    %edx,%eax
  800615:	c1 e0 03             	shl    $0x3,%eax
  800618:	01 c8                	add    %ecx,%eax
  80061a:	8a 40 04             	mov    0x4(%eax),%al
  80061d:	84 c0                	test   %al,%al
  80061f:	75 46                	jne    800667 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800621:	a1 20 30 80 00       	mov    0x803020,%eax
  800626:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80062c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80062f:	89 d0                	mov    %edx,%eax
  800631:	01 c0                	add    %eax,%eax
  800633:	01 d0                	add    %edx,%eax
  800635:	c1 e0 03             	shl    $0x3,%eax
  800638:	01 c8                	add    %ecx,%eax
  80063a:	8b 00                	mov    (%eax),%eax
  80063c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80063f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800642:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800647:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800649:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80064c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800653:	8b 45 08             	mov    0x8(%ebp),%eax
  800656:	01 c8                	add    %ecx,%eax
  800658:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80065a:	39 c2                	cmp    %eax,%edx
  80065c:	75 09                	jne    800667 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80065e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800665:	eb 15                	jmp    80067c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800667:	ff 45 e8             	incl   -0x18(%ebp)
  80066a:	a1 20 30 80 00       	mov    0x803020,%eax
  80066f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800675:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800678:	39 c2                	cmp    %eax,%edx
  80067a:	77 85                	ja     800601 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80067c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800680:	75 14                	jne    800696 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800682:	83 ec 04             	sub    $0x4,%esp
  800685:	68 f8 24 80 00       	push   $0x8024f8
  80068a:	6a 3a                	push   $0x3a
  80068c:	68 ec 24 80 00       	push   $0x8024ec
  800691:	e8 88 fe ff ff       	call   80051e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800696:	ff 45 f0             	incl   -0x10(%ebp)
  800699:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80069c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80069f:	0f 8c 2f ff ff ff    	jl     8005d4 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006a5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006ac:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006b3:	eb 26                	jmp    8006db <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006b5:	a1 20 30 80 00       	mov    0x803020,%eax
  8006ba:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006c0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006c3:	89 d0                	mov    %edx,%eax
  8006c5:	01 c0                	add    %eax,%eax
  8006c7:	01 d0                	add    %edx,%eax
  8006c9:	c1 e0 03             	shl    $0x3,%eax
  8006cc:	01 c8                	add    %ecx,%eax
  8006ce:	8a 40 04             	mov    0x4(%eax),%al
  8006d1:	3c 01                	cmp    $0x1,%al
  8006d3:	75 03                	jne    8006d8 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006d5:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006d8:	ff 45 e0             	incl   -0x20(%ebp)
  8006db:	a1 20 30 80 00       	mov    0x803020,%eax
  8006e0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8006e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006e9:	39 c2                	cmp    %eax,%edx
  8006eb:	77 c8                	ja     8006b5 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006f0:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006f3:	74 14                	je     800709 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006f5:	83 ec 04             	sub    $0x4,%esp
  8006f8:	68 4c 25 80 00       	push   $0x80254c
  8006fd:	6a 44                	push   $0x44
  8006ff:	68 ec 24 80 00       	push   $0x8024ec
  800704:	e8 15 fe ff ff       	call   80051e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800709:	90                   	nop
  80070a:	c9                   	leave  
  80070b:	c3                   	ret    

0080070c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80070c:	55                   	push   %ebp
  80070d:	89 e5                	mov    %esp,%ebp
  80070f:	53                   	push   %ebx
  800710:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800713:	8b 45 0c             	mov    0xc(%ebp),%eax
  800716:	8b 00                	mov    (%eax),%eax
  800718:	8d 48 01             	lea    0x1(%eax),%ecx
  80071b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80071e:	89 0a                	mov    %ecx,(%edx)
  800720:	8b 55 08             	mov    0x8(%ebp),%edx
  800723:	88 d1                	mov    %dl,%cl
  800725:	8b 55 0c             	mov    0xc(%ebp),%edx
  800728:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80072c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80072f:	8b 00                	mov    (%eax),%eax
  800731:	3d ff 00 00 00       	cmp    $0xff,%eax
  800736:	75 30                	jne    800768 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800738:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80073e:	a0 40 30 80 00       	mov    0x803040,%al
  800743:	0f b6 c0             	movzbl %al,%eax
  800746:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800749:	8b 09                	mov    (%ecx),%ecx
  80074b:	89 cb                	mov    %ecx,%ebx
  80074d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800750:	83 c1 08             	add    $0x8,%ecx
  800753:	52                   	push   %edx
  800754:	50                   	push   %eax
  800755:	53                   	push   %ebx
  800756:	51                   	push   %ecx
  800757:	e8 a0 0f 00 00       	call   8016fc <sys_cputs>
  80075c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80075f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800762:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800768:	8b 45 0c             	mov    0xc(%ebp),%eax
  80076b:	8b 40 04             	mov    0x4(%eax),%eax
  80076e:	8d 50 01             	lea    0x1(%eax),%edx
  800771:	8b 45 0c             	mov    0xc(%ebp),%eax
  800774:	89 50 04             	mov    %edx,0x4(%eax)
}
  800777:	90                   	nop
  800778:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80077b:	c9                   	leave  
  80077c:	c3                   	ret    

0080077d <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80077d:	55                   	push   %ebp
  80077e:	89 e5                	mov    %esp,%ebp
  800780:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800786:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80078d:	00 00 00 
	b.cnt = 0;
  800790:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800797:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80079a:	ff 75 0c             	pushl  0xc(%ebp)
  80079d:	ff 75 08             	pushl  0x8(%ebp)
  8007a0:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007a6:	50                   	push   %eax
  8007a7:	68 0c 07 80 00       	push   $0x80070c
  8007ac:	e8 5a 02 00 00       	call   800a0b <vprintfmt>
  8007b1:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007b4:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8007ba:	a0 40 30 80 00       	mov    0x803040,%al
  8007bf:	0f b6 c0             	movzbl %al,%eax
  8007c2:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007c8:	52                   	push   %edx
  8007c9:	50                   	push   %eax
  8007ca:	51                   	push   %ecx
  8007cb:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007d1:	83 c0 08             	add    $0x8,%eax
  8007d4:	50                   	push   %eax
  8007d5:	e8 22 0f 00 00       	call   8016fc <sys_cputs>
  8007da:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007dd:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8007e4:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007ea:	c9                   	leave  
  8007eb:	c3                   	ret    

008007ec <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007ec:	55                   	push   %ebp
  8007ed:	89 e5                	mov    %esp,%ebp
  8007ef:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007f2:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8007f9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800802:	83 ec 08             	sub    $0x8,%esp
  800805:	ff 75 f4             	pushl  -0xc(%ebp)
  800808:	50                   	push   %eax
  800809:	e8 6f ff ff ff       	call   80077d <vcprintf>
  80080e:	83 c4 10             	add    $0x10,%esp
  800811:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800814:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800817:	c9                   	leave  
  800818:	c3                   	ret    

00800819 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800819:	55                   	push   %ebp
  80081a:	89 e5                	mov    %esp,%ebp
  80081c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80081f:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800826:	8b 45 08             	mov    0x8(%ebp),%eax
  800829:	c1 e0 08             	shl    $0x8,%eax
  80082c:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800831:	8d 45 0c             	lea    0xc(%ebp),%eax
  800834:	83 c0 04             	add    $0x4,%eax
  800837:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80083a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80083d:	83 ec 08             	sub    $0x8,%esp
  800840:	ff 75 f4             	pushl  -0xc(%ebp)
  800843:	50                   	push   %eax
  800844:	e8 34 ff ff ff       	call   80077d <vcprintf>
  800849:	83 c4 10             	add    $0x10,%esp
  80084c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80084f:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800856:	07 00 00 

	return cnt;
  800859:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80085c:	c9                   	leave  
  80085d:	c3                   	ret    

0080085e <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80085e:	55                   	push   %ebp
  80085f:	89 e5                	mov    %esp,%ebp
  800861:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800864:	e8 d7 0e 00 00       	call   801740 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800869:	8d 45 0c             	lea    0xc(%ebp),%eax
  80086c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80086f:	8b 45 08             	mov    0x8(%ebp),%eax
  800872:	83 ec 08             	sub    $0x8,%esp
  800875:	ff 75 f4             	pushl  -0xc(%ebp)
  800878:	50                   	push   %eax
  800879:	e8 ff fe ff ff       	call   80077d <vcprintf>
  80087e:	83 c4 10             	add    $0x10,%esp
  800881:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800884:	e8 d1 0e 00 00       	call   80175a <sys_unlock_cons>
	return cnt;
  800889:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80088c:	c9                   	leave  
  80088d:	c3                   	ret    

0080088e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80088e:	55                   	push   %ebp
  80088f:	89 e5                	mov    %esp,%ebp
  800891:	53                   	push   %ebx
  800892:	83 ec 14             	sub    $0x14,%esp
  800895:	8b 45 10             	mov    0x10(%ebp),%eax
  800898:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80089b:	8b 45 14             	mov    0x14(%ebp),%eax
  80089e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008a1:	8b 45 18             	mov    0x18(%ebp),%eax
  8008a4:	ba 00 00 00 00       	mov    $0x0,%edx
  8008a9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008ac:	77 55                	ja     800903 <printnum+0x75>
  8008ae:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008b1:	72 05                	jb     8008b8 <printnum+0x2a>
  8008b3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008b6:	77 4b                	ja     800903 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008b8:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008bb:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008be:	8b 45 18             	mov    0x18(%ebp),%eax
  8008c1:	ba 00 00 00 00       	mov    $0x0,%edx
  8008c6:	52                   	push   %edx
  8008c7:	50                   	push   %eax
  8008c8:	ff 75 f4             	pushl  -0xc(%ebp)
  8008cb:	ff 75 f0             	pushl  -0x10(%ebp)
  8008ce:	e8 31 14 00 00       	call   801d04 <__udivdi3>
  8008d3:	83 c4 10             	add    $0x10,%esp
  8008d6:	83 ec 04             	sub    $0x4,%esp
  8008d9:	ff 75 20             	pushl  0x20(%ebp)
  8008dc:	53                   	push   %ebx
  8008dd:	ff 75 18             	pushl  0x18(%ebp)
  8008e0:	52                   	push   %edx
  8008e1:	50                   	push   %eax
  8008e2:	ff 75 0c             	pushl  0xc(%ebp)
  8008e5:	ff 75 08             	pushl  0x8(%ebp)
  8008e8:	e8 a1 ff ff ff       	call   80088e <printnum>
  8008ed:	83 c4 20             	add    $0x20,%esp
  8008f0:	eb 1a                	jmp    80090c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008f2:	83 ec 08             	sub    $0x8,%esp
  8008f5:	ff 75 0c             	pushl  0xc(%ebp)
  8008f8:	ff 75 20             	pushl  0x20(%ebp)
  8008fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8008fe:	ff d0                	call   *%eax
  800900:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800903:	ff 4d 1c             	decl   0x1c(%ebp)
  800906:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80090a:	7f e6                	jg     8008f2 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80090c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80090f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800914:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800917:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80091a:	53                   	push   %ebx
  80091b:	51                   	push   %ecx
  80091c:	52                   	push   %edx
  80091d:	50                   	push   %eax
  80091e:	e8 f1 14 00 00       	call   801e14 <__umoddi3>
  800923:	83 c4 10             	add    $0x10,%esp
  800926:	05 b4 27 80 00       	add    $0x8027b4,%eax
  80092b:	8a 00                	mov    (%eax),%al
  80092d:	0f be c0             	movsbl %al,%eax
  800930:	83 ec 08             	sub    $0x8,%esp
  800933:	ff 75 0c             	pushl  0xc(%ebp)
  800936:	50                   	push   %eax
  800937:	8b 45 08             	mov    0x8(%ebp),%eax
  80093a:	ff d0                	call   *%eax
  80093c:	83 c4 10             	add    $0x10,%esp
}
  80093f:	90                   	nop
  800940:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800943:	c9                   	leave  
  800944:	c3                   	ret    

00800945 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800945:	55                   	push   %ebp
  800946:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800948:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80094c:	7e 1c                	jle    80096a <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80094e:	8b 45 08             	mov    0x8(%ebp),%eax
  800951:	8b 00                	mov    (%eax),%eax
  800953:	8d 50 08             	lea    0x8(%eax),%edx
  800956:	8b 45 08             	mov    0x8(%ebp),%eax
  800959:	89 10                	mov    %edx,(%eax)
  80095b:	8b 45 08             	mov    0x8(%ebp),%eax
  80095e:	8b 00                	mov    (%eax),%eax
  800960:	83 e8 08             	sub    $0x8,%eax
  800963:	8b 50 04             	mov    0x4(%eax),%edx
  800966:	8b 00                	mov    (%eax),%eax
  800968:	eb 40                	jmp    8009aa <getuint+0x65>
	else if (lflag)
  80096a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80096e:	74 1e                	je     80098e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800970:	8b 45 08             	mov    0x8(%ebp),%eax
  800973:	8b 00                	mov    (%eax),%eax
  800975:	8d 50 04             	lea    0x4(%eax),%edx
  800978:	8b 45 08             	mov    0x8(%ebp),%eax
  80097b:	89 10                	mov    %edx,(%eax)
  80097d:	8b 45 08             	mov    0x8(%ebp),%eax
  800980:	8b 00                	mov    (%eax),%eax
  800982:	83 e8 04             	sub    $0x4,%eax
  800985:	8b 00                	mov    (%eax),%eax
  800987:	ba 00 00 00 00       	mov    $0x0,%edx
  80098c:	eb 1c                	jmp    8009aa <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80098e:	8b 45 08             	mov    0x8(%ebp),%eax
  800991:	8b 00                	mov    (%eax),%eax
  800993:	8d 50 04             	lea    0x4(%eax),%edx
  800996:	8b 45 08             	mov    0x8(%ebp),%eax
  800999:	89 10                	mov    %edx,(%eax)
  80099b:	8b 45 08             	mov    0x8(%ebp),%eax
  80099e:	8b 00                	mov    (%eax),%eax
  8009a0:	83 e8 04             	sub    $0x4,%eax
  8009a3:	8b 00                	mov    (%eax),%eax
  8009a5:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009aa:	5d                   	pop    %ebp
  8009ab:	c3                   	ret    

008009ac <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009ac:	55                   	push   %ebp
  8009ad:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009af:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009b3:	7e 1c                	jle    8009d1 <getint+0x25>
		return va_arg(*ap, long long);
  8009b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b8:	8b 00                	mov    (%eax),%eax
  8009ba:	8d 50 08             	lea    0x8(%eax),%edx
  8009bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c0:	89 10                	mov    %edx,(%eax)
  8009c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c5:	8b 00                	mov    (%eax),%eax
  8009c7:	83 e8 08             	sub    $0x8,%eax
  8009ca:	8b 50 04             	mov    0x4(%eax),%edx
  8009cd:	8b 00                	mov    (%eax),%eax
  8009cf:	eb 38                	jmp    800a09 <getint+0x5d>
	else if (lflag)
  8009d1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009d5:	74 1a                	je     8009f1 <getint+0x45>
		return va_arg(*ap, long);
  8009d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009da:	8b 00                	mov    (%eax),%eax
  8009dc:	8d 50 04             	lea    0x4(%eax),%edx
  8009df:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e2:	89 10                	mov    %edx,(%eax)
  8009e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e7:	8b 00                	mov    (%eax),%eax
  8009e9:	83 e8 04             	sub    $0x4,%eax
  8009ec:	8b 00                	mov    (%eax),%eax
  8009ee:	99                   	cltd   
  8009ef:	eb 18                	jmp    800a09 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f4:	8b 00                	mov    (%eax),%eax
  8009f6:	8d 50 04             	lea    0x4(%eax),%edx
  8009f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fc:	89 10                	mov    %edx,(%eax)
  8009fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800a01:	8b 00                	mov    (%eax),%eax
  800a03:	83 e8 04             	sub    $0x4,%eax
  800a06:	8b 00                	mov    (%eax),%eax
  800a08:	99                   	cltd   
}
  800a09:	5d                   	pop    %ebp
  800a0a:	c3                   	ret    

00800a0b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a0b:	55                   	push   %ebp
  800a0c:	89 e5                	mov    %esp,%ebp
  800a0e:	56                   	push   %esi
  800a0f:	53                   	push   %ebx
  800a10:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a13:	eb 17                	jmp    800a2c <vprintfmt+0x21>
			if (ch == '\0')
  800a15:	85 db                	test   %ebx,%ebx
  800a17:	0f 84 c1 03 00 00    	je     800dde <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a1d:	83 ec 08             	sub    $0x8,%esp
  800a20:	ff 75 0c             	pushl  0xc(%ebp)
  800a23:	53                   	push   %ebx
  800a24:	8b 45 08             	mov    0x8(%ebp),%eax
  800a27:	ff d0                	call   *%eax
  800a29:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a2c:	8b 45 10             	mov    0x10(%ebp),%eax
  800a2f:	8d 50 01             	lea    0x1(%eax),%edx
  800a32:	89 55 10             	mov    %edx,0x10(%ebp)
  800a35:	8a 00                	mov    (%eax),%al
  800a37:	0f b6 d8             	movzbl %al,%ebx
  800a3a:	83 fb 25             	cmp    $0x25,%ebx
  800a3d:	75 d6                	jne    800a15 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a3f:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a43:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a4a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a51:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a58:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a5f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a62:	8d 50 01             	lea    0x1(%eax),%edx
  800a65:	89 55 10             	mov    %edx,0x10(%ebp)
  800a68:	8a 00                	mov    (%eax),%al
  800a6a:	0f b6 d8             	movzbl %al,%ebx
  800a6d:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a70:	83 f8 5b             	cmp    $0x5b,%eax
  800a73:	0f 87 3d 03 00 00    	ja     800db6 <vprintfmt+0x3ab>
  800a79:	8b 04 85 d8 27 80 00 	mov    0x8027d8(,%eax,4),%eax
  800a80:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a82:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a86:	eb d7                	jmp    800a5f <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a88:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a8c:	eb d1                	jmp    800a5f <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a8e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a95:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a98:	89 d0                	mov    %edx,%eax
  800a9a:	c1 e0 02             	shl    $0x2,%eax
  800a9d:	01 d0                	add    %edx,%eax
  800a9f:	01 c0                	add    %eax,%eax
  800aa1:	01 d8                	add    %ebx,%eax
  800aa3:	83 e8 30             	sub    $0x30,%eax
  800aa6:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800aa9:	8b 45 10             	mov    0x10(%ebp),%eax
  800aac:	8a 00                	mov    (%eax),%al
  800aae:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800ab1:	83 fb 2f             	cmp    $0x2f,%ebx
  800ab4:	7e 3e                	jle    800af4 <vprintfmt+0xe9>
  800ab6:	83 fb 39             	cmp    $0x39,%ebx
  800ab9:	7f 39                	jg     800af4 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800abb:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800abe:	eb d5                	jmp    800a95 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800ac0:	8b 45 14             	mov    0x14(%ebp),%eax
  800ac3:	83 c0 04             	add    $0x4,%eax
  800ac6:	89 45 14             	mov    %eax,0x14(%ebp)
  800ac9:	8b 45 14             	mov    0x14(%ebp),%eax
  800acc:	83 e8 04             	sub    $0x4,%eax
  800acf:	8b 00                	mov    (%eax),%eax
  800ad1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800ad4:	eb 1f                	jmp    800af5 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800ad6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ada:	79 83                	jns    800a5f <vprintfmt+0x54>
				width = 0;
  800adc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800ae3:	e9 77 ff ff ff       	jmp    800a5f <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800ae8:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800aef:	e9 6b ff ff ff       	jmp    800a5f <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800af4:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800af5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800af9:	0f 89 60 ff ff ff    	jns    800a5f <vprintfmt+0x54>
				width = precision, precision = -1;
  800aff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b02:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b05:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b0c:	e9 4e ff ff ff       	jmp    800a5f <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b11:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b14:	e9 46 ff ff ff       	jmp    800a5f <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b19:	8b 45 14             	mov    0x14(%ebp),%eax
  800b1c:	83 c0 04             	add    $0x4,%eax
  800b1f:	89 45 14             	mov    %eax,0x14(%ebp)
  800b22:	8b 45 14             	mov    0x14(%ebp),%eax
  800b25:	83 e8 04             	sub    $0x4,%eax
  800b28:	8b 00                	mov    (%eax),%eax
  800b2a:	83 ec 08             	sub    $0x8,%esp
  800b2d:	ff 75 0c             	pushl  0xc(%ebp)
  800b30:	50                   	push   %eax
  800b31:	8b 45 08             	mov    0x8(%ebp),%eax
  800b34:	ff d0                	call   *%eax
  800b36:	83 c4 10             	add    $0x10,%esp
			break;
  800b39:	e9 9b 02 00 00       	jmp    800dd9 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b41:	83 c0 04             	add    $0x4,%eax
  800b44:	89 45 14             	mov    %eax,0x14(%ebp)
  800b47:	8b 45 14             	mov    0x14(%ebp),%eax
  800b4a:	83 e8 04             	sub    $0x4,%eax
  800b4d:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b4f:	85 db                	test   %ebx,%ebx
  800b51:	79 02                	jns    800b55 <vprintfmt+0x14a>
				err = -err;
  800b53:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b55:	83 fb 64             	cmp    $0x64,%ebx
  800b58:	7f 0b                	jg     800b65 <vprintfmt+0x15a>
  800b5a:	8b 34 9d 20 26 80 00 	mov    0x802620(,%ebx,4),%esi
  800b61:	85 f6                	test   %esi,%esi
  800b63:	75 19                	jne    800b7e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b65:	53                   	push   %ebx
  800b66:	68 c5 27 80 00       	push   $0x8027c5
  800b6b:	ff 75 0c             	pushl  0xc(%ebp)
  800b6e:	ff 75 08             	pushl  0x8(%ebp)
  800b71:	e8 70 02 00 00       	call   800de6 <printfmt>
  800b76:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b79:	e9 5b 02 00 00       	jmp    800dd9 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b7e:	56                   	push   %esi
  800b7f:	68 ce 27 80 00       	push   $0x8027ce
  800b84:	ff 75 0c             	pushl  0xc(%ebp)
  800b87:	ff 75 08             	pushl  0x8(%ebp)
  800b8a:	e8 57 02 00 00       	call   800de6 <printfmt>
  800b8f:	83 c4 10             	add    $0x10,%esp
			break;
  800b92:	e9 42 02 00 00       	jmp    800dd9 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b97:	8b 45 14             	mov    0x14(%ebp),%eax
  800b9a:	83 c0 04             	add    $0x4,%eax
  800b9d:	89 45 14             	mov    %eax,0x14(%ebp)
  800ba0:	8b 45 14             	mov    0x14(%ebp),%eax
  800ba3:	83 e8 04             	sub    $0x4,%eax
  800ba6:	8b 30                	mov    (%eax),%esi
  800ba8:	85 f6                	test   %esi,%esi
  800baa:	75 05                	jne    800bb1 <vprintfmt+0x1a6>
				p = "(null)";
  800bac:	be d1 27 80 00       	mov    $0x8027d1,%esi
			if (width > 0 && padc != '-')
  800bb1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bb5:	7e 6d                	jle    800c24 <vprintfmt+0x219>
  800bb7:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800bbb:	74 67                	je     800c24 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800bbd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bc0:	83 ec 08             	sub    $0x8,%esp
  800bc3:	50                   	push   %eax
  800bc4:	56                   	push   %esi
  800bc5:	e8 1e 03 00 00       	call   800ee8 <strnlen>
  800bca:	83 c4 10             	add    $0x10,%esp
  800bcd:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800bd0:	eb 16                	jmp    800be8 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bd2:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bd6:	83 ec 08             	sub    $0x8,%esp
  800bd9:	ff 75 0c             	pushl  0xc(%ebp)
  800bdc:	50                   	push   %eax
  800bdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800be0:	ff d0                	call   *%eax
  800be2:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800be5:	ff 4d e4             	decl   -0x1c(%ebp)
  800be8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bec:	7f e4                	jg     800bd2 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bee:	eb 34                	jmp    800c24 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800bf0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800bf4:	74 1c                	je     800c12 <vprintfmt+0x207>
  800bf6:	83 fb 1f             	cmp    $0x1f,%ebx
  800bf9:	7e 05                	jle    800c00 <vprintfmt+0x1f5>
  800bfb:	83 fb 7e             	cmp    $0x7e,%ebx
  800bfe:	7e 12                	jle    800c12 <vprintfmt+0x207>
					putch('?', putdat);
  800c00:	83 ec 08             	sub    $0x8,%esp
  800c03:	ff 75 0c             	pushl  0xc(%ebp)
  800c06:	6a 3f                	push   $0x3f
  800c08:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0b:	ff d0                	call   *%eax
  800c0d:	83 c4 10             	add    $0x10,%esp
  800c10:	eb 0f                	jmp    800c21 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c12:	83 ec 08             	sub    $0x8,%esp
  800c15:	ff 75 0c             	pushl  0xc(%ebp)
  800c18:	53                   	push   %ebx
  800c19:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1c:	ff d0                	call   *%eax
  800c1e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c21:	ff 4d e4             	decl   -0x1c(%ebp)
  800c24:	89 f0                	mov    %esi,%eax
  800c26:	8d 70 01             	lea    0x1(%eax),%esi
  800c29:	8a 00                	mov    (%eax),%al
  800c2b:	0f be d8             	movsbl %al,%ebx
  800c2e:	85 db                	test   %ebx,%ebx
  800c30:	74 24                	je     800c56 <vprintfmt+0x24b>
  800c32:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c36:	78 b8                	js     800bf0 <vprintfmt+0x1e5>
  800c38:	ff 4d e0             	decl   -0x20(%ebp)
  800c3b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c3f:	79 af                	jns    800bf0 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c41:	eb 13                	jmp    800c56 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c43:	83 ec 08             	sub    $0x8,%esp
  800c46:	ff 75 0c             	pushl  0xc(%ebp)
  800c49:	6a 20                	push   $0x20
  800c4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4e:	ff d0                	call   *%eax
  800c50:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c53:	ff 4d e4             	decl   -0x1c(%ebp)
  800c56:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c5a:	7f e7                	jg     800c43 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c5c:	e9 78 01 00 00       	jmp    800dd9 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c61:	83 ec 08             	sub    $0x8,%esp
  800c64:	ff 75 e8             	pushl  -0x18(%ebp)
  800c67:	8d 45 14             	lea    0x14(%ebp),%eax
  800c6a:	50                   	push   %eax
  800c6b:	e8 3c fd ff ff       	call   8009ac <getint>
  800c70:	83 c4 10             	add    $0x10,%esp
  800c73:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c76:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c7c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c7f:	85 d2                	test   %edx,%edx
  800c81:	79 23                	jns    800ca6 <vprintfmt+0x29b>
				putch('-', putdat);
  800c83:	83 ec 08             	sub    $0x8,%esp
  800c86:	ff 75 0c             	pushl  0xc(%ebp)
  800c89:	6a 2d                	push   $0x2d
  800c8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8e:	ff d0                	call   *%eax
  800c90:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c96:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c99:	f7 d8                	neg    %eax
  800c9b:	83 d2 00             	adc    $0x0,%edx
  800c9e:	f7 da                	neg    %edx
  800ca0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ca3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ca6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cad:	e9 bc 00 00 00       	jmp    800d6e <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800cb2:	83 ec 08             	sub    $0x8,%esp
  800cb5:	ff 75 e8             	pushl  -0x18(%ebp)
  800cb8:	8d 45 14             	lea    0x14(%ebp),%eax
  800cbb:	50                   	push   %eax
  800cbc:	e8 84 fc ff ff       	call   800945 <getuint>
  800cc1:	83 c4 10             	add    $0x10,%esp
  800cc4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cc7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800cca:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cd1:	e9 98 00 00 00       	jmp    800d6e <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cd6:	83 ec 08             	sub    $0x8,%esp
  800cd9:	ff 75 0c             	pushl  0xc(%ebp)
  800cdc:	6a 58                	push   $0x58
  800cde:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce1:	ff d0                	call   *%eax
  800ce3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ce6:	83 ec 08             	sub    $0x8,%esp
  800ce9:	ff 75 0c             	pushl  0xc(%ebp)
  800cec:	6a 58                	push   $0x58
  800cee:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf1:	ff d0                	call   *%eax
  800cf3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cf6:	83 ec 08             	sub    $0x8,%esp
  800cf9:	ff 75 0c             	pushl  0xc(%ebp)
  800cfc:	6a 58                	push   $0x58
  800cfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800d01:	ff d0                	call   *%eax
  800d03:	83 c4 10             	add    $0x10,%esp
			break;
  800d06:	e9 ce 00 00 00       	jmp    800dd9 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d0b:	83 ec 08             	sub    $0x8,%esp
  800d0e:	ff 75 0c             	pushl  0xc(%ebp)
  800d11:	6a 30                	push   $0x30
  800d13:	8b 45 08             	mov    0x8(%ebp),%eax
  800d16:	ff d0                	call   *%eax
  800d18:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d1b:	83 ec 08             	sub    $0x8,%esp
  800d1e:	ff 75 0c             	pushl  0xc(%ebp)
  800d21:	6a 78                	push   $0x78
  800d23:	8b 45 08             	mov    0x8(%ebp),%eax
  800d26:	ff d0                	call   *%eax
  800d28:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d2b:	8b 45 14             	mov    0x14(%ebp),%eax
  800d2e:	83 c0 04             	add    $0x4,%eax
  800d31:	89 45 14             	mov    %eax,0x14(%ebp)
  800d34:	8b 45 14             	mov    0x14(%ebp),%eax
  800d37:	83 e8 04             	sub    $0x4,%eax
  800d3a:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d3c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d3f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d46:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d4d:	eb 1f                	jmp    800d6e <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d4f:	83 ec 08             	sub    $0x8,%esp
  800d52:	ff 75 e8             	pushl  -0x18(%ebp)
  800d55:	8d 45 14             	lea    0x14(%ebp),%eax
  800d58:	50                   	push   %eax
  800d59:	e8 e7 fb ff ff       	call   800945 <getuint>
  800d5e:	83 c4 10             	add    $0x10,%esp
  800d61:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d64:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d67:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d6e:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d72:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d75:	83 ec 04             	sub    $0x4,%esp
  800d78:	52                   	push   %edx
  800d79:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d7c:	50                   	push   %eax
  800d7d:	ff 75 f4             	pushl  -0xc(%ebp)
  800d80:	ff 75 f0             	pushl  -0x10(%ebp)
  800d83:	ff 75 0c             	pushl  0xc(%ebp)
  800d86:	ff 75 08             	pushl  0x8(%ebp)
  800d89:	e8 00 fb ff ff       	call   80088e <printnum>
  800d8e:	83 c4 20             	add    $0x20,%esp
			break;
  800d91:	eb 46                	jmp    800dd9 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d93:	83 ec 08             	sub    $0x8,%esp
  800d96:	ff 75 0c             	pushl  0xc(%ebp)
  800d99:	53                   	push   %ebx
  800d9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9d:	ff d0                	call   *%eax
  800d9f:	83 c4 10             	add    $0x10,%esp
			break;
  800da2:	eb 35                	jmp    800dd9 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800da4:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800dab:	eb 2c                	jmp    800dd9 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800dad:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800db4:	eb 23                	jmp    800dd9 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800db6:	83 ec 08             	sub    $0x8,%esp
  800db9:	ff 75 0c             	pushl  0xc(%ebp)
  800dbc:	6a 25                	push   $0x25
  800dbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc1:	ff d0                	call   *%eax
  800dc3:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800dc6:	ff 4d 10             	decl   0x10(%ebp)
  800dc9:	eb 03                	jmp    800dce <vprintfmt+0x3c3>
  800dcb:	ff 4d 10             	decl   0x10(%ebp)
  800dce:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd1:	48                   	dec    %eax
  800dd2:	8a 00                	mov    (%eax),%al
  800dd4:	3c 25                	cmp    $0x25,%al
  800dd6:	75 f3                	jne    800dcb <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800dd8:	90                   	nop
		}
	}
  800dd9:	e9 35 fc ff ff       	jmp    800a13 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800dde:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ddf:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800de2:	5b                   	pop    %ebx
  800de3:	5e                   	pop    %esi
  800de4:	5d                   	pop    %ebp
  800de5:	c3                   	ret    

00800de6 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800de6:	55                   	push   %ebp
  800de7:	89 e5                	mov    %esp,%ebp
  800de9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800dec:	8d 45 10             	lea    0x10(%ebp),%eax
  800def:	83 c0 04             	add    $0x4,%eax
  800df2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800df5:	8b 45 10             	mov    0x10(%ebp),%eax
  800df8:	ff 75 f4             	pushl  -0xc(%ebp)
  800dfb:	50                   	push   %eax
  800dfc:	ff 75 0c             	pushl  0xc(%ebp)
  800dff:	ff 75 08             	pushl  0x8(%ebp)
  800e02:	e8 04 fc ff ff       	call   800a0b <vprintfmt>
  800e07:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e0a:	90                   	nop
  800e0b:	c9                   	leave  
  800e0c:	c3                   	ret    

00800e0d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e0d:	55                   	push   %ebp
  800e0e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e10:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e13:	8b 40 08             	mov    0x8(%eax),%eax
  800e16:	8d 50 01             	lea    0x1(%eax),%edx
  800e19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e22:	8b 10                	mov    (%eax),%edx
  800e24:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e27:	8b 40 04             	mov    0x4(%eax),%eax
  800e2a:	39 c2                	cmp    %eax,%edx
  800e2c:	73 12                	jae    800e40 <sprintputch+0x33>
		*b->buf++ = ch;
  800e2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e31:	8b 00                	mov    (%eax),%eax
  800e33:	8d 48 01             	lea    0x1(%eax),%ecx
  800e36:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e39:	89 0a                	mov    %ecx,(%edx)
  800e3b:	8b 55 08             	mov    0x8(%ebp),%edx
  800e3e:	88 10                	mov    %dl,(%eax)
}
  800e40:	90                   	nop
  800e41:	5d                   	pop    %ebp
  800e42:	c3                   	ret    

00800e43 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e43:	55                   	push   %ebp
  800e44:	89 e5                	mov    %esp,%ebp
  800e46:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e49:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e52:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e55:	8b 45 08             	mov    0x8(%ebp),%eax
  800e58:	01 d0                	add    %edx,%eax
  800e5a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e5d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e64:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e68:	74 06                	je     800e70 <vsnprintf+0x2d>
  800e6a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e6e:	7f 07                	jg     800e77 <vsnprintf+0x34>
		return -E_INVAL;
  800e70:	b8 03 00 00 00       	mov    $0x3,%eax
  800e75:	eb 20                	jmp    800e97 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e77:	ff 75 14             	pushl  0x14(%ebp)
  800e7a:	ff 75 10             	pushl  0x10(%ebp)
  800e7d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e80:	50                   	push   %eax
  800e81:	68 0d 0e 80 00       	push   $0x800e0d
  800e86:	e8 80 fb ff ff       	call   800a0b <vprintfmt>
  800e8b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e8e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e91:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e94:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e97:	c9                   	leave  
  800e98:	c3                   	ret    

00800e99 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e99:	55                   	push   %ebp
  800e9a:	89 e5                	mov    %esp,%ebp
  800e9c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e9f:	8d 45 10             	lea    0x10(%ebp),%eax
  800ea2:	83 c0 04             	add    $0x4,%eax
  800ea5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ea8:	8b 45 10             	mov    0x10(%ebp),%eax
  800eab:	ff 75 f4             	pushl  -0xc(%ebp)
  800eae:	50                   	push   %eax
  800eaf:	ff 75 0c             	pushl  0xc(%ebp)
  800eb2:	ff 75 08             	pushl  0x8(%ebp)
  800eb5:	e8 89 ff ff ff       	call   800e43 <vsnprintf>
  800eba:	83 c4 10             	add    $0x10,%esp
  800ebd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ec0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ec3:	c9                   	leave  
  800ec4:	c3                   	ret    

00800ec5 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ec5:	55                   	push   %ebp
  800ec6:	89 e5                	mov    %esp,%ebp
  800ec8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ecb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ed2:	eb 06                	jmp    800eda <strlen+0x15>
		n++;
  800ed4:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ed7:	ff 45 08             	incl   0x8(%ebp)
  800eda:	8b 45 08             	mov    0x8(%ebp),%eax
  800edd:	8a 00                	mov    (%eax),%al
  800edf:	84 c0                	test   %al,%al
  800ee1:	75 f1                	jne    800ed4 <strlen+0xf>
		n++;
	return n;
  800ee3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ee6:	c9                   	leave  
  800ee7:	c3                   	ret    

00800ee8 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ee8:	55                   	push   %ebp
  800ee9:	89 e5                	mov    %esp,%ebp
  800eeb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800eee:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ef5:	eb 09                	jmp    800f00 <strnlen+0x18>
		n++;
  800ef7:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800efa:	ff 45 08             	incl   0x8(%ebp)
  800efd:	ff 4d 0c             	decl   0xc(%ebp)
  800f00:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f04:	74 09                	je     800f0f <strnlen+0x27>
  800f06:	8b 45 08             	mov    0x8(%ebp),%eax
  800f09:	8a 00                	mov    (%eax),%al
  800f0b:	84 c0                	test   %al,%al
  800f0d:	75 e8                	jne    800ef7 <strnlen+0xf>
		n++;
	return n;
  800f0f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f12:	c9                   	leave  
  800f13:	c3                   	ret    

00800f14 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f14:	55                   	push   %ebp
  800f15:	89 e5                	mov    %esp,%ebp
  800f17:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f20:	90                   	nop
  800f21:	8b 45 08             	mov    0x8(%ebp),%eax
  800f24:	8d 50 01             	lea    0x1(%eax),%edx
  800f27:	89 55 08             	mov    %edx,0x8(%ebp)
  800f2a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f2d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f30:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f33:	8a 12                	mov    (%edx),%dl
  800f35:	88 10                	mov    %dl,(%eax)
  800f37:	8a 00                	mov    (%eax),%al
  800f39:	84 c0                	test   %al,%al
  800f3b:	75 e4                	jne    800f21 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f3d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f40:	c9                   	leave  
  800f41:	c3                   	ret    

00800f42 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f42:	55                   	push   %ebp
  800f43:	89 e5                	mov    %esp,%ebp
  800f45:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f48:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f4e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f55:	eb 1f                	jmp    800f76 <strncpy+0x34>
		*dst++ = *src;
  800f57:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5a:	8d 50 01             	lea    0x1(%eax),%edx
  800f5d:	89 55 08             	mov    %edx,0x8(%ebp)
  800f60:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f63:	8a 12                	mov    (%edx),%dl
  800f65:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f6a:	8a 00                	mov    (%eax),%al
  800f6c:	84 c0                	test   %al,%al
  800f6e:	74 03                	je     800f73 <strncpy+0x31>
			src++;
  800f70:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f73:	ff 45 fc             	incl   -0x4(%ebp)
  800f76:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f79:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f7c:	72 d9                	jb     800f57 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f7e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f81:	c9                   	leave  
  800f82:	c3                   	ret    

00800f83 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f83:	55                   	push   %ebp
  800f84:	89 e5                	mov    %esp,%ebp
  800f86:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f89:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f8f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f93:	74 30                	je     800fc5 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f95:	eb 16                	jmp    800fad <strlcpy+0x2a>
			*dst++ = *src++;
  800f97:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9a:	8d 50 01             	lea    0x1(%eax),%edx
  800f9d:	89 55 08             	mov    %edx,0x8(%ebp)
  800fa0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fa3:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fa6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fa9:	8a 12                	mov    (%edx),%dl
  800fab:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800fad:	ff 4d 10             	decl   0x10(%ebp)
  800fb0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb4:	74 09                	je     800fbf <strlcpy+0x3c>
  800fb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb9:	8a 00                	mov    (%eax),%al
  800fbb:	84 c0                	test   %al,%al
  800fbd:	75 d8                	jne    800f97 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc2:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fc5:	8b 55 08             	mov    0x8(%ebp),%edx
  800fc8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fcb:	29 c2                	sub    %eax,%edx
  800fcd:	89 d0                	mov    %edx,%eax
}
  800fcf:	c9                   	leave  
  800fd0:	c3                   	ret    

00800fd1 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fd1:	55                   	push   %ebp
  800fd2:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fd4:	eb 06                	jmp    800fdc <strcmp+0xb>
		p++, q++;
  800fd6:	ff 45 08             	incl   0x8(%ebp)
  800fd9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800fdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdf:	8a 00                	mov    (%eax),%al
  800fe1:	84 c0                	test   %al,%al
  800fe3:	74 0e                	je     800ff3 <strcmp+0x22>
  800fe5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe8:	8a 10                	mov    (%eax),%dl
  800fea:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fed:	8a 00                	mov    (%eax),%al
  800fef:	38 c2                	cmp    %al,%dl
  800ff1:	74 e3                	je     800fd6 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ff3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff6:	8a 00                	mov    (%eax),%al
  800ff8:	0f b6 d0             	movzbl %al,%edx
  800ffb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ffe:	8a 00                	mov    (%eax),%al
  801000:	0f b6 c0             	movzbl %al,%eax
  801003:	29 c2                	sub    %eax,%edx
  801005:	89 d0                	mov    %edx,%eax
}
  801007:	5d                   	pop    %ebp
  801008:	c3                   	ret    

00801009 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801009:	55                   	push   %ebp
  80100a:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80100c:	eb 09                	jmp    801017 <strncmp+0xe>
		n--, p++, q++;
  80100e:	ff 4d 10             	decl   0x10(%ebp)
  801011:	ff 45 08             	incl   0x8(%ebp)
  801014:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801017:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101b:	74 17                	je     801034 <strncmp+0x2b>
  80101d:	8b 45 08             	mov    0x8(%ebp),%eax
  801020:	8a 00                	mov    (%eax),%al
  801022:	84 c0                	test   %al,%al
  801024:	74 0e                	je     801034 <strncmp+0x2b>
  801026:	8b 45 08             	mov    0x8(%ebp),%eax
  801029:	8a 10                	mov    (%eax),%dl
  80102b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102e:	8a 00                	mov    (%eax),%al
  801030:	38 c2                	cmp    %al,%dl
  801032:	74 da                	je     80100e <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801034:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801038:	75 07                	jne    801041 <strncmp+0x38>
		return 0;
  80103a:	b8 00 00 00 00       	mov    $0x0,%eax
  80103f:	eb 14                	jmp    801055 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801041:	8b 45 08             	mov    0x8(%ebp),%eax
  801044:	8a 00                	mov    (%eax),%al
  801046:	0f b6 d0             	movzbl %al,%edx
  801049:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104c:	8a 00                	mov    (%eax),%al
  80104e:	0f b6 c0             	movzbl %al,%eax
  801051:	29 c2                	sub    %eax,%edx
  801053:	89 d0                	mov    %edx,%eax
}
  801055:	5d                   	pop    %ebp
  801056:	c3                   	ret    

00801057 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801057:	55                   	push   %ebp
  801058:	89 e5                	mov    %esp,%ebp
  80105a:	83 ec 04             	sub    $0x4,%esp
  80105d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801060:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801063:	eb 12                	jmp    801077 <strchr+0x20>
		if (*s == c)
  801065:	8b 45 08             	mov    0x8(%ebp),%eax
  801068:	8a 00                	mov    (%eax),%al
  80106a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80106d:	75 05                	jne    801074 <strchr+0x1d>
			return (char *) s;
  80106f:	8b 45 08             	mov    0x8(%ebp),%eax
  801072:	eb 11                	jmp    801085 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801074:	ff 45 08             	incl   0x8(%ebp)
  801077:	8b 45 08             	mov    0x8(%ebp),%eax
  80107a:	8a 00                	mov    (%eax),%al
  80107c:	84 c0                	test   %al,%al
  80107e:	75 e5                	jne    801065 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801080:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801085:	c9                   	leave  
  801086:	c3                   	ret    

00801087 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801087:	55                   	push   %ebp
  801088:	89 e5                	mov    %esp,%ebp
  80108a:	83 ec 04             	sub    $0x4,%esp
  80108d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801090:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801093:	eb 0d                	jmp    8010a2 <strfind+0x1b>
		if (*s == c)
  801095:	8b 45 08             	mov    0x8(%ebp),%eax
  801098:	8a 00                	mov    (%eax),%al
  80109a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80109d:	74 0e                	je     8010ad <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80109f:	ff 45 08             	incl   0x8(%ebp)
  8010a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a5:	8a 00                	mov    (%eax),%al
  8010a7:	84 c0                	test   %al,%al
  8010a9:	75 ea                	jne    801095 <strfind+0xe>
  8010ab:	eb 01                	jmp    8010ae <strfind+0x27>
		if (*s == c)
			break;
  8010ad:	90                   	nop
	return (char *) s;
  8010ae:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010b1:	c9                   	leave  
  8010b2:	c3                   	ret    

008010b3 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010b3:	55                   	push   %ebp
  8010b4:	89 e5                	mov    %esp,%ebp
  8010b6:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010bf:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010c3:	76 63                	jbe    801128 <memset+0x75>
		uint64 data_block = c;
  8010c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c8:	99                   	cltd   
  8010c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010cc:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010d2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010d5:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010d9:	c1 e0 08             	shl    $0x8,%eax
  8010dc:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010df:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010e5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e8:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010ec:	c1 e0 10             	shl    $0x10,%eax
  8010ef:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010f2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010fb:	89 c2                	mov    %eax,%edx
  8010fd:	b8 00 00 00 00       	mov    $0x0,%eax
  801102:	09 45 f0             	or     %eax,-0x10(%ebp)
  801105:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801108:	eb 18                	jmp    801122 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80110a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80110d:	8d 41 08             	lea    0x8(%ecx),%eax
  801110:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801113:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801116:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801119:	89 01                	mov    %eax,(%ecx)
  80111b:	89 51 04             	mov    %edx,0x4(%ecx)
  80111e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801122:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801126:	77 e2                	ja     80110a <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801128:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80112c:	74 23                	je     801151 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80112e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801131:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801134:	eb 0e                	jmp    801144 <memset+0x91>
			*p8++ = (uint8)c;
  801136:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801139:	8d 50 01             	lea    0x1(%eax),%edx
  80113c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80113f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801142:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801144:	8b 45 10             	mov    0x10(%ebp),%eax
  801147:	8d 50 ff             	lea    -0x1(%eax),%edx
  80114a:	89 55 10             	mov    %edx,0x10(%ebp)
  80114d:	85 c0                	test   %eax,%eax
  80114f:	75 e5                	jne    801136 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801151:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801154:	c9                   	leave  
  801155:	c3                   	ret    

00801156 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801156:	55                   	push   %ebp
  801157:	89 e5                	mov    %esp,%ebp
  801159:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80115c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801162:	8b 45 08             	mov    0x8(%ebp),%eax
  801165:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801168:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80116c:	76 24                	jbe    801192 <memcpy+0x3c>
		while(n >= 8){
  80116e:	eb 1c                	jmp    80118c <memcpy+0x36>
			*d64 = *s64;
  801170:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801173:	8b 50 04             	mov    0x4(%eax),%edx
  801176:	8b 00                	mov    (%eax),%eax
  801178:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80117b:	89 01                	mov    %eax,(%ecx)
  80117d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801180:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801184:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801188:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80118c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801190:	77 de                	ja     801170 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801192:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801196:	74 31                	je     8011c9 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801198:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80119b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80119e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011a4:	eb 16                	jmp    8011bc <memcpy+0x66>
			*d8++ = *s8++;
  8011a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011a9:	8d 50 01             	lea    0x1(%eax),%edx
  8011ac:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011af:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011b2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011b5:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011b8:	8a 12                	mov    (%edx),%dl
  8011ba:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8011bf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011c2:	89 55 10             	mov    %edx,0x10(%ebp)
  8011c5:	85 c0                	test   %eax,%eax
  8011c7:	75 dd                	jne    8011a6 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011c9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011cc:	c9                   	leave  
  8011cd:	c3                   	ret    

008011ce <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011ce:	55                   	push   %ebp
  8011cf:	89 e5                	mov    %esp,%ebp
  8011d1:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011d7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011e3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011e6:	73 50                	jae    801238 <memmove+0x6a>
  8011e8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ee:	01 d0                	add    %edx,%eax
  8011f0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011f3:	76 43                	jbe    801238 <memmove+0x6a>
		s += n;
  8011f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f8:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011fb:	8b 45 10             	mov    0x10(%ebp),%eax
  8011fe:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801201:	eb 10                	jmp    801213 <memmove+0x45>
			*--d = *--s;
  801203:	ff 4d f8             	decl   -0x8(%ebp)
  801206:	ff 4d fc             	decl   -0x4(%ebp)
  801209:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80120c:	8a 10                	mov    (%eax),%dl
  80120e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801211:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801213:	8b 45 10             	mov    0x10(%ebp),%eax
  801216:	8d 50 ff             	lea    -0x1(%eax),%edx
  801219:	89 55 10             	mov    %edx,0x10(%ebp)
  80121c:	85 c0                	test   %eax,%eax
  80121e:	75 e3                	jne    801203 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801220:	eb 23                	jmp    801245 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801222:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801225:	8d 50 01             	lea    0x1(%eax),%edx
  801228:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80122b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80122e:	8d 4a 01             	lea    0x1(%edx),%ecx
  801231:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801234:	8a 12                	mov    (%edx),%dl
  801236:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801238:	8b 45 10             	mov    0x10(%ebp),%eax
  80123b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80123e:	89 55 10             	mov    %edx,0x10(%ebp)
  801241:	85 c0                	test   %eax,%eax
  801243:	75 dd                	jne    801222 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801245:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801248:	c9                   	leave  
  801249:	c3                   	ret    

0080124a <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80124a:	55                   	push   %ebp
  80124b:	89 e5                	mov    %esp,%ebp
  80124d:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801250:	8b 45 08             	mov    0x8(%ebp),%eax
  801253:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801256:	8b 45 0c             	mov    0xc(%ebp),%eax
  801259:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80125c:	eb 2a                	jmp    801288 <memcmp+0x3e>
		if (*s1 != *s2)
  80125e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801261:	8a 10                	mov    (%eax),%dl
  801263:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801266:	8a 00                	mov    (%eax),%al
  801268:	38 c2                	cmp    %al,%dl
  80126a:	74 16                	je     801282 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80126c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80126f:	8a 00                	mov    (%eax),%al
  801271:	0f b6 d0             	movzbl %al,%edx
  801274:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801277:	8a 00                	mov    (%eax),%al
  801279:	0f b6 c0             	movzbl %al,%eax
  80127c:	29 c2                	sub    %eax,%edx
  80127e:	89 d0                	mov    %edx,%eax
  801280:	eb 18                	jmp    80129a <memcmp+0x50>
		s1++, s2++;
  801282:	ff 45 fc             	incl   -0x4(%ebp)
  801285:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801288:	8b 45 10             	mov    0x10(%ebp),%eax
  80128b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80128e:	89 55 10             	mov    %edx,0x10(%ebp)
  801291:	85 c0                	test   %eax,%eax
  801293:	75 c9                	jne    80125e <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801295:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80129a:	c9                   	leave  
  80129b:	c3                   	ret    

0080129c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80129c:	55                   	push   %ebp
  80129d:	89 e5                	mov    %esp,%ebp
  80129f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012a2:	8b 55 08             	mov    0x8(%ebp),%edx
  8012a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8012a8:	01 d0                	add    %edx,%eax
  8012aa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012ad:	eb 15                	jmp    8012c4 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012af:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b2:	8a 00                	mov    (%eax),%al
  8012b4:	0f b6 d0             	movzbl %al,%edx
  8012b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ba:	0f b6 c0             	movzbl %al,%eax
  8012bd:	39 c2                	cmp    %eax,%edx
  8012bf:	74 0d                	je     8012ce <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012c1:	ff 45 08             	incl   0x8(%ebp)
  8012c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012ca:	72 e3                	jb     8012af <memfind+0x13>
  8012cc:	eb 01                	jmp    8012cf <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012ce:	90                   	nop
	return (void *) s;
  8012cf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012d2:	c9                   	leave  
  8012d3:	c3                   	ret    

008012d4 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012d4:	55                   	push   %ebp
  8012d5:	89 e5                	mov    %esp,%ebp
  8012d7:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012da:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012e1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012e8:	eb 03                	jmp    8012ed <strtol+0x19>
		s++;
  8012ea:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f0:	8a 00                	mov    (%eax),%al
  8012f2:	3c 20                	cmp    $0x20,%al
  8012f4:	74 f4                	je     8012ea <strtol+0x16>
  8012f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f9:	8a 00                	mov    (%eax),%al
  8012fb:	3c 09                	cmp    $0x9,%al
  8012fd:	74 eb                	je     8012ea <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801302:	8a 00                	mov    (%eax),%al
  801304:	3c 2b                	cmp    $0x2b,%al
  801306:	75 05                	jne    80130d <strtol+0x39>
		s++;
  801308:	ff 45 08             	incl   0x8(%ebp)
  80130b:	eb 13                	jmp    801320 <strtol+0x4c>
	else if (*s == '-')
  80130d:	8b 45 08             	mov    0x8(%ebp),%eax
  801310:	8a 00                	mov    (%eax),%al
  801312:	3c 2d                	cmp    $0x2d,%al
  801314:	75 0a                	jne    801320 <strtol+0x4c>
		s++, neg = 1;
  801316:	ff 45 08             	incl   0x8(%ebp)
  801319:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801320:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801324:	74 06                	je     80132c <strtol+0x58>
  801326:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80132a:	75 20                	jne    80134c <strtol+0x78>
  80132c:	8b 45 08             	mov    0x8(%ebp),%eax
  80132f:	8a 00                	mov    (%eax),%al
  801331:	3c 30                	cmp    $0x30,%al
  801333:	75 17                	jne    80134c <strtol+0x78>
  801335:	8b 45 08             	mov    0x8(%ebp),%eax
  801338:	40                   	inc    %eax
  801339:	8a 00                	mov    (%eax),%al
  80133b:	3c 78                	cmp    $0x78,%al
  80133d:	75 0d                	jne    80134c <strtol+0x78>
		s += 2, base = 16;
  80133f:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801343:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80134a:	eb 28                	jmp    801374 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80134c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801350:	75 15                	jne    801367 <strtol+0x93>
  801352:	8b 45 08             	mov    0x8(%ebp),%eax
  801355:	8a 00                	mov    (%eax),%al
  801357:	3c 30                	cmp    $0x30,%al
  801359:	75 0c                	jne    801367 <strtol+0x93>
		s++, base = 8;
  80135b:	ff 45 08             	incl   0x8(%ebp)
  80135e:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801365:	eb 0d                	jmp    801374 <strtol+0xa0>
	else if (base == 0)
  801367:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80136b:	75 07                	jne    801374 <strtol+0xa0>
		base = 10;
  80136d:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801374:	8b 45 08             	mov    0x8(%ebp),%eax
  801377:	8a 00                	mov    (%eax),%al
  801379:	3c 2f                	cmp    $0x2f,%al
  80137b:	7e 19                	jle    801396 <strtol+0xc2>
  80137d:	8b 45 08             	mov    0x8(%ebp),%eax
  801380:	8a 00                	mov    (%eax),%al
  801382:	3c 39                	cmp    $0x39,%al
  801384:	7f 10                	jg     801396 <strtol+0xc2>
			dig = *s - '0';
  801386:	8b 45 08             	mov    0x8(%ebp),%eax
  801389:	8a 00                	mov    (%eax),%al
  80138b:	0f be c0             	movsbl %al,%eax
  80138e:	83 e8 30             	sub    $0x30,%eax
  801391:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801394:	eb 42                	jmp    8013d8 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801396:	8b 45 08             	mov    0x8(%ebp),%eax
  801399:	8a 00                	mov    (%eax),%al
  80139b:	3c 60                	cmp    $0x60,%al
  80139d:	7e 19                	jle    8013b8 <strtol+0xe4>
  80139f:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a2:	8a 00                	mov    (%eax),%al
  8013a4:	3c 7a                	cmp    $0x7a,%al
  8013a6:	7f 10                	jg     8013b8 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ab:	8a 00                	mov    (%eax),%al
  8013ad:	0f be c0             	movsbl %al,%eax
  8013b0:	83 e8 57             	sub    $0x57,%eax
  8013b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013b6:	eb 20                	jmp    8013d8 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bb:	8a 00                	mov    (%eax),%al
  8013bd:	3c 40                	cmp    $0x40,%al
  8013bf:	7e 39                	jle    8013fa <strtol+0x126>
  8013c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c4:	8a 00                	mov    (%eax),%al
  8013c6:	3c 5a                	cmp    $0x5a,%al
  8013c8:	7f 30                	jg     8013fa <strtol+0x126>
			dig = *s - 'A' + 10;
  8013ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cd:	8a 00                	mov    (%eax),%al
  8013cf:	0f be c0             	movsbl %al,%eax
  8013d2:	83 e8 37             	sub    $0x37,%eax
  8013d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013db:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013de:	7d 19                	jge    8013f9 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013e0:	ff 45 08             	incl   0x8(%ebp)
  8013e3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013e6:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013ea:	89 c2                	mov    %eax,%edx
  8013ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ef:	01 d0                	add    %edx,%eax
  8013f1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013f4:	e9 7b ff ff ff       	jmp    801374 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013f9:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013fa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013fe:	74 08                	je     801408 <strtol+0x134>
		*endptr = (char *) s;
  801400:	8b 45 0c             	mov    0xc(%ebp),%eax
  801403:	8b 55 08             	mov    0x8(%ebp),%edx
  801406:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801408:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80140c:	74 07                	je     801415 <strtol+0x141>
  80140e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801411:	f7 d8                	neg    %eax
  801413:	eb 03                	jmp    801418 <strtol+0x144>
  801415:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801418:	c9                   	leave  
  801419:	c3                   	ret    

0080141a <ltostr>:

void
ltostr(long value, char *str)
{
  80141a:	55                   	push   %ebp
  80141b:	89 e5                	mov    %esp,%ebp
  80141d:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801420:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801427:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80142e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801432:	79 13                	jns    801447 <ltostr+0x2d>
	{
		neg = 1;
  801434:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80143b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80143e:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801441:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801444:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801447:	8b 45 08             	mov    0x8(%ebp),%eax
  80144a:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80144f:	99                   	cltd   
  801450:	f7 f9                	idiv   %ecx
  801452:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801455:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801458:	8d 50 01             	lea    0x1(%eax),%edx
  80145b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80145e:	89 c2                	mov    %eax,%edx
  801460:	8b 45 0c             	mov    0xc(%ebp),%eax
  801463:	01 d0                	add    %edx,%eax
  801465:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801468:	83 c2 30             	add    $0x30,%edx
  80146b:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80146d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801470:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801475:	f7 e9                	imul   %ecx
  801477:	c1 fa 02             	sar    $0x2,%edx
  80147a:	89 c8                	mov    %ecx,%eax
  80147c:	c1 f8 1f             	sar    $0x1f,%eax
  80147f:	29 c2                	sub    %eax,%edx
  801481:	89 d0                	mov    %edx,%eax
  801483:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801486:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80148a:	75 bb                	jne    801447 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80148c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801493:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801496:	48                   	dec    %eax
  801497:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80149a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80149e:	74 3d                	je     8014dd <ltostr+0xc3>
		start = 1 ;
  8014a0:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014a7:	eb 34                	jmp    8014dd <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014a9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014af:	01 d0                	add    %edx,%eax
  8014b1:	8a 00                	mov    (%eax),%al
  8014b3:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014b6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bc:	01 c2                	add    %eax,%edx
  8014be:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c4:	01 c8                	add    %ecx,%eax
  8014c6:	8a 00                	mov    (%eax),%al
  8014c8:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014ca:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d0:	01 c2                	add    %eax,%edx
  8014d2:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014d5:	88 02                	mov    %al,(%edx)
		start++ ;
  8014d7:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014da:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014e0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014e3:	7c c4                	jl     8014a9 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8014e5:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8014e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014eb:	01 d0                	add    %edx,%eax
  8014ed:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014f0:	90                   	nop
  8014f1:	c9                   	leave  
  8014f2:	c3                   	ret    

008014f3 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014f3:	55                   	push   %ebp
  8014f4:	89 e5                	mov    %esp,%ebp
  8014f6:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014f9:	ff 75 08             	pushl  0x8(%ebp)
  8014fc:	e8 c4 f9 ff ff       	call   800ec5 <strlen>
  801501:	83 c4 04             	add    $0x4,%esp
  801504:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801507:	ff 75 0c             	pushl  0xc(%ebp)
  80150a:	e8 b6 f9 ff ff       	call   800ec5 <strlen>
  80150f:	83 c4 04             	add    $0x4,%esp
  801512:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801515:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80151c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801523:	eb 17                	jmp    80153c <strcconcat+0x49>
		final[s] = str1[s] ;
  801525:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801528:	8b 45 10             	mov    0x10(%ebp),%eax
  80152b:	01 c2                	add    %eax,%edx
  80152d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801530:	8b 45 08             	mov    0x8(%ebp),%eax
  801533:	01 c8                	add    %ecx,%eax
  801535:	8a 00                	mov    (%eax),%al
  801537:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801539:	ff 45 fc             	incl   -0x4(%ebp)
  80153c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80153f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801542:	7c e1                	jl     801525 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801544:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80154b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801552:	eb 1f                	jmp    801573 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801554:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801557:	8d 50 01             	lea    0x1(%eax),%edx
  80155a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80155d:	89 c2                	mov    %eax,%edx
  80155f:	8b 45 10             	mov    0x10(%ebp),%eax
  801562:	01 c2                	add    %eax,%edx
  801564:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801567:	8b 45 0c             	mov    0xc(%ebp),%eax
  80156a:	01 c8                	add    %ecx,%eax
  80156c:	8a 00                	mov    (%eax),%al
  80156e:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801570:	ff 45 f8             	incl   -0x8(%ebp)
  801573:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801576:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801579:	7c d9                	jl     801554 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80157b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80157e:	8b 45 10             	mov    0x10(%ebp),%eax
  801581:	01 d0                	add    %edx,%eax
  801583:	c6 00 00             	movb   $0x0,(%eax)
}
  801586:	90                   	nop
  801587:	c9                   	leave  
  801588:	c3                   	ret    

00801589 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801589:	55                   	push   %ebp
  80158a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80158c:	8b 45 14             	mov    0x14(%ebp),%eax
  80158f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801595:	8b 45 14             	mov    0x14(%ebp),%eax
  801598:	8b 00                	mov    (%eax),%eax
  80159a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8015a4:	01 d0                	add    %edx,%eax
  8015a6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015ac:	eb 0c                	jmp    8015ba <strsplit+0x31>
			*string++ = 0;
  8015ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b1:	8d 50 01             	lea    0x1(%eax),%edx
  8015b4:	89 55 08             	mov    %edx,0x8(%ebp)
  8015b7:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8015bd:	8a 00                	mov    (%eax),%al
  8015bf:	84 c0                	test   %al,%al
  8015c1:	74 18                	je     8015db <strsplit+0x52>
  8015c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c6:	8a 00                	mov    (%eax),%al
  8015c8:	0f be c0             	movsbl %al,%eax
  8015cb:	50                   	push   %eax
  8015cc:	ff 75 0c             	pushl  0xc(%ebp)
  8015cf:	e8 83 fa ff ff       	call   801057 <strchr>
  8015d4:	83 c4 08             	add    $0x8,%esp
  8015d7:	85 c0                	test   %eax,%eax
  8015d9:	75 d3                	jne    8015ae <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015db:	8b 45 08             	mov    0x8(%ebp),%eax
  8015de:	8a 00                	mov    (%eax),%al
  8015e0:	84 c0                	test   %al,%al
  8015e2:	74 5a                	je     80163e <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8015e7:	8b 00                	mov    (%eax),%eax
  8015e9:	83 f8 0f             	cmp    $0xf,%eax
  8015ec:	75 07                	jne    8015f5 <strsplit+0x6c>
		{
			return 0;
  8015ee:	b8 00 00 00 00       	mov    $0x0,%eax
  8015f3:	eb 66                	jmp    80165b <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8015f8:	8b 00                	mov    (%eax),%eax
  8015fa:	8d 48 01             	lea    0x1(%eax),%ecx
  8015fd:	8b 55 14             	mov    0x14(%ebp),%edx
  801600:	89 0a                	mov    %ecx,(%edx)
  801602:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801609:	8b 45 10             	mov    0x10(%ebp),%eax
  80160c:	01 c2                	add    %eax,%edx
  80160e:	8b 45 08             	mov    0x8(%ebp),%eax
  801611:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801613:	eb 03                	jmp    801618 <strsplit+0x8f>
			string++;
  801615:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801618:	8b 45 08             	mov    0x8(%ebp),%eax
  80161b:	8a 00                	mov    (%eax),%al
  80161d:	84 c0                	test   %al,%al
  80161f:	74 8b                	je     8015ac <strsplit+0x23>
  801621:	8b 45 08             	mov    0x8(%ebp),%eax
  801624:	8a 00                	mov    (%eax),%al
  801626:	0f be c0             	movsbl %al,%eax
  801629:	50                   	push   %eax
  80162a:	ff 75 0c             	pushl  0xc(%ebp)
  80162d:	e8 25 fa ff ff       	call   801057 <strchr>
  801632:	83 c4 08             	add    $0x8,%esp
  801635:	85 c0                	test   %eax,%eax
  801637:	74 dc                	je     801615 <strsplit+0x8c>
			string++;
	}
  801639:	e9 6e ff ff ff       	jmp    8015ac <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80163e:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80163f:	8b 45 14             	mov    0x14(%ebp),%eax
  801642:	8b 00                	mov    (%eax),%eax
  801644:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80164b:	8b 45 10             	mov    0x10(%ebp),%eax
  80164e:	01 d0                	add    %edx,%eax
  801650:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801656:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80165b:	c9                   	leave  
  80165c:	c3                   	ret    

0080165d <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80165d:	55                   	push   %ebp
  80165e:	89 e5                	mov    %esp,%ebp
  801660:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801663:	8b 45 08             	mov    0x8(%ebp),%eax
  801666:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801669:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801670:	eb 4a                	jmp    8016bc <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801672:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801675:	8b 45 08             	mov    0x8(%ebp),%eax
  801678:	01 c2                	add    %eax,%edx
  80167a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80167d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801680:	01 c8                	add    %ecx,%eax
  801682:	8a 00                	mov    (%eax),%al
  801684:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801686:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801689:	8b 45 0c             	mov    0xc(%ebp),%eax
  80168c:	01 d0                	add    %edx,%eax
  80168e:	8a 00                	mov    (%eax),%al
  801690:	3c 40                	cmp    $0x40,%al
  801692:	7e 25                	jle    8016b9 <str2lower+0x5c>
  801694:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801697:	8b 45 0c             	mov    0xc(%ebp),%eax
  80169a:	01 d0                	add    %edx,%eax
  80169c:	8a 00                	mov    (%eax),%al
  80169e:	3c 5a                	cmp    $0x5a,%al
  8016a0:	7f 17                	jg     8016b9 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016a2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a8:	01 d0                	add    %edx,%eax
  8016aa:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016ad:	8b 55 08             	mov    0x8(%ebp),%edx
  8016b0:	01 ca                	add    %ecx,%edx
  8016b2:	8a 12                	mov    (%edx),%dl
  8016b4:	83 c2 20             	add    $0x20,%edx
  8016b7:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016b9:	ff 45 fc             	incl   -0x4(%ebp)
  8016bc:	ff 75 0c             	pushl  0xc(%ebp)
  8016bf:	e8 01 f8 ff ff       	call   800ec5 <strlen>
  8016c4:	83 c4 04             	add    $0x4,%esp
  8016c7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016ca:	7f a6                	jg     801672 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016cf:	c9                   	leave  
  8016d0:	c3                   	ret    

008016d1 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016d1:	55                   	push   %ebp
  8016d2:	89 e5                	mov    %esp,%ebp
  8016d4:	57                   	push   %edi
  8016d5:	56                   	push   %esi
  8016d6:	53                   	push   %ebx
  8016d7:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016da:	8b 45 08             	mov    0x8(%ebp),%eax
  8016dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016e0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016e3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016e6:	8b 7d 18             	mov    0x18(%ebp),%edi
  8016e9:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016ec:	cd 30                	int    $0x30
  8016ee:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016f4:	83 c4 10             	add    $0x10,%esp
  8016f7:	5b                   	pop    %ebx
  8016f8:	5e                   	pop    %esi
  8016f9:	5f                   	pop    %edi
  8016fa:	5d                   	pop    %ebp
  8016fb:	c3                   	ret    

008016fc <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016fc:	55                   	push   %ebp
  8016fd:	89 e5                	mov    %esp,%ebp
  8016ff:	83 ec 04             	sub    $0x4,%esp
  801702:	8b 45 10             	mov    0x10(%ebp),%eax
  801705:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801708:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80170b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80170f:	8b 45 08             	mov    0x8(%ebp),%eax
  801712:	6a 00                	push   $0x0
  801714:	51                   	push   %ecx
  801715:	52                   	push   %edx
  801716:	ff 75 0c             	pushl  0xc(%ebp)
  801719:	50                   	push   %eax
  80171a:	6a 00                	push   $0x0
  80171c:	e8 b0 ff ff ff       	call   8016d1 <syscall>
  801721:	83 c4 18             	add    $0x18,%esp
}
  801724:	90                   	nop
  801725:	c9                   	leave  
  801726:	c3                   	ret    

00801727 <sys_cgetc>:

int
sys_cgetc(void)
{
  801727:	55                   	push   %ebp
  801728:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80172a:	6a 00                	push   $0x0
  80172c:	6a 00                	push   $0x0
  80172e:	6a 00                	push   $0x0
  801730:	6a 00                	push   $0x0
  801732:	6a 00                	push   $0x0
  801734:	6a 02                	push   $0x2
  801736:	e8 96 ff ff ff       	call   8016d1 <syscall>
  80173b:	83 c4 18             	add    $0x18,%esp
}
  80173e:	c9                   	leave  
  80173f:	c3                   	ret    

00801740 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801740:	55                   	push   %ebp
  801741:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801743:	6a 00                	push   $0x0
  801745:	6a 00                	push   $0x0
  801747:	6a 00                	push   $0x0
  801749:	6a 00                	push   $0x0
  80174b:	6a 00                	push   $0x0
  80174d:	6a 03                	push   $0x3
  80174f:	e8 7d ff ff ff       	call   8016d1 <syscall>
  801754:	83 c4 18             	add    $0x18,%esp
}
  801757:	90                   	nop
  801758:	c9                   	leave  
  801759:	c3                   	ret    

0080175a <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80175a:	55                   	push   %ebp
  80175b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80175d:	6a 00                	push   $0x0
  80175f:	6a 00                	push   $0x0
  801761:	6a 00                	push   $0x0
  801763:	6a 00                	push   $0x0
  801765:	6a 00                	push   $0x0
  801767:	6a 04                	push   $0x4
  801769:	e8 63 ff ff ff       	call   8016d1 <syscall>
  80176e:	83 c4 18             	add    $0x18,%esp
}
  801771:	90                   	nop
  801772:	c9                   	leave  
  801773:	c3                   	ret    

00801774 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801774:	55                   	push   %ebp
  801775:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801777:	8b 55 0c             	mov    0xc(%ebp),%edx
  80177a:	8b 45 08             	mov    0x8(%ebp),%eax
  80177d:	6a 00                	push   $0x0
  80177f:	6a 00                	push   $0x0
  801781:	6a 00                	push   $0x0
  801783:	52                   	push   %edx
  801784:	50                   	push   %eax
  801785:	6a 08                	push   $0x8
  801787:	e8 45 ff ff ff       	call   8016d1 <syscall>
  80178c:	83 c4 18             	add    $0x18,%esp
}
  80178f:	c9                   	leave  
  801790:	c3                   	ret    

00801791 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801791:	55                   	push   %ebp
  801792:	89 e5                	mov    %esp,%ebp
  801794:	56                   	push   %esi
  801795:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801796:	8b 75 18             	mov    0x18(%ebp),%esi
  801799:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80179c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80179f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a5:	56                   	push   %esi
  8017a6:	53                   	push   %ebx
  8017a7:	51                   	push   %ecx
  8017a8:	52                   	push   %edx
  8017a9:	50                   	push   %eax
  8017aa:	6a 09                	push   $0x9
  8017ac:	e8 20 ff ff ff       	call   8016d1 <syscall>
  8017b1:	83 c4 18             	add    $0x18,%esp
}
  8017b4:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017b7:	5b                   	pop    %ebx
  8017b8:	5e                   	pop    %esi
  8017b9:	5d                   	pop    %ebp
  8017ba:	c3                   	ret    

008017bb <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017bb:	55                   	push   %ebp
  8017bc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017be:	6a 00                	push   $0x0
  8017c0:	6a 00                	push   $0x0
  8017c2:	6a 00                	push   $0x0
  8017c4:	6a 00                	push   $0x0
  8017c6:	ff 75 08             	pushl  0x8(%ebp)
  8017c9:	6a 0a                	push   $0xa
  8017cb:	e8 01 ff ff ff       	call   8016d1 <syscall>
  8017d0:	83 c4 18             	add    $0x18,%esp
}
  8017d3:	c9                   	leave  
  8017d4:	c3                   	ret    

008017d5 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017d5:	55                   	push   %ebp
  8017d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	ff 75 0c             	pushl  0xc(%ebp)
  8017e1:	ff 75 08             	pushl  0x8(%ebp)
  8017e4:	6a 0b                	push   $0xb
  8017e6:	e8 e6 fe ff ff       	call   8016d1 <syscall>
  8017eb:	83 c4 18             	add    $0x18,%esp
}
  8017ee:	c9                   	leave  
  8017ef:	c3                   	ret    

008017f0 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017f0:	55                   	push   %ebp
  8017f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 0c                	push   $0xc
  8017ff:	e8 cd fe ff ff       	call   8016d1 <syscall>
  801804:	83 c4 18             	add    $0x18,%esp
}
  801807:	c9                   	leave  
  801808:	c3                   	ret    

00801809 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801809:	55                   	push   %ebp
  80180a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	6a 00                	push   $0x0
  801816:	6a 0d                	push   $0xd
  801818:	e8 b4 fe ff ff       	call   8016d1 <syscall>
  80181d:	83 c4 18             	add    $0x18,%esp
}
  801820:	c9                   	leave  
  801821:	c3                   	ret    

00801822 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801822:	55                   	push   %ebp
  801823:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801825:	6a 00                	push   $0x0
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	6a 0e                	push   $0xe
  801831:	e8 9b fe ff ff       	call   8016d1 <syscall>
  801836:	83 c4 18             	add    $0x18,%esp
}
  801839:	c9                   	leave  
  80183a:	c3                   	ret    

0080183b <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80183b:	55                   	push   %ebp
  80183c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80183e:	6a 00                	push   $0x0
  801840:	6a 00                	push   $0x0
  801842:	6a 00                	push   $0x0
  801844:	6a 00                	push   $0x0
  801846:	6a 00                	push   $0x0
  801848:	6a 0f                	push   $0xf
  80184a:	e8 82 fe ff ff       	call   8016d1 <syscall>
  80184f:	83 c4 18             	add    $0x18,%esp
}
  801852:	c9                   	leave  
  801853:	c3                   	ret    

00801854 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801854:	55                   	push   %ebp
  801855:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801857:	6a 00                	push   $0x0
  801859:	6a 00                	push   $0x0
  80185b:	6a 00                	push   $0x0
  80185d:	6a 00                	push   $0x0
  80185f:	ff 75 08             	pushl  0x8(%ebp)
  801862:	6a 10                	push   $0x10
  801864:	e8 68 fe ff ff       	call   8016d1 <syscall>
  801869:	83 c4 18             	add    $0x18,%esp
}
  80186c:	c9                   	leave  
  80186d:	c3                   	ret    

0080186e <sys_scarce_memory>:

void sys_scarce_memory()
{
  80186e:	55                   	push   %ebp
  80186f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801871:	6a 00                	push   $0x0
  801873:	6a 00                	push   $0x0
  801875:	6a 00                	push   $0x0
  801877:	6a 00                	push   $0x0
  801879:	6a 00                	push   $0x0
  80187b:	6a 11                	push   $0x11
  80187d:	e8 4f fe ff ff       	call   8016d1 <syscall>
  801882:	83 c4 18             	add    $0x18,%esp
}
  801885:	90                   	nop
  801886:	c9                   	leave  
  801887:	c3                   	ret    

00801888 <sys_cputc>:

void
sys_cputc(const char c)
{
  801888:	55                   	push   %ebp
  801889:	89 e5                	mov    %esp,%ebp
  80188b:	83 ec 04             	sub    $0x4,%esp
  80188e:	8b 45 08             	mov    0x8(%ebp),%eax
  801891:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801894:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801898:	6a 00                	push   $0x0
  80189a:	6a 00                	push   $0x0
  80189c:	6a 00                	push   $0x0
  80189e:	6a 00                	push   $0x0
  8018a0:	50                   	push   %eax
  8018a1:	6a 01                	push   $0x1
  8018a3:	e8 29 fe ff ff       	call   8016d1 <syscall>
  8018a8:	83 c4 18             	add    $0x18,%esp
}
  8018ab:	90                   	nop
  8018ac:	c9                   	leave  
  8018ad:	c3                   	ret    

008018ae <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8018ae:	55                   	push   %ebp
  8018af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8018b1:	6a 00                	push   $0x0
  8018b3:	6a 00                	push   $0x0
  8018b5:	6a 00                	push   $0x0
  8018b7:	6a 00                	push   $0x0
  8018b9:	6a 00                	push   $0x0
  8018bb:	6a 14                	push   $0x14
  8018bd:	e8 0f fe ff ff       	call   8016d1 <syscall>
  8018c2:	83 c4 18             	add    $0x18,%esp
}
  8018c5:	90                   	nop
  8018c6:	c9                   	leave  
  8018c7:	c3                   	ret    

008018c8 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018c8:	55                   	push   %ebp
  8018c9:	89 e5                	mov    %esp,%ebp
  8018cb:	83 ec 04             	sub    $0x4,%esp
  8018ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8018d1:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018d4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018d7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018db:	8b 45 08             	mov    0x8(%ebp),%eax
  8018de:	6a 00                	push   $0x0
  8018e0:	51                   	push   %ecx
  8018e1:	52                   	push   %edx
  8018e2:	ff 75 0c             	pushl  0xc(%ebp)
  8018e5:	50                   	push   %eax
  8018e6:	6a 15                	push   $0x15
  8018e8:	e8 e4 fd ff ff       	call   8016d1 <syscall>
  8018ed:	83 c4 18             	add    $0x18,%esp
}
  8018f0:	c9                   	leave  
  8018f1:	c3                   	ret    

008018f2 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018f2:	55                   	push   %ebp
  8018f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018f5:	8b 55 10             	mov    0x10(%ebp),%edx
  8018f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018fb:	6a 00                	push   $0x0
  8018fd:	6a 00                	push   $0x0
  8018ff:	52                   	push   %edx
  801900:	50                   	push   %eax
  801901:	ff 75 08             	pushl  0x8(%ebp)
  801904:	6a 16                	push   $0x16
  801906:	e8 c6 fd ff ff       	call   8016d1 <syscall>
  80190b:	83 c4 18             	add    $0x18,%esp
}
  80190e:	c9                   	leave  
  80190f:	c3                   	ret    

00801910 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801910:	55                   	push   %ebp
  801911:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801913:	8b 55 0c             	mov    0xc(%ebp),%edx
  801916:	8b 45 08             	mov    0x8(%ebp),%eax
  801919:	6a 00                	push   $0x0
  80191b:	6a 00                	push   $0x0
  80191d:	6a 00                	push   $0x0
  80191f:	52                   	push   %edx
  801920:	50                   	push   %eax
  801921:	6a 17                	push   $0x17
  801923:	e8 a9 fd ff ff       	call   8016d1 <syscall>
  801928:	83 c4 18             	add    $0x18,%esp
}
  80192b:	c9                   	leave  
  80192c:	c3                   	ret    

0080192d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80192d:	55                   	push   %ebp
  80192e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801930:	8b 55 0c             	mov    0xc(%ebp),%edx
  801933:	8b 45 08             	mov    0x8(%ebp),%eax
  801936:	6a 00                	push   $0x0
  801938:	6a 00                	push   $0x0
  80193a:	6a 00                	push   $0x0
  80193c:	52                   	push   %edx
  80193d:	50                   	push   %eax
  80193e:	6a 18                	push   $0x18
  801940:	e8 8c fd ff ff       	call   8016d1 <syscall>
  801945:	83 c4 18             	add    $0x18,%esp
}
  801948:	c9                   	leave  
  801949:	c3                   	ret    

0080194a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80194a:	55                   	push   %ebp
  80194b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80194d:	8b 45 08             	mov    0x8(%ebp),%eax
  801950:	6a 00                	push   $0x0
  801952:	ff 75 14             	pushl  0x14(%ebp)
  801955:	ff 75 10             	pushl  0x10(%ebp)
  801958:	ff 75 0c             	pushl  0xc(%ebp)
  80195b:	50                   	push   %eax
  80195c:	6a 19                	push   $0x19
  80195e:	e8 6e fd ff ff       	call   8016d1 <syscall>
  801963:	83 c4 18             	add    $0x18,%esp
}
  801966:	c9                   	leave  
  801967:	c3                   	ret    

00801968 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801968:	55                   	push   %ebp
  801969:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80196b:	8b 45 08             	mov    0x8(%ebp),%eax
  80196e:	6a 00                	push   $0x0
  801970:	6a 00                	push   $0x0
  801972:	6a 00                	push   $0x0
  801974:	6a 00                	push   $0x0
  801976:	50                   	push   %eax
  801977:	6a 1a                	push   $0x1a
  801979:	e8 53 fd ff ff       	call   8016d1 <syscall>
  80197e:	83 c4 18             	add    $0x18,%esp
}
  801981:	90                   	nop
  801982:	c9                   	leave  
  801983:	c3                   	ret    

00801984 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801984:	55                   	push   %ebp
  801985:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801987:	8b 45 08             	mov    0x8(%ebp),%eax
  80198a:	6a 00                	push   $0x0
  80198c:	6a 00                	push   $0x0
  80198e:	6a 00                	push   $0x0
  801990:	6a 00                	push   $0x0
  801992:	50                   	push   %eax
  801993:	6a 1b                	push   $0x1b
  801995:	e8 37 fd ff ff       	call   8016d1 <syscall>
  80199a:	83 c4 18             	add    $0x18,%esp
}
  80199d:	c9                   	leave  
  80199e:	c3                   	ret    

0080199f <sys_getenvid>:

int32 sys_getenvid(void)
{
  80199f:	55                   	push   %ebp
  8019a0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8019a2:	6a 00                	push   $0x0
  8019a4:	6a 00                	push   $0x0
  8019a6:	6a 00                	push   $0x0
  8019a8:	6a 00                	push   $0x0
  8019aa:	6a 00                	push   $0x0
  8019ac:	6a 05                	push   $0x5
  8019ae:	e8 1e fd ff ff       	call   8016d1 <syscall>
  8019b3:	83 c4 18             	add    $0x18,%esp
}
  8019b6:	c9                   	leave  
  8019b7:	c3                   	ret    

008019b8 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019b8:	55                   	push   %ebp
  8019b9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019bb:	6a 00                	push   $0x0
  8019bd:	6a 00                	push   $0x0
  8019bf:	6a 00                	push   $0x0
  8019c1:	6a 00                	push   $0x0
  8019c3:	6a 00                	push   $0x0
  8019c5:	6a 06                	push   $0x6
  8019c7:	e8 05 fd ff ff       	call   8016d1 <syscall>
  8019cc:	83 c4 18             	add    $0x18,%esp
}
  8019cf:	c9                   	leave  
  8019d0:	c3                   	ret    

008019d1 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019d1:	55                   	push   %ebp
  8019d2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019d4:	6a 00                	push   $0x0
  8019d6:	6a 00                	push   $0x0
  8019d8:	6a 00                	push   $0x0
  8019da:	6a 00                	push   $0x0
  8019dc:	6a 00                	push   $0x0
  8019de:	6a 07                	push   $0x7
  8019e0:	e8 ec fc ff ff       	call   8016d1 <syscall>
  8019e5:	83 c4 18             	add    $0x18,%esp
}
  8019e8:	c9                   	leave  
  8019e9:	c3                   	ret    

008019ea <sys_exit_env>:


void sys_exit_env(void)
{
  8019ea:	55                   	push   %ebp
  8019eb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019ed:	6a 00                	push   $0x0
  8019ef:	6a 00                	push   $0x0
  8019f1:	6a 00                	push   $0x0
  8019f3:	6a 00                	push   $0x0
  8019f5:	6a 00                	push   $0x0
  8019f7:	6a 1c                	push   $0x1c
  8019f9:	e8 d3 fc ff ff       	call   8016d1 <syscall>
  8019fe:	83 c4 18             	add    $0x18,%esp
}
  801a01:	90                   	nop
  801a02:	c9                   	leave  
  801a03:	c3                   	ret    

00801a04 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801a04:	55                   	push   %ebp
  801a05:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801a07:	6a 00                	push   $0x0
  801a09:	6a 00                	push   $0x0
  801a0b:	ff 75 10             	pushl  0x10(%ebp)
  801a0e:	ff 75 0c             	pushl  0xc(%ebp)
  801a11:	ff 75 08             	pushl  0x8(%ebp)
  801a14:	6a 13                	push   $0x13
  801a16:	e8 b6 fc ff ff       	call   8016d1 <syscall>
  801a1b:	83 c4 18             	add    $0x18,%esp
	return ;
  801a1e:	90                   	nop
}
  801a1f:	c9                   	leave  
  801a20:	c3                   	ret    

00801a21 <sys_rcr2>:
uint32 sys_rcr2()
{
  801a21:	55                   	push   %ebp
  801a22:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a24:	6a 00                	push   $0x0
  801a26:	6a 00                	push   $0x0
  801a28:	6a 00                	push   $0x0
  801a2a:	6a 00                	push   $0x0
  801a2c:	6a 00                	push   $0x0
  801a2e:	6a 1e                	push   $0x1e
  801a30:	e8 9c fc ff ff       	call   8016d1 <syscall>
  801a35:	83 c4 18             	add    $0x18,%esp
}
  801a38:	c9                   	leave  
  801a39:	c3                   	ret    

00801a3a <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a3a:	55                   	push   %ebp
  801a3b:	89 e5                	mov    %esp,%ebp
  801a3d:	83 ec 04             	sub    $0x4,%esp
  801a40:	8b 45 08             	mov    0x8(%ebp),%eax
  801a43:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a46:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a4a:	6a 00                	push   $0x0
  801a4c:	6a 00                	push   $0x0
  801a4e:	6a 00                	push   $0x0
  801a50:	6a 00                	push   $0x0
  801a52:	50                   	push   %eax
  801a53:	6a 1f                	push   $0x1f
  801a55:	e8 77 fc ff ff       	call   8016d1 <syscall>
  801a5a:	83 c4 18             	add    $0x18,%esp
	return ;
  801a5d:	90                   	nop
}
  801a5e:	c9                   	leave  
  801a5f:	c3                   	ret    

00801a60 <rsttst>:
void rsttst()
{
  801a60:	55                   	push   %ebp
  801a61:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a63:	6a 00                	push   $0x0
  801a65:	6a 00                	push   $0x0
  801a67:	6a 00                	push   $0x0
  801a69:	6a 00                	push   $0x0
  801a6b:	6a 00                	push   $0x0
  801a6d:	6a 21                	push   $0x21
  801a6f:	e8 5d fc ff ff       	call   8016d1 <syscall>
  801a74:	83 c4 18             	add    $0x18,%esp
	return ;
  801a77:	90                   	nop
}
  801a78:	c9                   	leave  
  801a79:	c3                   	ret    

00801a7a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a7a:	55                   	push   %ebp
  801a7b:	89 e5                	mov    %esp,%ebp
  801a7d:	83 ec 04             	sub    $0x4,%esp
  801a80:	8b 45 14             	mov    0x14(%ebp),%eax
  801a83:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a86:	8b 55 18             	mov    0x18(%ebp),%edx
  801a89:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a8d:	52                   	push   %edx
  801a8e:	50                   	push   %eax
  801a8f:	ff 75 10             	pushl  0x10(%ebp)
  801a92:	ff 75 0c             	pushl  0xc(%ebp)
  801a95:	ff 75 08             	pushl  0x8(%ebp)
  801a98:	6a 20                	push   $0x20
  801a9a:	e8 32 fc ff ff       	call   8016d1 <syscall>
  801a9f:	83 c4 18             	add    $0x18,%esp
	return ;
  801aa2:	90                   	nop
}
  801aa3:	c9                   	leave  
  801aa4:	c3                   	ret    

00801aa5 <chktst>:
void chktst(uint32 n)
{
  801aa5:	55                   	push   %ebp
  801aa6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801aa8:	6a 00                	push   $0x0
  801aaa:	6a 00                	push   $0x0
  801aac:	6a 00                	push   $0x0
  801aae:	6a 00                	push   $0x0
  801ab0:	ff 75 08             	pushl  0x8(%ebp)
  801ab3:	6a 22                	push   $0x22
  801ab5:	e8 17 fc ff ff       	call   8016d1 <syscall>
  801aba:	83 c4 18             	add    $0x18,%esp
	return ;
  801abd:	90                   	nop
}
  801abe:	c9                   	leave  
  801abf:	c3                   	ret    

00801ac0 <inctst>:

void inctst()
{
  801ac0:	55                   	push   %ebp
  801ac1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801ac3:	6a 00                	push   $0x0
  801ac5:	6a 00                	push   $0x0
  801ac7:	6a 00                	push   $0x0
  801ac9:	6a 00                	push   $0x0
  801acb:	6a 00                	push   $0x0
  801acd:	6a 23                	push   $0x23
  801acf:	e8 fd fb ff ff       	call   8016d1 <syscall>
  801ad4:	83 c4 18             	add    $0x18,%esp
	return ;
  801ad7:	90                   	nop
}
  801ad8:	c9                   	leave  
  801ad9:	c3                   	ret    

00801ada <gettst>:
uint32 gettst()
{
  801ada:	55                   	push   %ebp
  801adb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801add:	6a 00                	push   $0x0
  801adf:	6a 00                	push   $0x0
  801ae1:	6a 00                	push   $0x0
  801ae3:	6a 00                	push   $0x0
  801ae5:	6a 00                	push   $0x0
  801ae7:	6a 24                	push   $0x24
  801ae9:	e8 e3 fb ff ff       	call   8016d1 <syscall>
  801aee:	83 c4 18             	add    $0x18,%esp
}
  801af1:	c9                   	leave  
  801af2:	c3                   	ret    

00801af3 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801af3:	55                   	push   %ebp
  801af4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801af6:	6a 00                	push   $0x0
  801af8:	6a 00                	push   $0x0
  801afa:	6a 00                	push   $0x0
  801afc:	6a 00                	push   $0x0
  801afe:	6a 00                	push   $0x0
  801b00:	6a 25                	push   $0x25
  801b02:	e8 ca fb ff ff       	call   8016d1 <syscall>
  801b07:	83 c4 18             	add    $0x18,%esp
  801b0a:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801b0f:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801b14:	c9                   	leave  
  801b15:	c3                   	ret    

00801b16 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b16:	55                   	push   %ebp
  801b17:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b19:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1c:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b21:	6a 00                	push   $0x0
  801b23:	6a 00                	push   $0x0
  801b25:	6a 00                	push   $0x0
  801b27:	6a 00                	push   $0x0
  801b29:	ff 75 08             	pushl  0x8(%ebp)
  801b2c:	6a 26                	push   $0x26
  801b2e:	e8 9e fb ff ff       	call   8016d1 <syscall>
  801b33:	83 c4 18             	add    $0x18,%esp
	return ;
  801b36:	90                   	nop
}
  801b37:	c9                   	leave  
  801b38:	c3                   	ret    

00801b39 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b39:	55                   	push   %ebp
  801b3a:	89 e5                	mov    %esp,%ebp
  801b3c:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b3d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b40:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b43:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b46:	8b 45 08             	mov    0x8(%ebp),%eax
  801b49:	6a 00                	push   $0x0
  801b4b:	53                   	push   %ebx
  801b4c:	51                   	push   %ecx
  801b4d:	52                   	push   %edx
  801b4e:	50                   	push   %eax
  801b4f:	6a 27                	push   $0x27
  801b51:	e8 7b fb ff ff       	call   8016d1 <syscall>
  801b56:	83 c4 18             	add    $0x18,%esp
}
  801b59:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b5c:	c9                   	leave  
  801b5d:	c3                   	ret    

00801b5e <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b5e:	55                   	push   %ebp
  801b5f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b61:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b64:	8b 45 08             	mov    0x8(%ebp),%eax
  801b67:	6a 00                	push   $0x0
  801b69:	6a 00                	push   $0x0
  801b6b:	6a 00                	push   $0x0
  801b6d:	52                   	push   %edx
  801b6e:	50                   	push   %eax
  801b6f:	6a 28                	push   $0x28
  801b71:	e8 5b fb ff ff       	call   8016d1 <syscall>
  801b76:	83 c4 18             	add    $0x18,%esp
}
  801b79:	c9                   	leave  
  801b7a:	c3                   	ret    

00801b7b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b7b:	55                   	push   %ebp
  801b7c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b7e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b81:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b84:	8b 45 08             	mov    0x8(%ebp),%eax
  801b87:	6a 00                	push   $0x0
  801b89:	51                   	push   %ecx
  801b8a:	ff 75 10             	pushl  0x10(%ebp)
  801b8d:	52                   	push   %edx
  801b8e:	50                   	push   %eax
  801b8f:	6a 29                	push   $0x29
  801b91:	e8 3b fb ff ff       	call   8016d1 <syscall>
  801b96:	83 c4 18             	add    $0x18,%esp
}
  801b99:	c9                   	leave  
  801b9a:	c3                   	ret    

00801b9b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b9b:	55                   	push   %ebp
  801b9c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b9e:	6a 00                	push   $0x0
  801ba0:	6a 00                	push   $0x0
  801ba2:	ff 75 10             	pushl  0x10(%ebp)
  801ba5:	ff 75 0c             	pushl  0xc(%ebp)
  801ba8:	ff 75 08             	pushl  0x8(%ebp)
  801bab:	6a 12                	push   $0x12
  801bad:	e8 1f fb ff ff       	call   8016d1 <syscall>
  801bb2:	83 c4 18             	add    $0x18,%esp
	return ;
  801bb5:	90                   	nop
}
  801bb6:	c9                   	leave  
  801bb7:	c3                   	ret    

00801bb8 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801bb8:	55                   	push   %ebp
  801bb9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801bbb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bbe:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc1:	6a 00                	push   $0x0
  801bc3:	6a 00                	push   $0x0
  801bc5:	6a 00                	push   $0x0
  801bc7:	52                   	push   %edx
  801bc8:	50                   	push   %eax
  801bc9:	6a 2a                	push   $0x2a
  801bcb:	e8 01 fb ff ff       	call   8016d1 <syscall>
  801bd0:	83 c4 18             	add    $0x18,%esp
	return;
  801bd3:	90                   	nop
}
  801bd4:	c9                   	leave  
  801bd5:	c3                   	ret    

00801bd6 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801bd6:	55                   	push   %ebp
  801bd7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801bd9:	6a 00                	push   $0x0
  801bdb:	6a 00                	push   $0x0
  801bdd:	6a 00                	push   $0x0
  801bdf:	6a 00                	push   $0x0
  801be1:	6a 00                	push   $0x0
  801be3:	6a 2b                	push   $0x2b
  801be5:	e8 e7 fa ff ff       	call   8016d1 <syscall>
  801bea:	83 c4 18             	add    $0x18,%esp
}
  801bed:	c9                   	leave  
  801bee:	c3                   	ret    

00801bef <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801bef:	55                   	push   %ebp
  801bf0:	89 e5                	mov    %esp,%ebp
  801bf2:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801bf5:	83 ec 04             	sub    $0x4,%esp
  801bf8:	68 48 29 80 00       	push   $0x802948
  801bfd:	68 0a 01 00 00       	push   $0x10a
  801c02:	68 58 29 80 00       	push   $0x802958
  801c07:	e8 12 e9 ff ff       	call   80051e <_panic>

00801c0c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801c0c:	55                   	push   %ebp
  801c0d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801c0f:	6a 00                	push   $0x0
  801c11:	6a 00                	push   $0x0
  801c13:	6a 00                	push   $0x0
  801c15:	ff 75 0c             	pushl  0xc(%ebp)
  801c18:	ff 75 08             	pushl  0x8(%ebp)
  801c1b:	6a 33                	push   $0x33
  801c1d:	e8 af fa ff ff       	call   8016d1 <syscall>
  801c22:	83 c4 18             	add    $0x18,%esp
	return;
  801c25:	90                   	nop
}
  801c26:	c9                   	leave  
  801c27:	c3                   	ret    

00801c28 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c28:	55                   	push   %ebp
  801c29:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c2b:	6a 00                	push   $0x0
  801c2d:	6a 00                	push   $0x0
  801c2f:	6a 00                	push   $0x0
  801c31:	ff 75 0c             	pushl  0xc(%ebp)
  801c34:	ff 75 08             	pushl  0x8(%ebp)
  801c37:	6a 34                	push   $0x34
  801c39:	e8 93 fa ff ff       	call   8016d1 <syscall>
  801c3e:	83 c4 18             	add    $0x18,%esp
	return ;
  801c41:	90                   	nop
}
  801c42:	c9                   	leave  
  801c43:	c3                   	ret    

00801c44 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801c44:	55                   	push   %ebp
  801c45:	89 e5                	mov    %esp,%ebp
  801c47:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801c4a:	8b 55 08             	mov    0x8(%ebp),%edx
  801c4d:	89 d0                	mov    %edx,%eax
  801c4f:	c1 e0 02             	shl    $0x2,%eax
  801c52:	01 d0                	add    %edx,%eax
  801c54:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c5b:	01 d0                	add    %edx,%eax
  801c5d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c64:	01 d0                	add    %edx,%eax
  801c66:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c6d:	01 d0                	add    %edx,%eax
  801c6f:	c1 e0 04             	shl    $0x4,%eax
  801c72:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801c75:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c7c:	0f 31                	rdtsc  
  801c7e:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c81:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c84:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c87:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c8a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c8d:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c90:	eb 46                	jmp    801cd8 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c92:	0f 31                	rdtsc  
  801c94:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801c97:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c9a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c9d:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801ca0:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801ca3:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801ca6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ca9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cac:	29 c2                	sub    %eax,%edx
  801cae:	89 d0                	mov    %edx,%eax
  801cb0:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801cb3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801cb6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cb9:	89 d1                	mov    %edx,%ecx
  801cbb:	29 c1                	sub    %eax,%ecx
  801cbd:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801cc0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cc3:	39 c2                	cmp    %eax,%edx
  801cc5:	0f 97 c0             	seta   %al
  801cc8:	0f b6 c0             	movzbl %al,%eax
  801ccb:	29 c1                	sub    %eax,%ecx
  801ccd:	89 c8                	mov    %ecx,%eax
  801ccf:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801cd2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cd5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801cd8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cdb:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801cde:	72 b2                	jb     801c92 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801ce0:	90                   	nop
  801ce1:	c9                   	leave  
  801ce2:	c3                   	ret    

00801ce3 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801ce3:	55                   	push   %ebp
  801ce4:	89 e5                	mov    %esp,%ebp
  801ce6:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801ce9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801cf0:	eb 03                	jmp    801cf5 <busy_wait+0x12>
  801cf2:	ff 45 fc             	incl   -0x4(%ebp)
  801cf5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cf8:	3b 45 08             	cmp    0x8(%ebp),%eax
  801cfb:	72 f5                	jb     801cf2 <busy_wait+0xf>
	return i;
  801cfd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801d00:	c9                   	leave  
  801d01:	c3                   	ret    
  801d02:	66 90                	xchg   %ax,%ax

00801d04 <__udivdi3>:
  801d04:	55                   	push   %ebp
  801d05:	57                   	push   %edi
  801d06:	56                   	push   %esi
  801d07:	53                   	push   %ebx
  801d08:	83 ec 1c             	sub    $0x1c,%esp
  801d0b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801d0f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801d13:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d17:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d1b:	89 ca                	mov    %ecx,%edx
  801d1d:	89 f8                	mov    %edi,%eax
  801d1f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d23:	85 f6                	test   %esi,%esi
  801d25:	75 2d                	jne    801d54 <__udivdi3+0x50>
  801d27:	39 cf                	cmp    %ecx,%edi
  801d29:	77 65                	ja     801d90 <__udivdi3+0x8c>
  801d2b:	89 fd                	mov    %edi,%ebp
  801d2d:	85 ff                	test   %edi,%edi
  801d2f:	75 0b                	jne    801d3c <__udivdi3+0x38>
  801d31:	b8 01 00 00 00       	mov    $0x1,%eax
  801d36:	31 d2                	xor    %edx,%edx
  801d38:	f7 f7                	div    %edi
  801d3a:	89 c5                	mov    %eax,%ebp
  801d3c:	31 d2                	xor    %edx,%edx
  801d3e:	89 c8                	mov    %ecx,%eax
  801d40:	f7 f5                	div    %ebp
  801d42:	89 c1                	mov    %eax,%ecx
  801d44:	89 d8                	mov    %ebx,%eax
  801d46:	f7 f5                	div    %ebp
  801d48:	89 cf                	mov    %ecx,%edi
  801d4a:	89 fa                	mov    %edi,%edx
  801d4c:	83 c4 1c             	add    $0x1c,%esp
  801d4f:	5b                   	pop    %ebx
  801d50:	5e                   	pop    %esi
  801d51:	5f                   	pop    %edi
  801d52:	5d                   	pop    %ebp
  801d53:	c3                   	ret    
  801d54:	39 ce                	cmp    %ecx,%esi
  801d56:	77 28                	ja     801d80 <__udivdi3+0x7c>
  801d58:	0f bd fe             	bsr    %esi,%edi
  801d5b:	83 f7 1f             	xor    $0x1f,%edi
  801d5e:	75 40                	jne    801da0 <__udivdi3+0x9c>
  801d60:	39 ce                	cmp    %ecx,%esi
  801d62:	72 0a                	jb     801d6e <__udivdi3+0x6a>
  801d64:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d68:	0f 87 9e 00 00 00    	ja     801e0c <__udivdi3+0x108>
  801d6e:	b8 01 00 00 00       	mov    $0x1,%eax
  801d73:	89 fa                	mov    %edi,%edx
  801d75:	83 c4 1c             	add    $0x1c,%esp
  801d78:	5b                   	pop    %ebx
  801d79:	5e                   	pop    %esi
  801d7a:	5f                   	pop    %edi
  801d7b:	5d                   	pop    %ebp
  801d7c:	c3                   	ret    
  801d7d:	8d 76 00             	lea    0x0(%esi),%esi
  801d80:	31 ff                	xor    %edi,%edi
  801d82:	31 c0                	xor    %eax,%eax
  801d84:	89 fa                	mov    %edi,%edx
  801d86:	83 c4 1c             	add    $0x1c,%esp
  801d89:	5b                   	pop    %ebx
  801d8a:	5e                   	pop    %esi
  801d8b:	5f                   	pop    %edi
  801d8c:	5d                   	pop    %ebp
  801d8d:	c3                   	ret    
  801d8e:	66 90                	xchg   %ax,%ax
  801d90:	89 d8                	mov    %ebx,%eax
  801d92:	f7 f7                	div    %edi
  801d94:	31 ff                	xor    %edi,%edi
  801d96:	89 fa                	mov    %edi,%edx
  801d98:	83 c4 1c             	add    $0x1c,%esp
  801d9b:	5b                   	pop    %ebx
  801d9c:	5e                   	pop    %esi
  801d9d:	5f                   	pop    %edi
  801d9e:	5d                   	pop    %ebp
  801d9f:	c3                   	ret    
  801da0:	bd 20 00 00 00       	mov    $0x20,%ebp
  801da5:	89 eb                	mov    %ebp,%ebx
  801da7:	29 fb                	sub    %edi,%ebx
  801da9:	89 f9                	mov    %edi,%ecx
  801dab:	d3 e6                	shl    %cl,%esi
  801dad:	89 c5                	mov    %eax,%ebp
  801daf:	88 d9                	mov    %bl,%cl
  801db1:	d3 ed                	shr    %cl,%ebp
  801db3:	89 e9                	mov    %ebp,%ecx
  801db5:	09 f1                	or     %esi,%ecx
  801db7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801dbb:	89 f9                	mov    %edi,%ecx
  801dbd:	d3 e0                	shl    %cl,%eax
  801dbf:	89 c5                	mov    %eax,%ebp
  801dc1:	89 d6                	mov    %edx,%esi
  801dc3:	88 d9                	mov    %bl,%cl
  801dc5:	d3 ee                	shr    %cl,%esi
  801dc7:	89 f9                	mov    %edi,%ecx
  801dc9:	d3 e2                	shl    %cl,%edx
  801dcb:	8b 44 24 08          	mov    0x8(%esp),%eax
  801dcf:	88 d9                	mov    %bl,%cl
  801dd1:	d3 e8                	shr    %cl,%eax
  801dd3:	09 c2                	or     %eax,%edx
  801dd5:	89 d0                	mov    %edx,%eax
  801dd7:	89 f2                	mov    %esi,%edx
  801dd9:	f7 74 24 0c          	divl   0xc(%esp)
  801ddd:	89 d6                	mov    %edx,%esi
  801ddf:	89 c3                	mov    %eax,%ebx
  801de1:	f7 e5                	mul    %ebp
  801de3:	39 d6                	cmp    %edx,%esi
  801de5:	72 19                	jb     801e00 <__udivdi3+0xfc>
  801de7:	74 0b                	je     801df4 <__udivdi3+0xf0>
  801de9:	89 d8                	mov    %ebx,%eax
  801deb:	31 ff                	xor    %edi,%edi
  801ded:	e9 58 ff ff ff       	jmp    801d4a <__udivdi3+0x46>
  801df2:	66 90                	xchg   %ax,%ax
  801df4:	8b 54 24 08          	mov    0x8(%esp),%edx
  801df8:	89 f9                	mov    %edi,%ecx
  801dfa:	d3 e2                	shl    %cl,%edx
  801dfc:	39 c2                	cmp    %eax,%edx
  801dfe:	73 e9                	jae    801de9 <__udivdi3+0xe5>
  801e00:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801e03:	31 ff                	xor    %edi,%edi
  801e05:	e9 40 ff ff ff       	jmp    801d4a <__udivdi3+0x46>
  801e0a:	66 90                	xchg   %ax,%ax
  801e0c:	31 c0                	xor    %eax,%eax
  801e0e:	e9 37 ff ff ff       	jmp    801d4a <__udivdi3+0x46>
  801e13:	90                   	nop

00801e14 <__umoddi3>:
  801e14:	55                   	push   %ebp
  801e15:	57                   	push   %edi
  801e16:	56                   	push   %esi
  801e17:	53                   	push   %ebx
  801e18:	83 ec 1c             	sub    $0x1c,%esp
  801e1b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e1f:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e23:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e27:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e2b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e2f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e33:	89 f3                	mov    %esi,%ebx
  801e35:	89 fa                	mov    %edi,%edx
  801e37:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e3b:	89 34 24             	mov    %esi,(%esp)
  801e3e:	85 c0                	test   %eax,%eax
  801e40:	75 1a                	jne    801e5c <__umoddi3+0x48>
  801e42:	39 f7                	cmp    %esi,%edi
  801e44:	0f 86 a2 00 00 00    	jbe    801eec <__umoddi3+0xd8>
  801e4a:	89 c8                	mov    %ecx,%eax
  801e4c:	89 f2                	mov    %esi,%edx
  801e4e:	f7 f7                	div    %edi
  801e50:	89 d0                	mov    %edx,%eax
  801e52:	31 d2                	xor    %edx,%edx
  801e54:	83 c4 1c             	add    $0x1c,%esp
  801e57:	5b                   	pop    %ebx
  801e58:	5e                   	pop    %esi
  801e59:	5f                   	pop    %edi
  801e5a:	5d                   	pop    %ebp
  801e5b:	c3                   	ret    
  801e5c:	39 f0                	cmp    %esi,%eax
  801e5e:	0f 87 ac 00 00 00    	ja     801f10 <__umoddi3+0xfc>
  801e64:	0f bd e8             	bsr    %eax,%ebp
  801e67:	83 f5 1f             	xor    $0x1f,%ebp
  801e6a:	0f 84 ac 00 00 00    	je     801f1c <__umoddi3+0x108>
  801e70:	bf 20 00 00 00       	mov    $0x20,%edi
  801e75:	29 ef                	sub    %ebp,%edi
  801e77:	89 fe                	mov    %edi,%esi
  801e79:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e7d:	89 e9                	mov    %ebp,%ecx
  801e7f:	d3 e0                	shl    %cl,%eax
  801e81:	89 d7                	mov    %edx,%edi
  801e83:	89 f1                	mov    %esi,%ecx
  801e85:	d3 ef                	shr    %cl,%edi
  801e87:	09 c7                	or     %eax,%edi
  801e89:	89 e9                	mov    %ebp,%ecx
  801e8b:	d3 e2                	shl    %cl,%edx
  801e8d:	89 14 24             	mov    %edx,(%esp)
  801e90:	89 d8                	mov    %ebx,%eax
  801e92:	d3 e0                	shl    %cl,%eax
  801e94:	89 c2                	mov    %eax,%edx
  801e96:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e9a:	d3 e0                	shl    %cl,%eax
  801e9c:	89 44 24 04          	mov    %eax,0x4(%esp)
  801ea0:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ea4:	89 f1                	mov    %esi,%ecx
  801ea6:	d3 e8                	shr    %cl,%eax
  801ea8:	09 d0                	or     %edx,%eax
  801eaa:	d3 eb                	shr    %cl,%ebx
  801eac:	89 da                	mov    %ebx,%edx
  801eae:	f7 f7                	div    %edi
  801eb0:	89 d3                	mov    %edx,%ebx
  801eb2:	f7 24 24             	mull   (%esp)
  801eb5:	89 c6                	mov    %eax,%esi
  801eb7:	89 d1                	mov    %edx,%ecx
  801eb9:	39 d3                	cmp    %edx,%ebx
  801ebb:	0f 82 87 00 00 00    	jb     801f48 <__umoddi3+0x134>
  801ec1:	0f 84 91 00 00 00    	je     801f58 <__umoddi3+0x144>
  801ec7:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ecb:	29 f2                	sub    %esi,%edx
  801ecd:	19 cb                	sbb    %ecx,%ebx
  801ecf:	89 d8                	mov    %ebx,%eax
  801ed1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801ed5:	d3 e0                	shl    %cl,%eax
  801ed7:	89 e9                	mov    %ebp,%ecx
  801ed9:	d3 ea                	shr    %cl,%edx
  801edb:	09 d0                	or     %edx,%eax
  801edd:	89 e9                	mov    %ebp,%ecx
  801edf:	d3 eb                	shr    %cl,%ebx
  801ee1:	89 da                	mov    %ebx,%edx
  801ee3:	83 c4 1c             	add    $0x1c,%esp
  801ee6:	5b                   	pop    %ebx
  801ee7:	5e                   	pop    %esi
  801ee8:	5f                   	pop    %edi
  801ee9:	5d                   	pop    %ebp
  801eea:	c3                   	ret    
  801eeb:	90                   	nop
  801eec:	89 fd                	mov    %edi,%ebp
  801eee:	85 ff                	test   %edi,%edi
  801ef0:	75 0b                	jne    801efd <__umoddi3+0xe9>
  801ef2:	b8 01 00 00 00       	mov    $0x1,%eax
  801ef7:	31 d2                	xor    %edx,%edx
  801ef9:	f7 f7                	div    %edi
  801efb:	89 c5                	mov    %eax,%ebp
  801efd:	89 f0                	mov    %esi,%eax
  801eff:	31 d2                	xor    %edx,%edx
  801f01:	f7 f5                	div    %ebp
  801f03:	89 c8                	mov    %ecx,%eax
  801f05:	f7 f5                	div    %ebp
  801f07:	89 d0                	mov    %edx,%eax
  801f09:	e9 44 ff ff ff       	jmp    801e52 <__umoddi3+0x3e>
  801f0e:	66 90                	xchg   %ax,%ax
  801f10:	89 c8                	mov    %ecx,%eax
  801f12:	89 f2                	mov    %esi,%edx
  801f14:	83 c4 1c             	add    $0x1c,%esp
  801f17:	5b                   	pop    %ebx
  801f18:	5e                   	pop    %esi
  801f19:	5f                   	pop    %edi
  801f1a:	5d                   	pop    %ebp
  801f1b:	c3                   	ret    
  801f1c:	3b 04 24             	cmp    (%esp),%eax
  801f1f:	72 06                	jb     801f27 <__umoddi3+0x113>
  801f21:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f25:	77 0f                	ja     801f36 <__umoddi3+0x122>
  801f27:	89 f2                	mov    %esi,%edx
  801f29:	29 f9                	sub    %edi,%ecx
  801f2b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f2f:	89 14 24             	mov    %edx,(%esp)
  801f32:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f36:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f3a:	8b 14 24             	mov    (%esp),%edx
  801f3d:	83 c4 1c             	add    $0x1c,%esp
  801f40:	5b                   	pop    %ebx
  801f41:	5e                   	pop    %esi
  801f42:	5f                   	pop    %edi
  801f43:	5d                   	pop    %ebp
  801f44:	c3                   	ret    
  801f45:	8d 76 00             	lea    0x0(%esi),%esi
  801f48:	2b 04 24             	sub    (%esp),%eax
  801f4b:	19 fa                	sbb    %edi,%edx
  801f4d:	89 d1                	mov    %edx,%ecx
  801f4f:	89 c6                	mov    %eax,%esi
  801f51:	e9 71 ff ff ff       	jmp    801ec7 <__umoddi3+0xb3>
  801f56:	66 90                	xchg   %ax,%ax
  801f58:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f5c:	72 ea                	jb     801f48 <__umoddi3+0x134>
  801f5e:	89 d9                	mov    %ebx,%ecx
  801f60:	e9 62 ff ff ff       	jmp    801ec7 <__umoddi3+0xb3>
