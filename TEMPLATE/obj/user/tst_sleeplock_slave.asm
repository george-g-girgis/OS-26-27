
obj/user/tst_sleeplock_slave:     file format elf32-i386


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
  800031:	e8 57 02 00 00       	call   80028d <libmain>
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
  80003e:	81 ec 7c 01 00 00    	sub    $0x17c,%esp
	int envID = sys_getenvid();
  800044:	e8 41 19 00 00       	call   80198a <sys_getenvid>
  800049:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Acquire the lock
	char cmd1[64] = "__AcquireSleepLock__";
  80004c:	8d 45 98             	lea    -0x68(%ebp),%eax
  80004f:	bb 50 20 80 00       	mov    $0x802050,%ebx
  800054:	ba 15 00 00 00       	mov    $0x15,%edx
  800059:	89 c7                	mov    %eax,%edi
  80005b:	89 de                	mov    %ebx,%esi
  80005d:	89 d1                	mov    %edx,%ecx
  80005f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800061:	8d 55 ad             	lea    -0x53(%ebp),%edx
  800064:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  800069:	b0 00                	mov    $0x0,%al
  80006b:	89 d7                	mov    %edx,%edi
  80006d:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd1, 0);
  80006f:	83 ec 08             	sub    $0x8,%esp
  800072:	6a 00                	push   $0x0
  800074:	8d 45 98             	lea    -0x68(%ebp),%eax
  800077:	50                   	push   %eax
  800078:	e8 26 1b 00 00       	call   801ba3 <sys_utilities>
  80007d:	83 c4 10             	add    $0x10,%esp
	{
		if (gettst() > 1)
  800080:	e8 40 1a 00 00       	call   801ac5 <gettst>
  800085:	83 f8 01             	cmp    $0x1,%eax
  800088:	76 44                	jbe    8000ce <_main+0x96>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  80008a:	0f 31                	rdtsc  
  80008c:	89 85 44 ff ff ff    	mov    %eax,-0xbc(%ebp)
  800092:	89 95 48 ff ff ff    	mov    %edx,-0xb8(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800098:	8b 85 44 ff ff ff    	mov    -0xbc(%ebp),%eax
  80009e:	8b 95 48 ff ff ff    	mov    -0xb8(%ebp),%edx
  8000a4:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8000a7:	89 55 dc             	mov    %edx,-0x24(%ebp)
		{
			//Other slaves: wait for a while
			env_sleep(RAND(5000, 10000));
  8000aa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8000ad:	b9 88 13 00 00       	mov    $0x1388,%ecx
  8000b2:	ba 00 00 00 00       	mov    $0x0,%edx
  8000b7:	f7 f1                	div    %ecx
  8000b9:	89 d0                	mov    %edx,%eax
  8000bb:	05 88 13 00 00       	add    $0x1388,%eax
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	50                   	push   %eax
  8000c4:	e8 66 1b 00 00       	call   801c2f <env_sleep>
  8000c9:	83 c4 10             	add    $0x10,%esp
  8000cc:	eb 0b                	jmp    8000d9 <_main+0xa1>
		}
		else
		{
			//this is the first slave inside C.S.! so wait until receiving signal from master
			while (gettst() != 1);
  8000ce:	90                   	nop
  8000cf:	e8 f1 19 00 00       	call   801ac5 <gettst>
  8000d4:	83 f8 01             	cmp    $0x1,%eax
  8000d7:	75 f6                	jne    8000cf <_main+0x97>
		}

		//Check lock value inside C.S.
		int lockVal = 0;
  8000d9:	c7 85 54 ff ff ff 00 	movl   $0x0,-0xac(%ebp)
  8000e0:	00 00 00 
		char cmd2[64] = "__GetLockValue__";
  8000e3:	8d 85 84 fe ff ff    	lea    -0x17c(%ebp),%eax
  8000e9:	bb 90 20 80 00       	mov    $0x802090,%ebx
  8000ee:	ba 11 00 00 00       	mov    $0x11,%edx
  8000f3:	89 c7                	mov    %eax,%edi
  8000f5:	89 de                	mov    %ebx,%esi
  8000f7:	89 d1                	mov    %edx,%ecx
  8000f9:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000fb:	8d 95 95 fe ff ff    	lea    -0x16b(%ebp),%edx
  800101:	b9 2f 00 00 00       	mov    $0x2f,%ecx
  800106:	b0 00                	mov    $0x0,%al
  800108:	89 d7                	mov    %edx,%edi
  80010a:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(cmd2, (int)(&lockVal));
  80010c:	8d 85 54 ff ff ff    	lea    -0xac(%ebp),%eax
  800112:	83 ec 08             	sub    $0x8,%esp
  800115:	50                   	push   %eax
  800116:	8d 85 84 fe ff ff    	lea    -0x17c(%ebp),%eax
  80011c:	50                   	push   %eax
  80011d:	e8 81 1a 00 00       	call   801ba3 <sys_utilities>
  800122:	83 c4 10             	add    $0x10,%esp
		if (lockVal != 1)
  800125:	8b 85 54 ff ff ff    	mov    -0xac(%ebp),%eax
  80012b:	83 f8 01             	cmp    $0x1,%eax
  80012e:	74 14                	je     800144 <_main+0x10c>
		{
			panic("%~test sleeplock failed! lock is not held while it's expected to be");
  800130:	83 ec 04             	sub    $0x4,%esp
  800133:	68 60 1f 80 00       	push   $0x801f60
  800138:	6a 20                	push   $0x20
  80013a:	68 a4 1f 80 00       	push   $0x801fa4
  80013f:	e8 c5 03 00 00       	call   800509 <_panic>
		}

		//Validate the number of blocked processes till now
		int numOfBlockedProcesses = 0;
  800144:	c7 85 50 ff ff ff 00 	movl   $0x0,-0xb0(%ebp)
  80014b:	00 00 00 
		char cmd3[64] = "__GetLockQueueSize__";
  80014e:	8d 85 c4 fe ff ff    	lea    -0x13c(%ebp),%eax
  800154:	bb d0 20 80 00       	mov    $0x8020d0,%ebx
  800159:	ba 15 00 00 00       	mov    $0x15,%edx
  80015e:	89 c7                	mov    %eax,%edi
  800160:	89 de                	mov    %ebx,%esi
  800162:	89 d1                	mov    %edx,%ecx
  800164:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800166:	8d 95 d9 fe ff ff    	lea    -0x127(%ebp),%edx
  80016c:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  800171:	b0 00                	mov    $0x0,%al
  800173:	89 d7                	mov    %edx,%edi
  800175:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(cmd3, (uint32)(&numOfBlockedProcesses));
  800177:	8d 85 50 ff ff ff    	lea    -0xb0(%ebp),%eax
  80017d:	83 ec 08             	sub    $0x8,%esp
  800180:	50                   	push   %eax
  800181:	8d 85 c4 fe ff ff    	lea    -0x13c(%ebp),%eax
  800187:	50                   	push   %eax
  800188:	e8 16 1a 00 00       	call   801ba3 <sys_utilities>
  80018d:	83 c4 10             	add    $0x10,%esp
		int numOfFinishedProcesses = gettst() -1 /*since master already incremented it by 1*/;
  800190:	e8 30 19 00 00       	call   801ac5 <gettst>
  800195:	48                   	dec    %eax
  800196:	89 45 e0             	mov    %eax,-0x20(%ebp)
		int numOfSlaves = 0;
  800199:	c7 85 4c ff ff ff 00 	movl   $0x0,-0xb4(%ebp)
  8001a0:	00 00 00 
		char cmd4[64] = "__NumOfSlaves@Get";
  8001a3:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  8001a9:	bb 10 21 80 00       	mov    $0x802110,%ebx
  8001ae:	ba 12 00 00 00       	mov    $0x12,%edx
  8001b3:	89 c7                	mov    %eax,%edi
  8001b5:	89 de                	mov    %ebx,%esi
  8001b7:	89 d1                	mov    %edx,%ecx
  8001b9:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001bb:	8d 95 16 ff ff ff    	lea    -0xea(%ebp),%edx
  8001c1:	b9 2e 00 00 00       	mov    $0x2e,%ecx
  8001c6:	b0 00                	mov    $0x0,%al
  8001c8:	89 d7                	mov    %edx,%edi
  8001ca:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(cmd4, (uint32)(&numOfSlaves));
  8001cc:	8d 85 4c ff ff ff    	lea    -0xb4(%ebp),%eax
  8001d2:	83 ec 08             	sub    $0x8,%esp
  8001d5:	50                   	push   %eax
  8001d6:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  8001dc:	50                   	push   %eax
  8001dd:	e8 c1 19 00 00       	call   801ba3 <sys_utilities>
  8001e2:	83 c4 10             	add    $0x10,%esp

		if (numOfFinishedProcesses + numOfBlockedProcesses != numOfSlaves - 1)
  8001e5:	8b 95 50 ff ff ff    	mov    -0xb0(%ebp),%edx
  8001eb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8001ee:	01 c2                	add    %eax,%edx
  8001f0:	8b 85 4c ff ff ff    	mov    -0xb4(%ebp),%eax
  8001f6:	48                   	dec    %eax
  8001f7:	39 c2                	cmp    %eax,%edx
  8001f9:	74 28                	je     800223 <_main+0x1eb>
		{
			panic("%~test SleepLock failed! inconsistent number of blocked & waken-up processes. #wakenup %d + #blocked %d != #slaves %d", numOfFinishedProcesses, numOfBlockedProcesses, numOfSlaves-1);
  8001fb:	8b 85 4c ff ff ff    	mov    -0xb4(%ebp),%eax
  800201:	8d 50 ff             	lea    -0x1(%eax),%edx
  800204:	8b 85 50 ff ff ff    	mov    -0xb0(%ebp),%eax
  80020a:	83 ec 08             	sub    $0x8,%esp
  80020d:	52                   	push   %edx
  80020e:	50                   	push   %eax
  80020f:	ff 75 e0             	pushl  -0x20(%ebp)
  800212:	68 c0 1f 80 00       	push   $0x801fc0
  800217:	6a 2e                	push   $0x2e
  800219:	68 a4 1f 80 00       	push   $0x801fa4
  80021e:	e8 e6 02 00 00       	call   800509 <_panic>
		}

		//indicates finishing
		inctst();
  800223:	e8 83 18 00 00       	call   801aab <inctst>
	}
	//Release the lock
	char cmd5[64] = "__ReleaseSleepLock__";
  800228:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  80022e:	bb 50 21 80 00       	mov    $0x802150,%ebx
  800233:	ba 15 00 00 00       	mov    $0x15,%edx
  800238:	89 c7                	mov    %eax,%edi
  80023a:	89 de                	mov    %ebx,%esi
  80023c:	89 d1                	mov    %edx,%ecx
  80023e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800240:	8d 95 6d ff ff ff    	lea    -0x93(%ebp),%edx
  800246:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  80024b:	b0 00                	mov    $0x0,%al
  80024d:	89 d7                	mov    %edx,%edi
  80024f:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd5, 0);
  800251:	83 ec 08             	sub    $0x8,%esp
  800254:	6a 00                	push   $0x0
  800256:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  80025c:	50                   	push   %eax
  80025d:	e8 41 19 00 00       	call   801ba3 <sys_utilities>
  800262:	83 c4 10             	add    $0x10,%esp

	cprintf_colored(TEXT_light_magenta, ">>> Slave %d is Finished\n", envID);
  800265:	83 ec 04             	sub    $0x4,%esp
  800268:	ff 75 e4             	pushl  -0x1c(%ebp)
  80026b:	68 36 20 80 00       	push   $0x802036
  800270:	6a 0d                	push   $0xd
  800272:	e8 8d 05 00 00       	call   800804 <cprintf_colored>
  800277:	83 c4 10             	add    $0x10,%esp
	printStats = 0;
  80027a:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800281:	00 00 00 

	return;
  800284:	90                   	nop
}
  800285:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800288:	5b                   	pop    %ebx
  800289:	5e                   	pop    %esi
  80028a:	5f                   	pop    %edi
  80028b:	5d                   	pop    %ebp
  80028c:	c3                   	ret    

0080028d <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80028d:	55                   	push   %ebp
  80028e:	89 e5                	mov    %esp,%ebp
  800290:	57                   	push   %edi
  800291:	56                   	push   %esi
  800292:	53                   	push   %ebx
  800293:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800299:	e8 05 17 00 00       	call   8019a3 <sys_getenvindex>
  80029e:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002a1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002a4:	89 d0                	mov    %edx,%eax
  8002a6:	c1 e0 03             	shl    $0x3,%eax
  8002a9:	01 d0                	add    %edx,%eax
  8002ab:	c1 e0 05             	shl    $0x5,%eax
  8002ae:	01 d0                	add    %edx,%eax
  8002b0:	c1 e0 04             	shl    $0x4,%eax
  8002b3:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002b8:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002bd:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c2:	8a 40 10             	mov    0x10(%eax),%al
  8002c5:	84 c0                	test   %al,%al
  8002c7:	74 0d                	je     8002d6 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002c9:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ce:	83 c0 10             	add    $0x10,%eax
  8002d1:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002d6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002da:	7e 0a                	jle    8002e6 <libmain+0x59>
		binaryname = argv[0];
  8002dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002df:	8b 00                	mov    (%eax),%eax
  8002e1:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8002e6:	83 ec 08             	sub    $0x8,%esp
  8002e9:	ff 75 0c             	pushl  0xc(%ebp)
  8002ec:	ff 75 08             	pushl  0x8(%ebp)
  8002ef:	e8 44 fd ff ff       	call   800038 <_main>
  8002f4:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8002f7:	a1 00 30 80 00       	mov    0x803000,%eax
  8002fc:	85 c0                	test   %eax,%eax
  8002fe:	0f 84 d3 01 00 00    	je     8004d7 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800304:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80030a:	bb 0b 23 80 00       	mov    $0x80230b,%ebx
  80030f:	ba 0e 00 00 00       	mov    $0xe,%edx
  800314:	89 c7                	mov    %eax,%edi
  800316:	89 de                	mov    %ebx,%esi
  800318:	89 d1                	mov    %edx,%ecx
  80031a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80031c:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800322:	b9 56 00 00 00       	mov    $0x56,%ecx
  800327:	b0 00                	mov    $0x0,%al
  800329:	89 d7                	mov    %edx,%edi
  80032b:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80032d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800334:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800337:	83 ec 08             	sub    $0x8,%esp
  80033a:	50                   	push   %eax
  80033b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800341:	50                   	push   %eax
  800342:	e8 5c 18 00 00       	call   801ba3 <sys_utilities>
  800347:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80034a:	e8 dc 13 00 00       	call   80172b <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80034f:	83 ec 0c             	sub    $0xc,%esp
  800352:	68 a8 21 80 00       	push   $0x8021a8
  800357:	e8 7b 04 00 00       	call   8007d7 <cprintf>
  80035c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80035f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800362:	85 c0                	test   %eax,%eax
  800364:	74 58                	je     8003be <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800366:	e8 56 18 00 00       	call   801bc1 <sys_get_optimal_num_faults>
  80036b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80036e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800374:	bb 6f 23 80 00       	mov    $0x80236f,%ebx
  800379:	ba 11 00 00 00       	mov    $0x11,%edx
  80037e:	89 c7                	mov    %eax,%edi
  800380:	89 de                	mov    %ebx,%esi
  800382:	89 d1                	mov    %edx,%ecx
  800384:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800386:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800389:	b9 53 00 00 00       	mov    $0x53,%ecx
  80038e:	b0 00                	mov    $0x0,%al
  800390:	89 d7                	mov    %edx,%edi
  800392:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800394:	83 ec 08             	sub    $0x8,%esp
  800397:	ff 75 dc             	pushl  -0x24(%ebp)
  80039a:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003a0:	50                   	push   %eax
  8003a1:	e8 fd 17 00 00       	call   801ba3 <sys_utilities>
  8003a6:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003a9:	83 ec 08             	sub    $0x8,%esp
  8003ac:	ff 75 dc             	pushl  -0x24(%ebp)
  8003af:	68 d0 21 80 00       	push   $0x8021d0
  8003b4:	e8 1e 04 00 00       	call   8007d7 <cprintf>
  8003b9:	83 c4 10             	add    $0x10,%esp
  8003bc:	eb 59                	jmp    800417 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003be:	a1 20 30 80 00       	mov    0x803020,%eax
  8003c3:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8003c9:	a1 20 30 80 00       	mov    0x803020,%eax
  8003ce:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8003d4:	83 ec 04             	sub    $0x4,%esp
  8003d7:	52                   	push   %edx
  8003d8:	50                   	push   %eax
  8003d9:	68 f4 21 80 00       	push   $0x8021f4
  8003de:	e8 f4 03 00 00       	call   8007d7 <cprintf>
  8003e3:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8003eb:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8003f1:	a1 20 30 80 00       	mov    0x803020,%eax
  8003f6:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8003fc:	a1 20 30 80 00       	mov    0x803020,%eax
  800401:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800407:	51                   	push   %ecx
  800408:	52                   	push   %edx
  800409:	50                   	push   %eax
  80040a:	68 20 22 80 00       	push   $0x802220
  80040f:	e8 c3 03 00 00       	call   8007d7 <cprintf>
  800414:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800417:	a1 20 30 80 00       	mov    0x803020,%eax
  80041c:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800422:	83 ec 08             	sub    $0x8,%esp
  800425:	50                   	push   %eax
  800426:	68 7d 22 80 00       	push   $0x80227d
  80042b:	e8 a7 03 00 00       	call   8007d7 <cprintf>
  800430:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800433:	83 ec 0c             	sub    $0xc,%esp
  800436:	68 96 22 80 00       	push   $0x802296
  80043b:	e8 97 03 00 00       	call   8007d7 <cprintf>
  800440:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800443:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80044a:	eb 28                	jmp    800474 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80044c:	a1 20 30 80 00       	mov    0x803020,%eax
  800451:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800454:	81 c2 74 04 00 00    	add    $0x474,%edx
  80045a:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80045d:	83 ec 04             	sub    $0x4,%esp
  800460:	50                   	push   %eax
  800461:	ff 75 e4             	pushl  -0x1c(%ebp)
  800464:	68 b2 22 80 00       	push   $0x8022b2
  800469:	e8 69 03 00 00       	call   8007d7 <cprintf>
  80046e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800471:	ff 45 e4             	incl   -0x1c(%ebp)
  800474:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800478:	7e d2                	jle    80044c <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80047a:	83 ec 0c             	sub    $0xc,%esp
  80047d:	68 c1 22 80 00       	push   $0x8022c1
  800482:	e8 50 03 00 00       	call   8007d7 <cprintf>
  800487:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80048a:	a1 20 30 80 00       	mov    0x803020,%eax
  80048f:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800495:	83 ec 08             	sub    $0x8,%esp
  800498:	50                   	push   %eax
  800499:	68 c8 22 80 00       	push   $0x8022c8
  80049e:	e8 34 03 00 00       	call   8007d7 <cprintf>
  8004a3:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004a6:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ab:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004b1:	83 ec 08             	sub    $0x8,%esp
  8004b4:	50                   	push   %eax
  8004b5:	68 e8 22 80 00       	push   $0x8022e8
  8004ba:	e8 18 03 00 00       	call   8007d7 <cprintf>
  8004bf:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004c2:	83 ec 0c             	sub    $0xc,%esp
  8004c5:	68 a8 21 80 00       	push   $0x8021a8
  8004ca:	e8 08 03 00 00       	call   8007d7 <cprintf>
  8004cf:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004d2:	e8 6e 12 00 00       	call   801745 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004d7:	e8 1f 00 00 00       	call   8004fb <exit>
}
  8004dc:	90                   	nop
  8004dd:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004e0:	5b                   	pop    %ebx
  8004e1:	5e                   	pop    %esi
  8004e2:	5f                   	pop    %edi
  8004e3:	5d                   	pop    %ebp
  8004e4:	c3                   	ret    

008004e5 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004e5:	55                   	push   %ebp
  8004e6:	89 e5                	mov    %esp,%ebp
  8004e8:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004eb:	83 ec 0c             	sub    $0xc,%esp
  8004ee:	6a 00                	push   $0x0
  8004f0:	e8 7a 14 00 00       	call   80196f <sys_destroy_env>
  8004f5:	83 c4 10             	add    $0x10,%esp
}
  8004f8:	90                   	nop
  8004f9:	c9                   	leave  
  8004fa:	c3                   	ret    

008004fb <exit>:

void
exit(void)
{
  8004fb:	55                   	push   %ebp
  8004fc:	89 e5                	mov    %esp,%ebp
  8004fe:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800501:	e8 cf 14 00 00       	call   8019d5 <sys_exit_env>
}
  800506:	90                   	nop
  800507:	c9                   	leave  
  800508:	c3                   	ret    

00800509 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800509:	55                   	push   %ebp
  80050a:	89 e5                	mov    %esp,%ebp
  80050c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80050f:	8d 45 10             	lea    0x10(%ebp),%eax
  800512:	83 c0 04             	add    $0x4,%eax
  800515:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800518:	a1 28 31 80 00       	mov    0x803128,%eax
  80051d:	85 c0                	test   %eax,%eax
  80051f:	74 16                	je     800537 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800521:	a1 28 31 80 00       	mov    0x803128,%eax
  800526:	83 ec 08             	sub    $0x8,%esp
  800529:	50                   	push   %eax
  80052a:	68 d4 23 80 00       	push   $0x8023d4
  80052f:	e8 a3 02 00 00       	call   8007d7 <cprintf>
  800534:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800537:	a1 04 30 80 00       	mov    0x803004,%eax
  80053c:	83 ec 0c             	sub    $0xc,%esp
  80053f:	ff 75 0c             	pushl  0xc(%ebp)
  800542:	ff 75 08             	pushl  0x8(%ebp)
  800545:	50                   	push   %eax
  800546:	68 dc 23 80 00       	push   $0x8023dc
  80054b:	6a 74                	push   $0x74
  80054d:	e8 b2 02 00 00       	call   800804 <cprintf_colored>
  800552:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800555:	8b 45 10             	mov    0x10(%ebp),%eax
  800558:	83 ec 08             	sub    $0x8,%esp
  80055b:	ff 75 f4             	pushl  -0xc(%ebp)
  80055e:	50                   	push   %eax
  80055f:	e8 04 02 00 00       	call   800768 <vcprintf>
  800564:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800567:	83 ec 08             	sub    $0x8,%esp
  80056a:	6a 00                	push   $0x0
  80056c:	68 04 24 80 00       	push   $0x802404
  800571:	e8 f2 01 00 00       	call   800768 <vcprintf>
  800576:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800579:	e8 7d ff ff ff       	call   8004fb <exit>

	// should not return here
	while (1) ;
  80057e:	eb fe                	jmp    80057e <_panic+0x75>

00800580 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800580:	55                   	push   %ebp
  800581:	89 e5                	mov    %esp,%ebp
  800583:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800586:	a1 20 30 80 00       	mov    0x803020,%eax
  80058b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800591:	8b 45 0c             	mov    0xc(%ebp),%eax
  800594:	39 c2                	cmp    %eax,%edx
  800596:	74 14                	je     8005ac <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800598:	83 ec 04             	sub    $0x4,%esp
  80059b:	68 08 24 80 00       	push   $0x802408
  8005a0:	6a 26                	push   $0x26
  8005a2:	68 54 24 80 00       	push   $0x802454
  8005a7:	e8 5d ff ff ff       	call   800509 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005ac:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005b3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005ba:	e9 c5 00 00 00       	jmp    800684 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005c2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cc:	01 d0                	add    %edx,%eax
  8005ce:	8b 00                	mov    (%eax),%eax
  8005d0:	85 c0                	test   %eax,%eax
  8005d2:	75 08                	jne    8005dc <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8005d4:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005d7:	e9 a5 00 00 00       	jmp    800681 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005dc:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005e3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005ea:	eb 69                	jmp    800655 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005ec:	a1 20 30 80 00       	mov    0x803020,%eax
  8005f1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005f7:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005fa:	89 d0                	mov    %edx,%eax
  8005fc:	01 c0                	add    %eax,%eax
  8005fe:	01 d0                	add    %edx,%eax
  800600:	c1 e0 03             	shl    $0x3,%eax
  800603:	01 c8                	add    %ecx,%eax
  800605:	8a 40 04             	mov    0x4(%eax),%al
  800608:	84 c0                	test   %al,%al
  80060a:	75 46                	jne    800652 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80060c:	a1 20 30 80 00       	mov    0x803020,%eax
  800611:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800617:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80061a:	89 d0                	mov    %edx,%eax
  80061c:	01 c0                	add    %eax,%eax
  80061e:	01 d0                	add    %edx,%eax
  800620:	c1 e0 03             	shl    $0x3,%eax
  800623:	01 c8                	add    %ecx,%eax
  800625:	8b 00                	mov    (%eax),%eax
  800627:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80062a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80062d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800632:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800634:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800637:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80063e:	8b 45 08             	mov    0x8(%ebp),%eax
  800641:	01 c8                	add    %ecx,%eax
  800643:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800645:	39 c2                	cmp    %eax,%edx
  800647:	75 09                	jne    800652 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800649:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800650:	eb 15                	jmp    800667 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800652:	ff 45 e8             	incl   -0x18(%ebp)
  800655:	a1 20 30 80 00       	mov    0x803020,%eax
  80065a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800660:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800663:	39 c2                	cmp    %eax,%edx
  800665:	77 85                	ja     8005ec <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800667:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80066b:	75 14                	jne    800681 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80066d:	83 ec 04             	sub    $0x4,%esp
  800670:	68 60 24 80 00       	push   $0x802460
  800675:	6a 3a                	push   $0x3a
  800677:	68 54 24 80 00       	push   $0x802454
  80067c:	e8 88 fe ff ff       	call   800509 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800681:	ff 45 f0             	incl   -0x10(%ebp)
  800684:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800687:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80068a:	0f 8c 2f ff ff ff    	jl     8005bf <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800690:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800697:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80069e:	eb 26                	jmp    8006c6 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006a0:	a1 20 30 80 00       	mov    0x803020,%eax
  8006a5:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006ab:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006ae:	89 d0                	mov    %edx,%eax
  8006b0:	01 c0                	add    %eax,%eax
  8006b2:	01 d0                	add    %edx,%eax
  8006b4:	c1 e0 03             	shl    $0x3,%eax
  8006b7:	01 c8                	add    %ecx,%eax
  8006b9:	8a 40 04             	mov    0x4(%eax),%al
  8006bc:	3c 01                	cmp    $0x1,%al
  8006be:	75 03                	jne    8006c3 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006c0:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006c3:	ff 45 e0             	incl   -0x20(%ebp)
  8006c6:	a1 20 30 80 00       	mov    0x803020,%eax
  8006cb:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8006d1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006d4:	39 c2                	cmp    %eax,%edx
  8006d6:	77 c8                	ja     8006a0 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006db:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006de:	74 14                	je     8006f4 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006e0:	83 ec 04             	sub    $0x4,%esp
  8006e3:	68 b4 24 80 00       	push   $0x8024b4
  8006e8:	6a 44                	push   $0x44
  8006ea:	68 54 24 80 00       	push   $0x802454
  8006ef:	e8 15 fe ff ff       	call   800509 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006f4:	90                   	nop
  8006f5:	c9                   	leave  
  8006f6:	c3                   	ret    

008006f7 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006f7:	55                   	push   %ebp
  8006f8:	89 e5                	mov    %esp,%ebp
  8006fa:	53                   	push   %ebx
  8006fb:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800701:	8b 00                	mov    (%eax),%eax
  800703:	8d 48 01             	lea    0x1(%eax),%ecx
  800706:	8b 55 0c             	mov    0xc(%ebp),%edx
  800709:	89 0a                	mov    %ecx,(%edx)
  80070b:	8b 55 08             	mov    0x8(%ebp),%edx
  80070e:	88 d1                	mov    %dl,%cl
  800710:	8b 55 0c             	mov    0xc(%ebp),%edx
  800713:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800717:	8b 45 0c             	mov    0xc(%ebp),%eax
  80071a:	8b 00                	mov    (%eax),%eax
  80071c:	3d ff 00 00 00       	cmp    $0xff,%eax
  800721:	75 30                	jne    800753 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800723:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800729:	a0 40 30 80 00       	mov    0x803040,%al
  80072e:	0f b6 c0             	movzbl %al,%eax
  800731:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800734:	8b 09                	mov    (%ecx),%ecx
  800736:	89 cb                	mov    %ecx,%ebx
  800738:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80073b:	83 c1 08             	add    $0x8,%ecx
  80073e:	52                   	push   %edx
  80073f:	50                   	push   %eax
  800740:	53                   	push   %ebx
  800741:	51                   	push   %ecx
  800742:	e8 a0 0f 00 00       	call   8016e7 <sys_cputs>
  800747:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80074a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80074d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800753:	8b 45 0c             	mov    0xc(%ebp),%eax
  800756:	8b 40 04             	mov    0x4(%eax),%eax
  800759:	8d 50 01             	lea    0x1(%eax),%edx
  80075c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80075f:	89 50 04             	mov    %edx,0x4(%eax)
}
  800762:	90                   	nop
  800763:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800766:	c9                   	leave  
  800767:	c3                   	ret    

00800768 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800768:	55                   	push   %ebp
  800769:	89 e5                	mov    %esp,%ebp
  80076b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800771:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800778:	00 00 00 
	b.cnt = 0;
  80077b:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800782:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800785:	ff 75 0c             	pushl  0xc(%ebp)
  800788:	ff 75 08             	pushl  0x8(%ebp)
  80078b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800791:	50                   	push   %eax
  800792:	68 f7 06 80 00       	push   $0x8006f7
  800797:	e8 5a 02 00 00       	call   8009f6 <vprintfmt>
  80079c:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80079f:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8007a5:	a0 40 30 80 00       	mov    0x803040,%al
  8007aa:	0f b6 c0             	movzbl %al,%eax
  8007ad:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007b3:	52                   	push   %edx
  8007b4:	50                   	push   %eax
  8007b5:	51                   	push   %ecx
  8007b6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007bc:	83 c0 08             	add    $0x8,%eax
  8007bf:	50                   	push   %eax
  8007c0:	e8 22 0f 00 00       	call   8016e7 <sys_cputs>
  8007c5:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007c8:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8007cf:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007d5:	c9                   	leave  
  8007d6:	c3                   	ret    

008007d7 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007d7:	55                   	push   %ebp
  8007d8:	89 e5                	mov    %esp,%ebp
  8007da:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007dd:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8007e4:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ed:	83 ec 08             	sub    $0x8,%esp
  8007f0:	ff 75 f4             	pushl  -0xc(%ebp)
  8007f3:	50                   	push   %eax
  8007f4:	e8 6f ff ff ff       	call   800768 <vcprintf>
  8007f9:	83 c4 10             	add    $0x10,%esp
  8007fc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8007ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800802:	c9                   	leave  
  800803:	c3                   	ret    

00800804 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800804:	55                   	push   %ebp
  800805:	89 e5                	mov    %esp,%ebp
  800807:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80080a:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800811:	8b 45 08             	mov    0x8(%ebp),%eax
  800814:	c1 e0 08             	shl    $0x8,%eax
  800817:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  80081c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80081f:	83 c0 04             	add    $0x4,%eax
  800822:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800825:	8b 45 0c             	mov    0xc(%ebp),%eax
  800828:	83 ec 08             	sub    $0x8,%esp
  80082b:	ff 75 f4             	pushl  -0xc(%ebp)
  80082e:	50                   	push   %eax
  80082f:	e8 34 ff ff ff       	call   800768 <vcprintf>
  800834:	83 c4 10             	add    $0x10,%esp
  800837:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80083a:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800841:	07 00 00 

	return cnt;
  800844:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800847:	c9                   	leave  
  800848:	c3                   	ret    

00800849 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800849:	55                   	push   %ebp
  80084a:	89 e5                	mov    %esp,%ebp
  80084c:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80084f:	e8 d7 0e 00 00       	call   80172b <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800854:	8d 45 0c             	lea    0xc(%ebp),%eax
  800857:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80085a:	8b 45 08             	mov    0x8(%ebp),%eax
  80085d:	83 ec 08             	sub    $0x8,%esp
  800860:	ff 75 f4             	pushl  -0xc(%ebp)
  800863:	50                   	push   %eax
  800864:	e8 ff fe ff ff       	call   800768 <vcprintf>
  800869:	83 c4 10             	add    $0x10,%esp
  80086c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80086f:	e8 d1 0e 00 00       	call   801745 <sys_unlock_cons>
	return cnt;
  800874:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800877:	c9                   	leave  
  800878:	c3                   	ret    

00800879 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800879:	55                   	push   %ebp
  80087a:	89 e5                	mov    %esp,%ebp
  80087c:	53                   	push   %ebx
  80087d:	83 ec 14             	sub    $0x14,%esp
  800880:	8b 45 10             	mov    0x10(%ebp),%eax
  800883:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800886:	8b 45 14             	mov    0x14(%ebp),%eax
  800889:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80088c:	8b 45 18             	mov    0x18(%ebp),%eax
  80088f:	ba 00 00 00 00       	mov    $0x0,%edx
  800894:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800897:	77 55                	ja     8008ee <printnum+0x75>
  800899:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80089c:	72 05                	jb     8008a3 <printnum+0x2a>
  80089e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008a1:	77 4b                	ja     8008ee <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008a3:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008a6:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008a9:	8b 45 18             	mov    0x18(%ebp),%eax
  8008ac:	ba 00 00 00 00       	mov    $0x0,%edx
  8008b1:	52                   	push   %edx
  8008b2:	50                   	push   %eax
  8008b3:	ff 75 f4             	pushl  -0xc(%ebp)
  8008b6:	ff 75 f0             	pushl  -0x10(%ebp)
  8008b9:	e8 32 14 00 00       	call   801cf0 <__udivdi3>
  8008be:	83 c4 10             	add    $0x10,%esp
  8008c1:	83 ec 04             	sub    $0x4,%esp
  8008c4:	ff 75 20             	pushl  0x20(%ebp)
  8008c7:	53                   	push   %ebx
  8008c8:	ff 75 18             	pushl  0x18(%ebp)
  8008cb:	52                   	push   %edx
  8008cc:	50                   	push   %eax
  8008cd:	ff 75 0c             	pushl  0xc(%ebp)
  8008d0:	ff 75 08             	pushl  0x8(%ebp)
  8008d3:	e8 a1 ff ff ff       	call   800879 <printnum>
  8008d8:	83 c4 20             	add    $0x20,%esp
  8008db:	eb 1a                	jmp    8008f7 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008dd:	83 ec 08             	sub    $0x8,%esp
  8008e0:	ff 75 0c             	pushl  0xc(%ebp)
  8008e3:	ff 75 20             	pushl  0x20(%ebp)
  8008e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e9:	ff d0                	call   *%eax
  8008eb:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008ee:	ff 4d 1c             	decl   0x1c(%ebp)
  8008f1:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008f5:	7f e6                	jg     8008dd <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008f7:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008fa:	bb 00 00 00 00       	mov    $0x0,%ebx
  8008ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800902:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800905:	53                   	push   %ebx
  800906:	51                   	push   %ecx
  800907:	52                   	push   %edx
  800908:	50                   	push   %eax
  800909:	e8 f2 14 00 00       	call   801e00 <__umoddi3>
  80090e:	83 c4 10             	add    $0x10,%esp
  800911:	05 14 27 80 00       	add    $0x802714,%eax
  800916:	8a 00                	mov    (%eax),%al
  800918:	0f be c0             	movsbl %al,%eax
  80091b:	83 ec 08             	sub    $0x8,%esp
  80091e:	ff 75 0c             	pushl  0xc(%ebp)
  800921:	50                   	push   %eax
  800922:	8b 45 08             	mov    0x8(%ebp),%eax
  800925:	ff d0                	call   *%eax
  800927:	83 c4 10             	add    $0x10,%esp
}
  80092a:	90                   	nop
  80092b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80092e:	c9                   	leave  
  80092f:	c3                   	ret    

00800930 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800930:	55                   	push   %ebp
  800931:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800933:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800937:	7e 1c                	jle    800955 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800939:	8b 45 08             	mov    0x8(%ebp),%eax
  80093c:	8b 00                	mov    (%eax),%eax
  80093e:	8d 50 08             	lea    0x8(%eax),%edx
  800941:	8b 45 08             	mov    0x8(%ebp),%eax
  800944:	89 10                	mov    %edx,(%eax)
  800946:	8b 45 08             	mov    0x8(%ebp),%eax
  800949:	8b 00                	mov    (%eax),%eax
  80094b:	83 e8 08             	sub    $0x8,%eax
  80094e:	8b 50 04             	mov    0x4(%eax),%edx
  800951:	8b 00                	mov    (%eax),%eax
  800953:	eb 40                	jmp    800995 <getuint+0x65>
	else if (lflag)
  800955:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800959:	74 1e                	je     800979 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80095b:	8b 45 08             	mov    0x8(%ebp),%eax
  80095e:	8b 00                	mov    (%eax),%eax
  800960:	8d 50 04             	lea    0x4(%eax),%edx
  800963:	8b 45 08             	mov    0x8(%ebp),%eax
  800966:	89 10                	mov    %edx,(%eax)
  800968:	8b 45 08             	mov    0x8(%ebp),%eax
  80096b:	8b 00                	mov    (%eax),%eax
  80096d:	83 e8 04             	sub    $0x4,%eax
  800970:	8b 00                	mov    (%eax),%eax
  800972:	ba 00 00 00 00       	mov    $0x0,%edx
  800977:	eb 1c                	jmp    800995 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800979:	8b 45 08             	mov    0x8(%ebp),%eax
  80097c:	8b 00                	mov    (%eax),%eax
  80097e:	8d 50 04             	lea    0x4(%eax),%edx
  800981:	8b 45 08             	mov    0x8(%ebp),%eax
  800984:	89 10                	mov    %edx,(%eax)
  800986:	8b 45 08             	mov    0x8(%ebp),%eax
  800989:	8b 00                	mov    (%eax),%eax
  80098b:	83 e8 04             	sub    $0x4,%eax
  80098e:	8b 00                	mov    (%eax),%eax
  800990:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800995:	5d                   	pop    %ebp
  800996:	c3                   	ret    

00800997 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800997:	55                   	push   %ebp
  800998:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80099a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80099e:	7e 1c                	jle    8009bc <getint+0x25>
		return va_arg(*ap, long long);
  8009a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a3:	8b 00                	mov    (%eax),%eax
  8009a5:	8d 50 08             	lea    0x8(%eax),%edx
  8009a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ab:	89 10                	mov    %edx,(%eax)
  8009ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b0:	8b 00                	mov    (%eax),%eax
  8009b2:	83 e8 08             	sub    $0x8,%eax
  8009b5:	8b 50 04             	mov    0x4(%eax),%edx
  8009b8:	8b 00                	mov    (%eax),%eax
  8009ba:	eb 38                	jmp    8009f4 <getint+0x5d>
	else if (lflag)
  8009bc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009c0:	74 1a                	je     8009dc <getint+0x45>
		return va_arg(*ap, long);
  8009c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c5:	8b 00                	mov    (%eax),%eax
  8009c7:	8d 50 04             	lea    0x4(%eax),%edx
  8009ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cd:	89 10                	mov    %edx,(%eax)
  8009cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d2:	8b 00                	mov    (%eax),%eax
  8009d4:	83 e8 04             	sub    $0x4,%eax
  8009d7:	8b 00                	mov    (%eax),%eax
  8009d9:	99                   	cltd   
  8009da:	eb 18                	jmp    8009f4 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009df:	8b 00                	mov    (%eax),%eax
  8009e1:	8d 50 04             	lea    0x4(%eax),%edx
  8009e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e7:	89 10                	mov    %edx,(%eax)
  8009e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ec:	8b 00                	mov    (%eax),%eax
  8009ee:	83 e8 04             	sub    $0x4,%eax
  8009f1:	8b 00                	mov    (%eax),%eax
  8009f3:	99                   	cltd   
}
  8009f4:	5d                   	pop    %ebp
  8009f5:	c3                   	ret    

008009f6 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009f6:	55                   	push   %ebp
  8009f7:	89 e5                	mov    %esp,%ebp
  8009f9:	56                   	push   %esi
  8009fa:	53                   	push   %ebx
  8009fb:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009fe:	eb 17                	jmp    800a17 <vprintfmt+0x21>
			if (ch == '\0')
  800a00:	85 db                	test   %ebx,%ebx
  800a02:	0f 84 c1 03 00 00    	je     800dc9 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a08:	83 ec 08             	sub    $0x8,%esp
  800a0b:	ff 75 0c             	pushl  0xc(%ebp)
  800a0e:	53                   	push   %ebx
  800a0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a12:	ff d0                	call   *%eax
  800a14:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a17:	8b 45 10             	mov    0x10(%ebp),%eax
  800a1a:	8d 50 01             	lea    0x1(%eax),%edx
  800a1d:	89 55 10             	mov    %edx,0x10(%ebp)
  800a20:	8a 00                	mov    (%eax),%al
  800a22:	0f b6 d8             	movzbl %al,%ebx
  800a25:	83 fb 25             	cmp    $0x25,%ebx
  800a28:	75 d6                	jne    800a00 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a2a:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a2e:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a35:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a3c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a43:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a4a:	8b 45 10             	mov    0x10(%ebp),%eax
  800a4d:	8d 50 01             	lea    0x1(%eax),%edx
  800a50:	89 55 10             	mov    %edx,0x10(%ebp)
  800a53:	8a 00                	mov    (%eax),%al
  800a55:	0f b6 d8             	movzbl %al,%ebx
  800a58:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a5b:	83 f8 5b             	cmp    $0x5b,%eax
  800a5e:	0f 87 3d 03 00 00    	ja     800da1 <vprintfmt+0x3ab>
  800a64:	8b 04 85 38 27 80 00 	mov    0x802738(,%eax,4),%eax
  800a6b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a6d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a71:	eb d7                	jmp    800a4a <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a73:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a77:	eb d1                	jmp    800a4a <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a79:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a80:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a83:	89 d0                	mov    %edx,%eax
  800a85:	c1 e0 02             	shl    $0x2,%eax
  800a88:	01 d0                	add    %edx,%eax
  800a8a:	01 c0                	add    %eax,%eax
  800a8c:	01 d8                	add    %ebx,%eax
  800a8e:	83 e8 30             	sub    $0x30,%eax
  800a91:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a94:	8b 45 10             	mov    0x10(%ebp),%eax
  800a97:	8a 00                	mov    (%eax),%al
  800a99:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a9c:	83 fb 2f             	cmp    $0x2f,%ebx
  800a9f:	7e 3e                	jle    800adf <vprintfmt+0xe9>
  800aa1:	83 fb 39             	cmp    $0x39,%ebx
  800aa4:	7f 39                	jg     800adf <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800aa6:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800aa9:	eb d5                	jmp    800a80 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800aab:	8b 45 14             	mov    0x14(%ebp),%eax
  800aae:	83 c0 04             	add    $0x4,%eax
  800ab1:	89 45 14             	mov    %eax,0x14(%ebp)
  800ab4:	8b 45 14             	mov    0x14(%ebp),%eax
  800ab7:	83 e8 04             	sub    $0x4,%eax
  800aba:	8b 00                	mov    (%eax),%eax
  800abc:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800abf:	eb 1f                	jmp    800ae0 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800ac1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ac5:	79 83                	jns    800a4a <vprintfmt+0x54>
				width = 0;
  800ac7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800ace:	e9 77 ff ff ff       	jmp    800a4a <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800ad3:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800ada:	e9 6b ff ff ff       	jmp    800a4a <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800adf:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800ae0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ae4:	0f 89 60 ff ff ff    	jns    800a4a <vprintfmt+0x54>
				width = precision, precision = -1;
  800aea:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800aed:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800af0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800af7:	e9 4e ff ff ff       	jmp    800a4a <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800afc:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800aff:	e9 46 ff ff ff       	jmp    800a4a <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b04:	8b 45 14             	mov    0x14(%ebp),%eax
  800b07:	83 c0 04             	add    $0x4,%eax
  800b0a:	89 45 14             	mov    %eax,0x14(%ebp)
  800b0d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b10:	83 e8 04             	sub    $0x4,%eax
  800b13:	8b 00                	mov    (%eax),%eax
  800b15:	83 ec 08             	sub    $0x8,%esp
  800b18:	ff 75 0c             	pushl  0xc(%ebp)
  800b1b:	50                   	push   %eax
  800b1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1f:	ff d0                	call   *%eax
  800b21:	83 c4 10             	add    $0x10,%esp
			break;
  800b24:	e9 9b 02 00 00       	jmp    800dc4 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b29:	8b 45 14             	mov    0x14(%ebp),%eax
  800b2c:	83 c0 04             	add    $0x4,%eax
  800b2f:	89 45 14             	mov    %eax,0x14(%ebp)
  800b32:	8b 45 14             	mov    0x14(%ebp),%eax
  800b35:	83 e8 04             	sub    $0x4,%eax
  800b38:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b3a:	85 db                	test   %ebx,%ebx
  800b3c:	79 02                	jns    800b40 <vprintfmt+0x14a>
				err = -err;
  800b3e:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b40:	83 fb 64             	cmp    $0x64,%ebx
  800b43:	7f 0b                	jg     800b50 <vprintfmt+0x15a>
  800b45:	8b 34 9d 80 25 80 00 	mov    0x802580(,%ebx,4),%esi
  800b4c:	85 f6                	test   %esi,%esi
  800b4e:	75 19                	jne    800b69 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b50:	53                   	push   %ebx
  800b51:	68 25 27 80 00       	push   $0x802725
  800b56:	ff 75 0c             	pushl  0xc(%ebp)
  800b59:	ff 75 08             	pushl  0x8(%ebp)
  800b5c:	e8 70 02 00 00       	call   800dd1 <printfmt>
  800b61:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b64:	e9 5b 02 00 00       	jmp    800dc4 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b69:	56                   	push   %esi
  800b6a:	68 2e 27 80 00       	push   $0x80272e
  800b6f:	ff 75 0c             	pushl  0xc(%ebp)
  800b72:	ff 75 08             	pushl  0x8(%ebp)
  800b75:	e8 57 02 00 00       	call   800dd1 <printfmt>
  800b7a:	83 c4 10             	add    $0x10,%esp
			break;
  800b7d:	e9 42 02 00 00       	jmp    800dc4 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b82:	8b 45 14             	mov    0x14(%ebp),%eax
  800b85:	83 c0 04             	add    $0x4,%eax
  800b88:	89 45 14             	mov    %eax,0x14(%ebp)
  800b8b:	8b 45 14             	mov    0x14(%ebp),%eax
  800b8e:	83 e8 04             	sub    $0x4,%eax
  800b91:	8b 30                	mov    (%eax),%esi
  800b93:	85 f6                	test   %esi,%esi
  800b95:	75 05                	jne    800b9c <vprintfmt+0x1a6>
				p = "(null)";
  800b97:	be 31 27 80 00       	mov    $0x802731,%esi
			if (width > 0 && padc != '-')
  800b9c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ba0:	7e 6d                	jle    800c0f <vprintfmt+0x219>
  800ba2:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ba6:	74 67                	je     800c0f <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ba8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bab:	83 ec 08             	sub    $0x8,%esp
  800bae:	50                   	push   %eax
  800baf:	56                   	push   %esi
  800bb0:	e8 1e 03 00 00       	call   800ed3 <strnlen>
  800bb5:	83 c4 10             	add    $0x10,%esp
  800bb8:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800bbb:	eb 16                	jmp    800bd3 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bbd:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bc1:	83 ec 08             	sub    $0x8,%esp
  800bc4:	ff 75 0c             	pushl  0xc(%ebp)
  800bc7:	50                   	push   %eax
  800bc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcb:	ff d0                	call   *%eax
  800bcd:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800bd0:	ff 4d e4             	decl   -0x1c(%ebp)
  800bd3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bd7:	7f e4                	jg     800bbd <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bd9:	eb 34                	jmp    800c0f <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800bdb:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800bdf:	74 1c                	je     800bfd <vprintfmt+0x207>
  800be1:	83 fb 1f             	cmp    $0x1f,%ebx
  800be4:	7e 05                	jle    800beb <vprintfmt+0x1f5>
  800be6:	83 fb 7e             	cmp    $0x7e,%ebx
  800be9:	7e 12                	jle    800bfd <vprintfmt+0x207>
					putch('?', putdat);
  800beb:	83 ec 08             	sub    $0x8,%esp
  800bee:	ff 75 0c             	pushl  0xc(%ebp)
  800bf1:	6a 3f                	push   $0x3f
  800bf3:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf6:	ff d0                	call   *%eax
  800bf8:	83 c4 10             	add    $0x10,%esp
  800bfb:	eb 0f                	jmp    800c0c <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800bfd:	83 ec 08             	sub    $0x8,%esp
  800c00:	ff 75 0c             	pushl  0xc(%ebp)
  800c03:	53                   	push   %ebx
  800c04:	8b 45 08             	mov    0x8(%ebp),%eax
  800c07:	ff d0                	call   *%eax
  800c09:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c0c:	ff 4d e4             	decl   -0x1c(%ebp)
  800c0f:	89 f0                	mov    %esi,%eax
  800c11:	8d 70 01             	lea    0x1(%eax),%esi
  800c14:	8a 00                	mov    (%eax),%al
  800c16:	0f be d8             	movsbl %al,%ebx
  800c19:	85 db                	test   %ebx,%ebx
  800c1b:	74 24                	je     800c41 <vprintfmt+0x24b>
  800c1d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c21:	78 b8                	js     800bdb <vprintfmt+0x1e5>
  800c23:	ff 4d e0             	decl   -0x20(%ebp)
  800c26:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c2a:	79 af                	jns    800bdb <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c2c:	eb 13                	jmp    800c41 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c2e:	83 ec 08             	sub    $0x8,%esp
  800c31:	ff 75 0c             	pushl  0xc(%ebp)
  800c34:	6a 20                	push   $0x20
  800c36:	8b 45 08             	mov    0x8(%ebp),%eax
  800c39:	ff d0                	call   *%eax
  800c3b:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c3e:	ff 4d e4             	decl   -0x1c(%ebp)
  800c41:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c45:	7f e7                	jg     800c2e <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c47:	e9 78 01 00 00       	jmp    800dc4 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c4c:	83 ec 08             	sub    $0x8,%esp
  800c4f:	ff 75 e8             	pushl  -0x18(%ebp)
  800c52:	8d 45 14             	lea    0x14(%ebp),%eax
  800c55:	50                   	push   %eax
  800c56:	e8 3c fd ff ff       	call   800997 <getint>
  800c5b:	83 c4 10             	add    $0x10,%esp
  800c5e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c61:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c64:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c67:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c6a:	85 d2                	test   %edx,%edx
  800c6c:	79 23                	jns    800c91 <vprintfmt+0x29b>
				putch('-', putdat);
  800c6e:	83 ec 08             	sub    $0x8,%esp
  800c71:	ff 75 0c             	pushl  0xc(%ebp)
  800c74:	6a 2d                	push   $0x2d
  800c76:	8b 45 08             	mov    0x8(%ebp),%eax
  800c79:	ff d0                	call   *%eax
  800c7b:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c7e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c81:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c84:	f7 d8                	neg    %eax
  800c86:	83 d2 00             	adc    $0x0,%edx
  800c89:	f7 da                	neg    %edx
  800c8b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c8e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c91:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c98:	e9 bc 00 00 00       	jmp    800d59 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c9d:	83 ec 08             	sub    $0x8,%esp
  800ca0:	ff 75 e8             	pushl  -0x18(%ebp)
  800ca3:	8d 45 14             	lea    0x14(%ebp),%eax
  800ca6:	50                   	push   %eax
  800ca7:	e8 84 fc ff ff       	call   800930 <getuint>
  800cac:	83 c4 10             	add    $0x10,%esp
  800caf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cb2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800cb5:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cbc:	e9 98 00 00 00       	jmp    800d59 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cc1:	83 ec 08             	sub    $0x8,%esp
  800cc4:	ff 75 0c             	pushl  0xc(%ebp)
  800cc7:	6a 58                	push   $0x58
  800cc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccc:	ff d0                	call   *%eax
  800cce:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cd1:	83 ec 08             	sub    $0x8,%esp
  800cd4:	ff 75 0c             	pushl  0xc(%ebp)
  800cd7:	6a 58                	push   $0x58
  800cd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdc:	ff d0                	call   *%eax
  800cde:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ce1:	83 ec 08             	sub    $0x8,%esp
  800ce4:	ff 75 0c             	pushl  0xc(%ebp)
  800ce7:	6a 58                	push   $0x58
  800ce9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cec:	ff d0                	call   *%eax
  800cee:	83 c4 10             	add    $0x10,%esp
			break;
  800cf1:	e9 ce 00 00 00       	jmp    800dc4 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cf6:	83 ec 08             	sub    $0x8,%esp
  800cf9:	ff 75 0c             	pushl  0xc(%ebp)
  800cfc:	6a 30                	push   $0x30
  800cfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800d01:	ff d0                	call   *%eax
  800d03:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d06:	83 ec 08             	sub    $0x8,%esp
  800d09:	ff 75 0c             	pushl  0xc(%ebp)
  800d0c:	6a 78                	push   $0x78
  800d0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d11:	ff d0                	call   *%eax
  800d13:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d16:	8b 45 14             	mov    0x14(%ebp),%eax
  800d19:	83 c0 04             	add    $0x4,%eax
  800d1c:	89 45 14             	mov    %eax,0x14(%ebp)
  800d1f:	8b 45 14             	mov    0x14(%ebp),%eax
  800d22:	83 e8 04             	sub    $0x4,%eax
  800d25:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d27:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d2a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d31:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d38:	eb 1f                	jmp    800d59 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d3a:	83 ec 08             	sub    $0x8,%esp
  800d3d:	ff 75 e8             	pushl  -0x18(%ebp)
  800d40:	8d 45 14             	lea    0x14(%ebp),%eax
  800d43:	50                   	push   %eax
  800d44:	e8 e7 fb ff ff       	call   800930 <getuint>
  800d49:	83 c4 10             	add    $0x10,%esp
  800d4c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d4f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d52:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d59:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d5d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d60:	83 ec 04             	sub    $0x4,%esp
  800d63:	52                   	push   %edx
  800d64:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d67:	50                   	push   %eax
  800d68:	ff 75 f4             	pushl  -0xc(%ebp)
  800d6b:	ff 75 f0             	pushl  -0x10(%ebp)
  800d6e:	ff 75 0c             	pushl  0xc(%ebp)
  800d71:	ff 75 08             	pushl  0x8(%ebp)
  800d74:	e8 00 fb ff ff       	call   800879 <printnum>
  800d79:	83 c4 20             	add    $0x20,%esp
			break;
  800d7c:	eb 46                	jmp    800dc4 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d7e:	83 ec 08             	sub    $0x8,%esp
  800d81:	ff 75 0c             	pushl  0xc(%ebp)
  800d84:	53                   	push   %ebx
  800d85:	8b 45 08             	mov    0x8(%ebp),%eax
  800d88:	ff d0                	call   *%eax
  800d8a:	83 c4 10             	add    $0x10,%esp
			break;
  800d8d:	eb 35                	jmp    800dc4 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d8f:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800d96:	eb 2c                	jmp    800dc4 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d98:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800d9f:	eb 23                	jmp    800dc4 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800da1:	83 ec 08             	sub    $0x8,%esp
  800da4:	ff 75 0c             	pushl  0xc(%ebp)
  800da7:	6a 25                	push   $0x25
  800da9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dac:	ff d0                	call   *%eax
  800dae:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800db1:	ff 4d 10             	decl   0x10(%ebp)
  800db4:	eb 03                	jmp    800db9 <vprintfmt+0x3c3>
  800db6:	ff 4d 10             	decl   0x10(%ebp)
  800db9:	8b 45 10             	mov    0x10(%ebp),%eax
  800dbc:	48                   	dec    %eax
  800dbd:	8a 00                	mov    (%eax),%al
  800dbf:	3c 25                	cmp    $0x25,%al
  800dc1:	75 f3                	jne    800db6 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800dc3:	90                   	nop
		}
	}
  800dc4:	e9 35 fc ff ff       	jmp    8009fe <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800dc9:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800dca:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800dcd:	5b                   	pop    %ebx
  800dce:	5e                   	pop    %esi
  800dcf:	5d                   	pop    %ebp
  800dd0:	c3                   	ret    

00800dd1 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800dd1:	55                   	push   %ebp
  800dd2:	89 e5                	mov    %esp,%ebp
  800dd4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800dd7:	8d 45 10             	lea    0x10(%ebp),%eax
  800dda:	83 c0 04             	add    $0x4,%eax
  800ddd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800de0:	8b 45 10             	mov    0x10(%ebp),%eax
  800de3:	ff 75 f4             	pushl  -0xc(%ebp)
  800de6:	50                   	push   %eax
  800de7:	ff 75 0c             	pushl  0xc(%ebp)
  800dea:	ff 75 08             	pushl  0x8(%ebp)
  800ded:	e8 04 fc ff ff       	call   8009f6 <vprintfmt>
  800df2:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800df5:	90                   	nop
  800df6:	c9                   	leave  
  800df7:	c3                   	ret    

00800df8 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800df8:	55                   	push   %ebp
  800df9:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800dfb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dfe:	8b 40 08             	mov    0x8(%eax),%eax
  800e01:	8d 50 01             	lea    0x1(%eax),%edx
  800e04:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e07:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e0d:	8b 10                	mov    (%eax),%edx
  800e0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e12:	8b 40 04             	mov    0x4(%eax),%eax
  800e15:	39 c2                	cmp    %eax,%edx
  800e17:	73 12                	jae    800e2b <sprintputch+0x33>
		*b->buf++ = ch;
  800e19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1c:	8b 00                	mov    (%eax),%eax
  800e1e:	8d 48 01             	lea    0x1(%eax),%ecx
  800e21:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e24:	89 0a                	mov    %ecx,(%edx)
  800e26:	8b 55 08             	mov    0x8(%ebp),%edx
  800e29:	88 10                	mov    %dl,(%eax)
}
  800e2b:	90                   	nop
  800e2c:	5d                   	pop    %ebp
  800e2d:	c3                   	ret    

00800e2e <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e2e:	55                   	push   %ebp
  800e2f:	89 e5                	mov    %esp,%ebp
  800e31:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e34:	8b 45 08             	mov    0x8(%ebp),%eax
  800e37:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e40:	8b 45 08             	mov    0x8(%ebp),%eax
  800e43:	01 d0                	add    %edx,%eax
  800e45:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e48:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e4f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e53:	74 06                	je     800e5b <vsnprintf+0x2d>
  800e55:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e59:	7f 07                	jg     800e62 <vsnprintf+0x34>
		return -E_INVAL;
  800e5b:	b8 03 00 00 00       	mov    $0x3,%eax
  800e60:	eb 20                	jmp    800e82 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e62:	ff 75 14             	pushl  0x14(%ebp)
  800e65:	ff 75 10             	pushl  0x10(%ebp)
  800e68:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e6b:	50                   	push   %eax
  800e6c:	68 f8 0d 80 00       	push   $0x800df8
  800e71:	e8 80 fb ff ff       	call   8009f6 <vprintfmt>
  800e76:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e79:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e7c:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e7f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e82:	c9                   	leave  
  800e83:	c3                   	ret    

00800e84 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e84:	55                   	push   %ebp
  800e85:	89 e5                	mov    %esp,%ebp
  800e87:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e8a:	8d 45 10             	lea    0x10(%ebp),%eax
  800e8d:	83 c0 04             	add    $0x4,%eax
  800e90:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e93:	8b 45 10             	mov    0x10(%ebp),%eax
  800e96:	ff 75 f4             	pushl  -0xc(%ebp)
  800e99:	50                   	push   %eax
  800e9a:	ff 75 0c             	pushl  0xc(%ebp)
  800e9d:	ff 75 08             	pushl  0x8(%ebp)
  800ea0:	e8 89 ff ff ff       	call   800e2e <vsnprintf>
  800ea5:	83 c4 10             	add    $0x10,%esp
  800ea8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800eab:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800eae:	c9                   	leave  
  800eaf:	c3                   	ret    

00800eb0 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800eb0:	55                   	push   %ebp
  800eb1:	89 e5                	mov    %esp,%ebp
  800eb3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800eb6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ebd:	eb 06                	jmp    800ec5 <strlen+0x15>
		n++;
  800ebf:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ec2:	ff 45 08             	incl   0x8(%ebp)
  800ec5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec8:	8a 00                	mov    (%eax),%al
  800eca:	84 c0                	test   %al,%al
  800ecc:	75 f1                	jne    800ebf <strlen+0xf>
		n++;
	return n;
  800ece:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ed1:	c9                   	leave  
  800ed2:	c3                   	ret    

00800ed3 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ed3:	55                   	push   %ebp
  800ed4:	89 e5                	mov    %esp,%ebp
  800ed6:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ed9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ee0:	eb 09                	jmp    800eeb <strnlen+0x18>
		n++;
  800ee2:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ee5:	ff 45 08             	incl   0x8(%ebp)
  800ee8:	ff 4d 0c             	decl   0xc(%ebp)
  800eeb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800eef:	74 09                	je     800efa <strnlen+0x27>
  800ef1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef4:	8a 00                	mov    (%eax),%al
  800ef6:	84 c0                	test   %al,%al
  800ef8:	75 e8                	jne    800ee2 <strnlen+0xf>
		n++;
	return n;
  800efa:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800efd:	c9                   	leave  
  800efe:	c3                   	ret    

00800eff <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800eff:	55                   	push   %ebp
  800f00:	89 e5                	mov    %esp,%ebp
  800f02:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f05:	8b 45 08             	mov    0x8(%ebp),%eax
  800f08:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f0b:	90                   	nop
  800f0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0f:	8d 50 01             	lea    0x1(%eax),%edx
  800f12:	89 55 08             	mov    %edx,0x8(%ebp)
  800f15:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f18:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f1b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f1e:	8a 12                	mov    (%edx),%dl
  800f20:	88 10                	mov    %dl,(%eax)
  800f22:	8a 00                	mov    (%eax),%al
  800f24:	84 c0                	test   %al,%al
  800f26:	75 e4                	jne    800f0c <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f28:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f2b:	c9                   	leave  
  800f2c:	c3                   	ret    

00800f2d <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f2d:	55                   	push   %ebp
  800f2e:	89 e5                	mov    %esp,%ebp
  800f30:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f33:	8b 45 08             	mov    0x8(%ebp),%eax
  800f36:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f39:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f40:	eb 1f                	jmp    800f61 <strncpy+0x34>
		*dst++ = *src;
  800f42:	8b 45 08             	mov    0x8(%ebp),%eax
  800f45:	8d 50 01             	lea    0x1(%eax),%edx
  800f48:	89 55 08             	mov    %edx,0x8(%ebp)
  800f4b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f4e:	8a 12                	mov    (%edx),%dl
  800f50:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f52:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f55:	8a 00                	mov    (%eax),%al
  800f57:	84 c0                	test   %al,%al
  800f59:	74 03                	je     800f5e <strncpy+0x31>
			src++;
  800f5b:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f5e:	ff 45 fc             	incl   -0x4(%ebp)
  800f61:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f64:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f67:	72 d9                	jb     800f42 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f69:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f6c:	c9                   	leave  
  800f6d:	c3                   	ret    

00800f6e <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f6e:	55                   	push   %ebp
  800f6f:	89 e5                	mov    %esp,%ebp
  800f71:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f74:	8b 45 08             	mov    0x8(%ebp),%eax
  800f77:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f7a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f7e:	74 30                	je     800fb0 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f80:	eb 16                	jmp    800f98 <strlcpy+0x2a>
			*dst++ = *src++;
  800f82:	8b 45 08             	mov    0x8(%ebp),%eax
  800f85:	8d 50 01             	lea    0x1(%eax),%edx
  800f88:	89 55 08             	mov    %edx,0x8(%ebp)
  800f8b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f8e:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f91:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f94:	8a 12                	mov    (%edx),%dl
  800f96:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f98:	ff 4d 10             	decl   0x10(%ebp)
  800f9b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f9f:	74 09                	je     800faa <strlcpy+0x3c>
  800fa1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa4:	8a 00                	mov    (%eax),%al
  800fa6:	84 c0                	test   %al,%al
  800fa8:	75 d8                	jne    800f82 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800faa:	8b 45 08             	mov    0x8(%ebp),%eax
  800fad:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fb0:	8b 55 08             	mov    0x8(%ebp),%edx
  800fb3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fb6:	29 c2                	sub    %eax,%edx
  800fb8:	89 d0                	mov    %edx,%eax
}
  800fba:	c9                   	leave  
  800fbb:	c3                   	ret    

00800fbc <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fbc:	55                   	push   %ebp
  800fbd:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fbf:	eb 06                	jmp    800fc7 <strcmp+0xb>
		p++, q++;
  800fc1:	ff 45 08             	incl   0x8(%ebp)
  800fc4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800fc7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fca:	8a 00                	mov    (%eax),%al
  800fcc:	84 c0                	test   %al,%al
  800fce:	74 0e                	je     800fde <strcmp+0x22>
  800fd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd3:	8a 10                	mov    (%eax),%dl
  800fd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd8:	8a 00                	mov    (%eax),%al
  800fda:	38 c2                	cmp    %al,%dl
  800fdc:	74 e3                	je     800fc1 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800fde:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe1:	8a 00                	mov    (%eax),%al
  800fe3:	0f b6 d0             	movzbl %al,%edx
  800fe6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe9:	8a 00                	mov    (%eax),%al
  800feb:	0f b6 c0             	movzbl %al,%eax
  800fee:	29 c2                	sub    %eax,%edx
  800ff0:	89 d0                	mov    %edx,%eax
}
  800ff2:	5d                   	pop    %ebp
  800ff3:	c3                   	ret    

00800ff4 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ff4:	55                   	push   %ebp
  800ff5:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ff7:	eb 09                	jmp    801002 <strncmp+0xe>
		n--, p++, q++;
  800ff9:	ff 4d 10             	decl   0x10(%ebp)
  800ffc:	ff 45 08             	incl   0x8(%ebp)
  800fff:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801002:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801006:	74 17                	je     80101f <strncmp+0x2b>
  801008:	8b 45 08             	mov    0x8(%ebp),%eax
  80100b:	8a 00                	mov    (%eax),%al
  80100d:	84 c0                	test   %al,%al
  80100f:	74 0e                	je     80101f <strncmp+0x2b>
  801011:	8b 45 08             	mov    0x8(%ebp),%eax
  801014:	8a 10                	mov    (%eax),%dl
  801016:	8b 45 0c             	mov    0xc(%ebp),%eax
  801019:	8a 00                	mov    (%eax),%al
  80101b:	38 c2                	cmp    %al,%dl
  80101d:	74 da                	je     800ff9 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80101f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801023:	75 07                	jne    80102c <strncmp+0x38>
		return 0;
  801025:	b8 00 00 00 00       	mov    $0x0,%eax
  80102a:	eb 14                	jmp    801040 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80102c:	8b 45 08             	mov    0x8(%ebp),%eax
  80102f:	8a 00                	mov    (%eax),%al
  801031:	0f b6 d0             	movzbl %al,%edx
  801034:	8b 45 0c             	mov    0xc(%ebp),%eax
  801037:	8a 00                	mov    (%eax),%al
  801039:	0f b6 c0             	movzbl %al,%eax
  80103c:	29 c2                	sub    %eax,%edx
  80103e:	89 d0                	mov    %edx,%eax
}
  801040:	5d                   	pop    %ebp
  801041:	c3                   	ret    

00801042 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801042:	55                   	push   %ebp
  801043:	89 e5                	mov    %esp,%ebp
  801045:	83 ec 04             	sub    $0x4,%esp
  801048:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80104e:	eb 12                	jmp    801062 <strchr+0x20>
		if (*s == c)
  801050:	8b 45 08             	mov    0x8(%ebp),%eax
  801053:	8a 00                	mov    (%eax),%al
  801055:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801058:	75 05                	jne    80105f <strchr+0x1d>
			return (char *) s;
  80105a:	8b 45 08             	mov    0x8(%ebp),%eax
  80105d:	eb 11                	jmp    801070 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80105f:	ff 45 08             	incl   0x8(%ebp)
  801062:	8b 45 08             	mov    0x8(%ebp),%eax
  801065:	8a 00                	mov    (%eax),%al
  801067:	84 c0                	test   %al,%al
  801069:	75 e5                	jne    801050 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80106b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801070:	c9                   	leave  
  801071:	c3                   	ret    

00801072 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801072:	55                   	push   %ebp
  801073:	89 e5                	mov    %esp,%ebp
  801075:	83 ec 04             	sub    $0x4,%esp
  801078:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80107e:	eb 0d                	jmp    80108d <strfind+0x1b>
		if (*s == c)
  801080:	8b 45 08             	mov    0x8(%ebp),%eax
  801083:	8a 00                	mov    (%eax),%al
  801085:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801088:	74 0e                	je     801098 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80108a:	ff 45 08             	incl   0x8(%ebp)
  80108d:	8b 45 08             	mov    0x8(%ebp),%eax
  801090:	8a 00                	mov    (%eax),%al
  801092:	84 c0                	test   %al,%al
  801094:	75 ea                	jne    801080 <strfind+0xe>
  801096:	eb 01                	jmp    801099 <strfind+0x27>
		if (*s == c)
			break;
  801098:	90                   	nop
	return (char *) s;
  801099:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80109c:	c9                   	leave  
  80109d:	c3                   	ret    

0080109e <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80109e:	55                   	push   %ebp
  80109f:	89 e5                	mov    %esp,%ebp
  8010a1:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010aa:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010ae:	76 63                	jbe    801113 <memset+0x75>
		uint64 data_block = c;
  8010b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b3:	99                   	cltd   
  8010b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010b7:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010bd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010c0:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010c4:	c1 e0 08             	shl    $0x8,%eax
  8010c7:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010ca:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010d0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010d3:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010d7:	c1 e0 10             	shl    $0x10,%eax
  8010da:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010dd:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010e3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e6:	89 c2                	mov    %eax,%edx
  8010e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8010ed:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010f0:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010f3:	eb 18                	jmp    80110d <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010f5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010f8:	8d 41 08             	lea    0x8(%ecx),%eax
  8010fb:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801101:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801104:	89 01                	mov    %eax,(%ecx)
  801106:	89 51 04             	mov    %edx,0x4(%ecx)
  801109:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80110d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801111:	77 e2                	ja     8010f5 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801113:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801117:	74 23                	je     80113c <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801119:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80111c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80111f:	eb 0e                	jmp    80112f <memset+0x91>
			*p8++ = (uint8)c;
  801121:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801124:	8d 50 01             	lea    0x1(%eax),%edx
  801127:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80112a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80112d:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80112f:	8b 45 10             	mov    0x10(%ebp),%eax
  801132:	8d 50 ff             	lea    -0x1(%eax),%edx
  801135:	89 55 10             	mov    %edx,0x10(%ebp)
  801138:	85 c0                	test   %eax,%eax
  80113a:	75 e5                	jne    801121 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80113c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80113f:	c9                   	leave  
  801140:	c3                   	ret    

00801141 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801141:	55                   	push   %ebp
  801142:	89 e5                	mov    %esp,%ebp
  801144:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801147:	8b 45 0c             	mov    0xc(%ebp),%eax
  80114a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80114d:	8b 45 08             	mov    0x8(%ebp),%eax
  801150:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801153:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801157:	76 24                	jbe    80117d <memcpy+0x3c>
		while(n >= 8){
  801159:	eb 1c                	jmp    801177 <memcpy+0x36>
			*d64 = *s64;
  80115b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80115e:	8b 50 04             	mov    0x4(%eax),%edx
  801161:	8b 00                	mov    (%eax),%eax
  801163:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801166:	89 01                	mov    %eax,(%ecx)
  801168:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80116b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80116f:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801173:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801177:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80117b:	77 de                	ja     80115b <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80117d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801181:	74 31                	je     8011b4 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801183:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801186:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801189:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80118c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80118f:	eb 16                	jmp    8011a7 <memcpy+0x66>
			*d8++ = *s8++;
  801191:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801194:	8d 50 01             	lea    0x1(%eax),%edx
  801197:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80119a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80119d:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011a0:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011a3:	8a 12                	mov    (%edx),%dl
  8011a5:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8011aa:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011ad:	89 55 10             	mov    %edx,0x10(%ebp)
  8011b0:	85 c0                	test   %eax,%eax
  8011b2:	75 dd                	jne    801191 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011b4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011b7:	c9                   	leave  
  8011b8:	c3                   	ret    

008011b9 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011b9:	55                   	push   %ebp
  8011ba:	89 e5                	mov    %esp,%ebp
  8011bc:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011c2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ce:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011d1:	73 50                	jae    801223 <memmove+0x6a>
  8011d3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d9:	01 d0                	add    %edx,%eax
  8011db:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011de:	76 43                	jbe    801223 <memmove+0x6a>
		s += n;
  8011e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e3:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e9:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011ec:	eb 10                	jmp    8011fe <memmove+0x45>
			*--d = *--s;
  8011ee:	ff 4d f8             	decl   -0x8(%ebp)
  8011f1:	ff 4d fc             	decl   -0x4(%ebp)
  8011f4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011f7:	8a 10                	mov    (%eax),%dl
  8011f9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011fc:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011fe:	8b 45 10             	mov    0x10(%ebp),%eax
  801201:	8d 50 ff             	lea    -0x1(%eax),%edx
  801204:	89 55 10             	mov    %edx,0x10(%ebp)
  801207:	85 c0                	test   %eax,%eax
  801209:	75 e3                	jne    8011ee <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80120b:	eb 23                	jmp    801230 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80120d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801210:	8d 50 01             	lea    0x1(%eax),%edx
  801213:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801216:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801219:	8d 4a 01             	lea    0x1(%edx),%ecx
  80121c:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80121f:	8a 12                	mov    (%edx),%dl
  801221:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801223:	8b 45 10             	mov    0x10(%ebp),%eax
  801226:	8d 50 ff             	lea    -0x1(%eax),%edx
  801229:	89 55 10             	mov    %edx,0x10(%ebp)
  80122c:	85 c0                	test   %eax,%eax
  80122e:	75 dd                	jne    80120d <memmove+0x54>
			*d++ = *s++;

	return dst;
  801230:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801233:	c9                   	leave  
  801234:	c3                   	ret    

00801235 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801235:	55                   	push   %ebp
  801236:	89 e5                	mov    %esp,%ebp
  801238:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80123b:	8b 45 08             	mov    0x8(%ebp),%eax
  80123e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801241:	8b 45 0c             	mov    0xc(%ebp),%eax
  801244:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801247:	eb 2a                	jmp    801273 <memcmp+0x3e>
		if (*s1 != *s2)
  801249:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80124c:	8a 10                	mov    (%eax),%dl
  80124e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801251:	8a 00                	mov    (%eax),%al
  801253:	38 c2                	cmp    %al,%dl
  801255:	74 16                	je     80126d <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801257:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80125a:	8a 00                	mov    (%eax),%al
  80125c:	0f b6 d0             	movzbl %al,%edx
  80125f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801262:	8a 00                	mov    (%eax),%al
  801264:	0f b6 c0             	movzbl %al,%eax
  801267:	29 c2                	sub    %eax,%edx
  801269:	89 d0                	mov    %edx,%eax
  80126b:	eb 18                	jmp    801285 <memcmp+0x50>
		s1++, s2++;
  80126d:	ff 45 fc             	incl   -0x4(%ebp)
  801270:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801273:	8b 45 10             	mov    0x10(%ebp),%eax
  801276:	8d 50 ff             	lea    -0x1(%eax),%edx
  801279:	89 55 10             	mov    %edx,0x10(%ebp)
  80127c:	85 c0                	test   %eax,%eax
  80127e:	75 c9                	jne    801249 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801280:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801285:	c9                   	leave  
  801286:	c3                   	ret    

00801287 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801287:	55                   	push   %ebp
  801288:	89 e5                	mov    %esp,%ebp
  80128a:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80128d:	8b 55 08             	mov    0x8(%ebp),%edx
  801290:	8b 45 10             	mov    0x10(%ebp),%eax
  801293:	01 d0                	add    %edx,%eax
  801295:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801298:	eb 15                	jmp    8012af <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80129a:	8b 45 08             	mov    0x8(%ebp),%eax
  80129d:	8a 00                	mov    (%eax),%al
  80129f:	0f b6 d0             	movzbl %al,%edx
  8012a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a5:	0f b6 c0             	movzbl %al,%eax
  8012a8:	39 c2                	cmp    %eax,%edx
  8012aa:	74 0d                	je     8012b9 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012ac:	ff 45 08             	incl   0x8(%ebp)
  8012af:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012b5:	72 e3                	jb     80129a <memfind+0x13>
  8012b7:	eb 01                	jmp    8012ba <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012b9:	90                   	nop
	return (void *) s;
  8012ba:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012bd:	c9                   	leave  
  8012be:	c3                   	ret    

008012bf <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012bf:	55                   	push   %ebp
  8012c0:	89 e5                	mov    %esp,%ebp
  8012c2:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012c5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012cc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012d3:	eb 03                	jmp    8012d8 <strtol+0x19>
		s++;
  8012d5:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012db:	8a 00                	mov    (%eax),%al
  8012dd:	3c 20                	cmp    $0x20,%al
  8012df:	74 f4                	je     8012d5 <strtol+0x16>
  8012e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e4:	8a 00                	mov    (%eax),%al
  8012e6:	3c 09                	cmp    $0x9,%al
  8012e8:	74 eb                	je     8012d5 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ed:	8a 00                	mov    (%eax),%al
  8012ef:	3c 2b                	cmp    $0x2b,%al
  8012f1:	75 05                	jne    8012f8 <strtol+0x39>
		s++;
  8012f3:	ff 45 08             	incl   0x8(%ebp)
  8012f6:	eb 13                	jmp    80130b <strtol+0x4c>
	else if (*s == '-')
  8012f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fb:	8a 00                	mov    (%eax),%al
  8012fd:	3c 2d                	cmp    $0x2d,%al
  8012ff:	75 0a                	jne    80130b <strtol+0x4c>
		s++, neg = 1;
  801301:	ff 45 08             	incl   0x8(%ebp)
  801304:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80130b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80130f:	74 06                	je     801317 <strtol+0x58>
  801311:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801315:	75 20                	jne    801337 <strtol+0x78>
  801317:	8b 45 08             	mov    0x8(%ebp),%eax
  80131a:	8a 00                	mov    (%eax),%al
  80131c:	3c 30                	cmp    $0x30,%al
  80131e:	75 17                	jne    801337 <strtol+0x78>
  801320:	8b 45 08             	mov    0x8(%ebp),%eax
  801323:	40                   	inc    %eax
  801324:	8a 00                	mov    (%eax),%al
  801326:	3c 78                	cmp    $0x78,%al
  801328:	75 0d                	jne    801337 <strtol+0x78>
		s += 2, base = 16;
  80132a:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80132e:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801335:	eb 28                	jmp    80135f <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801337:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80133b:	75 15                	jne    801352 <strtol+0x93>
  80133d:	8b 45 08             	mov    0x8(%ebp),%eax
  801340:	8a 00                	mov    (%eax),%al
  801342:	3c 30                	cmp    $0x30,%al
  801344:	75 0c                	jne    801352 <strtol+0x93>
		s++, base = 8;
  801346:	ff 45 08             	incl   0x8(%ebp)
  801349:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801350:	eb 0d                	jmp    80135f <strtol+0xa0>
	else if (base == 0)
  801352:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801356:	75 07                	jne    80135f <strtol+0xa0>
		base = 10;
  801358:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80135f:	8b 45 08             	mov    0x8(%ebp),%eax
  801362:	8a 00                	mov    (%eax),%al
  801364:	3c 2f                	cmp    $0x2f,%al
  801366:	7e 19                	jle    801381 <strtol+0xc2>
  801368:	8b 45 08             	mov    0x8(%ebp),%eax
  80136b:	8a 00                	mov    (%eax),%al
  80136d:	3c 39                	cmp    $0x39,%al
  80136f:	7f 10                	jg     801381 <strtol+0xc2>
			dig = *s - '0';
  801371:	8b 45 08             	mov    0x8(%ebp),%eax
  801374:	8a 00                	mov    (%eax),%al
  801376:	0f be c0             	movsbl %al,%eax
  801379:	83 e8 30             	sub    $0x30,%eax
  80137c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80137f:	eb 42                	jmp    8013c3 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801381:	8b 45 08             	mov    0x8(%ebp),%eax
  801384:	8a 00                	mov    (%eax),%al
  801386:	3c 60                	cmp    $0x60,%al
  801388:	7e 19                	jle    8013a3 <strtol+0xe4>
  80138a:	8b 45 08             	mov    0x8(%ebp),%eax
  80138d:	8a 00                	mov    (%eax),%al
  80138f:	3c 7a                	cmp    $0x7a,%al
  801391:	7f 10                	jg     8013a3 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801393:	8b 45 08             	mov    0x8(%ebp),%eax
  801396:	8a 00                	mov    (%eax),%al
  801398:	0f be c0             	movsbl %al,%eax
  80139b:	83 e8 57             	sub    $0x57,%eax
  80139e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013a1:	eb 20                	jmp    8013c3 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a6:	8a 00                	mov    (%eax),%al
  8013a8:	3c 40                	cmp    $0x40,%al
  8013aa:	7e 39                	jle    8013e5 <strtol+0x126>
  8013ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8013af:	8a 00                	mov    (%eax),%al
  8013b1:	3c 5a                	cmp    $0x5a,%al
  8013b3:	7f 30                	jg     8013e5 <strtol+0x126>
			dig = *s - 'A' + 10;
  8013b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b8:	8a 00                	mov    (%eax),%al
  8013ba:	0f be c0             	movsbl %al,%eax
  8013bd:	83 e8 37             	sub    $0x37,%eax
  8013c0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013c6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013c9:	7d 19                	jge    8013e4 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013cb:	ff 45 08             	incl   0x8(%ebp)
  8013ce:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013d1:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013d5:	89 c2                	mov    %eax,%edx
  8013d7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013da:	01 d0                	add    %edx,%eax
  8013dc:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013df:	e9 7b ff ff ff       	jmp    80135f <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013e4:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013e5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013e9:	74 08                	je     8013f3 <strtol+0x134>
		*endptr = (char *) s;
  8013eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ee:	8b 55 08             	mov    0x8(%ebp),%edx
  8013f1:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013f3:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013f7:	74 07                	je     801400 <strtol+0x141>
  8013f9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013fc:	f7 d8                	neg    %eax
  8013fe:	eb 03                	jmp    801403 <strtol+0x144>
  801400:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801403:	c9                   	leave  
  801404:	c3                   	ret    

00801405 <ltostr>:

void
ltostr(long value, char *str)
{
  801405:	55                   	push   %ebp
  801406:	89 e5                	mov    %esp,%ebp
  801408:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80140b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801412:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801419:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80141d:	79 13                	jns    801432 <ltostr+0x2d>
	{
		neg = 1;
  80141f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801426:	8b 45 0c             	mov    0xc(%ebp),%eax
  801429:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80142c:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80142f:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801432:	8b 45 08             	mov    0x8(%ebp),%eax
  801435:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80143a:	99                   	cltd   
  80143b:	f7 f9                	idiv   %ecx
  80143d:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801440:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801443:	8d 50 01             	lea    0x1(%eax),%edx
  801446:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801449:	89 c2                	mov    %eax,%edx
  80144b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80144e:	01 d0                	add    %edx,%eax
  801450:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801453:	83 c2 30             	add    $0x30,%edx
  801456:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801458:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80145b:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801460:	f7 e9                	imul   %ecx
  801462:	c1 fa 02             	sar    $0x2,%edx
  801465:	89 c8                	mov    %ecx,%eax
  801467:	c1 f8 1f             	sar    $0x1f,%eax
  80146a:	29 c2                	sub    %eax,%edx
  80146c:	89 d0                	mov    %edx,%eax
  80146e:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801471:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801475:	75 bb                	jne    801432 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801477:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80147e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801481:	48                   	dec    %eax
  801482:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801485:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801489:	74 3d                	je     8014c8 <ltostr+0xc3>
		start = 1 ;
  80148b:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801492:	eb 34                	jmp    8014c8 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801494:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801497:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149a:	01 d0                	add    %edx,%eax
  80149c:	8a 00                	mov    (%eax),%al
  80149e:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014a1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a7:	01 c2                	add    %eax,%edx
  8014a9:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014af:	01 c8                	add    %ecx,%eax
  8014b1:	8a 00                	mov    (%eax),%al
  8014b3:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014b5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bb:	01 c2                	add    %eax,%edx
  8014bd:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014c0:	88 02                	mov    %al,(%edx)
		start++ ;
  8014c2:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014c5:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014cb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014ce:	7c c4                	jl     801494 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8014d0:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8014d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d6:	01 d0                	add    %edx,%eax
  8014d8:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014db:	90                   	nop
  8014dc:	c9                   	leave  
  8014dd:	c3                   	ret    

008014de <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014de:	55                   	push   %ebp
  8014df:	89 e5                	mov    %esp,%ebp
  8014e1:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014e4:	ff 75 08             	pushl  0x8(%ebp)
  8014e7:	e8 c4 f9 ff ff       	call   800eb0 <strlen>
  8014ec:	83 c4 04             	add    $0x4,%esp
  8014ef:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014f2:	ff 75 0c             	pushl  0xc(%ebp)
  8014f5:	e8 b6 f9 ff ff       	call   800eb0 <strlen>
  8014fa:	83 c4 04             	add    $0x4,%esp
  8014fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801500:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801507:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80150e:	eb 17                	jmp    801527 <strcconcat+0x49>
		final[s] = str1[s] ;
  801510:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801513:	8b 45 10             	mov    0x10(%ebp),%eax
  801516:	01 c2                	add    %eax,%edx
  801518:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80151b:	8b 45 08             	mov    0x8(%ebp),%eax
  80151e:	01 c8                	add    %ecx,%eax
  801520:	8a 00                	mov    (%eax),%al
  801522:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801524:	ff 45 fc             	incl   -0x4(%ebp)
  801527:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80152a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80152d:	7c e1                	jl     801510 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80152f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801536:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80153d:	eb 1f                	jmp    80155e <strcconcat+0x80>
		final[s++] = str2[i] ;
  80153f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801542:	8d 50 01             	lea    0x1(%eax),%edx
  801545:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801548:	89 c2                	mov    %eax,%edx
  80154a:	8b 45 10             	mov    0x10(%ebp),%eax
  80154d:	01 c2                	add    %eax,%edx
  80154f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801552:	8b 45 0c             	mov    0xc(%ebp),%eax
  801555:	01 c8                	add    %ecx,%eax
  801557:	8a 00                	mov    (%eax),%al
  801559:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80155b:	ff 45 f8             	incl   -0x8(%ebp)
  80155e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801561:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801564:	7c d9                	jl     80153f <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801566:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801569:	8b 45 10             	mov    0x10(%ebp),%eax
  80156c:	01 d0                	add    %edx,%eax
  80156e:	c6 00 00             	movb   $0x0,(%eax)
}
  801571:	90                   	nop
  801572:	c9                   	leave  
  801573:	c3                   	ret    

00801574 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801574:	55                   	push   %ebp
  801575:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801577:	8b 45 14             	mov    0x14(%ebp),%eax
  80157a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801580:	8b 45 14             	mov    0x14(%ebp),%eax
  801583:	8b 00                	mov    (%eax),%eax
  801585:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80158c:	8b 45 10             	mov    0x10(%ebp),%eax
  80158f:	01 d0                	add    %edx,%eax
  801591:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801597:	eb 0c                	jmp    8015a5 <strsplit+0x31>
			*string++ = 0;
  801599:	8b 45 08             	mov    0x8(%ebp),%eax
  80159c:	8d 50 01             	lea    0x1(%eax),%edx
  80159f:	89 55 08             	mov    %edx,0x8(%ebp)
  8015a2:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a8:	8a 00                	mov    (%eax),%al
  8015aa:	84 c0                	test   %al,%al
  8015ac:	74 18                	je     8015c6 <strsplit+0x52>
  8015ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b1:	8a 00                	mov    (%eax),%al
  8015b3:	0f be c0             	movsbl %al,%eax
  8015b6:	50                   	push   %eax
  8015b7:	ff 75 0c             	pushl  0xc(%ebp)
  8015ba:	e8 83 fa ff ff       	call   801042 <strchr>
  8015bf:	83 c4 08             	add    $0x8,%esp
  8015c2:	85 c0                	test   %eax,%eax
  8015c4:	75 d3                	jne    801599 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c9:	8a 00                	mov    (%eax),%al
  8015cb:	84 c0                	test   %al,%al
  8015cd:	74 5a                	je     801629 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015cf:	8b 45 14             	mov    0x14(%ebp),%eax
  8015d2:	8b 00                	mov    (%eax),%eax
  8015d4:	83 f8 0f             	cmp    $0xf,%eax
  8015d7:	75 07                	jne    8015e0 <strsplit+0x6c>
		{
			return 0;
  8015d9:	b8 00 00 00 00       	mov    $0x0,%eax
  8015de:	eb 66                	jmp    801646 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8015e3:	8b 00                	mov    (%eax),%eax
  8015e5:	8d 48 01             	lea    0x1(%eax),%ecx
  8015e8:	8b 55 14             	mov    0x14(%ebp),%edx
  8015eb:	89 0a                	mov    %ecx,(%edx)
  8015ed:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8015f7:	01 c2                	add    %eax,%edx
  8015f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fc:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015fe:	eb 03                	jmp    801603 <strsplit+0x8f>
			string++;
  801600:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801603:	8b 45 08             	mov    0x8(%ebp),%eax
  801606:	8a 00                	mov    (%eax),%al
  801608:	84 c0                	test   %al,%al
  80160a:	74 8b                	je     801597 <strsplit+0x23>
  80160c:	8b 45 08             	mov    0x8(%ebp),%eax
  80160f:	8a 00                	mov    (%eax),%al
  801611:	0f be c0             	movsbl %al,%eax
  801614:	50                   	push   %eax
  801615:	ff 75 0c             	pushl  0xc(%ebp)
  801618:	e8 25 fa ff ff       	call   801042 <strchr>
  80161d:	83 c4 08             	add    $0x8,%esp
  801620:	85 c0                	test   %eax,%eax
  801622:	74 dc                	je     801600 <strsplit+0x8c>
			string++;
	}
  801624:	e9 6e ff ff ff       	jmp    801597 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801629:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80162a:	8b 45 14             	mov    0x14(%ebp),%eax
  80162d:	8b 00                	mov    (%eax),%eax
  80162f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801636:	8b 45 10             	mov    0x10(%ebp),%eax
  801639:	01 d0                	add    %edx,%eax
  80163b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801641:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801646:	c9                   	leave  
  801647:	c3                   	ret    

00801648 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801648:	55                   	push   %ebp
  801649:	89 e5                	mov    %esp,%ebp
  80164b:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80164e:	8b 45 08             	mov    0x8(%ebp),%eax
  801651:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801654:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80165b:	eb 4a                	jmp    8016a7 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80165d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801660:	8b 45 08             	mov    0x8(%ebp),%eax
  801663:	01 c2                	add    %eax,%edx
  801665:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801668:	8b 45 0c             	mov    0xc(%ebp),%eax
  80166b:	01 c8                	add    %ecx,%eax
  80166d:	8a 00                	mov    (%eax),%al
  80166f:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801671:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801674:	8b 45 0c             	mov    0xc(%ebp),%eax
  801677:	01 d0                	add    %edx,%eax
  801679:	8a 00                	mov    (%eax),%al
  80167b:	3c 40                	cmp    $0x40,%al
  80167d:	7e 25                	jle    8016a4 <str2lower+0x5c>
  80167f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801682:	8b 45 0c             	mov    0xc(%ebp),%eax
  801685:	01 d0                	add    %edx,%eax
  801687:	8a 00                	mov    (%eax),%al
  801689:	3c 5a                	cmp    $0x5a,%al
  80168b:	7f 17                	jg     8016a4 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80168d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801690:	8b 45 08             	mov    0x8(%ebp),%eax
  801693:	01 d0                	add    %edx,%eax
  801695:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801698:	8b 55 08             	mov    0x8(%ebp),%edx
  80169b:	01 ca                	add    %ecx,%edx
  80169d:	8a 12                	mov    (%edx),%dl
  80169f:	83 c2 20             	add    $0x20,%edx
  8016a2:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016a4:	ff 45 fc             	incl   -0x4(%ebp)
  8016a7:	ff 75 0c             	pushl  0xc(%ebp)
  8016aa:	e8 01 f8 ff ff       	call   800eb0 <strlen>
  8016af:	83 c4 04             	add    $0x4,%esp
  8016b2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016b5:	7f a6                	jg     80165d <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016b7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016ba:	c9                   	leave  
  8016bb:	c3                   	ret    

008016bc <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016bc:	55                   	push   %ebp
  8016bd:	89 e5                	mov    %esp,%ebp
  8016bf:	57                   	push   %edi
  8016c0:	56                   	push   %esi
  8016c1:	53                   	push   %ebx
  8016c2:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016cb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016ce:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016d1:	8b 7d 18             	mov    0x18(%ebp),%edi
  8016d4:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016d7:	cd 30                	int    $0x30
  8016d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016df:	83 c4 10             	add    $0x10,%esp
  8016e2:	5b                   	pop    %ebx
  8016e3:	5e                   	pop    %esi
  8016e4:	5f                   	pop    %edi
  8016e5:	5d                   	pop    %ebp
  8016e6:	c3                   	ret    

008016e7 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016e7:	55                   	push   %ebp
  8016e8:	89 e5                	mov    %esp,%ebp
  8016ea:	83 ec 04             	sub    $0x4,%esp
  8016ed:	8b 45 10             	mov    0x10(%ebp),%eax
  8016f0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016f3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016f6:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fd:	6a 00                	push   $0x0
  8016ff:	51                   	push   %ecx
  801700:	52                   	push   %edx
  801701:	ff 75 0c             	pushl  0xc(%ebp)
  801704:	50                   	push   %eax
  801705:	6a 00                	push   $0x0
  801707:	e8 b0 ff ff ff       	call   8016bc <syscall>
  80170c:	83 c4 18             	add    $0x18,%esp
}
  80170f:	90                   	nop
  801710:	c9                   	leave  
  801711:	c3                   	ret    

00801712 <sys_cgetc>:

int
sys_cgetc(void)
{
  801712:	55                   	push   %ebp
  801713:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801715:	6a 00                	push   $0x0
  801717:	6a 00                	push   $0x0
  801719:	6a 00                	push   $0x0
  80171b:	6a 00                	push   $0x0
  80171d:	6a 00                	push   $0x0
  80171f:	6a 02                	push   $0x2
  801721:	e8 96 ff ff ff       	call   8016bc <syscall>
  801726:	83 c4 18             	add    $0x18,%esp
}
  801729:	c9                   	leave  
  80172a:	c3                   	ret    

0080172b <sys_lock_cons>:

void sys_lock_cons(void)
{
  80172b:	55                   	push   %ebp
  80172c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80172e:	6a 00                	push   $0x0
  801730:	6a 00                	push   $0x0
  801732:	6a 00                	push   $0x0
  801734:	6a 00                	push   $0x0
  801736:	6a 00                	push   $0x0
  801738:	6a 03                	push   $0x3
  80173a:	e8 7d ff ff ff       	call   8016bc <syscall>
  80173f:	83 c4 18             	add    $0x18,%esp
}
  801742:	90                   	nop
  801743:	c9                   	leave  
  801744:	c3                   	ret    

00801745 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801745:	55                   	push   %ebp
  801746:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801748:	6a 00                	push   $0x0
  80174a:	6a 00                	push   $0x0
  80174c:	6a 00                	push   $0x0
  80174e:	6a 00                	push   $0x0
  801750:	6a 00                	push   $0x0
  801752:	6a 04                	push   $0x4
  801754:	e8 63 ff ff ff       	call   8016bc <syscall>
  801759:	83 c4 18             	add    $0x18,%esp
}
  80175c:	90                   	nop
  80175d:	c9                   	leave  
  80175e:	c3                   	ret    

0080175f <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80175f:	55                   	push   %ebp
  801760:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801762:	8b 55 0c             	mov    0xc(%ebp),%edx
  801765:	8b 45 08             	mov    0x8(%ebp),%eax
  801768:	6a 00                	push   $0x0
  80176a:	6a 00                	push   $0x0
  80176c:	6a 00                	push   $0x0
  80176e:	52                   	push   %edx
  80176f:	50                   	push   %eax
  801770:	6a 08                	push   $0x8
  801772:	e8 45 ff ff ff       	call   8016bc <syscall>
  801777:	83 c4 18             	add    $0x18,%esp
}
  80177a:	c9                   	leave  
  80177b:	c3                   	ret    

0080177c <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80177c:	55                   	push   %ebp
  80177d:	89 e5                	mov    %esp,%ebp
  80177f:	56                   	push   %esi
  801780:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801781:	8b 75 18             	mov    0x18(%ebp),%esi
  801784:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801787:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80178a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80178d:	8b 45 08             	mov    0x8(%ebp),%eax
  801790:	56                   	push   %esi
  801791:	53                   	push   %ebx
  801792:	51                   	push   %ecx
  801793:	52                   	push   %edx
  801794:	50                   	push   %eax
  801795:	6a 09                	push   $0x9
  801797:	e8 20 ff ff ff       	call   8016bc <syscall>
  80179c:	83 c4 18             	add    $0x18,%esp
}
  80179f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017a2:	5b                   	pop    %ebx
  8017a3:	5e                   	pop    %esi
  8017a4:	5d                   	pop    %ebp
  8017a5:	c3                   	ret    

008017a6 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017a6:	55                   	push   %ebp
  8017a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017a9:	6a 00                	push   $0x0
  8017ab:	6a 00                	push   $0x0
  8017ad:	6a 00                	push   $0x0
  8017af:	6a 00                	push   $0x0
  8017b1:	ff 75 08             	pushl  0x8(%ebp)
  8017b4:	6a 0a                	push   $0xa
  8017b6:	e8 01 ff ff ff       	call   8016bc <syscall>
  8017bb:	83 c4 18             	add    $0x18,%esp
}
  8017be:	c9                   	leave  
  8017bf:	c3                   	ret    

008017c0 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017c0:	55                   	push   %ebp
  8017c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017c3:	6a 00                	push   $0x0
  8017c5:	6a 00                	push   $0x0
  8017c7:	6a 00                	push   $0x0
  8017c9:	ff 75 0c             	pushl  0xc(%ebp)
  8017cc:	ff 75 08             	pushl  0x8(%ebp)
  8017cf:	6a 0b                	push   $0xb
  8017d1:	e8 e6 fe ff ff       	call   8016bc <syscall>
  8017d6:	83 c4 18             	add    $0x18,%esp
}
  8017d9:	c9                   	leave  
  8017da:	c3                   	ret    

008017db <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017db:	55                   	push   %ebp
  8017dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 00                	push   $0x0
  8017e2:	6a 00                	push   $0x0
  8017e4:	6a 00                	push   $0x0
  8017e6:	6a 00                	push   $0x0
  8017e8:	6a 0c                	push   $0xc
  8017ea:	e8 cd fe ff ff       	call   8016bc <syscall>
  8017ef:	83 c4 18             	add    $0x18,%esp
}
  8017f2:	c9                   	leave  
  8017f3:	c3                   	ret    

008017f4 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017f4:	55                   	push   %ebp
  8017f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 00                	push   $0x0
  8017ff:	6a 00                	push   $0x0
  801801:	6a 0d                	push   $0xd
  801803:	e8 b4 fe ff ff       	call   8016bc <syscall>
  801808:	83 c4 18             	add    $0x18,%esp
}
  80180b:	c9                   	leave  
  80180c:	c3                   	ret    

0080180d <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80180d:	55                   	push   %ebp
  80180e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	6a 00                	push   $0x0
  801816:	6a 00                	push   $0x0
  801818:	6a 00                	push   $0x0
  80181a:	6a 0e                	push   $0xe
  80181c:	e8 9b fe ff ff       	call   8016bc <syscall>
  801821:	83 c4 18             	add    $0x18,%esp
}
  801824:	c9                   	leave  
  801825:	c3                   	ret    

00801826 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801826:	55                   	push   %ebp
  801827:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	6a 00                	push   $0x0
  801833:	6a 0f                	push   $0xf
  801835:	e8 82 fe ff ff       	call   8016bc <syscall>
  80183a:	83 c4 18             	add    $0x18,%esp
}
  80183d:	c9                   	leave  
  80183e:	c3                   	ret    

0080183f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80183f:	55                   	push   %ebp
  801840:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801842:	6a 00                	push   $0x0
  801844:	6a 00                	push   $0x0
  801846:	6a 00                	push   $0x0
  801848:	6a 00                	push   $0x0
  80184a:	ff 75 08             	pushl  0x8(%ebp)
  80184d:	6a 10                	push   $0x10
  80184f:	e8 68 fe ff ff       	call   8016bc <syscall>
  801854:	83 c4 18             	add    $0x18,%esp
}
  801857:	c9                   	leave  
  801858:	c3                   	ret    

00801859 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801859:	55                   	push   %ebp
  80185a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80185c:	6a 00                	push   $0x0
  80185e:	6a 00                	push   $0x0
  801860:	6a 00                	push   $0x0
  801862:	6a 00                	push   $0x0
  801864:	6a 00                	push   $0x0
  801866:	6a 11                	push   $0x11
  801868:	e8 4f fe ff ff       	call   8016bc <syscall>
  80186d:	83 c4 18             	add    $0x18,%esp
}
  801870:	90                   	nop
  801871:	c9                   	leave  
  801872:	c3                   	ret    

00801873 <sys_cputc>:

void
sys_cputc(const char c)
{
  801873:	55                   	push   %ebp
  801874:	89 e5                	mov    %esp,%ebp
  801876:	83 ec 04             	sub    $0x4,%esp
  801879:	8b 45 08             	mov    0x8(%ebp),%eax
  80187c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80187f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801883:	6a 00                	push   $0x0
  801885:	6a 00                	push   $0x0
  801887:	6a 00                	push   $0x0
  801889:	6a 00                	push   $0x0
  80188b:	50                   	push   %eax
  80188c:	6a 01                	push   $0x1
  80188e:	e8 29 fe ff ff       	call   8016bc <syscall>
  801893:	83 c4 18             	add    $0x18,%esp
}
  801896:	90                   	nop
  801897:	c9                   	leave  
  801898:	c3                   	ret    

00801899 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801899:	55                   	push   %ebp
  80189a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80189c:	6a 00                	push   $0x0
  80189e:	6a 00                	push   $0x0
  8018a0:	6a 00                	push   $0x0
  8018a2:	6a 00                	push   $0x0
  8018a4:	6a 00                	push   $0x0
  8018a6:	6a 14                	push   $0x14
  8018a8:	e8 0f fe ff ff       	call   8016bc <syscall>
  8018ad:	83 c4 18             	add    $0x18,%esp
}
  8018b0:	90                   	nop
  8018b1:	c9                   	leave  
  8018b2:	c3                   	ret    

008018b3 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018b3:	55                   	push   %ebp
  8018b4:	89 e5                	mov    %esp,%ebp
  8018b6:	83 ec 04             	sub    $0x4,%esp
  8018b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8018bc:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018bf:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018c2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c9:	6a 00                	push   $0x0
  8018cb:	51                   	push   %ecx
  8018cc:	52                   	push   %edx
  8018cd:	ff 75 0c             	pushl  0xc(%ebp)
  8018d0:	50                   	push   %eax
  8018d1:	6a 15                	push   $0x15
  8018d3:	e8 e4 fd ff ff       	call   8016bc <syscall>
  8018d8:	83 c4 18             	add    $0x18,%esp
}
  8018db:	c9                   	leave  
  8018dc:	c3                   	ret    

008018dd <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018dd:	55                   	push   %ebp
  8018de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018e0:	8b 55 10             	mov    0x10(%ebp),%edx
  8018e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018e6:	6a 00                	push   $0x0
  8018e8:	6a 00                	push   $0x0
  8018ea:	52                   	push   %edx
  8018eb:	50                   	push   %eax
  8018ec:	ff 75 08             	pushl  0x8(%ebp)
  8018ef:	6a 16                	push   $0x16
  8018f1:	e8 c6 fd ff ff       	call   8016bc <syscall>
  8018f6:	83 c4 18             	add    $0x18,%esp
}
  8018f9:	c9                   	leave  
  8018fa:	c3                   	ret    

008018fb <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8018fb:	55                   	push   %ebp
  8018fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  801901:	8b 45 08             	mov    0x8(%ebp),%eax
  801904:	6a 00                	push   $0x0
  801906:	6a 00                	push   $0x0
  801908:	6a 00                	push   $0x0
  80190a:	52                   	push   %edx
  80190b:	50                   	push   %eax
  80190c:	6a 17                	push   $0x17
  80190e:	e8 a9 fd ff ff       	call   8016bc <syscall>
  801913:	83 c4 18             	add    $0x18,%esp
}
  801916:	c9                   	leave  
  801917:	c3                   	ret    

00801918 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801918:	55                   	push   %ebp
  801919:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80191b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80191e:	8b 45 08             	mov    0x8(%ebp),%eax
  801921:	6a 00                	push   $0x0
  801923:	6a 00                	push   $0x0
  801925:	6a 00                	push   $0x0
  801927:	52                   	push   %edx
  801928:	50                   	push   %eax
  801929:	6a 18                	push   $0x18
  80192b:	e8 8c fd ff ff       	call   8016bc <syscall>
  801930:	83 c4 18             	add    $0x18,%esp
}
  801933:	c9                   	leave  
  801934:	c3                   	ret    

00801935 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801935:	55                   	push   %ebp
  801936:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801938:	8b 45 08             	mov    0x8(%ebp),%eax
  80193b:	6a 00                	push   $0x0
  80193d:	ff 75 14             	pushl  0x14(%ebp)
  801940:	ff 75 10             	pushl  0x10(%ebp)
  801943:	ff 75 0c             	pushl  0xc(%ebp)
  801946:	50                   	push   %eax
  801947:	6a 19                	push   $0x19
  801949:	e8 6e fd ff ff       	call   8016bc <syscall>
  80194e:	83 c4 18             	add    $0x18,%esp
}
  801951:	c9                   	leave  
  801952:	c3                   	ret    

00801953 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801953:	55                   	push   %ebp
  801954:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801956:	8b 45 08             	mov    0x8(%ebp),%eax
  801959:	6a 00                	push   $0x0
  80195b:	6a 00                	push   $0x0
  80195d:	6a 00                	push   $0x0
  80195f:	6a 00                	push   $0x0
  801961:	50                   	push   %eax
  801962:	6a 1a                	push   $0x1a
  801964:	e8 53 fd ff ff       	call   8016bc <syscall>
  801969:	83 c4 18             	add    $0x18,%esp
}
  80196c:	90                   	nop
  80196d:	c9                   	leave  
  80196e:	c3                   	ret    

0080196f <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80196f:	55                   	push   %ebp
  801970:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801972:	8b 45 08             	mov    0x8(%ebp),%eax
  801975:	6a 00                	push   $0x0
  801977:	6a 00                	push   $0x0
  801979:	6a 00                	push   $0x0
  80197b:	6a 00                	push   $0x0
  80197d:	50                   	push   %eax
  80197e:	6a 1b                	push   $0x1b
  801980:	e8 37 fd ff ff       	call   8016bc <syscall>
  801985:	83 c4 18             	add    $0x18,%esp
}
  801988:	c9                   	leave  
  801989:	c3                   	ret    

0080198a <sys_getenvid>:

int32 sys_getenvid(void)
{
  80198a:	55                   	push   %ebp
  80198b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80198d:	6a 00                	push   $0x0
  80198f:	6a 00                	push   $0x0
  801991:	6a 00                	push   $0x0
  801993:	6a 00                	push   $0x0
  801995:	6a 00                	push   $0x0
  801997:	6a 05                	push   $0x5
  801999:	e8 1e fd ff ff       	call   8016bc <syscall>
  80199e:	83 c4 18             	add    $0x18,%esp
}
  8019a1:	c9                   	leave  
  8019a2:	c3                   	ret    

008019a3 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019a3:	55                   	push   %ebp
  8019a4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019a6:	6a 00                	push   $0x0
  8019a8:	6a 00                	push   $0x0
  8019aa:	6a 00                	push   $0x0
  8019ac:	6a 00                	push   $0x0
  8019ae:	6a 00                	push   $0x0
  8019b0:	6a 06                	push   $0x6
  8019b2:	e8 05 fd ff ff       	call   8016bc <syscall>
  8019b7:	83 c4 18             	add    $0x18,%esp
}
  8019ba:	c9                   	leave  
  8019bb:	c3                   	ret    

008019bc <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019bc:	55                   	push   %ebp
  8019bd:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019bf:	6a 00                	push   $0x0
  8019c1:	6a 00                	push   $0x0
  8019c3:	6a 00                	push   $0x0
  8019c5:	6a 00                	push   $0x0
  8019c7:	6a 00                	push   $0x0
  8019c9:	6a 07                	push   $0x7
  8019cb:	e8 ec fc ff ff       	call   8016bc <syscall>
  8019d0:	83 c4 18             	add    $0x18,%esp
}
  8019d3:	c9                   	leave  
  8019d4:	c3                   	ret    

008019d5 <sys_exit_env>:


void sys_exit_env(void)
{
  8019d5:	55                   	push   %ebp
  8019d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019d8:	6a 00                	push   $0x0
  8019da:	6a 00                	push   $0x0
  8019dc:	6a 00                	push   $0x0
  8019de:	6a 00                	push   $0x0
  8019e0:	6a 00                	push   $0x0
  8019e2:	6a 1c                	push   $0x1c
  8019e4:	e8 d3 fc ff ff       	call   8016bc <syscall>
  8019e9:	83 c4 18             	add    $0x18,%esp
}
  8019ec:	90                   	nop
  8019ed:	c9                   	leave  
  8019ee:	c3                   	ret    

008019ef <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019ef:	55                   	push   %ebp
  8019f0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019f2:	6a 00                	push   $0x0
  8019f4:	6a 00                	push   $0x0
  8019f6:	ff 75 10             	pushl  0x10(%ebp)
  8019f9:	ff 75 0c             	pushl  0xc(%ebp)
  8019fc:	ff 75 08             	pushl  0x8(%ebp)
  8019ff:	6a 13                	push   $0x13
  801a01:	e8 b6 fc ff ff       	call   8016bc <syscall>
  801a06:	83 c4 18             	add    $0x18,%esp
	return ;
  801a09:	90                   	nop
}
  801a0a:	c9                   	leave  
  801a0b:	c3                   	ret    

00801a0c <sys_rcr2>:
uint32 sys_rcr2()
{
  801a0c:	55                   	push   %ebp
  801a0d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a0f:	6a 00                	push   $0x0
  801a11:	6a 00                	push   $0x0
  801a13:	6a 00                	push   $0x0
  801a15:	6a 00                	push   $0x0
  801a17:	6a 00                	push   $0x0
  801a19:	6a 1e                	push   $0x1e
  801a1b:	e8 9c fc ff ff       	call   8016bc <syscall>
  801a20:	83 c4 18             	add    $0x18,%esp
}
  801a23:	c9                   	leave  
  801a24:	c3                   	ret    

00801a25 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a25:	55                   	push   %ebp
  801a26:	89 e5                	mov    %esp,%ebp
  801a28:	83 ec 04             	sub    $0x4,%esp
  801a2b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a31:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a35:	6a 00                	push   $0x0
  801a37:	6a 00                	push   $0x0
  801a39:	6a 00                	push   $0x0
  801a3b:	6a 00                	push   $0x0
  801a3d:	50                   	push   %eax
  801a3e:	6a 1f                	push   $0x1f
  801a40:	e8 77 fc ff ff       	call   8016bc <syscall>
  801a45:	83 c4 18             	add    $0x18,%esp
	return ;
  801a48:	90                   	nop
}
  801a49:	c9                   	leave  
  801a4a:	c3                   	ret    

00801a4b <rsttst>:
void rsttst()
{
  801a4b:	55                   	push   %ebp
  801a4c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a4e:	6a 00                	push   $0x0
  801a50:	6a 00                	push   $0x0
  801a52:	6a 00                	push   $0x0
  801a54:	6a 00                	push   $0x0
  801a56:	6a 00                	push   $0x0
  801a58:	6a 21                	push   $0x21
  801a5a:	e8 5d fc ff ff       	call   8016bc <syscall>
  801a5f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a62:	90                   	nop
}
  801a63:	c9                   	leave  
  801a64:	c3                   	ret    

00801a65 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a65:	55                   	push   %ebp
  801a66:	89 e5                	mov    %esp,%ebp
  801a68:	83 ec 04             	sub    $0x4,%esp
  801a6b:	8b 45 14             	mov    0x14(%ebp),%eax
  801a6e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a71:	8b 55 18             	mov    0x18(%ebp),%edx
  801a74:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a78:	52                   	push   %edx
  801a79:	50                   	push   %eax
  801a7a:	ff 75 10             	pushl  0x10(%ebp)
  801a7d:	ff 75 0c             	pushl  0xc(%ebp)
  801a80:	ff 75 08             	pushl  0x8(%ebp)
  801a83:	6a 20                	push   $0x20
  801a85:	e8 32 fc ff ff       	call   8016bc <syscall>
  801a8a:	83 c4 18             	add    $0x18,%esp
	return ;
  801a8d:	90                   	nop
}
  801a8e:	c9                   	leave  
  801a8f:	c3                   	ret    

00801a90 <chktst>:
void chktst(uint32 n)
{
  801a90:	55                   	push   %ebp
  801a91:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a93:	6a 00                	push   $0x0
  801a95:	6a 00                	push   $0x0
  801a97:	6a 00                	push   $0x0
  801a99:	6a 00                	push   $0x0
  801a9b:	ff 75 08             	pushl  0x8(%ebp)
  801a9e:	6a 22                	push   $0x22
  801aa0:	e8 17 fc ff ff       	call   8016bc <syscall>
  801aa5:	83 c4 18             	add    $0x18,%esp
	return ;
  801aa8:	90                   	nop
}
  801aa9:	c9                   	leave  
  801aaa:	c3                   	ret    

00801aab <inctst>:

void inctst()
{
  801aab:	55                   	push   %ebp
  801aac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801aae:	6a 00                	push   $0x0
  801ab0:	6a 00                	push   $0x0
  801ab2:	6a 00                	push   $0x0
  801ab4:	6a 00                	push   $0x0
  801ab6:	6a 00                	push   $0x0
  801ab8:	6a 23                	push   $0x23
  801aba:	e8 fd fb ff ff       	call   8016bc <syscall>
  801abf:	83 c4 18             	add    $0x18,%esp
	return ;
  801ac2:	90                   	nop
}
  801ac3:	c9                   	leave  
  801ac4:	c3                   	ret    

00801ac5 <gettst>:
uint32 gettst()
{
  801ac5:	55                   	push   %ebp
  801ac6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801ac8:	6a 00                	push   $0x0
  801aca:	6a 00                	push   $0x0
  801acc:	6a 00                	push   $0x0
  801ace:	6a 00                	push   $0x0
  801ad0:	6a 00                	push   $0x0
  801ad2:	6a 24                	push   $0x24
  801ad4:	e8 e3 fb ff ff       	call   8016bc <syscall>
  801ad9:	83 c4 18             	add    $0x18,%esp
}
  801adc:	c9                   	leave  
  801add:	c3                   	ret    

00801ade <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801ade:	55                   	push   %ebp
  801adf:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801ae1:	6a 00                	push   $0x0
  801ae3:	6a 00                	push   $0x0
  801ae5:	6a 00                	push   $0x0
  801ae7:	6a 00                	push   $0x0
  801ae9:	6a 00                	push   $0x0
  801aeb:	6a 25                	push   $0x25
  801aed:	e8 ca fb ff ff       	call   8016bc <syscall>
  801af2:	83 c4 18             	add    $0x18,%esp
  801af5:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801afa:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801aff:	c9                   	leave  
  801b00:	c3                   	ret    

00801b01 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b01:	55                   	push   %ebp
  801b02:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b04:	8b 45 08             	mov    0x8(%ebp),%eax
  801b07:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b0c:	6a 00                	push   $0x0
  801b0e:	6a 00                	push   $0x0
  801b10:	6a 00                	push   $0x0
  801b12:	6a 00                	push   $0x0
  801b14:	ff 75 08             	pushl  0x8(%ebp)
  801b17:	6a 26                	push   $0x26
  801b19:	e8 9e fb ff ff       	call   8016bc <syscall>
  801b1e:	83 c4 18             	add    $0x18,%esp
	return ;
  801b21:	90                   	nop
}
  801b22:	c9                   	leave  
  801b23:	c3                   	ret    

00801b24 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b24:	55                   	push   %ebp
  801b25:	89 e5                	mov    %esp,%ebp
  801b27:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b28:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b2b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b2e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b31:	8b 45 08             	mov    0x8(%ebp),%eax
  801b34:	6a 00                	push   $0x0
  801b36:	53                   	push   %ebx
  801b37:	51                   	push   %ecx
  801b38:	52                   	push   %edx
  801b39:	50                   	push   %eax
  801b3a:	6a 27                	push   $0x27
  801b3c:	e8 7b fb ff ff       	call   8016bc <syscall>
  801b41:	83 c4 18             	add    $0x18,%esp
}
  801b44:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b47:	c9                   	leave  
  801b48:	c3                   	ret    

00801b49 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b49:	55                   	push   %ebp
  801b4a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b4c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b52:	6a 00                	push   $0x0
  801b54:	6a 00                	push   $0x0
  801b56:	6a 00                	push   $0x0
  801b58:	52                   	push   %edx
  801b59:	50                   	push   %eax
  801b5a:	6a 28                	push   $0x28
  801b5c:	e8 5b fb ff ff       	call   8016bc <syscall>
  801b61:	83 c4 18             	add    $0x18,%esp
}
  801b64:	c9                   	leave  
  801b65:	c3                   	ret    

00801b66 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b66:	55                   	push   %ebp
  801b67:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b69:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b6c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b6f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b72:	6a 00                	push   $0x0
  801b74:	51                   	push   %ecx
  801b75:	ff 75 10             	pushl  0x10(%ebp)
  801b78:	52                   	push   %edx
  801b79:	50                   	push   %eax
  801b7a:	6a 29                	push   $0x29
  801b7c:	e8 3b fb ff ff       	call   8016bc <syscall>
  801b81:	83 c4 18             	add    $0x18,%esp
}
  801b84:	c9                   	leave  
  801b85:	c3                   	ret    

00801b86 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b86:	55                   	push   %ebp
  801b87:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b89:	6a 00                	push   $0x0
  801b8b:	6a 00                	push   $0x0
  801b8d:	ff 75 10             	pushl  0x10(%ebp)
  801b90:	ff 75 0c             	pushl  0xc(%ebp)
  801b93:	ff 75 08             	pushl  0x8(%ebp)
  801b96:	6a 12                	push   $0x12
  801b98:	e8 1f fb ff ff       	call   8016bc <syscall>
  801b9d:	83 c4 18             	add    $0x18,%esp
	return ;
  801ba0:	90                   	nop
}
  801ba1:	c9                   	leave  
  801ba2:	c3                   	ret    

00801ba3 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801ba3:	55                   	push   %ebp
  801ba4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801ba6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ba9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bac:	6a 00                	push   $0x0
  801bae:	6a 00                	push   $0x0
  801bb0:	6a 00                	push   $0x0
  801bb2:	52                   	push   %edx
  801bb3:	50                   	push   %eax
  801bb4:	6a 2a                	push   $0x2a
  801bb6:	e8 01 fb ff ff       	call   8016bc <syscall>
  801bbb:	83 c4 18             	add    $0x18,%esp
	return;
  801bbe:	90                   	nop
}
  801bbf:	c9                   	leave  
  801bc0:	c3                   	ret    

00801bc1 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801bc1:	55                   	push   %ebp
  801bc2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801bc4:	6a 00                	push   $0x0
  801bc6:	6a 00                	push   $0x0
  801bc8:	6a 00                	push   $0x0
  801bca:	6a 00                	push   $0x0
  801bcc:	6a 00                	push   $0x0
  801bce:	6a 2b                	push   $0x2b
  801bd0:	e8 e7 fa ff ff       	call   8016bc <syscall>
  801bd5:	83 c4 18             	add    $0x18,%esp
}
  801bd8:	c9                   	leave  
  801bd9:	c3                   	ret    

00801bda <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801bda:	55                   	push   %ebp
  801bdb:	89 e5                	mov    %esp,%ebp
  801bdd:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801be0:	83 ec 04             	sub    $0x4,%esp
  801be3:	68 a8 28 80 00       	push   $0x8028a8
  801be8:	68 0a 01 00 00       	push   $0x10a
  801bed:	68 b8 28 80 00       	push   $0x8028b8
  801bf2:	e8 12 e9 ff ff       	call   800509 <_panic>

00801bf7 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801bf7:	55                   	push   %ebp
  801bf8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801bfa:	6a 00                	push   $0x0
  801bfc:	6a 00                	push   $0x0
  801bfe:	6a 00                	push   $0x0
  801c00:	ff 75 0c             	pushl  0xc(%ebp)
  801c03:	ff 75 08             	pushl  0x8(%ebp)
  801c06:	6a 33                	push   $0x33
  801c08:	e8 af fa ff ff       	call   8016bc <syscall>
  801c0d:	83 c4 18             	add    $0x18,%esp
	return;
  801c10:	90                   	nop
}
  801c11:	c9                   	leave  
  801c12:	c3                   	ret    

00801c13 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c13:	55                   	push   %ebp
  801c14:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c16:	6a 00                	push   $0x0
  801c18:	6a 00                	push   $0x0
  801c1a:	6a 00                	push   $0x0
  801c1c:	ff 75 0c             	pushl  0xc(%ebp)
  801c1f:	ff 75 08             	pushl  0x8(%ebp)
  801c22:	6a 34                	push   $0x34
  801c24:	e8 93 fa ff ff       	call   8016bc <syscall>
  801c29:	83 c4 18             	add    $0x18,%esp
	return ;
  801c2c:	90                   	nop
}
  801c2d:	c9                   	leave  
  801c2e:	c3                   	ret    

00801c2f <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801c2f:	55                   	push   %ebp
  801c30:	89 e5                	mov    %esp,%ebp
  801c32:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801c35:	8b 55 08             	mov    0x8(%ebp),%edx
  801c38:	89 d0                	mov    %edx,%eax
  801c3a:	c1 e0 02             	shl    $0x2,%eax
  801c3d:	01 d0                	add    %edx,%eax
  801c3f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c46:	01 d0                	add    %edx,%eax
  801c48:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c4f:	01 d0                	add    %edx,%eax
  801c51:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c58:	01 d0                	add    %edx,%eax
  801c5a:	c1 e0 04             	shl    $0x4,%eax
  801c5d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801c60:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c67:	0f 31                	rdtsc  
  801c69:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c6c:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c6f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c72:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c75:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c78:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c7b:	eb 46                	jmp    801cc3 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c7d:	0f 31                	rdtsc  
  801c7f:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801c82:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c85:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c88:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801c8b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801c8e:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801c91:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c97:	29 c2                	sub    %eax,%edx
  801c99:	89 d0                	mov    %edx,%eax
  801c9b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801c9e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801ca1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ca4:	89 d1                	mov    %edx,%ecx
  801ca6:	29 c1                	sub    %eax,%ecx
  801ca8:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801cab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cae:	39 c2                	cmp    %eax,%edx
  801cb0:	0f 97 c0             	seta   %al
  801cb3:	0f b6 c0             	movzbl %al,%eax
  801cb6:	29 c1                	sub    %eax,%ecx
  801cb8:	89 c8                	mov    %ecx,%eax
  801cba:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801cbd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cc0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801cc3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cc6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801cc9:	72 b2                	jb     801c7d <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801ccb:	90                   	nop
  801ccc:	c9                   	leave  
  801ccd:	c3                   	ret    

00801cce <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801cce:	55                   	push   %ebp
  801ccf:	89 e5                	mov    %esp,%ebp
  801cd1:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801cd4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801cdb:	eb 03                	jmp    801ce0 <busy_wait+0x12>
  801cdd:	ff 45 fc             	incl   -0x4(%ebp)
  801ce0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ce3:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ce6:	72 f5                	jb     801cdd <busy_wait+0xf>
	return i;
  801ce8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801ceb:	c9                   	leave  
  801cec:	c3                   	ret    
  801ced:	66 90                	xchg   %ax,%ax
  801cef:	90                   	nop

00801cf0 <__udivdi3>:
  801cf0:	55                   	push   %ebp
  801cf1:	57                   	push   %edi
  801cf2:	56                   	push   %esi
  801cf3:	53                   	push   %ebx
  801cf4:	83 ec 1c             	sub    $0x1c,%esp
  801cf7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801cfb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801cff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d03:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d07:	89 ca                	mov    %ecx,%edx
  801d09:	89 f8                	mov    %edi,%eax
  801d0b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d0f:	85 f6                	test   %esi,%esi
  801d11:	75 2d                	jne    801d40 <__udivdi3+0x50>
  801d13:	39 cf                	cmp    %ecx,%edi
  801d15:	77 65                	ja     801d7c <__udivdi3+0x8c>
  801d17:	89 fd                	mov    %edi,%ebp
  801d19:	85 ff                	test   %edi,%edi
  801d1b:	75 0b                	jne    801d28 <__udivdi3+0x38>
  801d1d:	b8 01 00 00 00       	mov    $0x1,%eax
  801d22:	31 d2                	xor    %edx,%edx
  801d24:	f7 f7                	div    %edi
  801d26:	89 c5                	mov    %eax,%ebp
  801d28:	31 d2                	xor    %edx,%edx
  801d2a:	89 c8                	mov    %ecx,%eax
  801d2c:	f7 f5                	div    %ebp
  801d2e:	89 c1                	mov    %eax,%ecx
  801d30:	89 d8                	mov    %ebx,%eax
  801d32:	f7 f5                	div    %ebp
  801d34:	89 cf                	mov    %ecx,%edi
  801d36:	89 fa                	mov    %edi,%edx
  801d38:	83 c4 1c             	add    $0x1c,%esp
  801d3b:	5b                   	pop    %ebx
  801d3c:	5e                   	pop    %esi
  801d3d:	5f                   	pop    %edi
  801d3e:	5d                   	pop    %ebp
  801d3f:	c3                   	ret    
  801d40:	39 ce                	cmp    %ecx,%esi
  801d42:	77 28                	ja     801d6c <__udivdi3+0x7c>
  801d44:	0f bd fe             	bsr    %esi,%edi
  801d47:	83 f7 1f             	xor    $0x1f,%edi
  801d4a:	75 40                	jne    801d8c <__udivdi3+0x9c>
  801d4c:	39 ce                	cmp    %ecx,%esi
  801d4e:	72 0a                	jb     801d5a <__udivdi3+0x6a>
  801d50:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d54:	0f 87 9e 00 00 00    	ja     801df8 <__udivdi3+0x108>
  801d5a:	b8 01 00 00 00       	mov    $0x1,%eax
  801d5f:	89 fa                	mov    %edi,%edx
  801d61:	83 c4 1c             	add    $0x1c,%esp
  801d64:	5b                   	pop    %ebx
  801d65:	5e                   	pop    %esi
  801d66:	5f                   	pop    %edi
  801d67:	5d                   	pop    %ebp
  801d68:	c3                   	ret    
  801d69:	8d 76 00             	lea    0x0(%esi),%esi
  801d6c:	31 ff                	xor    %edi,%edi
  801d6e:	31 c0                	xor    %eax,%eax
  801d70:	89 fa                	mov    %edi,%edx
  801d72:	83 c4 1c             	add    $0x1c,%esp
  801d75:	5b                   	pop    %ebx
  801d76:	5e                   	pop    %esi
  801d77:	5f                   	pop    %edi
  801d78:	5d                   	pop    %ebp
  801d79:	c3                   	ret    
  801d7a:	66 90                	xchg   %ax,%ax
  801d7c:	89 d8                	mov    %ebx,%eax
  801d7e:	f7 f7                	div    %edi
  801d80:	31 ff                	xor    %edi,%edi
  801d82:	89 fa                	mov    %edi,%edx
  801d84:	83 c4 1c             	add    $0x1c,%esp
  801d87:	5b                   	pop    %ebx
  801d88:	5e                   	pop    %esi
  801d89:	5f                   	pop    %edi
  801d8a:	5d                   	pop    %ebp
  801d8b:	c3                   	ret    
  801d8c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d91:	89 eb                	mov    %ebp,%ebx
  801d93:	29 fb                	sub    %edi,%ebx
  801d95:	89 f9                	mov    %edi,%ecx
  801d97:	d3 e6                	shl    %cl,%esi
  801d99:	89 c5                	mov    %eax,%ebp
  801d9b:	88 d9                	mov    %bl,%cl
  801d9d:	d3 ed                	shr    %cl,%ebp
  801d9f:	89 e9                	mov    %ebp,%ecx
  801da1:	09 f1                	or     %esi,%ecx
  801da3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801da7:	89 f9                	mov    %edi,%ecx
  801da9:	d3 e0                	shl    %cl,%eax
  801dab:	89 c5                	mov    %eax,%ebp
  801dad:	89 d6                	mov    %edx,%esi
  801daf:	88 d9                	mov    %bl,%cl
  801db1:	d3 ee                	shr    %cl,%esi
  801db3:	89 f9                	mov    %edi,%ecx
  801db5:	d3 e2                	shl    %cl,%edx
  801db7:	8b 44 24 08          	mov    0x8(%esp),%eax
  801dbb:	88 d9                	mov    %bl,%cl
  801dbd:	d3 e8                	shr    %cl,%eax
  801dbf:	09 c2                	or     %eax,%edx
  801dc1:	89 d0                	mov    %edx,%eax
  801dc3:	89 f2                	mov    %esi,%edx
  801dc5:	f7 74 24 0c          	divl   0xc(%esp)
  801dc9:	89 d6                	mov    %edx,%esi
  801dcb:	89 c3                	mov    %eax,%ebx
  801dcd:	f7 e5                	mul    %ebp
  801dcf:	39 d6                	cmp    %edx,%esi
  801dd1:	72 19                	jb     801dec <__udivdi3+0xfc>
  801dd3:	74 0b                	je     801de0 <__udivdi3+0xf0>
  801dd5:	89 d8                	mov    %ebx,%eax
  801dd7:	31 ff                	xor    %edi,%edi
  801dd9:	e9 58 ff ff ff       	jmp    801d36 <__udivdi3+0x46>
  801dde:	66 90                	xchg   %ax,%ax
  801de0:	8b 54 24 08          	mov    0x8(%esp),%edx
  801de4:	89 f9                	mov    %edi,%ecx
  801de6:	d3 e2                	shl    %cl,%edx
  801de8:	39 c2                	cmp    %eax,%edx
  801dea:	73 e9                	jae    801dd5 <__udivdi3+0xe5>
  801dec:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801def:	31 ff                	xor    %edi,%edi
  801df1:	e9 40 ff ff ff       	jmp    801d36 <__udivdi3+0x46>
  801df6:	66 90                	xchg   %ax,%ax
  801df8:	31 c0                	xor    %eax,%eax
  801dfa:	e9 37 ff ff ff       	jmp    801d36 <__udivdi3+0x46>
  801dff:	90                   	nop

00801e00 <__umoddi3>:
  801e00:	55                   	push   %ebp
  801e01:	57                   	push   %edi
  801e02:	56                   	push   %esi
  801e03:	53                   	push   %ebx
  801e04:	83 ec 1c             	sub    $0x1c,%esp
  801e07:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e0b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e0f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e13:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e17:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e1b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e1f:	89 f3                	mov    %esi,%ebx
  801e21:	89 fa                	mov    %edi,%edx
  801e23:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e27:	89 34 24             	mov    %esi,(%esp)
  801e2a:	85 c0                	test   %eax,%eax
  801e2c:	75 1a                	jne    801e48 <__umoddi3+0x48>
  801e2e:	39 f7                	cmp    %esi,%edi
  801e30:	0f 86 a2 00 00 00    	jbe    801ed8 <__umoddi3+0xd8>
  801e36:	89 c8                	mov    %ecx,%eax
  801e38:	89 f2                	mov    %esi,%edx
  801e3a:	f7 f7                	div    %edi
  801e3c:	89 d0                	mov    %edx,%eax
  801e3e:	31 d2                	xor    %edx,%edx
  801e40:	83 c4 1c             	add    $0x1c,%esp
  801e43:	5b                   	pop    %ebx
  801e44:	5e                   	pop    %esi
  801e45:	5f                   	pop    %edi
  801e46:	5d                   	pop    %ebp
  801e47:	c3                   	ret    
  801e48:	39 f0                	cmp    %esi,%eax
  801e4a:	0f 87 ac 00 00 00    	ja     801efc <__umoddi3+0xfc>
  801e50:	0f bd e8             	bsr    %eax,%ebp
  801e53:	83 f5 1f             	xor    $0x1f,%ebp
  801e56:	0f 84 ac 00 00 00    	je     801f08 <__umoddi3+0x108>
  801e5c:	bf 20 00 00 00       	mov    $0x20,%edi
  801e61:	29 ef                	sub    %ebp,%edi
  801e63:	89 fe                	mov    %edi,%esi
  801e65:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e69:	89 e9                	mov    %ebp,%ecx
  801e6b:	d3 e0                	shl    %cl,%eax
  801e6d:	89 d7                	mov    %edx,%edi
  801e6f:	89 f1                	mov    %esi,%ecx
  801e71:	d3 ef                	shr    %cl,%edi
  801e73:	09 c7                	or     %eax,%edi
  801e75:	89 e9                	mov    %ebp,%ecx
  801e77:	d3 e2                	shl    %cl,%edx
  801e79:	89 14 24             	mov    %edx,(%esp)
  801e7c:	89 d8                	mov    %ebx,%eax
  801e7e:	d3 e0                	shl    %cl,%eax
  801e80:	89 c2                	mov    %eax,%edx
  801e82:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e86:	d3 e0                	shl    %cl,%eax
  801e88:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e8c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e90:	89 f1                	mov    %esi,%ecx
  801e92:	d3 e8                	shr    %cl,%eax
  801e94:	09 d0                	or     %edx,%eax
  801e96:	d3 eb                	shr    %cl,%ebx
  801e98:	89 da                	mov    %ebx,%edx
  801e9a:	f7 f7                	div    %edi
  801e9c:	89 d3                	mov    %edx,%ebx
  801e9e:	f7 24 24             	mull   (%esp)
  801ea1:	89 c6                	mov    %eax,%esi
  801ea3:	89 d1                	mov    %edx,%ecx
  801ea5:	39 d3                	cmp    %edx,%ebx
  801ea7:	0f 82 87 00 00 00    	jb     801f34 <__umoddi3+0x134>
  801ead:	0f 84 91 00 00 00    	je     801f44 <__umoddi3+0x144>
  801eb3:	8b 54 24 04          	mov    0x4(%esp),%edx
  801eb7:	29 f2                	sub    %esi,%edx
  801eb9:	19 cb                	sbb    %ecx,%ebx
  801ebb:	89 d8                	mov    %ebx,%eax
  801ebd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801ec1:	d3 e0                	shl    %cl,%eax
  801ec3:	89 e9                	mov    %ebp,%ecx
  801ec5:	d3 ea                	shr    %cl,%edx
  801ec7:	09 d0                	or     %edx,%eax
  801ec9:	89 e9                	mov    %ebp,%ecx
  801ecb:	d3 eb                	shr    %cl,%ebx
  801ecd:	89 da                	mov    %ebx,%edx
  801ecf:	83 c4 1c             	add    $0x1c,%esp
  801ed2:	5b                   	pop    %ebx
  801ed3:	5e                   	pop    %esi
  801ed4:	5f                   	pop    %edi
  801ed5:	5d                   	pop    %ebp
  801ed6:	c3                   	ret    
  801ed7:	90                   	nop
  801ed8:	89 fd                	mov    %edi,%ebp
  801eda:	85 ff                	test   %edi,%edi
  801edc:	75 0b                	jne    801ee9 <__umoddi3+0xe9>
  801ede:	b8 01 00 00 00       	mov    $0x1,%eax
  801ee3:	31 d2                	xor    %edx,%edx
  801ee5:	f7 f7                	div    %edi
  801ee7:	89 c5                	mov    %eax,%ebp
  801ee9:	89 f0                	mov    %esi,%eax
  801eeb:	31 d2                	xor    %edx,%edx
  801eed:	f7 f5                	div    %ebp
  801eef:	89 c8                	mov    %ecx,%eax
  801ef1:	f7 f5                	div    %ebp
  801ef3:	89 d0                	mov    %edx,%eax
  801ef5:	e9 44 ff ff ff       	jmp    801e3e <__umoddi3+0x3e>
  801efa:	66 90                	xchg   %ax,%ax
  801efc:	89 c8                	mov    %ecx,%eax
  801efe:	89 f2                	mov    %esi,%edx
  801f00:	83 c4 1c             	add    $0x1c,%esp
  801f03:	5b                   	pop    %ebx
  801f04:	5e                   	pop    %esi
  801f05:	5f                   	pop    %edi
  801f06:	5d                   	pop    %ebp
  801f07:	c3                   	ret    
  801f08:	3b 04 24             	cmp    (%esp),%eax
  801f0b:	72 06                	jb     801f13 <__umoddi3+0x113>
  801f0d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f11:	77 0f                	ja     801f22 <__umoddi3+0x122>
  801f13:	89 f2                	mov    %esi,%edx
  801f15:	29 f9                	sub    %edi,%ecx
  801f17:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f1b:	89 14 24             	mov    %edx,(%esp)
  801f1e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f22:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f26:	8b 14 24             	mov    (%esp),%edx
  801f29:	83 c4 1c             	add    $0x1c,%esp
  801f2c:	5b                   	pop    %ebx
  801f2d:	5e                   	pop    %esi
  801f2e:	5f                   	pop    %edi
  801f2f:	5d                   	pop    %ebp
  801f30:	c3                   	ret    
  801f31:	8d 76 00             	lea    0x0(%esi),%esi
  801f34:	2b 04 24             	sub    (%esp),%eax
  801f37:	19 fa                	sbb    %edi,%edx
  801f39:	89 d1                	mov    %edx,%ecx
  801f3b:	89 c6                	mov    %eax,%esi
  801f3d:	e9 71 ff ff ff       	jmp    801eb3 <__umoddi3+0xb3>
  801f42:	66 90                	xchg   %ax,%ax
  801f44:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f48:	72 ea                	jb     801f34 <__umoddi3+0x134>
  801f4a:	89 d9                	mov    %ebx,%ecx
  801f4c:	e9 62 ff ff ff       	jmp    801eb3 <__umoddi3+0xb3>
