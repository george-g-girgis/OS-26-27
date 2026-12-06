
obj/user/MidTermEx_ProcessB:     file format elf32-i386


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
#include <inc/lib.h>
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 68             	sub    $0x68,%esp
	printStats = 0;
  80003e:	c7 05 00 40 80 00 00 	movl   $0x0,0x804000
  800045:	00 00 00 

	int32 parentenvID = sys_getparentenvid();
  800048:	e8 f3 23 00 00       	call   802440 <sys_getparentenvid>
  80004d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int delay;

	/*[1] GET SHARED VARIABLE, SEMAPHORE SEL, check-finishing counter*/
	int *X = sget(parentenvID, "X") ;
  800050:	83 ec 08             	sub    $0x8,%esp
  800053:	68 60 35 80 00       	push   $0x803560
  800058:	ff 75 ec             	pushl  -0x14(%ebp)
  80005b:	e8 fc 1b 00 00       	call   801c5c <sget>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int *protType = sget(parentenvID, "protType") ;
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	68 62 35 80 00       	push   $0x803562
  80006e:	ff 75 ec             	pushl  -0x14(%ebp)
  800071:	e8 e6 1b 00 00       	call   801c5c <sget>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int * finishedCount = sget(parentenvID, "finishedCount") ;
  80007c:	83 ec 08             	sub    $0x8,%esp
  80007f:	68 6b 35 80 00       	push   $0x80356b
  800084:	ff 75 ec             	pushl  -0x14(%ebp)
  800087:	e8 d0 1b 00 00       	call   801c5c <sget>
  80008c:	83 c4 10             	add    $0x10,%esp
  80008f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	struct semaphore T, finished, finishedCountMutex ;
	struct uspinlock *sT, *sfinishedCountMutex;

	if (*protType == 1)
  800092:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800095:	8b 00                	mov    (%eax),%eax
  800097:	83 f8 01             	cmp    $0x1,%eax
  80009a:	75 47                	jne    8000e3 <_main+0xab>
	{
		T = get_semaphore(parentenvID, "T");
  80009c:	8d 45 bc             	lea    -0x44(%ebp),%eax
  80009f:	83 ec 04             	sub    $0x4,%esp
  8000a2:	68 79 35 80 00       	push   $0x803579
  8000a7:	ff 75 ec             	pushl  -0x14(%ebp)
  8000aa:	50                   	push   %eax
  8000ab:	e8 7c 2e 00 00       	call   802f2c <get_semaphore>
  8000b0:	83 c4 0c             	add    $0xc,%esp
		finished = get_semaphore(parentenvID, "finished");
  8000b3:	8d 45 b8             	lea    -0x48(%ebp),%eax
  8000b6:	83 ec 04             	sub    $0x4,%esp
  8000b9:	68 7b 35 80 00       	push   $0x80357b
  8000be:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c1:	50                   	push   %eax
  8000c2:	e8 65 2e 00 00       	call   802f2c <get_semaphore>
  8000c7:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = get_semaphore(parentenvID, "finishedCountMutex");
  8000ca:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8000cd:	83 ec 04             	sub    $0x4,%esp
  8000d0:	68 84 35 80 00       	push   $0x803584
  8000d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d8:	50                   	push   %eax
  8000d9:	e8 4e 2e 00 00       	call   802f2c <get_semaphore>
  8000de:	83 c4 0c             	add    $0xc,%esp
  8000e1:	eb 36                	jmp    800119 <_main+0xe1>
	}
	else if (*protType == 2)
  8000e3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8000e6:	8b 00                	mov    (%eax),%eax
  8000e8:	83 f8 02             	cmp    $0x2,%eax
  8000eb:	75 2c                	jne    800119 <_main+0xe1>
	{
		sT = sget(parentenvID, "T");
  8000ed:	83 ec 08             	sub    $0x8,%esp
  8000f0:	68 79 35 80 00       	push   $0x803579
  8000f5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000f8:	e8 5f 1b 00 00       	call   801c5c <sget>
  8000fd:	83 c4 10             	add    $0x10,%esp
  800100:	89 45 f4             	mov    %eax,-0xc(%ebp)
		sfinishedCountMutex = sget(parentenvID, "finishedCountMutex");
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	68 84 35 80 00       	push   $0x803584
  80010b:	ff 75 ec             	pushl  -0x14(%ebp)
  80010e:	e8 49 1b 00 00       	call   801c5c <sget>
  800113:	83 c4 10             	add    $0x10,%esp
  800116:	89 45 f0             	mov    %eax,-0x10(%ebp)
	}

	/*[2] DO THE JOB*/
	int Z ;
	if (*protType == 1)
  800119:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80011c:	8b 00                	mov    (%eax),%eax
  80011e:	83 f8 01             	cmp    $0x1,%eax
  800121:	75 10                	jne    800133 <_main+0xfb>
	{
		wait_semaphore(T);
  800123:	83 ec 0c             	sub    $0xc,%esp
  800126:	ff 75 bc             	pushl  -0x44(%ebp)
  800129:	e8 18 2e 00 00       	call   802f46 <wait_semaphore>
  80012e:	83 c4 10             	add    $0x10,%esp
  800131:	eb 18                	jmp    80014b <_main+0x113>
	}
	else if (*protType == 2)
  800133:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800136:	8b 00                	mov    (%eax),%eax
  800138:	83 f8 02             	cmp    $0x2,%eax
  80013b:	75 0e                	jne    80014b <_main+0x113>
	{
		acquire_uspinlock(sT);
  80013d:	83 ec 0c             	sub    $0xc,%esp
  800140:	ff 75 f4             	pushl  -0xc(%ebp)
  800143:	e8 4a 2f 00 00       	call   803092 <acquire_uspinlock>
  800148:	83 c4 10             	add    $0x10,%esp
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  80014b:	0f 31                	rdtsc  
  80014d:	89 45 ac             	mov    %eax,-0x54(%ebp)
  800150:	89 55 b0             	mov    %edx,-0x50(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800153:	8b 45 ac             	mov    -0x54(%ebp),%eax
  800156:	8b 55 b0             	mov    -0x50(%ebp),%edx
  800159:	89 45 c0             	mov    %eax,-0x40(%ebp)
  80015c:	89 55 c4             	mov    %edx,-0x3c(%ebp)
	}

	//random delay
	delay = RAND(2000, 10000);
  80015f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  800162:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  800167:	ba 00 00 00 00       	mov    $0x0,%edx
  80016c:	f7 f1                	div    %ecx
  80016e:	89 d0                	mov    %edx,%eax
  800170:	05 d0 07 00 00       	add    $0x7d0,%eax
  800175:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  800178:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80017b:	83 ec 0c             	sub    $0xc,%esp
  80017e:	50                   	push   %eax
  80017f:	e8 01 2e 00 00       	call   802f85 <env_sleep>
  800184:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	Z = (*X) + 1 ;
  800187:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80018a:	8b 00                	mov    (%eax),%eax
  80018c:	40                   	inc    %eax
  80018d:	89 45 d8             	mov    %eax,-0x28(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800190:	0f 31                	rdtsc  
  800192:	89 45 a4             	mov    %eax,-0x5c(%ebp)
  800195:	89 55 a8             	mov    %edx,-0x58(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800198:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  80019b:	8b 55 a8             	mov    -0x58(%ebp),%edx
  80019e:	89 45 c8             	mov    %eax,-0x38(%ebp)
  8001a1:	89 55 cc             	mov    %edx,-0x34(%ebp)

	//random delay
	delay = RAND(2000, 10000);
  8001a4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8001a7:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  8001ac:	ba 00 00 00 00       	mov    $0x0,%edx
  8001b1:	f7 f1                	div    %ecx
  8001b3:	89 d0                	mov    %edx,%eax
  8001b5:	05 d0 07 00 00       	add    $0x7d0,%eax
  8001ba:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  8001bd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8001c0:	83 ec 0c             	sub    $0xc,%esp
  8001c3:	50                   	push   %eax
  8001c4:	e8 bc 2d 00 00       	call   802f85 <env_sleep>
  8001c9:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	(*X) = Z ;
  8001cc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8001cf:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8001d2:	89 10                	mov    %edx,(%eax)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8001d4:	0f 31                	rdtsc  
  8001d6:	89 45 9c             	mov    %eax,-0x64(%ebp)
  8001d9:	89 55 a0             	mov    %edx,-0x60(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8001dc:	8b 45 9c             	mov    -0x64(%ebp),%eax
  8001df:	8b 55 a0             	mov    -0x60(%ebp),%edx
  8001e2:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8001e5:	89 55 d4             	mov    %edx,-0x2c(%ebp)

	//random delay
	delay = RAND(2000, 10000);
  8001e8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8001eb:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  8001f0:	ba 00 00 00 00       	mov    $0x0,%edx
  8001f5:	f7 f1                	div    %ecx
  8001f7:	89 d0                	mov    %edx,%eax
  8001f9:	05 d0 07 00 00       	add    $0x7d0,%eax
  8001fe:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  800201:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800204:	83 ec 0c             	sub    $0xc,%esp
  800207:	50                   	push   %eax
  800208:	e8 78 2d 00 00       	call   802f85 <env_sleep>
  80020d:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	/*[3] DECLARE FINISHING*/
	if (*protType == 1)
  800210:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800213:	8b 00                	mov    (%eax),%eax
  800215:	83 f8 01             	cmp    $0x1,%eax
  800218:	75 39                	jne    800253 <_main+0x21b>
	{
		signal_semaphore(finished);
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	ff 75 b8             	pushl  -0x48(%ebp)
  800220:	e8 3b 2d 00 00       	call   802f60 <signal_semaphore>
  800225:	83 c4 10             	add    $0x10,%esp

		wait_semaphore(finishedCountMutex);
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	ff 75 b4             	pushl  -0x4c(%ebp)
  80022e:	e8 13 2d 00 00       	call   802f46 <wait_semaphore>
  800233:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
  800236:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800239:	8b 00                	mov    (%eax),%eax
  80023b:	8d 50 01             	lea    0x1(%eax),%edx
  80023e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800241:	89 10                	mov    %edx,(%eax)
		}
		signal_semaphore(finishedCountMutex);
  800243:	83 ec 0c             	sub    $0xc,%esp
  800246:	ff 75 b4             	pushl  -0x4c(%ebp)
  800249:	e8 12 2d 00 00       	call   802f60 <signal_semaphore>
  80024e:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
		}
		sys_unlock_cons();
	}
}
  800251:	eb 4c                	jmp    80029f <_main+0x267>
		{
			(*finishedCount)++ ;
		}
		signal_semaphore(finishedCountMutex);
	}
	else if (*protType == 2)
  800253:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800256:	8b 00                	mov    (%eax),%eax
  800258:	83 f8 02             	cmp    $0x2,%eax
  80025b:	75 2b                	jne    800288 <_main+0x250>
	{
		acquire_uspinlock(sfinishedCountMutex);
  80025d:	83 ec 0c             	sub    $0xc,%esp
  800260:	ff 75 f0             	pushl  -0x10(%ebp)
  800263:	e8 2a 2e 00 00       	call   803092 <acquire_uspinlock>
  800268:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
  80026b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80026e:	8b 00                	mov    (%eax),%eax
  800270:	8d 50 01             	lea    0x1(%eax),%edx
  800273:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800276:	89 10                	mov    %edx,(%eax)
		}
		release_uspinlock(sfinishedCountMutex);
  800278:	83 ec 0c             	sub    $0xc,%esp
  80027b:	ff 75 f0             	pushl  -0x10(%ebp)
  80027e:	e8 41 2e 00 00       	call   8030c4 <release_uspinlock>
  800283:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
		}
		sys_unlock_cons();
	}
}
  800286:	eb 17                	jmp    80029f <_main+0x267>
			(*finishedCount)++ ;
		}
		release_uspinlock(sfinishedCountMutex);
	}else
	{
		sys_lock_cons();
  800288:	e8 22 1f 00 00       	call   8021af <sys_lock_cons>
		{
			(*finishedCount)++ ;
  80028d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800290:	8b 00                	mov    (%eax),%eax
  800292:	8d 50 01             	lea    0x1(%eax),%edx
  800295:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800298:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  80029a:	e8 2a 1f 00 00       	call   8021c9 <sys_unlock_cons>
	}
}
  80029f:	90                   	nop
  8002a0:	c9                   	leave  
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
  8002ae:	e8 74 21 00 00       	call   802427 <sys_getenvindex>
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
  8002cd:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d7:	8a 40 10             	mov    0x10(%eax),%al
  8002da:	84 c0                	test   %al,%al
  8002dc:	74 0d                	je     8002eb <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002de:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e3:	83 c0 10             	add    $0x10,%eax
  8002e6:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002eb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002ef:	7e 0a                	jle    8002fb <libmain+0x59>
		binaryname = argv[0];
  8002f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f4:	8b 00                	mov    (%eax),%eax
  8002f6:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8002fb:	83 ec 08             	sub    $0x8,%esp
  8002fe:	ff 75 0c             	pushl  0xc(%ebp)
  800301:	ff 75 08             	pushl  0x8(%ebp)
  800304:	e8 2f fd ff ff       	call   800038 <_main>
  800309:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80030c:	a1 00 40 80 00       	mov    0x804000,%eax
  800311:	85 c0                	test   %eax,%eax
  800313:	0f 84 d3 01 00 00    	je     8004ec <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800319:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80031f:	bb 13 37 80 00       	mov    $0x803713,%ebx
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
  800357:	e8 cb 22 00 00       	call   802627 <sys_utilities>
  80035c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80035f:	e8 4b 1e 00 00       	call   8021af <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800364:	83 ec 0c             	sub    $0xc,%esp
  800367:	68 b0 35 80 00       	push   $0x8035b0
  80036c:	e8 8d 02 00 00       	call   8005fe <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800374:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800377:	85 c0                	test   %eax,%eax
  800379:	74 58                	je     8003d3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037b:	e8 c5 22 00 00       	call   802645 <sys_get_optimal_num_faults>
  800380:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800383:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800389:	bb 77 37 80 00       	mov    $0x803777,%ebx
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
  8003b6:	e8 6c 22 00 00       	call   802627 <sys_utilities>
  8003bb:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c4:	68 d8 35 80 00       	push   $0x8035d8
  8003c9:	e8 30 02 00 00       	call   8005fe <cprintf>
  8003ce:	83 c4 10             	add    $0x10,%esp
  8003d1:	eb 59                	jmp    80042c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d8:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8003de:	a1 20 40 80 00       	mov    0x804020,%eax
  8003e3:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8003e9:	83 ec 04             	sub    $0x4,%esp
  8003ec:	52                   	push   %edx
  8003ed:	50                   	push   %eax
  8003ee:	68 fc 35 80 00       	push   $0x8035fc
  8003f3:	e8 06 02 00 00       	call   8005fe <cprintf>
  8003f8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003fb:	a1 20 40 80 00       	mov    0x804020,%eax
  800400:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800406:	a1 20 40 80 00       	mov    0x804020,%eax
  80040b:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800411:	a1 20 40 80 00       	mov    0x804020,%eax
  800416:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80041c:	51                   	push   %ecx
  80041d:	52                   	push   %edx
  80041e:	50                   	push   %eax
  80041f:	68 28 36 80 00       	push   $0x803628
  800424:	e8 d5 01 00 00       	call   8005fe <cprintf>
  800429:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80042c:	a1 20 40 80 00       	mov    0x804020,%eax
  800431:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800437:	83 ec 08             	sub    $0x8,%esp
  80043a:	50                   	push   %eax
  80043b:	68 85 36 80 00       	push   $0x803685
  800440:	e8 b9 01 00 00       	call   8005fe <cprintf>
  800445:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800448:	83 ec 0c             	sub    $0xc,%esp
  80044b:	68 9e 36 80 00       	push   $0x80369e
  800450:	e8 a9 01 00 00       	call   8005fe <cprintf>
  800455:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800458:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80045f:	eb 28                	jmp    800489 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800461:	a1 20 40 80 00       	mov    0x804020,%eax
  800466:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800469:	81 c2 74 04 00 00    	add    $0x474,%edx
  80046f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800472:	83 ec 04             	sub    $0x4,%esp
  800475:	50                   	push   %eax
  800476:	ff 75 e4             	pushl  -0x1c(%ebp)
  800479:	68 ba 36 80 00       	push   $0x8036ba
  80047e:	e8 7b 01 00 00       	call   8005fe <cprintf>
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
  800492:	68 c9 36 80 00       	push   $0x8036c9
  800497:	e8 62 01 00 00       	call   8005fe <cprintf>
  80049c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80049f:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a4:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004aa:	83 ec 08             	sub    $0x8,%esp
  8004ad:	50                   	push   %eax
  8004ae:	68 d0 36 80 00       	push   $0x8036d0
  8004b3:	e8 46 01 00 00       	call   8005fe <cprintf>
  8004b8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004bb:	a1 20 40 80 00       	mov    0x804020,%eax
  8004c0:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004c6:	83 ec 08             	sub    $0x8,%esp
  8004c9:	50                   	push   %eax
  8004ca:	68 f0 36 80 00       	push   $0x8036f0
  8004cf:	e8 2a 01 00 00       	call   8005fe <cprintf>
  8004d4:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004d7:	83 ec 0c             	sub    $0xc,%esp
  8004da:	68 b0 35 80 00       	push   $0x8035b0
  8004df:	e8 1a 01 00 00       	call   8005fe <cprintf>
  8004e4:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e7:	e8 dd 1c 00 00       	call   8021c9 <sys_unlock_cons>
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
  800505:	e8 e9 1e 00 00       	call   8023f3 <sys_destroy_env>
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
  800516:	e8 3e 1f 00 00       	call   802459 <sys_exit_env>
}
  80051b:	90                   	nop
  80051c:	c9                   	leave  
  80051d:	c3                   	ret    

0080051e <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80051e:	55                   	push   %ebp
  80051f:	89 e5                	mov    %esp,%ebp
  800521:	53                   	push   %ebx
  800522:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800525:	8b 45 0c             	mov    0xc(%ebp),%eax
  800528:	8b 00                	mov    (%eax),%eax
  80052a:	8d 48 01             	lea    0x1(%eax),%ecx
  80052d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800530:	89 0a                	mov    %ecx,(%edx)
  800532:	8b 55 08             	mov    0x8(%ebp),%edx
  800535:	88 d1                	mov    %dl,%cl
  800537:	8b 55 0c             	mov    0xc(%ebp),%edx
  80053a:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80053e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800541:	8b 00                	mov    (%eax),%eax
  800543:	3d ff 00 00 00       	cmp    $0xff,%eax
  800548:	75 30                	jne    80057a <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80054a:	8b 15 28 41 90 00    	mov    0x904128,%edx
  800550:	a0 40 40 90 00       	mov    0x904040,%al
  800555:	0f b6 c0             	movzbl %al,%eax
  800558:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80055b:	8b 09                	mov    (%ecx),%ecx
  80055d:	89 cb                	mov    %ecx,%ebx
  80055f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800562:	83 c1 08             	add    $0x8,%ecx
  800565:	52                   	push   %edx
  800566:	50                   	push   %eax
  800567:	53                   	push   %ebx
  800568:	51                   	push   %ecx
  800569:	e8 fd 1b 00 00       	call   80216b <sys_cputs>
  80056e:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800571:	8b 45 0c             	mov    0xc(%ebp),%eax
  800574:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80057a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057d:	8b 40 04             	mov    0x4(%eax),%eax
  800580:	8d 50 01             	lea    0x1(%eax),%edx
  800583:	8b 45 0c             	mov    0xc(%ebp),%eax
  800586:	89 50 04             	mov    %edx,0x4(%eax)
}
  800589:	90                   	nop
  80058a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80058d:	c9                   	leave  
  80058e:	c3                   	ret    

0080058f <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80058f:	55                   	push   %ebp
  800590:	89 e5                	mov    %esp,%ebp
  800592:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800598:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80059f:	00 00 00 
	b.cnt = 0;
  8005a2:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005a9:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005ac:	ff 75 0c             	pushl  0xc(%ebp)
  8005af:	ff 75 08             	pushl  0x8(%ebp)
  8005b2:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005b8:	50                   	push   %eax
  8005b9:	68 1e 05 80 00       	push   $0x80051e
  8005be:	e8 5a 02 00 00       	call   80081d <vprintfmt>
  8005c3:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005c6:	8b 15 28 41 90 00    	mov    0x904128,%edx
  8005cc:	a0 40 40 90 00       	mov    0x904040,%al
  8005d1:	0f b6 c0             	movzbl %al,%eax
  8005d4:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005da:	52                   	push   %edx
  8005db:	50                   	push   %eax
  8005dc:	51                   	push   %ecx
  8005dd:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005e3:	83 c0 08             	add    $0x8,%eax
  8005e6:	50                   	push   %eax
  8005e7:	e8 7f 1b 00 00       	call   80216b <sys_cputs>
  8005ec:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005ef:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
	return b.cnt;
  8005f6:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005fc:	c9                   	leave  
  8005fd:	c3                   	ret    

008005fe <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005fe:	55                   	push   %ebp
  8005ff:	89 e5                	mov    %esp,%ebp
  800601:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800604:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	va_start(ap, fmt);
  80060b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80060e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800611:	8b 45 08             	mov    0x8(%ebp),%eax
  800614:	83 ec 08             	sub    $0x8,%esp
  800617:	ff 75 f4             	pushl  -0xc(%ebp)
  80061a:	50                   	push   %eax
  80061b:	e8 6f ff ff ff       	call   80058f <vcprintf>
  800620:	83 c4 10             	add    $0x10,%esp
  800623:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800626:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800629:	c9                   	leave  
  80062a:	c3                   	ret    

0080062b <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80062b:	55                   	push   %ebp
  80062c:	89 e5                	mov    %esp,%ebp
  80062e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800631:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800638:	8b 45 08             	mov    0x8(%ebp),%eax
  80063b:	c1 e0 08             	shl    $0x8,%eax
  80063e:	a3 28 41 90 00       	mov    %eax,0x904128
	va_start(ap, fmt);
  800643:	8d 45 0c             	lea    0xc(%ebp),%eax
  800646:	83 c0 04             	add    $0x4,%eax
  800649:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80064c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80064f:	83 ec 08             	sub    $0x8,%esp
  800652:	ff 75 f4             	pushl  -0xc(%ebp)
  800655:	50                   	push   %eax
  800656:	e8 34 ff ff ff       	call   80058f <vcprintf>
  80065b:	83 c4 10             	add    $0x10,%esp
  80065e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800661:	c7 05 28 41 90 00 00 	movl   $0x700,0x904128
  800668:	07 00 00 

	return cnt;
  80066b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80066e:	c9                   	leave  
  80066f:	c3                   	ret    

00800670 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800670:	55                   	push   %ebp
  800671:	89 e5                	mov    %esp,%ebp
  800673:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800676:	e8 34 1b 00 00       	call   8021af <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80067b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80067e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800681:	8b 45 08             	mov    0x8(%ebp),%eax
  800684:	83 ec 08             	sub    $0x8,%esp
  800687:	ff 75 f4             	pushl  -0xc(%ebp)
  80068a:	50                   	push   %eax
  80068b:	e8 ff fe ff ff       	call   80058f <vcprintf>
  800690:	83 c4 10             	add    $0x10,%esp
  800693:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800696:	e8 2e 1b 00 00       	call   8021c9 <sys_unlock_cons>
	return cnt;
  80069b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80069e:	c9                   	leave  
  80069f:	c3                   	ret    

008006a0 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006a0:	55                   	push   %ebp
  8006a1:	89 e5                	mov    %esp,%ebp
  8006a3:	53                   	push   %ebx
  8006a4:	83 ec 14             	sub    $0x14,%esp
  8006a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8006aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006ad:	8b 45 14             	mov    0x14(%ebp),%eax
  8006b0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006b3:	8b 45 18             	mov    0x18(%ebp),%eax
  8006b6:	ba 00 00 00 00       	mov    $0x0,%edx
  8006bb:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006be:	77 55                	ja     800715 <printnum+0x75>
  8006c0:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006c3:	72 05                	jb     8006ca <printnum+0x2a>
  8006c5:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006c8:	77 4b                	ja     800715 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006ca:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006cd:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006d0:	8b 45 18             	mov    0x18(%ebp),%eax
  8006d3:	ba 00 00 00 00       	mov    $0x0,%edx
  8006d8:	52                   	push   %edx
  8006d9:	50                   	push   %eax
  8006da:	ff 75 f4             	pushl  -0xc(%ebp)
  8006dd:	ff 75 f0             	pushl  -0x10(%ebp)
  8006e0:	e8 0b 2c 00 00       	call   8032f0 <__udivdi3>
  8006e5:	83 c4 10             	add    $0x10,%esp
  8006e8:	83 ec 04             	sub    $0x4,%esp
  8006eb:	ff 75 20             	pushl  0x20(%ebp)
  8006ee:	53                   	push   %ebx
  8006ef:	ff 75 18             	pushl  0x18(%ebp)
  8006f2:	52                   	push   %edx
  8006f3:	50                   	push   %eax
  8006f4:	ff 75 0c             	pushl  0xc(%ebp)
  8006f7:	ff 75 08             	pushl  0x8(%ebp)
  8006fa:	e8 a1 ff ff ff       	call   8006a0 <printnum>
  8006ff:	83 c4 20             	add    $0x20,%esp
  800702:	eb 1a                	jmp    80071e <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800704:	83 ec 08             	sub    $0x8,%esp
  800707:	ff 75 0c             	pushl  0xc(%ebp)
  80070a:	ff 75 20             	pushl  0x20(%ebp)
  80070d:	8b 45 08             	mov    0x8(%ebp),%eax
  800710:	ff d0                	call   *%eax
  800712:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800715:	ff 4d 1c             	decl   0x1c(%ebp)
  800718:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80071c:	7f e6                	jg     800704 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80071e:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800721:	bb 00 00 00 00       	mov    $0x0,%ebx
  800726:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800729:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80072c:	53                   	push   %ebx
  80072d:	51                   	push   %ecx
  80072e:	52                   	push   %edx
  80072f:	50                   	push   %eax
  800730:	e8 cb 2c 00 00       	call   803400 <__umoddi3>
  800735:	83 c4 10             	add    $0x10,%esp
  800738:	05 f4 39 80 00       	add    $0x8039f4,%eax
  80073d:	8a 00                	mov    (%eax),%al
  80073f:	0f be c0             	movsbl %al,%eax
  800742:	83 ec 08             	sub    $0x8,%esp
  800745:	ff 75 0c             	pushl  0xc(%ebp)
  800748:	50                   	push   %eax
  800749:	8b 45 08             	mov    0x8(%ebp),%eax
  80074c:	ff d0                	call   *%eax
  80074e:	83 c4 10             	add    $0x10,%esp
}
  800751:	90                   	nop
  800752:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800755:	c9                   	leave  
  800756:	c3                   	ret    

00800757 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800757:	55                   	push   %ebp
  800758:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80075a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80075e:	7e 1c                	jle    80077c <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800760:	8b 45 08             	mov    0x8(%ebp),%eax
  800763:	8b 00                	mov    (%eax),%eax
  800765:	8d 50 08             	lea    0x8(%eax),%edx
  800768:	8b 45 08             	mov    0x8(%ebp),%eax
  80076b:	89 10                	mov    %edx,(%eax)
  80076d:	8b 45 08             	mov    0x8(%ebp),%eax
  800770:	8b 00                	mov    (%eax),%eax
  800772:	83 e8 08             	sub    $0x8,%eax
  800775:	8b 50 04             	mov    0x4(%eax),%edx
  800778:	8b 00                	mov    (%eax),%eax
  80077a:	eb 40                	jmp    8007bc <getuint+0x65>
	else if (lflag)
  80077c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800780:	74 1e                	je     8007a0 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800782:	8b 45 08             	mov    0x8(%ebp),%eax
  800785:	8b 00                	mov    (%eax),%eax
  800787:	8d 50 04             	lea    0x4(%eax),%edx
  80078a:	8b 45 08             	mov    0x8(%ebp),%eax
  80078d:	89 10                	mov    %edx,(%eax)
  80078f:	8b 45 08             	mov    0x8(%ebp),%eax
  800792:	8b 00                	mov    (%eax),%eax
  800794:	83 e8 04             	sub    $0x4,%eax
  800797:	8b 00                	mov    (%eax),%eax
  800799:	ba 00 00 00 00       	mov    $0x0,%edx
  80079e:	eb 1c                	jmp    8007bc <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a3:	8b 00                	mov    (%eax),%eax
  8007a5:	8d 50 04             	lea    0x4(%eax),%edx
  8007a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ab:	89 10                	mov    %edx,(%eax)
  8007ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b0:	8b 00                	mov    (%eax),%eax
  8007b2:	83 e8 04             	sub    $0x4,%eax
  8007b5:	8b 00                	mov    (%eax),%eax
  8007b7:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007bc:	5d                   	pop    %ebp
  8007bd:	c3                   	ret    

008007be <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007be:	55                   	push   %ebp
  8007bf:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007c1:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007c5:	7e 1c                	jle    8007e3 <getint+0x25>
		return va_arg(*ap, long long);
  8007c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ca:	8b 00                	mov    (%eax),%eax
  8007cc:	8d 50 08             	lea    0x8(%eax),%edx
  8007cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d2:	89 10                	mov    %edx,(%eax)
  8007d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d7:	8b 00                	mov    (%eax),%eax
  8007d9:	83 e8 08             	sub    $0x8,%eax
  8007dc:	8b 50 04             	mov    0x4(%eax),%edx
  8007df:	8b 00                	mov    (%eax),%eax
  8007e1:	eb 38                	jmp    80081b <getint+0x5d>
	else if (lflag)
  8007e3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007e7:	74 1a                	je     800803 <getint+0x45>
		return va_arg(*ap, long);
  8007e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ec:	8b 00                	mov    (%eax),%eax
  8007ee:	8d 50 04             	lea    0x4(%eax),%edx
  8007f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f4:	89 10                	mov    %edx,(%eax)
  8007f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f9:	8b 00                	mov    (%eax),%eax
  8007fb:	83 e8 04             	sub    $0x4,%eax
  8007fe:	8b 00                	mov    (%eax),%eax
  800800:	99                   	cltd   
  800801:	eb 18                	jmp    80081b <getint+0x5d>
	else
		return va_arg(*ap, int);
  800803:	8b 45 08             	mov    0x8(%ebp),%eax
  800806:	8b 00                	mov    (%eax),%eax
  800808:	8d 50 04             	lea    0x4(%eax),%edx
  80080b:	8b 45 08             	mov    0x8(%ebp),%eax
  80080e:	89 10                	mov    %edx,(%eax)
  800810:	8b 45 08             	mov    0x8(%ebp),%eax
  800813:	8b 00                	mov    (%eax),%eax
  800815:	83 e8 04             	sub    $0x4,%eax
  800818:	8b 00                	mov    (%eax),%eax
  80081a:	99                   	cltd   
}
  80081b:	5d                   	pop    %ebp
  80081c:	c3                   	ret    

0080081d <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80081d:	55                   	push   %ebp
  80081e:	89 e5                	mov    %esp,%ebp
  800820:	56                   	push   %esi
  800821:	53                   	push   %ebx
  800822:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800825:	eb 17                	jmp    80083e <vprintfmt+0x21>
			if (ch == '\0')
  800827:	85 db                	test   %ebx,%ebx
  800829:	0f 84 c1 03 00 00    	je     800bf0 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80082f:	83 ec 08             	sub    $0x8,%esp
  800832:	ff 75 0c             	pushl  0xc(%ebp)
  800835:	53                   	push   %ebx
  800836:	8b 45 08             	mov    0x8(%ebp),%eax
  800839:	ff d0                	call   *%eax
  80083b:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80083e:	8b 45 10             	mov    0x10(%ebp),%eax
  800841:	8d 50 01             	lea    0x1(%eax),%edx
  800844:	89 55 10             	mov    %edx,0x10(%ebp)
  800847:	8a 00                	mov    (%eax),%al
  800849:	0f b6 d8             	movzbl %al,%ebx
  80084c:	83 fb 25             	cmp    $0x25,%ebx
  80084f:	75 d6                	jne    800827 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800851:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800855:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80085c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800863:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80086a:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800871:	8b 45 10             	mov    0x10(%ebp),%eax
  800874:	8d 50 01             	lea    0x1(%eax),%edx
  800877:	89 55 10             	mov    %edx,0x10(%ebp)
  80087a:	8a 00                	mov    (%eax),%al
  80087c:	0f b6 d8             	movzbl %al,%ebx
  80087f:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800882:	83 f8 5b             	cmp    $0x5b,%eax
  800885:	0f 87 3d 03 00 00    	ja     800bc8 <vprintfmt+0x3ab>
  80088b:	8b 04 85 18 3a 80 00 	mov    0x803a18(,%eax,4),%eax
  800892:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800894:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800898:	eb d7                	jmp    800871 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80089a:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80089e:	eb d1                	jmp    800871 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008a0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008a7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008aa:	89 d0                	mov    %edx,%eax
  8008ac:	c1 e0 02             	shl    $0x2,%eax
  8008af:	01 d0                	add    %edx,%eax
  8008b1:	01 c0                	add    %eax,%eax
  8008b3:	01 d8                	add    %ebx,%eax
  8008b5:	83 e8 30             	sub    $0x30,%eax
  8008b8:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8008be:	8a 00                	mov    (%eax),%al
  8008c0:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008c3:	83 fb 2f             	cmp    $0x2f,%ebx
  8008c6:	7e 3e                	jle    800906 <vprintfmt+0xe9>
  8008c8:	83 fb 39             	cmp    $0x39,%ebx
  8008cb:	7f 39                	jg     800906 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008cd:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008d0:	eb d5                	jmp    8008a7 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d5:	83 c0 04             	add    $0x4,%eax
  8008d8:	89 45 14             	mov    %eax,0x14(%ebp)
  8008db:	8b 45 14             	mov    0x14(%ebp),%eax
  8008de:	83 e8 04             	sub    $0x4,%eax
  8008e1:	8b 00                	mov    (%eax),%eax
  8008e3:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008e6:	eb 1f                	jmp    800907 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008e8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008ec:	79 83                	jns    800871 <vprintfmt+0x54>
				width = 0;
  8008ee:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008f5:	e9 77 ff ff ff       	jmp    800871 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008fa:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800901:	e9 6b ff ff ff       	jmp    800871 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800906:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800907:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80090b:	0f 89 60 ff ff ff    	jns    800871 <vprintfmt+0x54>
				width = precision, precision = -1;
  800911:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800914:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800917:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80091e:	e9 4e ff ff ff       	jmp    800871 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800923:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800926:	e9 46 ff ff ff       	jmp    800871 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80092b:	8b 45 14             	mov    0x14(%ebp),%eax
  80092e:	83 c0 04             	add    $0x4,%eax
  800931:	89 45 14             	mov    %eax,0x14(%ebp)
  800934:	8b 45 14             	mov    0x14(%ebp),%eax
  800937:	83 e8 04             	sub    $0x4,%eax
  80093a:	8b 00                	mov    (%eax),%eax
  80093c:	83 ec 08             	sub    $0x8,%esp
  80093f:	ff 75 0c             	pushl  0xc(%ebp)
  800942:	50                   	push   %eax
  800943:	8b 45 08             	mov    0x8(%ebp),%eax
  800946:	ff d0                	call   *%eax
  800948:	83 c4 10             	add    $0x10,%esp
			break;
  80094b:	e9 9b 02 00 00       	jmp    800beb <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800950:	8b 45 14             	mov    0x14(%ebp),%eax
  800953:	83 c0 04             	add    $0x4,%eax
  800956:	89 45 14             	mov    %eax,0x14(%ebp)
  800959:	8b 45 14             	mov    0x14(%ebp),%eax
  80095c:	83 e8 04             	sub    $0x4,%eax
  80095f:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800961:	85 db                	test   %ebx,%ebx
  800963:	79 02                	jns    800967 <vprintfmt+0x14a>
				err = -err;
  800965:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800967:	83 fb 64             	cmp    $0x64,%ebx
  80096a:	7f 0b                	jg     800977 <vprintfmt+0x15a>
  80096c:	8b 34 9d 60 38 80 00 	mov    0x803860(,%ebx,4),%esi
  800973:	85 f6                	test   %esi,%esi
  800975:	75 19                	jne    800990 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800977:	53                   	push   %ebx
  800978:	68 05 3a 80 00       	push   $0x803a05
  80097d:	ff 75 0c             	pushl  0xc(%ebp)
  800980:	ff 75 08             	pushl  0x8(%ebp)
  800983:	e8 70 02 00 00       	call   800bf8 <printfmt>
  800988:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80098b:	e9 5b 02 00 00       	jmp    800beb <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800990:	56                   	push   %esi
  800991:	68 0e 3a 80 00       	push   $0x803a0e
  800996:	ff 75 0c             	pushl  0xc(%ebp)
  800999:	ff 75 08             	pushl  0x8(%ebp)
  80099c:	e8 57 02 00 00       	call   800bf8 <printfmt>
  8009a1:	83 c4 10             	add    $0x10,%esp
			break;
  8009a4:	e9 42 02 00 00       	jmp    800beb <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ac:	83 c0 04             	add    $0x4,%eax
  8009af:	89 45 14             	mov    %eax,0x14(%ebp)
  8009b2:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b5:	83 e8 04             	sub    $0x4,%eax
  8009b8:	8b 30                	mov    (%eax),%esi
  8009ba:	85 f6                	test   %esi,%esi
  8009bc:	75 05                	jne    8009c3 <vprintfmt+0x1a6>
				p = "(null)";
  8009be:	be 11 3a 80 00       	mov    $0x803a11,%esi
			if (width > 0 && padc != '-')
  8009c3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009c7:	7e 6d                	jle    800a36 <vprintfmt+0x219>
  8009c9:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009cd:	74 67                	je     800a36 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009cf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009d2:	83 ec 08             	sub    $0x8,%esp
  8009d5:	50                   	push   %eax
  8009d6:	56                   	push   %esi
  8009d7:	e8 1e 03 00 00       	call   800cfa <strnlen>
  8009dc:	83 c4 10             	add    $0x10,%esp
  8009df:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009e2:	eb 16                	jmp    8009fa <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009e4:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009e8:	83 ec 08             	sub    $0x8,%esp
  8009eb:	ff 75 0c             	pushl  0xc(%ebp)
  8009ee:	50                   	push   %eax
  8009ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f2:	ff d0                	call   *%eax
  8009f4:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009f7:	ff 4d e4             	decl   -0x1c(%ebp)
  8009fa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009fe:	7f e4                	jg     8009e4 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a00:	eb 34                	jmp    800a36 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a02:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a06:	74 1c                	je     800a24 <vprintfmt+0x207>
  800a08:	83 fb 1f             	cmp    $0x1f,%ebx
  800a0b:	7e 05                	jle    800a12 <vprintfmt+0x1f5>
  800a0d:	83 fb 7e             	cmp    $0x7e,%ebx
  800a10:	7e 12                	jle    800a24 <vprintfmt+0x207>
					putch('?', putdat);
  800a12:	83 ec 08             	sub    $0x8,%esp
  800a15:	ff 75 0c             	pushl  0xc(%ebp)
  800a18:	6a 3f                	push   $0x3f
  800a1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1d:	ff d0                	call   *%eax
  800a1f:	83 c4 10             	add    $0x10,%esp
  800a22:	eb 0f                	jmp    800a33 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a24:	83 ec 08             	sub    $0x8,%esp
  800a27:	ff 75 0c             	pushl  0xc(%ebp)
  800a2a:	53                   	push   %ebx
  800a2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2e:	ff d0                	call   *%eax
  800a30:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a33:	ff 4d e4             	decl   -0x1c(%ebp)
  800a36:	89 f0                	mov    %esi,%eax
  800a38:	8d 70 01             	lea    0x1(%eax),%esi
  800a3b:	8a 00                	mov    (%eax),%al
  800a3d:	0f be d8             	movsbl %al,%ebx
  800a40:	85 db                	test   %ebx,%ebx
  800a42:	74 24                	je     800a68 <vprintfmt+0x24b>
  800a44:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a48:	78 b8                	js     800a02 <vprintfmt+0x1e5>
  800a4a:	ff 4d e0             	decl   -0x20(%ebp)
  800a4d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a51:	79 af                	jns    800a02 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a53:	eb 13                	jmp    800a68 <vprintfmt+0x24b>
				putch(' ', putdat);
  800a55:	83 ec 08             	sub    $0x8,%esp
  800a58:	ff 75 0c             	pushl  0xc(%ebp)
  800a5b:	6a 20                	push   $0x20
  800a5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a60:	ff d0                	call   *%eax
  800a62:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a65:	ff 4d e4             	decl   -0x1c(%ebp)
  800a68:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a6c:	7f e7                	jg     800a55 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a6e:	e9 78 01 00 00       	jmp    800beb <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a73:	83 ec 08             	sub    $0x8,%esp
  800a76:	ff 75 e8             	pushl  -0x18(%ebp)
  800a79:	8d 45 14             	lea    0x14(%ebp),%eax
  800a7c:	50                   	push   %eax
  800a7d:	e8 3c fd ff ff       	call   8007be <getint>
  800a82:	83 c4 10             	add    $0x10,%esp
  800a85:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a88:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a8b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a8e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a91:	85 d2                	test   %edx,%edx
  800a93:	79 23                	jns    800ab8 <vprintfmt+0x29b>
				putch('-', putdat);
  800a95:	83 ec 08             	sub    $0x8,%esp
  800a98:	ff 75 0c             	pushl  0xc(%ebp)
  800a9b:	6a 2d                	push   $0x2d
  800a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa0:	ff d0                	call   *%eax
  800aa2:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800aa5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aa8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800aab:	f7 d8                	neg    %eax
  800aad:	83 d2 00             	adc    $0x0,%edx
  800ab0:	f7 da                	neg    %edx
  800ab2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ab5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ab8:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800abf:	e9 bc 00 00 00       	jmp    800b80 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ac4:	83 ec 08             	sub    $0x8,%esp
  800ac7:	ff 75 e8             	pushl  -0x18(%ebp)
  800aca:	8d 45 14             	lea    0x14(%ebp),%eax
  800acd:	50                   	push   %eax
  800ace:	e8 84 fc ff ff       	call   800757 <getuint>
  800ad3:	83 c4 10             	add    $0x10,%esp
  800ad6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ad9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800adc:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ae3:	e9 98 00 00 00       	jmp    800b80 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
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
			putch('X', putdat);
  800b08:	83 ec 08             	sub    $0x8,%esp
  800b0b:	ff 75 0c             	pushl  0xc(%ebp)
  800b0e:	6a 58                	push   $0x58
  800b10:	8b 45 08             	mov    0x8(%ebp),%eax
  800b13:	ff d0                	call   *%eax
  800b15:	83 c4 10             	add    $0x10,%esp
			break;
  800b18:	e9 ce 00 00 00       	jmp    800beb <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b1d:	83 ec 08             	sub    $0x8,%esp
  800b20:	ff 75 0c             	pushl  0xc(%ebp)
  800b23:	6a 30                	push   $0x30
  800b25:	8b 45 08             	mov    0x8(%ebp),%eax
  800b28:	ff d0                	call   *%eax
  800b2a:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b2d:	83 ec 08             	sub    $0x8,%esp
  800b30:	ff 75 0c             	pushl  0xc(%ebp)
  800b33:	6a 78                	push   $0x78
  800b35:	8b 45 08             	mov    0x8(%ebp),%eax
  800b38:	ff d0                	call   *%eax
  800b3a:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b40:	83 c0 04             	add    $0x4,%eax
  800b43:	89 45 14             	mov    %eax,0x14(%ebp)
  800b46:	8b 45 14             	mov    0x14(%ebp),%eax
  800b49:	83 e8 04             	sub    $0x4,%eax
  800b4c:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b51:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b58:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b5f:	eb 1f                	jmp    800b80 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b61:	83 ec 08             	sub    $0x8,%esp
  800b64:	ff 75 e8             	pushl  -0x18(%ebp)
  800b67:	8d 45 14             	lea    0x14(%ebp),%eax
  800b6a:	50                   	push   %eax
  800b6b:	e8 e7 fb ff ff       	call   800757 <getuint>
  800b70:	83 c4 10             	add    $0x10,%esp
  800b73:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b76:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b79:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b80:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b84:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b87:	83 ec 04             	sub    $0x4,%esp
  800b8a:	52                   	push   %edx
  800b8b:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b8e:	50                   	push   %eax
  800b8f:	ff 75 f4             	pushl  -0xc(%ebp)
  800b92:	ff 75 f0             	pushl  -0x10(%ebp)
  800b95:	ff 75 0c             	pushl  0xc(%ebp)
  800b98:	ff 75 08             	pushl  0x8(%ebp)
  800b9b:	e8 00 fb ff ff       	call   8006a0 <printnum>
  800ba0:	83 c4 20             	add    $0x20,%esp
			break;
  800ba3:	eb 46                	jmp    800beb <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800ba5:	83 ec 08             	sub    $0x8,%esp
  800ba8:	ff 75 0c             	pushl  0xc(%ebp)
  800bab:	53                   	push   %ebx
  800bac:	8b 45 08             	mov    0x8(%ebp),%eax
  800baf:	ff d0                	call   *%eax
  800bb1:	83 c4 10             	add    $0x10,%esp
			break;
  800bb4:	eb 35                	jmp    800beb <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bb6:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
			break;
  800bbd:	eb 2c                	jmp    800beb <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800bbf:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
			break;
  800bc6:	eb 23                	jmp    800beb <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bc8:	83 ec 08             	sub    $0x8,%esp
  800bcb:	ff 75 0c             	pushl  0xc(%ebp)
  800bce:	6a 25                	push   $0x25
  800bd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd3:	ff d0                	call   *%eax
  800bd5:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bd8:	ff 4d 10             	decl   0x10(%ebp)
  800bdb:	eb 03                	jmp    800be0 <vprintfmt+0x3c3>
  800bdd:	ff 4d 10             	decl   0x10(%ebp)
  800be0:	8b 45 10             	mov    0x10(%ebp),%eax
  800be3:	48                   	dec    %eax
  800be4:	8a 00                	mov    (%eax),%al
  800be6:	3c 25                	cmp    $0x25,%al
  800be8:	75 f3                	jne    800bdd <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800bea:	90                   	nop
		}
	}
  800beb:	e9 35 fc ff ff       	jmp    800825 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800bf0:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800bf1:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800bf4:	5b                   	pop    %ebx
  800bf5:	5e                   	pop    %esi
  800bf6:	5d                   	pop    %ebp
  800bf7:	c3                   	ret    

00800bf8 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800bf8:	55                   	push   %ebp
  800bf9:	89 e5                	mov    %esp,%ebp
  800bfb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800bfe:	8d 45 10             	lea    0x10(%ebp),%eax
  800c01:	83 c0 04             	add    $0x4,%eax
  800c04:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c07:	8b 45 10             	mov    0x10(%ebp),%eax
  800c0a:	ff 75 f4             	pushl  -0xc(%ebp)
  800c0d:	50                   	push   %eax
  800c0e:	ff 75 0c             	pushl  0xc(%ebp)
  800c11:	ff 75 08             	pushl  0x8(%ebp)
  800c14:	e8 04 fc ff ff       	call   80081d <vprintfmt>
  800c19:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c1c:	90                   	nop
  800c1d:	c9                   	leave  
  800c1e:	c3                   	ret    

00800c1f <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c1f:	55                   	push   %ebp
  800c20:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c25:	8b 40 08             	mov    0x8(%eax),%eax
  800c28:	8d 50 01             	lea    0x1(%eax),%edx
  800c2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2e:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c31:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c34:	8b 10                	mov    (%eax),%edx
  800c36:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c39:	8b 40 04             	mov    0x4(%eax),%eax
  800c3c:	39 c2                	cmp    %eax,%edx
  800c3e:	73 12                	jae    800c52 <sprintputch+0x33>
		*b->buf++ = ch;
  800c40:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c43:	8b 00                	mov    (%eax),%eax
  800c45:	8d 48 01             	lea    0x1(%eax),%ecx
  800c48:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c4b:	89 0a                	mov    %ecx,(%edx)
  800c4d:	8b 55 08             	mov    0x8(%ebp),%edx
  800c50:	88 10                	mov    %dl,(%eax)
}
  800c52:	90                   	nop
  800c53:	5d                   	pop    %ebp
  800c54:	c3                   	ret    

00800c55 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c55:	55                   	push   %ebp
  800c56:	89 e5                	mov    %esp,%ebp
  800c58:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c64:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c67:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6a:	01 d0                	add    %edx,%eax
  800c6c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c6f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c76:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c7a:	74 06                	je     800c82 <vsnprintf+0x2d>
  800c7c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c80:	7f 07                	jg     800c89 <vsnprintf+0x34>
		return -E_INVAL;
  800c82:	b8 03 00 00 00       	mov    $0x3,%eax
  800c87:	eb 20                	jmp    800ca9 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c89:	ff 75 14             	pushl  0x14(%ebp)
  800c8c:	ff 75 10             	pushl  0x10(%ebp)
  800c8f:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c92:	50                   	push   %eax
  800c93:	68 1f 0c 80 00       	push   $0x800c1f
  800c98:	e8 80 fb ff ff       	call   80081d <vprintfmt>
  800c9d:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ca0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ca3:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ca6:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ca9:	c9                   	leave  
  800caa:	c3                   	ret    

00800cab <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800cab:	55                   	push   %ebp
  800cac:	89 e5                	mov    %esp,%ebp
  800cae:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800cb1:	8d 45 10             	lea    0x10(%ebp),%eax
  800cb4:	83 c0 04             	add    $0x4,%eax
  800cb7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cba:	8b 45 10             	mov    0x10(%ebp),%eax
  800cbd:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc0:	50                   	push   %eax
  800cc1:	ff 75 0c             	pushl  0xc(%ebp)
  800cc4:	ff 75 08             	pushl  0x8(%ebp)
  800cc7:	e8 89 ff ff ff       	call   800c55 <vsnprintf>
  800ccc:	83 c4 10             	add    $0x10,%esp
  800ccf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cd2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cd5:	c9                   	leave  
  800cd6:	c3                   	ret    

00800cd7 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cd7:	55                   	push   %ebp
  800cd8:	89 e5                	mov    %esp,%ebp
  800cda:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800cdd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ce4:	eb 06                	jmp    800cec <strlen+0x15>
		n++;
  800ce6:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ce9:	ff 45 08             	incl   0x8(%ebp)
  800cec:	8b 45 08             	mov    0x8(%ebp),%eax
  800cef:	8a 00                	mov    (%eax),%al
  800cf1:	84 c0                	test   %al,%al
  800cf3:	75 f1                	jne    800ce6 <strlen+0xf>
		n++;
	return n;
  800cf5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cf8:	c9                   	leave  
  800cf9:	c3                   	ret    

00800cfa <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800cfa:	55                   	push   %ebp
  800cfb:	89 e5                	mov    %esp,%ebp
  800cfd:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d00:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d07:	eb 09                	jmp    800d12 <strnlen+0x18>
		n++;
  800d09:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d0c:	ff 45 08             	incl   0x8(%ebp)
  800d0f:	ff 4d 0c             	decl   0xc(%ebp)
  800d12:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d16:	74 09                	je     800d21 <strnlen+0x27>
  800d18:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1b:	8a 00                	mov    (%eax),%al
  800d1d:	84 c0                	test   %al,%al
  800d1f:	75 e8                	jne    800d09 <strnlen+0xf>
		n++;
	return n;
  800d21:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d24:	c9                   	leave  
  800d25:	c3                   	ret    

00800d26 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d26:	55                   	push   %ebp
  800d27:	89 e5                	mov    %esp,%ebp
  800d29:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d32:	90                   	nop
  800d33:	8b 45 08             	mov    0x8(%ebp),%eax
  800d36:	8d 50 01             	lea    0x1(%eax),%edx
  800d39:	89 55 08             	mov    %edx,0x8(%ebp)
  800d3c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d3f:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d42:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d45:	8a 12                	mov    (%edx),%dl
  800d47:	88 10                	mov    %dl,(%eax)
  800d49:	8a 00                	mov    (%eax),%al
  800d4b:	84 c0                	test   %al,%al
  800d4d:	75 e4                	jne    800d33 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d4f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d52:	c9                   	leave  
  800d53:	c3                   	ret    

00800d54 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d54:	55                   	push   %ebp
  800d55:	89 e5                	mov    %esp,%ebp
  800d57:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d60:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d67:	eb 1f                	jmp    800d88 <strncpy+0x34>
		*dst++ = *src;
  800d69:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6c:	8d 50 01             	lea    0x1(%eax),%edx
  800d6f:	89 55 08             	mov    %edx,0x8(%ebp)
  800d72:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d75:	8a 12                	mov    (%edx),%dl
  800d77:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d79:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d7c:	8a 00                	mov    (%eax),%al
  800d7e:	84 c0                	test   %al,%al
  800d80:	74 03                	je     800d85 <strncpy+0x31>
			src++;
  800d82:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d85:	ff 45 fc             	incl   -0x4(%ebp)
  800d88:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d8b:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d8e:	72 d9                	jb     800d69 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d90:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d93:	c9                   	leave  
  800d94:	c3                   	ret    

00800d95 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d95:	55                   	push   %ebp
  800d96:	89 e5                	mov    %esp,%ebp
  800d98:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800da1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800da5:	74 30                	je     800dd7 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800da7:	eb 16                	jmp    800dbf <strlcpy+0x2a>
			*dst++ = *src++;
  800da9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dac:	8d 50 01             	lea    0x1(%eax),%edx
  800daf:	89 55 08             	mov    %edx,0x8(%ebp)
  800db2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db5:	8d 4a 01             	lea    0x1(%edx),%ecx
  800db8:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dbb:	8a 12                	mov    (%edx),%dl
  800dbd:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800dbf:	ff 4d 10             	decl   0x10(%ebp)
  800dc2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dc6:	74 09                	je     800dd1 <strlcpy+0x3c>
  800dc8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dcb:	8a 00                	mov    (%eax),%al
  800dcd:	84 c0                	test   %al,%al
  800dcf:	75 d8                	jne    800da9 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800dd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd4:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dd7:	8b 55 08             	mov    0x8(%ebp),%edx
  800dda:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ddd:	29 c2                	sub    %eax,%edx
  800ddf:	89 d0                	mov    %edx,%eax
}
  800de1:	c9                   	leave  
  800de2:	c3                   	ret    

00800de3 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800de3:	55                   	push   %ebp
  800de4:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800de6:	eb 06                	jmp    800dee <strcmp+0xb>
		p++, q++;
  800de8:	ff 45 08             	incl   0x8(%ebp)
  800deb:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800dee:	8b 45 08             	mov    0x8(%ebp),%eax
  800df1:	8a 00                	mov    (%eax),%al
  800df3:	84 c0                	test   %al,%al
  800df5:	74 0e                	je     800e05 <strcmp+0x22>
  800df7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfa:	8a 10                	mov    (%eax),%dl
  800dfc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dff:	8a 00                	mov    (%eax),%al
  800e01:	38 c2                	cmp    %al,%dl
  800e03:	74 e3                	je     800de8 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e05:	8b 45 08             	mov    0x8(%ebp),%eax
  800e08:	8a 00                	mov    (%eax),%al
  800e0a:	0f b6 d0             	movzbl %al,%edx
  800e0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e10:	8a 00                	mov    (%eax),%al
  800e12:	0f b6 c0             	movzbl %al,%eax
  800e15:	29 c2                	sub    %eax,%edx
  800e17:	89 d0                	mov    %edx,%eax
}
  800e19:	5d                   	pop    %ebp
  800e1a:	c3                   	ret    

00800e1b <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e1b:	55                   	push   %ebp
  800e1c:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e1e:	eb 09                	jmp    800e29 <strncmp+0xe>
		n--, p++, q++;
  800e20:	ff 4d 10             	decl   0x10(%ebp)
  800e23:	ff 45 08             	incl   0x8(%ebp)
  800e26:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e29:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e2d:	74 17                	je     800e46 <strncmp+0x2b>
  800e2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e32:	8a 00                	mov    (%eax),%al
  800e34:	84 c0                	test   %al,%al
  800e36:	74 0e                	je     800e46 <strncmp+0x2b>
  800e38:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3b:	8a 10                	mov    (%eax),%dl
  800e3d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e40:	8a 00                	mov    (%eax),%al
  800e42:	38 c2                	cmp    %al,%dl
  800e44:	74 da                	je     800e20 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e46:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e4a:	75 07                	jne    800e53 <strncmp+0x38>
		return 0;
  800e4c:	b8 00 00 00 00       	mov    $0x0,%eax
  800e51:	eb 14                	jmp    800e67 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e53:	8b 45 08             	mov    0x8(%ebp),%eax
  800e56:	8a 00                	mov    (%eax),%al
  800e58:	0f b6 d0             	movzbl %al,%edx
  800e5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5e:	8a 00                	mov    (%eax),%al
  800e60:	0f b6 c0             	movzbl %al,%eax
  800e63:	29 c2                	sub    %eax,%edx
  800e65:	89 d0                	mov    %edx,%eax
}
  800e67:	5d                   	pop    %ebp
  800e68:	c3                   	ret    

00800e69 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e69:	55                   	push   %ebp
  800e6a:	89 e5                	mov    %esp,%ebp
  800e6c:	83 ec 04             	sub    $0x4,%esp
  800e6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e72:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e75:	eb 12                	jmp    800e89 <strchr+0x20>
		if (*s == c)
  800e77:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7a:	8a 00                	mov    (%eax),%al
  800e7c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e7f:	75 05                	jne    800e86 <strchr+0x1d>
			return (char *) s;
  800e81:	8b 45 08             	mov    0x8(%ebp),%eax
  800e84:	eb 11                	jmp    800e97 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e86:	ff 45 08             	incl   0x8(%ebp)
  800e89:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8c:	8a 00                	mov    (%eax),%al
  800e8e:	84 c0                	test   %al,%al
  800e90:	75 e5                	jne    800e77 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e92:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e97:	c9                   	leave  
  800e98:	c3                   	ret    

00800e99 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e99:	55                   	push   %ebp
  800e9a:	89 e5                	mov    %esp,%ebp
  800e9c:	83 ec 04             	sub    $0x4,%esp
  800e9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea2:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ea5:	eb 0d                	jmp    800eb4 <strfind+0x1b>
		if (*s == c)
  800ea7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaa:	8a 00                	mov    (%eax),%al
  800eac:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eaf:	74 0e                	je     800ebf <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800eb1:	ff 45 08             	incl   0x8(%ebp)
  800eb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb7:	8a 00                	mov    (%eax),%al
  800eb9:	84 c0                	test   %al,%al
  800ebb:	75 ea                	jne    800ea7 <strfind+0xe>
  800ebd:	eb 01                	jmp    800ec0 <strfind+0x27>
		if (*s == c)
			break;
  800ebf:	90                   	nop
	return (char *) s;
  800ec0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ec3:	c9                   	leave  
  800ec4:	c3                   	ret    

00800ec5 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ec5:	55                   	push   %ebp
  800ec6:	89 e5                	mov    %esp,%ebp
  800ec8:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ecb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ece:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ed1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ed5:	76 63                	jbe    800f3a <memset+0x75>
		uint64 data_block = c;
  800ed7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eda:	99                   	cltd   
  800edb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ede:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ee1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ee4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ee7:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800eeb:	c1 e0 08             	shl    $0x8,%eax
  800eee:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ef1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ef4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ef7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800efa:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800efe:	c1 e0 10             	shl    $0x10,%eax
  800f01:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f04:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f07:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f0a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f0d:	89 c2                	mov    %eax,%edx
  800f0f:	b8 00 00 00 00       	mov    $0x0,%eax
  800f14:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f17:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f1a:	eb 18                	jmp    800f34 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f1c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f1f:	8d 41 08             	lea    0x8(%ecx),%eax
  800f22:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f25:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f28:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f2b:	89 01                	mov    %eax,(%ecx)
  800f2d:	89 51 04             	mov    %edx,0x4(%ecx)
  800f30:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f34:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f38:	77 e2                	ja     800f1c <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f3a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f3e:	74 23                	je     800f63 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f40:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f43:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f46:	eb 0e                	jmp    800f56 <memset+0x91>
			*p8++ = (uint8)c;
  800f48:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f4b:	8d 50 01             	lea    0x1(%eax),%edx
  800f4e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f51:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f54:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f56:	8b 45 10             	mov    0x10(%ebp),%eax
  800f59:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f5c:	89 55 10             	mov    %edx,0x10(%ebp)
  800f5f:	85 c0                	test   %eax,%eax
  800f61:	75 e5                	jne    800f48 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f63:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f66:	c9                   	leave  
  800f67:	c3                   	ret    

00800f68 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f68:	55                   	push   %ebp
  800f69:	89 e5                	mov    %esp,%ebp
  800f6b:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f71:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f74:	8b 45 08             	mov    0x8(%ebp),%eax
  800f77:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f7a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f7e:	76 24                	jbe    800fa4 <memcpy+0x3c>
		while(n >= 8){
  800f80:	eb 1c                	jmp    800f9e <memcpy+0x36>
			*d64 = *s64;
  800f82:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f85:	8b 50 04             	mov    0x4(%eax),%edx
  800f88:	8b 00                	mov    (%eax),%eax
  800f8a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f8d:	89 01                	mov    %eax,(%ecx)
  800f8f:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f92:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f96:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f9a:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f9e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fa2:	77 de                	ja     800f82 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fa4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa8:	74 31                	je     800fdb <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800faa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fad:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fb0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fb3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fb6:	eb 16                	jmp    800fce <memcpy+0x66>
			*d8++ = *s8++;
  800fb8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fbb:	8d 50 01             	lea    0x1(%eax),%edx
  800fbe:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fc1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc4:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fc7:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fca:	8a 12                	mov    (%edx),%dl
  800fcc:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fce:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd1:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fd4:	89 55 10             	mov    %edx,0x10(%ebp)
  800fd7:	85 c0                	test   %eax,%eax
  800fd9:	75 dd                	jne    800fb8 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fdb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fde:	c9                   	leave  
  800fdf:	c3                   	ret    

00800fe0 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fe0:	55                   	push   %ebp
  800fe1:	89 e5                	mov    %esp,%ebp
  800fe3:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fe6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fec:	8b 45 08             	mov    0x8(%ebp),%eax
  800fef:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800ff2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800ff8:	73 50                	jae    80104a <memmove+0x6a>
  800ffa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ffd:	8b 45 10             	mov    0x10(%ebp),%eax
  801000:	01 d0                	add    %edx,%eax
  801002:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801005:	76 43                	jbe    80104a <memmove+0x6a>
		s += n;
  801007:	8b 45 10             	mov    0x10(%ebp),%eax
  80100a:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80100d:	8b 45 10             	mov    0x10(%ebp),%eax
  801010:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801013:	eb 10                	jmp    801025 <memmove+0x45>
			*--d = *--s;
  801015:	ff 4d f8             	decl   -0x8(%ebp)
  801018:	ff 4d fc             	decl   -0x4(%ebp)
  80101b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80101e:	8a 10                	mov    (%eax),%dl
  801020:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801023:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801025:	8b 45 10             	mov    0x10(%ebp),%eax
  801028:	8d 50 ff             	lea    -0x1(%eax),%edx
  80102b:	89 55 10             	mov    %edx,0x10(%ebp)
  80102e:	85 c0                	test   %eax,%eax
  801030:	75 e3                	jne    801015 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801032:	eb 23                	jmp    801057 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801034:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801037:	8d 50 01             	lea    0x1(%eax),%edx
  80103a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80103d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801040:	8d 4a 01             	lea    0x1(%edx),%ecx
  801043:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801046:	8a 12                	mov    (%edx),%dl
  801048:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80104a:	8b 45 10             	mov    0x10(%ebp),%eax
  80104d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801050:	89 55 10             	mov    %edx,0x10(%ebp)
  801053:	85 c0                	test   %eax,%eax
  801055:	75 dd                	jne    801034 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801057:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80105a:	c9                   	leave  
  80105b:	c3                   	ret    

0080105c <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80105c:	55                   	push   %ebp
  80105d:	89 e5                	mov    %esp,%ebp
  80105f:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801062:	8b 45 08             	mov    0x8(%ebp),%eax
  801065:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801068:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106b:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80106e:	eb 2a                	jmp    80109a <memcmp+0x3e>
		if (*s1 != *s2)
  801070:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801073:	8a 10                	mov    (%eax),%dl
  801075:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801078:	8a 00                	mov    (%eax),%al
  80107a:	38 c2                	cmp    %al,%dl
  80107c:	74 16                	je     801094 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80107e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801081:	8a 00                	mov    (%eax),%al
  801083:	0f b6 d0             	movzbl %al,%edx
  801086:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801089:	8a 00                	mov    (%eax),%al
  80108b:	0f b6 c0             	movzbl %al,%eax
  80108e:	29 c2                	sub    %eax,%edx
  801090:	89 d0                	mov    %edx,%eax
  801092:	eb 18                	jmp    8010ac <memcmp+0x50>
		s1++, s2++;
  801094:	ff 45 fc             	incl   -0x4(%ebp)
  801097:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80109a:	8b 45 10             	mov    0x10(%ebp),%eax
  80109d:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010a0:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a3:	85 c0                	test   %eax,%eax
  8010a5:	75 c9                	jne    801070 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010a7:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010ac:	c9                   	leave  
  8010ad:	c3                   	ret    

008010ae <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010ae:	55                   	push   %ebp
  8010af:	89 e5                	mov    %esp,%ebp
  8010b1:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010b4:	8b 55 08             	mov    0x8(%ebp),%edx
  8010b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ba:	01 d0                	add    %edx,%eax
  8010bc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010bf:	eb 15                	jmp    8010d6 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c4:	8a 00                	mov    (%eax),%al
  8010c6:	0f b6 d0             	movzbl %al,%edx
  8010c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010cc:	0f b6 c0             	movzbl %al,%eax
  8010cf:	39 c2                	cmp    %eax,%edx
  8010d1:	74 0d                	je     8010e0 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010d3:	ff 45 08             	incl   0x8(%ebp)
  8010d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d9:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010dc:	72 e3                	jb     8010c1 <memfind+0x13>
  8010de:	eb 01                	jmp    8010e1 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010e0:	90                   	nop
	return (void *) s;
  8010e1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010e4:	c9                   	leave  
  8010e5:	c3                   	ret    

008010e6 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010e6:	55                   	push   %ebp
  8010e7:	89 e5                	mov    %esp,%ebp
  8010e9:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010ec:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010f3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010fa:	eb 03                	jmp    8010ff <strtol+0x19>
		s++;
  8010fc:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801102:	8a 00                	mov    (%eax),%al
  801104:	3c 20                	cmp    $0x20,%al
  801106:	74 f4                	je     8010fc <strtol+0x16>
  801108:	8b 45 08             	mov    0x8(%ebp),%eax
  80110b:	8a 00                	mov    (%eax),%al
  80110d:	3c 09                	cmp    $0x9,%al
  80110f:	74 eb                	je     8010fc <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801111:	8b 45 08             	mov    0x8(%ebp),%eax
  801114:	8a 00                	mov    (%eax),%al
  801116:	3c 2b                	cmp    $0x2b,%al
  801118:	75 05                	jne    80111f <strtol+0x39>
		s++;
  80111a:	ff 45 08             	incl   0x8(%ebp)
  80111d:	eb 13                	jmp    801132 <strtol+0x4c>
	else if (*s == '-')
  80111f:	8b 45 08             	mov    0x8(%ebp),%eax
  801122:	8a 00                	mov    (%eax),%al
  801124:	3c 2d                	cmp    $0x2d,%al
  801126:	75 0a                	jne    801132 <strtol+0x4c>
		s++, neg = 1;
  801128:	ff 45 08             	incl   0x8(%ebp)
  80112b:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801132:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801136:	74 06                	je     80113e <strtol+0x58>
  801138:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80113c:	75 20                	jne    80115e <strtol+0x78>
  80113e:	8b 45 08             	mov    0x8(%ebp),%eax
  801141:	8a 00                	mov    (%eax),%al
  801143:	3c 30                	cmp    $0x30,%al
  801145:	75 17                	jne    80115e <strtol+0x78>
  801147:	8b 45 08             	mov    0x8(%ebp),%eax
  80114a:	40                   	inc    %eax
  80114b:	8a 00                	mov    (%eax),%al
  80114d:	3c 78                	cmp    $0x78,%al
  80114f:	75 0d                	jne    80115e <strtol+0x78>
		s += 2, base = 16;
  801151:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801155:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80115c:	eb 28                	jmp    801186 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80115e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801162:	75 15                	jne    801179 <strtol+0x93>
  801164:	8b 45 08             	mov    0x8(%ebp),%eax
  801167:	8a 00                	mov    (%eax),%al
  801169:	3c 30                	cmp    $0x30,%al
  80116b:	75 0c                	jne    801179 <strtol+0x93>
		s++, base = 8;
  80116d:	ff 45 08             	incl   0x8(%ebp)
  801170:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801177:	eb 0d                	jmp    801186 <strtol+0xa0>
	else if (base == 0)
  801179:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80117d:	75 07                	jne    801186 <strtol+0xa0>
		base = 10;
  80117f:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801186:	8b 45 08             	mov    0x8(%ebp),%eax
  801189:	8a 00                	mov    (%eax),%al
  80118b:	3c 2f                	cmp    $0x2f,%al
  80118d:	7e 19                	jle    8011a8 <strtol+0xc2>
  80118f:	8b 45 08             	mov    0x8(%ebp),%eax
  801192:	8a 00                	mov    (%eax),%al
  801194:	3c 39                	cmp    $0x39,%al
  801196:	7f 10                	jg     8011a8 <strtol+0xc2>
			dig = *s - '0';
  801198:	8b 45 08             	mov    0x8(%ebp),%eax
  80119b:	8a 00                	mov    (%eax),%al
  80119d:	0f be c0             	movsbl %al,%eax
  8011a0:	83 e8 30             	sub    $0x30,%eax
  8011a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011a6:	eb 42                	jmp    8011ea <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ab:	8a 00                	mov    (%eax),%al
  8011ad:	3c 60                	cmp    $0x60,%al
  8011af:	7e 19                	jle    8011ca <strtol+0xe4>
  8011b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b4:	8a 00                	mov    (%eax),%al
  8011b6:	3c 7a                	cmp    $0x7a,%al
  8011b8:	7f 10                	jg     8011ca <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bd:	8a 00                	mov    (%eax),%al
  8011bf:	0f be c0             	movsbl %al,%eax
  8011c2:	83 e8 57             	sub    $0x57,%eax
  8011c5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011c8:	eb 20                	jmp    8011ea <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cd:	8a 00                	mov    (%eax),%al
  8011cf:	3c 40                	cmp    $0x40,%al
  8011d1:	7e 39                	jle    80120c <strtol+0x126>
  8011d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d6:	8a 00                	mov    (%eax),%al
  8011d8:	3c 5a                	cmp    $0x5a,%al
  8011da:	7f 30                	jg     80120c <strtol+0x126>
			dig = *s - 'A' + 10;
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	8a 00                	mov    (%eax),%al
  8011e1:	0f be c0             	movsbl %al,%eax
  8011e4:	83 e8 37             	sub    $0x37,%eax
  8011e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011ed:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011f0:	7d 19                	jge    80120b <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011f2:	ff 45 08             	incl   0x8(%ebp)
  8011f5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f8:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011fc:	89 c2                	mov    %eax,%edx
  8011fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801201:	01 d0                	add    %edx,%eax
  801203:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801206:	e9 7b ff ff ff       	jmp    801186 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80120b:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80120c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801210:	74 08                	je     80121a <strtol+0x134>
		*endptr = (char *) s;
  801212:	8b 45 0c             	mov    0xc(%ebp),%eax
  801215:	8b 55 08             	mov    0x8(%ebp),%edx
  801218:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80121a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80121e:	74 07                	je     801227 <strtol+0x141>
  801220:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801223:	f7 d8                	neg    %eax
  801225:	eb 03                	jmp    80122a <strtol+0x144>
  801227:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80122a:	c9                   	leave  
  80122b:	c3                   	ret    

0080122c <ltostr>:

void
ltostr(long value, char *str)
{
  80122c:	55                   	push   %ebp
  80122d:	89 e5                	mov    %esp,%ebp
  80122f:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801232:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801239:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801240:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801244:	79 13                	jns    801259 <ltostr+0x2d>
	{
		neg = 1;
  801246:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80124d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801250:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801253:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801256:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801259:	8b 45 08             	mov    0x8(%ebp),%eax
  80125c:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801261:	99                   	cltd   
  801262:	f7 f9                	idiv   %ecx
  801264:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801267:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80126a:	8d 50 01             	lea    0x1(%eax),%edx
  80126d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801270:	89 c2                	mov    %eax,%edx
  801272:	8b 45 0c             	mov    0xc(%ebp),%eax
  801275:	01 d0                	add    %edx,%eax
  801277:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80127a:	83 c2 30             	add    $0x30,%edx
  80127d:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80127f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801282:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801287:	f7 e9                	imul   %ecx
  801289:	c1 fa 02             	sar    $0x2,%edx
  80128c:	89 c8                	mov    %ecx,%eax
  80128e:	c1 f8 1f             	sar    $0x1f,%eax
  801291:	29 c2                	sub    %eax,%edx
  801293:	89 d0                	mov    %edx,%eax
  801295:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801298:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80129c:	75 bb                	jne    801259 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80129e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012a5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a8:	48                   	dec    %eax
  8012a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012ac:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012b0:	74 3d                	je     8012ef <ltostr+0xc3>
		start = 1 ;
  8012b2:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012b9:	eb 34                	jmp    8012ef <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012bb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c1:	01 d0                	add    %edx,%eax
  8012c3:	8a 00                	mov    (%eax),%al
  8012c5:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012c8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ce:	01 c2                	add    %eax,%edx
  8012d0:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d6:	01 c8                	add    %ecx,%eax
  8012d8:	8a 00                	mov    (%eax),%al
  8012da:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012dc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e2:	01 c2                	add    %eax,%edx
  8012e4:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012e7:	88 02                	mov    %al,(%edx)
		start++ ;
  8012e9:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012ec:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012f2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012f5:	7c c4                	jl     8012bb <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012f7:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fd:	01 d0                	add    %edx,%eax
  8012ff:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801302:	90                   	nop
  801303:	c9                   	leave  
  801304:	c3                   	ret    

00801305 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801305:	55                   	push   %ebp
  801306:	89 e5                	mov    %esp,%ebp
  801308:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80130b:	ff 75 08             	pushl  0x8(%ebp)
  80130e:	e8 c4 f9 ff ff       	call   800cd7 <strlen>
  801313:	83 c4 04             	add    $0x4,%esp
  801316:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801319:	ff 75 0c             	pushl  0xc(%ebp)
  80131c:	e8 b6 f9 ff ff       	call   800cd7 <strlen>
  801321:	83 c4 04             	add    $0x4,%esp
  801324:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801327:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80132e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801335:	eb 17                	jmp    80134e <strcconcat+0x49>
		final[s] = str1[s] ;
  801337:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80133a:	8b 45 10             	mov    0x10(%ebp),%eax
  80133d:	01 c2                	add    %eax,%edx
  80133f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801342:	8b 45 08             	mov    0x8(%ebp),%eax
  801345:	01 c8                	add    %ecx,%eax
  801347:	8a 00                	mov    (%eax),%al
  801349:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80134b:	ff 45 fc             	incl   -0x4(%ebp)
  80134e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801351:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801354:	7c e1                	jl     801337 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801356:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80135d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801364:	eb 1f                	jmp    801385 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801366:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801369:	8d 50 01             	lea    0x1(%eax),%edx
  80136c:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80136f:	89 c2                	mov    %eax,%edx
  801371:	8b 45 10             	mov    0x10(%ebp),%eax
  801374:	01 c2                	add    %eax,%edx
  801376:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801379:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137c:	01 c8                	add    %ecx,%eax
  80137e:	8a 00                	mov    (%eax),%al
  801380:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801382:	ff 45 f8             	incl   -0x8(%ebp)
  801385:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801388:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80138b:	7c d9                	jl     801366 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80138d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801390:	8b 45 10             	mov    0x10(%ebp),%eax
  801393:	01 d0                	add    %edx,%eax
  801395:	c6 00 00             	movb   $0x0,(%eax)
}
  801398:	90                   	nop
  801399:	c9                   	leave  
  80139a:	c3                   	ret    

0080139b <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80139b:	55                   	push   %ebp
  80139c:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80139e:	8b 45 14             	mov    0x14(%ebp),%eax
  8013a1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8013aa:	8b 00                	mov    (%eax),%eax
  8013ac:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b6:	01 d0                	add    %edx,%eax
  8013b8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013be:	eb 0c                	jmp    8013cc <strsplit+0x31>
			*string++ = 0;
  8013c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c3:	8d 50 01             	lea    0x1(%eax),%edx
  8013c6:	89 55 08             	mov    %edx,0x8(%ebp)
  8013c9:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cf:	8a 00                	mov    (%eax),%al
  8013d1:	84 c0                	test   %al,%al
  8013d3:	74 18                	je     8013ed <strsplit+0x52>
  8013d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d8:	8a 00                	mov    (%eax),%al
  8013da:	0f be c0             	movsbl %al,%eax
  8013dd:	50                   	push   %eax
  8013de:	ff 75 0c             	pushl  0xc(%ebp)
  8013e1:	e8 83 fa ff ff       	call   800e69 <strchr>
  8013e6:	83 c4 08             	add    $0x8,%esp
  8013e9:	85 c0                	test   %eax,%eax
  8013eb:	75 d3                	jne    8013c0 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f0:	8a 00                	mov    (%eax),%al
  8013f2:	84 c0                	test   %al,%al
  8013f4:	74 5a                	je     801450 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013f6:	8b 45 14             	mov    0x14(%ebp),%eax
  8013f9:	8b 00                	mov    (%eax),%eax
  8013fb:	83 f8 0f             	cmp    $0xf,%eax
  8013fe:	75 07                	jne    801407 <strsplit+0x6c>
		{
			return 0;
  801400:	b8 00 00 00 00       	mov    $0x0,%eax
  801405:	eb 66                	jmp    80146d <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801407:	8b 45 14             	mov    0x14(%ebp),%eax
  80140a:	8b 00                	mov    (%eax),%eax
  80140c:	8d 48 01             	lea    0x1(%eax),%ecx
  80140f:	8b 55 14             	mov    0x14(%ebp),%edx
  801412:	89 0a                	mov    %ecx,(%edx)
  801414:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80141b:	8b 45 10             	mov    0x10(%ebp),%eax
  80141e:	01 c2                	add    %eax,%edx
  801420:	8b 45 08             	mov    0x8(%ebp),%eax
  801423:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801425:	eb 03                	jmp    80142a <strsplit+0x8f>
			string++;
  801427:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80142a:	8b 45 08             	mov    0x8(%ebp),%eax
  80142d:	8a 00                	mov    (%eax),%al
  80142f:	84 c0                	test   %al,%al
  801431:	74 8b                	je     8013be <strsplit+0x23>
  801433:	8b 45 08             	mov    0x8(%ebp),%eax
  801436:	8a 00                	mov    (%eax),%al
  801438:	0f be c0             	movsbl %al,%eax
  80143b:	50                   	push   %eax
  80143c:	ff 75 0c             	pushl  0xc(%ebp)
  80143f:	e8 25 fa ff ff       	call   800e69 <strchr>
  801444:	83 c4 08             	add    $0x8,%esp
  801447:	85 c0                	test   %eax,%eax
  801449:	74 dc                	je     801427 <strsplit+0x8c>
			string++;
	}
  80144b:	e9 6e ff ff ff       	jmp    8013be <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801450:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801451:	8b 45 14             	mov    0x14(%ebp),%eax
  801454:	8b 00                	mov    (%eax),%eax
  801456:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80145d:	8b 45 10             	mov    0x10(%ebp),%eax
  801460:	01 d0                	add    %edx,%eax
  801462:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801468:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80146d:	c9                   	leave  
  80146e:	c3                   	ret    

0080146f <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80146f:	55                   	push   %ebp
  801470:	89 e5                	mov    %esp,%ebp
  801472:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801475:	8b 45 08             	mov    0x8(%ebp),%eax
  801478:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80147b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801482:	eb 4a                	jmp    8014ce <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801484:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801487:	8b 45 08             	mov    0x8(%ebp),%eax
  80148a:	01 c2                	add    %eax,%edx
  80148c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80148f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801492:	01 c8                	add    %ecx,%eax
  801494:	8a 00                	mov    (%eax),%al
  801496:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801498:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80149b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149e:	01 d0                	add    %edx,%eax
  8014a0:	8a 00                	mov    (%eax),%al
  8014a2:	3c 40                	cmp    $0x40,%al
  8014a4:	7e 25                	jle    8014cb <str2lower+0x5c>
  8014a6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ac:	01 d0                	add    %edx,%eax
  8014ae:	8a 00                	mov    (%eax),%al
  8014b0:	3c 5a                	cmp    $0x5a,%al
  8014b2:	7f 17                	jg     8014cb <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014b4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ba:	01 d0                	add    %edx,%eax
  8014bc:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014bf:	8b 55 08             	mov    0x8(%ebp),%edx
  8014c2:	01 ca                	add    %ecx,%edx
  8014c4:	8a 12                	mov    (%edx),%dl
  8014c6:	83 c2 20             	add    $0x20,%edx
  8014c9:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014cb:	ff 45 fc             	incl   -0x4(%ebp)
  8014ce:	ff 75 0c             	pushl  0xc(%ebp)
  8014d1:	e8 01 f8 ff ff       	call   800cd7 <strlen>
  8014d6:	83 c4 04             	add    $0x4,%esp
  8014d9:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014dc:	7f a6                	jg     801484 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014de:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014e1:	c9                   	leave  
  8014e2:	c3                   	ret    

008014e3 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8014e3:	55                   	push   %ebp
  8014e4:	89 e5                	mov    %esp,%ebp
  8014e6:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8014e9:	a1 08 40 80 00       	mov    0x804008,%eax
  8014ee:	85 c0                	test   %eax,%eax
  8014f0:	74 2d                	je     80151f <uheap_init+0x3c>
	{
		buddy_init();
  8014f2:	e8 bc 11 00 00       	call   8026b3 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8014f7:	e8 66 10 00 00       	call   802562 <sys_get_uheap_strategy>
  8014fc:	a3 48 40 90 00       	mov    %eax,0x904048
		uheapPageAllocStart = USER_HEAP_START;
  801501:	c7 05 20 41 90 00 00 	movl   $0x80000000,0x904120
  801508:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  80150b:	c7 05 4c 40 90 00 00 	movl   $0x80000000,0x90404c
  801512:	00 00 80 
		__firstTimeFlag = 0;
  801515:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  80151c:	00 00 00 
	}
}
  80151f:	90                   	nop
  801520:	c9                   	leave  
  801521:	c3                   	ret    

00801522 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801522:	55                   	push   %ebp
  801523:	89 e5                	mov    %esp,%ebp
  801525:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801528:	83 ec 0c             	sub    $0xc,%esp
  80152b:	68 00 10 00 00       	push   $0x1000
  801530:	e8 67 00 00 00       	call   80159c <malloc>
  801535:	83 c4 10             	add    $0x10,%esp
  801538:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  80153b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80153f:	75 07                	jne    801548 <create_buddy_space+0x26>
  801541:	b8 00 00 00 00       	mov    $0x0,%eax
  801546:	eb 1f                	jmp    801567 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801548:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80154b:	05 00 00 00 80       	add    $0x80000000,%eax
  801550:	c1 e8 0c             	shr    $0xc,%eax
  801553:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801556:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801559:	c7 04 85 40 40 88 00 	movl   $0x3,0x884040(,%eax,4)
  801560:	03 00 00 00 
	return va;
  801564:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801567:	c9                   	leave  
  801568:	c3                   	ret    

00801569 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801569:	55                   	push   %ebp
  80156a:	89 e5                	mov    %esp,%ebp
  80156c:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  80156f:	8b 45 08             	mov    0x8(%ebp),%eax
  801572:	05 00 00 00 80       	add    $0x80000000,%eax
  801577:	c1 e8 0c             	shr    $0xc,%eax
  80157a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  80157d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801580:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801587:	01 00 00 00 
	free(va);
  80158b:	83 ec 0c             	sub    $0xc,%esp
  80158e:	ff 75 08             	pushl  0x8(%ebp)
  801591:	e8 c2 01 00 00       	call   801758 <free>
  801596:	83 c4 10             	add    $0x10,%esp

}
  801599:	90                   	nop
  80159a:	c9                   	leave  
  80159b:	c3                   	ret    

0080159c <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  80159c:	55                   	push   %ebp
  80159d:	89 e5                	mov    %esp,%ebp
  80159f:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8015a2:	e8 3c ff ff ff       	call   8014e3 <uheap_init>
	if (size == 0) return NULL ;
  8015a7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8015ab:	75 0a                	jne    8015b7 <malloc+0x1b>
  8015ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8015b2:	e9 9f 01 00 00       	jmp    801756 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8015b7:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8015be:	77 13                	ja     8015d3 <malloc+0x37>
  8015c0:	83 ec 0c             	sub    $0xc,%esp
  8015c3:	ff 75 08             	pushl  0x8(%ebp)
  8015c6:	e8 a3 11 00 00       	call   80276e <alloc_block>
  8015cb:	83 c4 10             	add    $0x10,%esp
  8015ce:	e9 83 01 00 00       	jmp    801756 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  8015d3:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  8015da:	8b 55 08             	mov    0x8(%ebp),%edx
  8015dd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8015e0:	01 d0                	add    %edx,%eax
  8015e2:	48                   	dec    %eax
  8015e3:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8015e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8015e9:	ba 00 00 00 00       	mov    $0x0,%edx
  8015ee:	f7 75 e4             	divl   -0x1c(%ebp)
  8015f1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8015f4:	29 d0                	sub    %edx,%eax
  8015f6:	c1 e8 0c             	shr    $0xc,%eax
  8015f9:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  8015fc:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801601:	05 00 00 00 80       	add    $0x80000000,%eax
  801606:	c1 e8 0c             	shr    $0xc,%eax
  801609:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  80160c:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801613:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  80161a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801621:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801628:	eb 64                	jmp    80168e <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  80162a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80162d:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801634:	83 f8 02             	cmp    $0x2,%eax
  801637:	75 48                	jne    801681 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801639:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80163c:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801643:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801646:	75 08                	jne    801650 <malloc+0xb4>
				start=i;
  801648:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80164b:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  80164e:	eb 46                	jmp    801696 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801650:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801653:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80165a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80165d:	76 22                	jbe    801681 <malloc+0xe5>
  80165f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801662:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801669:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80166c:	76 13                	jbe    801681 <malloc+0xe5>
				worstIndex = i;
  80166e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801671:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801674:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801677:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80167e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801681:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801684:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80168b:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  80168e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801691:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801694:	72 94                	jb     80162a <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801696:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80169a:	75 36                	jne    8016d2 <malloc+0x136>
  80169c:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8016a0:	74 30                	je     8016d2 <malloc+0x136>
		start = worstIndex;
  8016a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  8016a8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016ab:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8016ae:	01 c2                	add    %eax,%edx
  8016b0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016b3:	2b 45 dc             	sub    -0x24(%ebp),%eax
  8016b6:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  8016bd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016c0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8016c3:	01 d0                	add    %edx,%eax
  8016c5:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8016cc:	02 00 00 00 
  8016d0:	eb 43                	jmp    801715 <malloc+0x179>

	else if (start ==NO_AREA){
  8016d2:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8016d6:	75 3d                	jne    801715 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  8016d8:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8016dd:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8016e2:	29 c2                	sub    %eax,%edx
  8016e4:	89 d0                	mov    %edx,%eax
  8016e6:	c1 e8 0c             	shr    $0xc,%eax
  8016e9:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  8016ec:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8016ef:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  8016f2:	76 07                	jbe    8016fb <malloc+0x15f>
  8016f4:	b8 00 00 00 00       	mov    $0x0,%eax
  8016f9:	eb 5b                	jmp    801756 <malloc+0x1ba>

		start=usedPages;
  8016fb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8016fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801701:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801704:	c1 e0 0c             	shl    $0xc,%eax
  801707:	89 c2                	mov    %eax,%edx
  801709:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80170e:	01 d0                	add    %edx,%eax
  801710:	a3 4c 40 90 00       	mov    %eax,0x90404c

	areaSize[start]= needed;
  801715:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801718:	8b 55 dc             	mov    -0x24(%ebp),%edx
  80171b:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[start]= AREA_USED;
  801722:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801725:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  80172c:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801730:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801733:	05 00 00 08 00       	add    $0x80000,%eax
  801738:	c1 e0 0c             	shl    $0xc,%eax
  80173b:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  80173e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801741:	c1 e0 0c             	shl    $0xc,%eax
  801744:	83 ec 08             	sub    $0x8,%esp
  801747:	50                   	push   %eax
  801748:	ff 75 d0             	pushl  -0x30(%ebp)
  80174b:	e8 47 0f 00 00       	call   802697 <sys_allocate_user_mem>
  801750:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801753:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801756:	c9                   	leave  
  801757:	c3                   	ret    

00801758 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801758:	55                   	push   %ebp
  801759:	89 e5                	mov    %esp,%ebp
  80175b:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  80175e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801762:	0f 84 ea 01 00 00    	je     801952 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801768:	8b 45 08             	mov    0x8(%ebp),%eax
  80176b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  80176e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801771:	85 c0                	test   %eax,%eax
  801773:	79 0a                	jns    80177f <free+0x27>
  801775:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80177a:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  80177d:	72 17                	jb     801796 <free+0x3e>
  80177f:	83 ec 04             	sub    $0x4,%esp
  801782:	68 88 3b 80 00       	push   $0x803b88
  801787:	68 86 00 00 00       	push   $0x86
  80178c:	68 9f 3b 80 00       	push   $0x803b9f
  801791:	e8 69 19 00 00       	call   8030ff <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801796:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801799:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80179c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80179f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8017a4:	05 00 00 00 80       	add    $0x80000000,%eax
  8017a9:	c1 e8 0c             	shr    $0xc,%eax
  8017ac:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  8017af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017b2:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8017b9:	83 f8 03             	cmp    $0x3,%eax
  8017bc:	75 13                	jne    8017d1 <free+0x79>
		free_block(virtual_address);
  8017be:	83 ec 0c             	sub    $0xc,%esp
  8017c1:	ff 75 08             	pushl  0x8(%ebp)
  8017c4:	e8 0b 13 00 00       	call   802ad4 <free_block>
  8017c9:	83 c4 10             	add    $0x10,%esp
		return;}
  8017cc:	e9 82 01 00 00       	jmp    801953 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  8017d1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8017d4:	25 ff 0f 00 00       	and    $0xfff,%eax
  8017d9:	85 c0                	test   %eax,%eax
  8017db:	75 0f                	jne    8017ec <free+0x94>
  8017dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017e0:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8017e7:	83 f8 01             	cmp    $0x1,%eax
  8017ea:	74 17                	je     801803 <free+0xab>
  8017ec:	83 ec 04             	sub    $0x4,%esp
  8017ef:	68 88 3b 80 00       	push   $0x803b88
  8017f4:	68 8e 00 00 00       	push   $0x8e
  8017f9:	68 9f 3b 80 00       	push   $0x803b9f
  8017fe:	e8 fc 18 00 00       	call   8030ff <_panic>

	uint32 n =areaSize[index];
  801803:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801806:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80180d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801810:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801813:	c1 e0 0c             	shl    $0xc,%eax
  801816:	83 ec 08             	sub    $0x8,%esp
  801819:	50                   	push   %eax
  80181a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80181d:	e8 59 0e 00 00       	call   80267b <sys_free_user_mem>
  801822:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801825:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801828:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  80182f:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  801833:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801838:	05 00 00 00 80       	add    $0x80000000,%eax
  80183d:	c1 e8 0c             	shr    $0xc,%eax
  801840:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  801843:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801846:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801849:	01 d0                	add    %edx,%eax
  80184b:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  80184e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801851:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801854:	73 45                	jae    80189b <free+0x143>
  801856:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801859:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801860:	83 f8 02             	cmp    $0x2,%eax
  801863:	75 36                	jne    80189b <free+0x143>
		n +=areaSize[next];
  801865:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801868:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80186f:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801872:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801875:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  80187c:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801880:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801883:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80188a:	00 00 00 00 
		areaSize[index] =n;}
  80188e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801891:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801894:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)

	uint32 prev =NO_AREA;
  80189b:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  8018a2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  8018a9:	eb 13                	jmp    8018be <free+0x166>
		prev =i;
  8018ab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018ae:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  8018b1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018b4:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8018bb:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  8018be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018c1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8018c4:	72 e5                	jb     8018ab <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  8018c6:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  8018ca:	74 4b                	je     801917 <free+0x1bf>
  8018cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018cf:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8018d6:	83 f8 02             	cmp    $0x2,%eax
  8018d9:	75 3c                	jne    801917 <free+0x1bf>
		n +=areaSize[prev];
  8018db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018de:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8018e5:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  8018e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018eb:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8018f2:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8018f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018f9:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801900:	00 00 00 00 
		areaSize[prev] =n;
  801904:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801907:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80190a:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		index = prev;}
  801911:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801914:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  801917:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80191a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80191d:	01 d0                	add    %edx,%eax
  80191f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801922:	75 2f                	jne    801953 <free+0x1fb>
		areaSize[index] =0;
  801924:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801927:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  80192e:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801932:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801935:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80193c:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  801940:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801943:	05 00 00 08 00       	add    $0x80000,%eax
  801948:	c1 e0 0c             	shl    $0xc,%eax
  80194b:	a3 4c 40 90 00       	mov    %eax,0x90404c
  801950:	eb 01                	jmp    801953 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801952:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  801953:	c9                   	leave  
  801954:	c3                   	ret    

00801955 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  801955:	55                   	push   %ebp
  801956:	89 e5                	mov    %esp,%ebp
  801958:	83 ec 58             	sub    $0x58,%esp
  80195b:	8b 45 10             	mov    0x10(%ebp),%eax
  80195e:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801961:	e8 7d fb ff ff       	call   8014e3 <uheap_init>
	if (size == 0) return NULL ;
  801966:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80196a:	75 0a                	jne    801976 <smalloc+0x21>
  80196c:	b8 00 00 00 00       	mov    $0x0,%eax
  801971:	e9 e4 02 00 00       	jmp    801c5a <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801976:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80197a:	75 0a                	jne    801986 <smalloc+0x31>
  80197c:	b8 00 00 00 00       	mov    $0x0,%eax
  801981:	e9 d4 02 00 00       	jmp    801c5a <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801986:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  80198d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801990:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801993:	01 d0                	add    %edx,%eax
  801995:	48                   	dec    %eax
  801996:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  801999:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80199c:	ba 00 00 00 00       	mov    $0x0,%edx
  8019a1:	f7 75 d8             	divl   -0x28(%ebp)
  8019a4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019a7:	29 d0                	sub    %edx,%eax
  8019a9:	c1 e8 0c             	shr    $0xc,%eax
  8019ac:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8019af:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8019b4:	05 00 00 00 80       	add    $0x80000000,%eax
  8019b9:	c1 e8 0c             	shr    $0xc,%eax
  8019bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  8019bf:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  8019c6:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  8019cd:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  8019d4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  8019db:	eb 64                	jmp    801a41 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  8019dd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019e0:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8019e7:	83 f8 02             	cmp    $0x2,%eax
  8019ea:	75 48                	jne    801a34 <smalloc+0xdf>
		if (areaSize[i] == need){
  8019ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019ef:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8019f6:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8019f9:	75 08                	jne    801a03 <smalloc+0xae>
		 bgin = i;
  8019fb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  801a01:	eb 46                	jmp    801a49 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  801a03:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a06:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a0d:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801a10:	76 22                	jbe    801a34 <smalloc+0xdf>
  801a12:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a15:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a1c:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801a1f:	76 13                	jbe    801a34 <smalloc+0xdf>
				gindex=i;
  801a21:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a24:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  801a27:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a2a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a31:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  801a34:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a37:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a3e:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  801a41:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a44:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801a47:	72 94                	jb     8019dd <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  801a49:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801a4d:	75 36                	jne    801a85 <smalloc+0x130>
  801a4f:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801a53:	74 30                	je     801a85 <smalloc+0x130>
		bgin = gindex;
  801a55:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a58:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  801a5b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a5e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a61:	01 c2                	add    %eax,%edx
  801a63:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a66:	2b 45 d0             	sub    -0x30(%ebp),%eax
  801a69:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  801a70:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a73:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a76:	01 d0                	add    %edx,%eax
  801a78:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801a7f:	02 00 00 00 
  801a83:	eb 46                	jmp    801acb <smalloc+0x176>
	else if (bgin==NO_AREA) {
  801a85:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801a89:	75 40                	jne    801acb <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801a8b:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801a90:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801a95:	29 c2                	sub    %eax,%edx
  801a97:	89 d0                	mov    %edx,%eax
  801a99:	c1 e8 0c             	shr    $0xc,%eax
  801a9c:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  801a9f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801aa2:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801aa5:	76 0a                	jbe    801ab1 <smalloc+0x15c>
  801aa7:	b8 00 00 00 00       	mov    $0x0,%eax
  801aac:	e9 a9 01 00 00       	jmp    801c5a <smalloc+0x305>
	bgin = uPag;
  801ab1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ab4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  801ab7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801aba:	c1 e0 0c             	shl    $0xc,%eax
  801abd:	89 c2                	mov    %eax,%edx
  801abf:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ac4:	01 d0                	add    %edx,%eax
  801ac6:	a3 4c 40 90 00       	mov    %eax,0x90404c
}
	areaSize[bgin]=need;
  801acb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ace:	8b 55 d0             	mov    -0x30(%ebp),%edx
  801ad1:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin]=AREA_USED;
  801ad8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801adb:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801ae2:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  801ae6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ae9:	05 00 00 08 00       	add    $0x80000,%eax
  801aee:	c1 e0 0c             	shl    $0xc,%eax
  801af1:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  801af4:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801af7:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  801afb:	52                   	push   %edx
  801afc:	50                   	push   %eax
  801afd:	ff 75 0c             	pushl  0xc(%ebp)
  801b00:	ff 75 08             	pushl  0x8(%ebp)
  801b03:	e8 2f 08 00 00       	call   802337 <sys_create_shared_object>
  801b08:	83 c4 10             	add    $0x10,%esp
  801b0b:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  801b0e:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  801b12:	0f 89 3f 01 00 00    	jns    801c57 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  801b18:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b1b:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b22:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  801b25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b28:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801b2f:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801b33:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801b38:	05 00 00 00 80       	add    $0x80000000,%eax
  801b3d:	c1 e8 0c             	shr    $0xc,%eax
  801b40:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  801b43:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b46:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801b49:	01 d0                	add    %edx,%eax
  801b4b:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  801b4e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801b51:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801b54:	73 45                	jae    801b9b <smalloc+0x246>
  801b56:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801b59:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801b60:	83 f8 02             	cmp    $0x2,%eax
  801b63:	75 36                	jne    801b9b <smalloc+0x246>
				n +=areaSize[next];
  801b65:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801b68:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b6f:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  801b72:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801b75:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801b7c:	00 00 00 00 
				areaState[next] = AREA_NONE;
  801b80:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801b83:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801b8a:	00 00 00 00 
                areaSize[bgin] = n; }
  801b8e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b91:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b94:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			    uint32 pre = NO_AREA;
  801b9b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  801ba2:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  801ba9:	eb 13                	jmp    801bbe <smalloc+0x269>
				pre = scann;
  801bab:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801bae:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  801bb1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801bb4:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801bbb:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  801bbe:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801bc1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801bc4:	72 e5                	jb     801bab <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  801bc6:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801bca:	74 4b                	je     801c17 <smalloc+0x2c2>
  801bcc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bcf:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801bd6:	83 f8 02             	cmp    $0x2,%eax
  801bd9:	75 3c                	jne    801c17 <smalloc+0x2c2>
				n+=areaSize[pre];
  801bdb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bde:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801be5:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  801be8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801beb:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801bf2:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801bf6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bf9:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801c00:	00 00 00 00 
				areaSize[pre] = n;
  801c04:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c07:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c0a:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
				bgin = pre;
  801c11:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c14:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  801c17:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c1a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c1d:	01 d0                	add    %edx,%eax
  801c1f:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801c22:	75 2c                	jne    801c50 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  801c24:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c27:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801c2e:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801c32:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c35:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801c3c:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801c40:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c43:	05 00 00 08 00       	add    $0x80000,%eax
  801c48:	c1 e0 0c             	shl    $0xc,%eax
  801c4b:	a3 4c 40 90 00       	mov    %eax,0x90404c
			return NULL; }
  801c50:	b8 00 00 00 00       	mov    $0x0,%eax
  801c55:	eb 03                	jmp    801c5a <smalloc+0x305>
	return (void*)address;
  801c57:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  801c5a:	c9                   	leave  
  801c5b:	c3                   	ret    

00801c5c <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  801c5c:	55                   	push   %ebp
  801c5d:	89 e5                	mov    %esp,%ebp
  801c5f:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c62:	e8 7c f8 ff ff       	call   8014e3 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801c67:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c6b:	75 0a                	jne    801c77 <sget+0x1b>
  801c6d:	b8 00 00 00 00       	mov    $0x0,%eax
  801c72:	e9 08 03 00 00       	jmp    801f7f <sget+0x323>
	int size = 0;
  801c77:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801c7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c81:	83 ec 04             	sub    $0x4,%esp
  801c84:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  801c87:	52                   	push   %edx
  801c88:	ff 75 0c             	pushl  0xc(%ebp)
  801c8b:	50                   	push   %eax
  801c8c:	e8 d0 06 00 00       	call   802361 <sys_get_share_info>
  801c91:	83 c4 10             	add    $0x10,%esp
  801c94:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  801c97:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  801c9b:	78 07                	js     801ca4 <sget+0x48>
  801c9d:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801ca0:	85 c0                	test   %eax,%eax
  801ca2:	7f 0a                	jg     801cae <sget+0x52>
  801ca4:	b8 00 00 00 00       	mov    $0x0,%eax
  801ca9:	e9 d1 02 00 00       	jmp    801f7f <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  801cae:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801cb5:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801cb8:	89 c2                	mov    %eax,%edx
  801cba:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801cbd:	01 d0                	add    %edx,%eax
  801cbf:	48                   	dec    %eax
  801cc0:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801cc3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801cc6:	ba 00 00 00 00       	mov    $0x0,%edx
  801ccb:	f7 75 d4             	divl   -0x2c(%ebp)
  801cce:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801cd1:	29 d0                	sub    %edx,%eax
  801cd3:	c1 e8 0c             	shr    $0xc,%eax
  801cd6:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801cd9:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801cde:	05 00 00 00 80       	add    $0x80000000,%eax
  801ce3:	c1 e8 0c             	shr    $0xc,%eax
  801ce6:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  801ce9:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801cf0:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  801cf7:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801cfe:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  801d05:	eb 64                	jmp    801d6b <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  801d07:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d0a:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801d11:	83 f8 02             	cmp    $0x2,%eax
  801d14:	75 48                	jne    801d5e <sget+0x102>
		if (areaSize[i]==need) {
  801d16:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d19:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d20:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801d23:	75 08                	jne    801d2d <sget+0xd1>
			bgin =i;
  801d25:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d28:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  801d2b:	eb 46                	jmp    801d73 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  801d2d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d30:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d37:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801d3a:	76 22                	jbe    801d5e <sget+0x102>
  801d3c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d3f:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d46:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801d49:	76 13                	jbe    801d5e <sget+0x102>
			gindex = i;
  801d4b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  801d51:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d54:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d5b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  801d5e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d61:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d68:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  801d6b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d6e:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801d71:	72 94                	jb     801d07 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  801d73:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801d77:	75 36                	jne    801daf <sget+0x153>
  801d79:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801d7d:	74 30                	je     801daf <sget+0x153>
	 bgin = gindex;
  801d7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d82:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  801d85:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d88:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801d8b:	01 c2                	add    %eax,%edx
  801d8d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d90:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801d93:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  801d9a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d9d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801da0:	01 d0                	add    %edx,%eax
  801da2:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801da9:	02 00 00 00 
  801dad:	eb 46                	jmp    801df5 <sget+0x199>
  801daf:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801db3:	75 40                	jne    801df5 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801db5:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801dba:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801dbf:	29 c2                	sub    %eax,%edx
  801dc1:	89 d0                	mov    %edx,%eax
  801dc3:	c1 e8 0c             	shr    $0xc,%eax
  801dc6:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  801dc9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801dcc:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801dcf:	76 0a                	jbe    801ddb <sget+0x17f>
  801dd1:	b8 00 00 00 00       	mov    $0x0,%eax
  801dd6:	e9 a4 01 00 00       	jmp    801f7f <sget+0x323>
		bgin = usPag;
  801ddb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801dde:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  801de1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801de4:	c1 e0 0c             	shl    $0xc,%eax
  801de7:	89 c2                	mov    %eax,%edx
  801de9:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801dee:	01 d0                	add    %edx,%eax
  801df0:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
	areaSize[bgin] = need;
  801df5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801df8:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801dfb:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin] = AREA_USED;
  801e02:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e05:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801e0c:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  801e10:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e13:	05 00 00 08 00       	add    $0x80000,%eax
  801e18:	c1 e0 0c             	shl    $0xc,%eax
  801e1b:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  801e1e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801e21:	83 ec 08             	sub    $0x8,%esp
  801e24:	50                   	push   %eax
  801e25:	ff 75 d8             	pushl  -0x28(%ebp)
  801e28:	e8 52 05 00 00       	call   80237f <sys_get_shared_object>
  801e2d:	83 c4 10             	add    $0x10,%esp
  801e30:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  801e33:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  801e37:	0f 89 3f 01 00 00    	jns    801f7c <sget+0x320>
		uint32 n = areaSize[bgin];
  801e3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e40:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e47:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  801e4a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e4d:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801e54:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801e58:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801e5d:	05 00 00 00 80       	add    $0x80000000,%eax
  801e62:	c1 e8 0c             	shr    $0xc,%eax
  801e65:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  801e68:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e6b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e6e:	01 d0                	add    %edx,%eax
  801e70:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  801e73:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801e76:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801e79:	73 45                	jae    801ec0 <sget+0x264>
  801e7b:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801e7e:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801e85:	83 f8 02             	cmp    $0x2,%eax
  801e88:	75 36                	jne    801ec0 <sget+0x264>
		n += areaSize[next];
  801e8a:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801e8d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e94:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  801e97:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801e9a:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801ea1:	00 00 00 00 
			areaState[next] = AREA_NONE;
  801ea5:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801ea8:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801eaf:	00 00 00 00 
			areaSize[bgin] = n;}
  801eb3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eb6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801eb9:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		uint32 pre = NO_AREA;
  801ec0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  801ec7:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  801ece:	eb 13                	jmp    801ee3 <sget+0x287>
			 pre=scann;
  801ed0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ed3:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  801ed6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ed9:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ee0:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  801ee3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ee6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801ee9:	72 e5                	jb     801ed0 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  801eeb:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801eef:	74 4b                	je     801f3c <sget+0x2e0>
  801ef1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ef4:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801efb:	83 f8 02             	cmp    $0x2,%eax
  801efe:	75 3c                	jne    801f3c <sget+0x2e0>
			n += areaSize[pre];
  801f00:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f03:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f0a:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  801f0d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f10:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801f17:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  801f1b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f1e:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801f25:	00 00 00 00 
			areaSize[pre]=n;
  801f29:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f2c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f2f:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			bgin = pre;}
  801f36:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f39:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  801f3c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f3f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f42:	01 d0                	add    %edx,%eax
  801f44:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801f47:	75 2c                	jne    801f75 <sget+0x319>
			areaSize[bgin] = 0;
  801f49:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f4c:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801f53:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  801f57:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f5a:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801f61:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801f65:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f68:	05 00 00 08 00       	add    $0x80000,%eax
  801f6d:	c1 e0 0c             	shl    $0xc,%eax
  801f70:	a3 4c 40 90 00       	mov    %eax,0x90404c
		return NULL;
  801f75:	b8 00 00 00 00       	mov    $0x0,%eax
  801f7a:	eb 03                	jmp    801f7f <sget+0x323>
	}
	    return (void*)address;
  801f7c:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  801f7f:	c9                   	leave  
  801f80:	c3                   	ret    

00801f81 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801f81:	55                   	push   %ebp
  801f82:	89 e5                	mov    %esp,%ebp
  801f84:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801f87:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  801f8d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f90:	85 c0                	test   %eax,%eax
  801f92:	79 16                	jns    801faa <sfree+0x29>
  801f94:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801f99:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801f9c:	73 0c                	jae    801faa <sfree+0x29>
  801f9e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fa1:	25 ff 0f 00 00       	and    $0xfff,%eax
  801fa6:	85 c0                	test   %eax,%eax
  801fa8:	74 17                	je     801fc1 <sfree+0x40>
  801faa:	83 ec 04             	sub    $0x4,%esp
  801fad:	68 ab 3b 80 00       	push   $0x803bab
  801fb2:	68 4e 01 00 00       	push   $0x14e
  801fb7:	68 9f 3b 80 00       	push   $0x803b9f
  801fbc:	e8 3e 11 00 00       	call   8030ff <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  801fc1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fc4:	05 00 00 00 80       	add    $0x80000000,%eax
  801fc9:	c1 e8 0c             	shr    $0xc,%eax
  801fcc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  801fcf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fd2:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801fd9:	83 f8 01             	cmp    $0x1,%eax
  801fdc:	74 17                	je     801ff5 <sfree+0x74>
  801fde:	83 ec 04             	sub    $0x4,%esp
  801fe1:	68 ab 3b 80 00       	push   $0x803bab
  801fe6:	68 50 01 00 00       	push   $0x150
  801feb:	68 9f 3b 80 00       	push   $0x803b9f
  801ff0:	e8 0a 11 00 00       	call   8030ff <_panic>
	sys_delete_shared_object(0, virtual_address);
  801ff5:	83 ec 08             	sub    $0x8,%esp
  801ff8:	ff 75 08             	pushl  0x8(%ebp)
  801ffb:	6a 00                	push   $0x0
  801ffd:	e8 9a 03 00 00       	call   80239c <sys_delete_shared_object>
  802002:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  802005:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802008:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80200f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  802012:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802015:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  80201c:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802020:	a1 4c 40 90 00       	mov    0x90404c,%eax
  802025:	05 00 00 00 80       	add    $0x80000000,%eax
  80202a:	c1 e8 0c             	shr    $0xc,%eax
  80202d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  802030:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802033:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802036:	01 d0                	add    %edx,%eax
  802038:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  80203b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80203e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802041:	73 45                	jae    802088 <sfree+0x107>
  802043:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802046:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80204d:	83 f8 02             	cmp    $0x2,%eax
  802050:	75 36                	jne    802088 <sfree+0x107>
			n += areaSize[next];
  802052:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802055:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80205c:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  80205f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802062:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802069:	00 00 00 00 
			areaState[next] = AREA_NONE;
  80206d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802070:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802077:	00 00 00 00 
			areaSize[start] = n;
  80207b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80207e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802081:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  802088:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  80208f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  802096:	eb 13                	jmp    8020ab <sfree+0x12a>
		prev = k;
  802098:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80209b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  80209e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020a1:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8020a8:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  8020ab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020ae:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8020b1:	72 e5                	jb     802098 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  8020b3:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  8020b7:	74 4b                	je     802104 <sfree+0x183>
  8020b9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020bc:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8020c3:	83 f8 02             	cmp    $0x2,%eax
  8020c6:	75 3c                	jne    802104 <sfree+0x183>
		n += areaSize[prev];
  8020c8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020cb:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8020d2:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  8020d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020d8:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8020df:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8020e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020e6:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8020ed:	00 00 00 00 
		areaSize[prev] = n;
  8020f1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020f4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8020f7:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		start = prev;
  8020fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802101:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  802104:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802107:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80210a:	01 d0                	add    %edx,%eax
  80210c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80210f:	75 2c                	jne    80213d <sfree+0x1bc>
		areaSize[start] = 0;
  802111:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802114:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  80211b:	00 00 00 00 
		areaState[start] = AREA_NONE;
  80211f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802122:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802129:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  80212d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802130:	05 00 00 08 00       	add    $0x80000,%eax
  802135:	c1 e0 0c             	shl    $0xc,%eax
  802138:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
}
  80213d:	90                   	nop
  80213e:	c9                   	leave  
  80213f:	c3                   	ret    

00802140 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802140:	55                   	push   %ebp
  802141:	89 e5                	mov    %esp,%ebp
  802143:	57                   	push   %edi
  802144:	56                   	push   %esi
  802145:	53                   	push   %ebx
  802146:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802149:	8b 45 08             	mov    0x8(%ebp),%eax
  80214c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80214f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802152:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802155:	8b 7d 18             	mov    0x18(%ebp),%edi
  802158:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80215b:	cd 30                	int    $0x30
  80215d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802160:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802163:	83 c4 10             	add    $0x10,%esp
  802166:	5b                   	pop    %ebx
  802167:	5e                   	pop    %esi
  802168:	5f                   	pop    %edi
  802169:	5d                   	pop    %ebp
  80216a:	c3                   	ret    

0080216b <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80216b:	55                   	push   %ebp
  80216c:	89 e5                	mov    %esp,%ebp
  80216e:	83 ec 04             	sub    $0x4,%esp
  802171:	8b 45 10             	mov    0x10(%ebp),%eax
  802174:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802177:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80217a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80217e:	8b 45 08             	mov    0x8(%ebp),%eax
  802181:	6a 00                	push   $0x0
  802183:	51                   	push   %ecx
  802184:	52                   	push   %edx
  802185:	ff 75 0c             	pushl  0xc(%ebp)
  802188:	50                   	push   %eax
  802189:	6a 00                	push   $0x0
  80218b:	e8 b0 ff ff ff       	call   802140 <syscall>
  802190:	83 c4 18             	add    $0x18,%esp
}
  802193:	90                   	nop
  802194:	c9                   	leave  
  802195:	c3                   	ret    

00802196 <sys_cgetc>:

int
sys_cgetc(void)
{
  802196:	55                   	push   %ebp
  802197:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802199:	6a 00                	push   $0x0
  80219b:	6a 00                	push   $0x0
  80219d:	6a 00                	push   $0x0
  80219f:	6a 00                	push   $0x0
  8021a1:	6a 00                	push   $0x0
  8021a3:	6a 02                	push   $0x2
  8021a5:	e8 96 ff ff ff       	call   802140 <syscall>
  8021aa:	83 c4 18             	add    $0x18,%esp
}
  8021ad:	c9                   	leave  
  8021ae:	c3                   	ret    

008021af <sys_lock_cons>:

void sys_lock_cons(void)
{
  8021af:	55                   	push   %ebp
  8021b0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8021b2:	6a 00                	push   $0x0
  8021b4:	6a 00                	push   $0x0
  8021b6:	6a 00                	push   $0x0
  8021b8:	6a 00                	push   $0x0
  8021ba:	6a 00                	push   $0x0
  8021bc:	6a 03                	push   $0x3
  8021be:	e8 7d ff ff ff       	call   802140 <syscall>
  8021c3:	83 c4 18             	add    $0x18,%esp
}
  8021c6:	90                   	nop
  8021c7:	c9                   	leave  
  8021c8:	c3                   	ret    

008021c9 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8021c9:	55                   	push   %ebp
  8021ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8021cc:	6a 00                	push   $0x0
  8021ce:	6a 00                	push   $0x0
  8021d0:	6a 00                	push   $0x0
  8021d2:	6a 00                	push   $0x0
  8021d4:	6a 00                	push   $0x0
  8021d6:	6a 04                	push   $0x4
  8021d8:	e8 63 ff ff ff       	call   802140 <syscall>
  8021dd:	83 c4 18             	add    $0x18,%esp
}
  8021e0:	90                   	nop
  8021e1:	c9                   	leave  
  8021e2:	c3                   	ret    

008021e3 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8021e3:	55                   	push   %ebp
  8021e4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8021e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ec:	6a 00                	push   $0x0
  8021ee:	6a 00                	push   $0x0
  8021f0:	6a 00                	push   $0x0
  8021f2:	52                   	push   %edx
  8021f3:	50                   	push   %eax
  8021f4:	6a 08                	push   $0x8
  8021f6:	e8 45 ff ff ff       	call   802140 <syscall>
  8021fb:	83 c4 18             	add    $0x18,%esp
}
  8021fe:	c9                   	leave  
  8021ff:	c3                   	ret    

00802200 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802200:	55                   	push   %ebp
  802201:	89 e5                	mov    %esp,%ebp
  802203:	56                   	push   %esi
  802204:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802205:	8b 75 18             	mov    0x18(%ebp),%esi
  802208:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80220b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80220e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802211:	8b 45 08             	mov    0x8(%ebp),%eax
  802214:	56                   	push   %esi
  802215:	53                   	push   %ebx
  802216:	51                   	push   %ecx
  802217:	52                   	push   %edx
  802218:	50                   	push   %eax
  802219:	6a 09                	push   $0x9
  80221b:	e8 20 ff ff ff       	call   802140 <syscall>
  802220:	83 c4 18             	add    $0x18,%esp
}
  802223:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802226:	5b                   	pop    %ebx
  802227:	5e                   	pop    %esi
  802228:	5d                   	pop    %ebp
  802229:	c3                   	ret    

0080222a <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80222a:	55                   	push   %ebp
  80222b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80222d:	6a 00                	push   $0x0
  80222f:	6a 00                	push   $0x0
  802231:	6a 00                	push   $0x0
  802233:	6a 00                	push   $0x0
  802235:	ff 75 08             	pushl  0x8(%ebp)
  802238:	6a 0a                	push   $0xa
  80223a:	e8 01 ff ff ff       	call   802140 <syscall>
  80223f:	83 c4 18             	add    $0x18,%esp
}
  802242:	c9                   	leave  
  802243:	c3                   	ret    

00802244 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802244:	55                   	push   %ebp
  802245:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802247:	6a 00                	push   $0x0
  802249:	6a 00                	push   $0x0
  80224b:	6a 00                	push   $0x0
  80224d:	ff 75 0c             	pushl  0xc(%ebp)
  802250:	ff 75 08             	pushl  0x8(%ebp)
  802253:	6a 0b                	push   $0xb
  802255:	e8 e6 fe ff ff       	call   802140 <syscall>
  80225a:	83 c4 18             	add    $0x18,%esp
}
  80225d:	c9                   	leave  
  80225e:	c3                   	ret    

0080225f <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80225f:	55                   	push   %ebp
  802260:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802262:	6a 00                	push   $0x0
  802264:	6a 00                	push   $0x0
  802266:	6a 00                	push   $0x0
  802268:	6a 00                	push   $0x0
  80226a:	6a 00                	push   $0x0
  80226c:	6a 0c                	push   $0xc
  80226e:	e8 cd fe ff ff       	call   802140 <syscall>
  802273:	83 c4 18             	add    $0x18,%esp
}
  802276:	c9                   	leave  
  802277:	c3                   	ret    

00802278 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802278:	55                   	push   %ebp
  802279:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80227b:	6a 00                	push   $0x0
  80227d:	6a 00                	push   $0x0
  80227f:	6a 00                	push   $0x0
  802281:	6a 00                	push   $0x0
  802283:	6a 00                	push   $0x0
  802285:	6a 0d                	push   $0xd
  802287:	e8 b4 fe ff ff       	call   802140 <syscall>
  80228c:	83 c4 18             	add    $0x18,%esp
}
  80228f:	c9                   	leave  
  802290:	c3                   	ret    

00802291 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802291:	55                   	push   %ebp
  802292:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802294:	6a 00                	push   $0x0
  802296:	6a 00                	push   $0x0
  802298:	6a 00                	push   $0x0
  80229a:	6a 00                	push   $0x0
  80229c:	6a 00                	push   $0x0
  80229e:	6a 0e                	push   $0xe
  8022a0:	e8 9b fe ff ff       	call   802140 <syscall>
  8022a5:	83 c4 18             	add    $0x18,%esp
}
  8022a8:	c9                   	leave  
  8022a9:	c3                   	ret    

008022aa <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8022aa:	55                   	push   %ebp
  8022ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8022ad:	6a 00                	push   $0x0
  8022af:	6a 00                	push   $0x0
  8022b1:	6a 00                	push   $0x0
  8022b3:	6a 00                	push   $0x0
  8022b5:	6a 00                	push   $0x0
  8022b7:	6a 0f                	push   $0xf
  8022b9:	e8 82 fe ff ff       	call   802140 <syscall>
  8022be:	83 c4 18             	add    $0x18,%esp
}
  8022c1:	c9                   	leave  
  8022c2:	c3                   	ret    

008022c3 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8022c3:	55                   	push   %ebp
  8022c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8022c6:	6a 00                	push   $0x0
  8022c8:	6a 00                	push   $0x0
  8022ca:	6a 00                	push   $0x0
  8022cc:	6a 00                	push   $0x0
  8022ce:	ff 75 08             	pushl  0x8(%ebp)
  8022d1:	6a 10                	push   $0x10
  8022d3:	e8 68 fe ff ff       	call   802140 <syscall>
  8022d8:	83 c4 18             	add    $0x18,%esp
}
  8022db:	c9                   	leave  
  8022dc:	c3                   	ret    

008022dd <sys_scarce_memory>:

void sys_scarce_memory()
{
  8022dd:	55                   	push   %ebp
  8022de:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8022e0:	6a 00                	push   $0x0
  8022e2:	6a 00                	push   $0x0
  8022e4:	6a 00                	push   $0x0
  8022e6:	6a 00                	push   $0x0
  8022e8:	6a 00                	push   $0x0
  8022ea:	6a 11                	push   $0x11
  8022ec:	e8 4f fe ff ff       	call   802140 <syscall>
  8022f1:	83 c4 18             	add    $0x18,%esp
}
  8022f4:	90                   	nop
  8022f5:	c9                   	leave  
  8022f6:	c3                   	ret    

008022f7 <sys_cputc>:

void
sys_cputc(const char c)
{
  8022f7:	55                   	push   %ebp
  8022f8:	89 e5                	mov    %esp,%ebp
  8022fa:	83 ec 04             	sub    $0x4,%esp
  8022fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802300:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802303:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802307:	6a 00                	push   $0x0
  802309:	6a 00                	push   $0x0
  80230b:	6a 00                	push   $0x0
  80230d:	6a 00                	push   $0x0
  80230f:	50                   	push   %eax
  802310:	6a 01                	push   $0x1
  802312:	e8 29 fe ff ff       	call   802140 <syscall>
  802317:	83 c4 18             	add    $0x18,%esp
}
  80231a:	90                   	nop
  80231b:	c9                   	leave  
  80231c:	c3                   	ret    

0080231d <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80231d:	55                   	push   %ebp
  80231e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802320:	6a 00                	push   $0x0
  802322:	6a 00                	push   $0x0
  802324:	6a 00                	push   $0x0
  802326:	6a 00                	push   $0x0
  802328:	6a 00                	push   $0x0
  80232a:	6a 14                	push   $0x14
  80232c:	e8 0f fe ff ff       	call   802140 <syscall>
  802331:	83 c4 18             	add    $0x18,%esp
}
  802334:	90                   	nop
  802335:	c9                   	leave  
  802336:	c3                   	ret    

00802337 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802337:	55                   	push   %ebp
  802338:	89 e5                	mov    %esp,%ebp
  80233a:	83 ec 04             	sub    $0x4,%esp
  80233d:	8b 45 10             	mov    0x10(%ebp),%eax
  802340:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802343:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802346:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80234a:	8b 45 08             	mov    0x8(%ebp),%eax
  80234d:	6a 00                	push   $0x0
  80234f:	51                   	push   %ecx
  802350:	52                   	push   %edx
  802351:	ff 75 0c             	pushl  0xc(%ebp)
  802354:	50                   	push   %eax
  802355:	6a 15                	push   $0x15
  802357:	e8 e4 fd ff ff       	call   802140 <syscall>
  80235c:	83 c4 18             	add    $0x18,%esp
}
  80235f:	c9                   	leave  
  802360:	c3                   	ret    

00802361 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802361:	55                   	push   %ebp
  802362:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802364:	8b 55 10             	mov    0x10(%ebp),%edx
  802367:	8b 45 0c             	mov    0xc(%ebp),%eax
  80236a:	6a 00                	push   $0x0
  80236c:	6a 00                	push   $0x0
  80236e:	52                   	push   %edx
  80236f:	50                   	push   %eax
  802370:	ff 75 08             	pushl  0x8(%ebp)
  802373:	6a 16                	push   $0x16
  802375:	e8 c6 fd ff ff       	call   802140 <syscall>
  80237a:	83 c4 18             	add    $0x18,%esp
}
  80237d:	c9                   	leave  
  80237e:	c3                   	ret    

0080237f <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80237f:	55                   	push   %ebp
  802380:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802382:	8b 55 0c             	mov    0xc(%ebp),%edx
  802385:	8b 45 08             	mov    0x8(%ebp),%eax
  802388:	6a 00                	push   $0x0
  80238a:	6a 00                	push   $0x0
  80238c:	6a 00                	push   $0x0
  80238e:	52                   	push   %edx
  80238f:	50                   	push   %eax
  802390:	6a 17                	push   $0x17
  802392:	e8 a9 fd ff ff       	call   802140 <syscall>
  802397:	83 c4 18             	add    $0x18,%esp
}
  80239a:	c9                   	leave  
  80239b:	c3                   	ret    

0080239c <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80239c:	55                   	push   %ebp
  80239d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80239f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a5:	6a 00                	push   $0x0
  8023a7:	6a 00                	push   $0x0
  8023a9:	6a 00                	push   $0x0
  8023ab:	52                   	push   %edx
  8023ac:	50                   	push   %eax
  8023ad:	6a 18                	push   $0x18
  8023af:	e8 8c fd ff ff       	call   802140 <syscall>
  8023b4:	83 c4 18             	add    $0x18,%esp
}
  8023b7:	c9                   	leave  
  8023b8:	c3                   	ret    

008023b9 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8023b9:	55                   	push   %ebp
  8023ba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8023bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8023bf:	6a 00                	push   $0x0
  8023c1:	ff 75 14             	pushl  0x14(%ebp)
  8023c4:	ff 75 10             	pushl  0x10(%ebp)
  8023c7:	ff 75 0c             	pushl  0xc(%ebp)
  8023ca:	50                   	push   %eax
  8023cb:	6a 19                	push   $0x19
  8023cd:	e8 6e fd ff ff       	call   802140 <syscall>
  8023d2:	83 c4 18             	add    $0x18,%esp
}
  8023d5:	c9                   	leave  
  8023d6:	c3                   	ret    

008023d7 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8023d7:	55                   	push   %ebp
  8023d8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8023da:	8b 45 08             	mov    0x8(%ebp),%eax
  8023dd:	6a 00                	push   $0x0
  8023df:	6a 00                	push   $0x0
  8023e1:	6a 00                	push   $0x0
  8023e3:	6a 00                	push   $0x0
  8023e5:	50                   	push   %eax
  8023e6:	6a 1a                	push   $0x1a
  8023e8:	e8 53 fd ff ff       	call   802140 <syscall>
  8023ed:	83 c4 18             	add    $0x18,%esp
}
  8023f0:	90                   	nop
  8023f1:	c9                   	leave  
  8023f2:	c3                   	ret    

008023f3 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8023f3:	55                   	push   %ebp
  8023f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8023f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f9:	6a 00                	push   $0x0
  8023fb:	6a 00                	push   $0x0
  8023fd:	6a 00                	push   $0x0
  8023ff:	6a 00                	push   $0x0
  802401:	50                   	push   %eax
  802402:	6a 1b                	push   $0x1b
  802404:	e8 37 fd ff ff       	call   802140 <syscall>
  802409:	83 c4 18             	add    $0x18,%esp
}
  80240c:	c9                   	leave  
  80240d:	c3                   	ret    

0080240e <sys_getenvid>:

int32 sys_getenvid(void)
{
  80240e:	55                   	push   %ebp
  80240f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802411:	6a 00                	push   $0x0
  802413:	6a 00                	push   $0x0
  802415:	6a 00                	push   $0x0
  802417:	6a 00                	push   $0x0
  802419:	6a 00                	push   $0x0
  80241b:	6a 05                	push   $0x5
  80241d:	e8 1e fd ff ff       	call   802140 <syscall>
  802422:	83 c4 18             	add    $0x18,%esp
}
  802425:	c9                   	leave  
  802426:	c3                   	ret    

00802427 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802427:	55                   	push   %ebp
  802428:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80242a:	6a 00                	push   $0x0
  80242c:	6a 00                	push   $0x0
  80242e:	6a 00                	push   $0x0
  802430:	6a 00                	push   $0x0
  802432:	6a 00                	push   $0x0
  802434:	6a 06                	push   $0x6
  802436:	e8 05 fd ff ff       	call   802140 <syscall>
  80243b:	83 c4 18             	add    $0x18,%esp
}
  80243e:	c9                   	leave  
  80243f:	c3                   	ret    

00802440 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802440:	55                   	push   %ebp
  802441:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802443:	6a 00                	push   $0x0
  802445:	6a 00                	push   $0x0
  802447:	6a 00                	push   $0x0
  802449:	6a 00                	push   $0x0
  80244b:	6a 00                	push   $0x0
  80244d:	6a 07                	push   $0x7
  80244f:	e8 ec fc ff ff       	call   802140 <syscall>
  802454:	83 c4 18             	add    $0x18,%esp
}
  802457:	c9                   	leave  
  802458:	c3                   	ret    

00802459 <sys_exit_env>:


void sys_exit_env(void)
{
  802459:	55                   	push   %ebp
  80245a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80245c:	6a 00                	push   $0x0
  80245e:	6a 00                	push   $0x0
  802460:	6a 00                	push   $0x0
  802462:	6a 00                	push   $0x0
  802464:	6a 00                	push   $0x0
  802466:	6a 1c                	push   $0x1c
  802468:	e8 d3 fc ff ff       	call   802140 <syscall>
  80246d:	83 c4 18             	add    $0x18,%esp
}
  802470:	90                   	nop
  802471:	c9                   	leave  
  802472:	c3                   	ret    

00802473 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802473:	55                   	push   %ebp
  802474:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802476:	6a 00                	push   $0x0
  802478:	6a 00                	push   $0x0
  80247a:	ff 75 10             	pushl  0x10(%ebp)
  80247d:	ff 75 0c             	pushl  0xc(%ebp)
  802480:	ff 75 08             	pushl  0x8(%ebp)
  802483:	6a 13                	push   $0x13
  802485:	e8 b6 fc ff ff       	call   802140 <syscall>
  80248a:	83 c4 18             	add    $0x18,%esp
	return ;
  80248d:	90                   	nop
}
  80248e:	c9                   	leave  
  80248f:	c3                   	ret    

00802490 <sys_rcr2>:
uint32 sys_rcr2()
{
  802490:	55                   	push   %ebp
  802491:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802493:	6a 00                	push   $0x0
  802495:	6a 00                	push   $0x0
  802497:	6a 00                	push   $0x0
  802499:	6a 00                	push   $0x0
  80249b:	6a 00                	push   $0x0
  80249d:	6a 1e                	push   $0x1e
  80249f:	e8 9c fc ff ff       	call   802140 <syscall>
  8024a4:	83 c4 18             	add    $0x18,%esp
}
  8024a7:	c9                   	leave  
  8024a8:	c3                   	ret    

008024a9 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8024a9:	55                   	push   %ebp
  8024aa:	89 e5                	mov    %esp,%ebp
  8024ac:	83 ec 04             	sub    $0x4,%esp
  8024af:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8024b5:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8024b9:	6a 00                	push   $0x0
  8024bb:	6a 00                	push   $0x0
  8024bd:	6a 00                	push   $0x0
  8024bf:	6a 00                	push   $0x0
  8024c1:	50                   	push   %eax
  8024c2:	6a 1f                	push   $0x1f
  8024c4:	e8 77 fc ff ff       	call   802140 <syscall>
  8024c9:	83 c4 18             	add    $0x18,%esp
	return ;
  8024cc:	90                   	nop
}
  8024cd:	c9                   	leave  
  8024ce:	c3                   	ret    

008024cf <rsttst>:
void rsttst()
{
  8024cf:	55                   	push   %ebp
  8024d0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8024d2:	6a 00                	push   $0x0
  8024d4:	6a 00                	push   $0x0
  8024d6:	6a 00                	push   $0x0
  8024d8:	6a 00                	push   $0x0
  8024da:	6a 00                	push   $0x0
  8024dc:	6a 21                	push   $0x21
  8024de:	e8 5d fc ff ff       	call   802140 <syscall>
  8024e3:	83 c4 18             	add    $0x18,%esp
	return ;
  8024e6:	90                   	nop
}
  8024e7:	c9                   	leave  
  8024e8:	c3                   	ret    

008024e9 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8024e9:	55                   	push   %ebp
  8024ea:	89 e5                	mov    %esp,%ebp
  8024ec:	83 ec 04             	sub    $0x4,%esp
  8024ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8024f2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8024f5:	8b 55 18             	mov    0x18(%ebp),%edx
  8024f8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8024fc:	52                   	push   %edx
  8024fd:	50                   	push   %eax
  8024fe:	ff 75 10             	pushl  0x10(%ebp)
  802501:	ff 75 0c             	pushl  0xc(%ebp)
  802504:	ff 75 08             	pushl  0x8(%ebp)
  802507:	6a 20                	push   $0x20
  802509:	e8 32 fc ff ff       	call   802140 <syscall>
  80250e:	83 c4 18             	add    $0x18,%esp
	return ;
  802511:	90                   	nop
}
  802512:	c9                   	leave  
  802513:	c3                   	ret    

00802514 <chktst>:
void chktst(uint32 n)
{
  802514:	55                   	push   %ebp
  802515:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802517:	6a 00                	push   $0x0
  802519:	6a 00                	push   $0x0
  80251b:	6a 00                	push   $0x0
  80251d:	6a 00                	push   $0x0
  80251f:	ff 75 08             	pushl  0x8(%ebp)
  802522:	6a 22                	push   $0x22
  802524:	e8 17 fc ff ff       	call   802140 <syscall>
  802529:	83 c4 18             	add    $0x18,%esp
	return ;
  80252c:	90                   	nop
}
  80252d:	c9                   	leave  
  80252e:	c3                   	ret    

0080252f <inctst>:

void inctst()
{
  80252f:	55                   	push   %ebp
  802530:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802532:	6a 00                	push   $0x0
  802534:	6a 00                	push   $0x0
  802536:	6a 00                	push   $0x0
  802538:	6a 00                	push   $0x0
  80253a:	6a 00                	push   $0x0
  80253c:	6a 23                	push   $0x23
  80253e:	e8 fd fb ff ff       	call   802140 <syscall>
  802543:	83 c4 18             	add    $0x18,%esp
	return ;
  802546:	90                   	nop
}
  802547:	c9                   	leave  
  802548:	c3                   	ret    

00802549 <gettst>:
uint32 gettst()
{
  802549:	55                   	push   %ebp
  80254a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80254c:	6a 00                	push   $0x0
  80254e:	6a 00                	push   $0x0
  802550:	6a 00                	push   $0x0
  802552:	6a 00                	push   $0x0
  802554:	6a 00                	push   $0x0
  802556:	6a 24                	push   $0x24
  802558:	e8 e3 fb ff ff       	call   802140 <syscall>
  80255d:	83 c4 18             	add    $0x18,%esp
}
  802560:	c9                   	leave  
  802561:	c3                   	ret    

00802562 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802562:	55                   	push   %ebp
  802563:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802565:	6a 00                	push   $0x0
  802567:	6a 00                	push   $0x0
  802569:	6a 00                	push   $0x0
  80256b:	6a 00                	push   $0x0
  80256d:	6a 00                	push   $0x0
  80256f:	6a 25                	push   $0x25
  802571:	e8 ca fb ff ff       	call   802140 <syscall>
  802576:	83 c4 18             	add    $0x18,%esp
  802579:	a3 48 40 90 00       	mov    %eax,0x904048
	return uheapPlaceStrategy ;
  80257e:	a1 48 40 90 00       	mov    0x904048,%eax
}
  802583:	c9                   	leave  
  802584:	c3                   	ret    

00802585 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802585:	55                   	push   %ebp
  802586:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802588:	8b 45 08             	mov    0x8(%ebp),%eax
  80258b:	a3 48 40 90 00       	mov    %eax,0x904048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802590:	6a 00                	push   $0x0
  802592:	6a 00                	push   $0x0
  802594:	6a 00                	push   $0x0
  802596:	6a 00                	push   $0x0
  802598:	ff 75 08             	pushl  0x8(%ebp)
  80259b:	6a 26                	push   $0x26
  80259d:	e8 9e fb ff ff       	call   802140 <syscall>
  8025a2:	83 c4 18             	add    $0x18,%esp
	return ;
  8025a5:	90                   	nop
}
  8025a6:	c9                   	leave  
  8025a7:	c3                   	ret    

008025a8 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8025a8:	55                   	push   %ebp
  8025a9:	89 e5                	mov    %esp,%ebp
  8025ab:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8025ac:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8025af:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8025b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b8:	6a 00                	push   $0x0
  8025ba:	53                   	push   %ebx
  8025bb:	51                   	push   %ecx
  8025bc:	52                   	push   %edx
  8025bd:	50                   	push   %eax
  8025be:	6a 27                	push   $0x27
  8025c0:	e8 7b fb ff ff       	call   802140 <syscall>
  8025c5:	83 c4 18             	add    $0x18,%esp
}
  8025c8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8025cb:	c9                   	leave  
  8025cc:	c3                   	ret    

008025cd <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8025cd:	55                   	push   %ebp
  8025ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8025d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d6:	6a 00                	push   $0x0
  8025d8:	6a 00                	push   $0x0
  8025da:	6a 00                	push   $0x0
  8025dc:	52                   	push   %edx
  8025dd:	50                   	push   %eax
  8025de:	6a 28                	push   $0x28
  8025e0:	e8 5b fb ff ff       	call   802140 <syscall>
  8025e5:	83 c4 18             	add    $0x18,%esp
}
  8025e8:	c9                   	leave  
  8025e9:	c3                   	ret    

008025ea <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8025ea:	55                   	push   %ebp
  8025eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8025ed:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8025f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f6:	6a 00                	push   $0x0
  8025f8:	51                   	push   %ecx
  8025f9:	ff 75 10             	pushl  0x10(%ebp)
  8025fc:	52                   	push   %edx
  8025fd:	50                   	push   %eax
  8025fe:	6a 29                	push   $0x29
  802600:	e8 3b fb ff ff       	call   802140 <syscall>
  802605:	83 c4 18             	add    $0x18,%esp
}
  802608:	c9                   	leave  
  802609:	c3                   	ret    

0080260a <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80260a:	55                   	push   %ebp
  80260b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80260d:	6a 00                	push   $0x0
  80260f:	6a 00                	push   $0x0
  802611:	ff 75 10             	pushl  0x10(%ebp)
  802614:	ff 75 0c             	pushl  0xc(%ebp)
  802617:	ff 75 08             	pushl  0x8(%ebp)
  80261a:	6a 12                	push   $0x12
  80261c:	e8 1f fb ff ff       	call   802140 <syscall>
  802621:	83 c4 18             	add    $0x18,%esp
	return ;
  802624:	90                   	nop
}
  802625:	c9                   	leave  
  802626:	c3                   	ret    

00802627 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802627:	55                   	push   %ebp
  802628:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80262a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80262d:	8b 45 08             	mov    0x8(%ebp),%eax
  802630:	6a 00                	push   $0x0
  802632:	6a 00                	push   $0x0
  802634:	6a 00                	push   $0x0
  802636:	52                   	push   %edx
  802637:	50                   	push   %eax
  802638:	6a 2a                	push   $0x2a
  80263a:	e8 01 fb ff ff       	call   802140 <syscall>
  80263f:	83 c4 18             	add    $0x18,%esp
	return;
  802642:	90                   	nop
}
  802643:	c9                   	leave  
  802644:	c3                   	ret    

00802645 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802645:	55                   	push   %ebp
  802646:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802648:	6a 00                	push   $0x0
  80264a:	6a 00                	push   $0x0
  80264c:	6a 00                	push   $0x0
  80264e:	6a 00                	push   $0x0
  802650:	6a 00                	push   $0x0
  802652:	6a 2b                	push   $0x2b
  802654:	e8 e7 fa ff ff       	call   802140 <syscall>
  802659:	83 c4 18             	add    $0x18,%esp
}
  80265c:	c9                   	leave  
  80265d:	c3                   	ret    

0080265e <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80265e:	55                   	push   %ebp
  80265f:	89 e5                	mov    %esp,%ebp
  802661:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802664:	83 ec 04             	sub    $0x4,%esp
  802667:	68 c3 3b 80 00       	push   $0x803bc3
  80266c:	68 0a 01 00 00       	push   $0x10a
  802671:	68 d3 3b 80 00       	push   $0x803bd3
  802676:	e8 84 0a 00 00       	call   8030ff <_panic>

0080267b <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80267b:	55                   	push   %ebp
  80267c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80267e:	6a 00                	push   $0x0
  802680:	6a 00                	push   $0x0
  802682:	6a 00                	push   $0x0
  802684:	ff 75 0c             	pushl  0xc(%ebp)
  802687:	ff 75 08             	pushl  0x8(%ebp)
  80268a:	6a 33                	push   $0x33
  80268c:	e8 af fa ff ff       	call   802140 <syscall>
  802691:	83 c4 18             	add    $0x18,%esp
	return;
  802694:	90                   	nop
}
  802695:	c9                   	leave  
  802696:	c3                   	ret    

00802697 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802697:	55                   	push   %ebp
  802698:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80269a:	6a 00                	push   $0x0
  80269c:	6a 00                	push   $0x0
  80269e:	6a 00                	push   $0x0
  8026a0:	ff 75 0c             	pushl  0xc(%ebp)
  8026a3:	ff 75 08             	pushl  0x8(%ebp)
  8026a6:	6a 34                	push   $0x34
  8026a8:	e8 93 fa ff ff       	call   802140 <syscall>
  8026ad:	83 c4 18             	add    $0x18,%esp
	return ;
  8026b0:	90                   	nop
}
  8026b1:	c9                   	leave  
  8026b2:	c3                   	ret    

008026b3 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8026b3:	55                   	push   %ebp
  8026b4:	89 e5                	mov    %esp,%ebp
  8026b6:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8026b9:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8026c0:	eb 36                	jmp    8026f8 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8026c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8026c5:	c1 e0 04             	shl    $0x4,%eax
  8026c8:	05 60 40 90 00       	add    $0x904060,%eax
  8026cd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8026d3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8026d6:	c1 e0 04             	shl    $0x4,%eax
  8026d9:	05 64 40 90 00       	add    $0x904064,%eax
  8026de:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8026e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8026e7:	c1 e0 04             	shl    $0x4,%eax
  8026ea:	05 6c 40 90 00       	add    $0x90406c,%eax
  8026ef:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8026f5:	ff 45 fc             	incl   -0x4(%ebp)
  8026f8:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8026fc:	7e c4                	jle    8026c2 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8026fe:	90                   	nop
  8026ff:	c9                   	leave  
  802700:	c3                   	ret    

00802701 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802701:	55                   	push   %ebp
  802702:	89 e5                	mov    %esp,%ebp
  802704:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802707:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80270e:	eb 24                	jmp    802734 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802710:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802713:	c1 e0 04             	shl    $0x4,%eax
  802716:	05 6c 40 90 00       	add    $0x90406c,%eax
  80271b:	8b 00                	mov    (%eax),%eax
  80271d:	83 ec 04             	sub    $0x4,%esp
  802720:	50                   	push   %eax
  802721:	ff 75 f4             	pushl  -0xc(%ebp)
  802724:	68 e4 3b 80 00       	push   $0x803be4
  802729:	e8 d0 de ff ff       	call   8005fe <cprintf>
  80272e:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802731:	ff 45 f4             	incl   -0xc(%ebp)
  802734:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802738:	7e d6                	jle    802710 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80273a:	90                   	nop
  80273b:	c9                   	leave  
  80273c:	c3                   	ret    

0080273d <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  80273d:	55                   	push   %ebp
  80273e:	89 e5                	mov    %esp,%ebp
  802740:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  802743:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802747:	75 07                	jne    802750 <get_block_size+0x13>
  802749:	b8 00 00 00 00       	mov    $0x0,%eax
  80274e:	eb 1c                	jmp    80276c <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802750:	8b 45 08             	mov    0x8(%ebp),%eax
  802753:	83 e8 0a             	sub    $0xa,%eax
  802756:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802759:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80275c:	8a 00                	mov    (%eax),%al
  80275e:	0f b6 c0             	movzbl %al,%eax
  802761:	ba 01 00 00 00       	mov    $0x1,%edx
  802766:	88 c1                	mov    %al,%cl
  802768:	d3 e2                	shl    %cl,%edx
  80276a:	89 d0                	mov    %edx,%eax
}
  80276c:	c9                   	leave  
  80276d:	c3                   	ret    

0080276e <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  80276e:	55                   	push   %ebp
  80276f:	89 e5                	mov    %esp,%ebp
  802771:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  802774:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802778:	74 09                	je     802783 <alloc_block+0x15>
  80277a:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802781:	76 0a                	jbe    80278d <alloc_block+0x1f>
  802783:	b8 00 00 00 00       	mov    $0x0,%eax
  802788:	e9 45 03 00 00       	jmp    802ad2 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  80278d:	8b 45 08             	mov    0x8(%ebp),%eax
  802790:	83 c0 0a             	add    $0xa,%eax
  802793:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802796:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  80279a:	eb 1b                	jmp    8027b7 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  80279c:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  8027a0:	ba 01 00 00 00       	mov    $0x1,%edx
  8027a5:	88 c1                	mov    %al,%cl
  8027a7:	d3 e2                	shl    %cl,%edx
  8027a9:	89 d0                	mov    %edx,%eax
  8027ab:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8027ae:	73 0f                	jae    8027bf <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  8027b0:	8a 45 f7             	mov    -0x9(%ebp),%al
  8027b3:	40                   	inc    %eax
  8027b4:	88 45 f7             	mov    %al,-0x9(%ebp)
  8027b7:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8027bb:	76 df                	jbe    80279c <alloc_block+0x2e>
  8027bd:	eb 01                	jmp    8027c0 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  8027bf:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  8027c0:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8027c4:	76 0a                	jbe    8027d0 <alloc_block+0x62>
  8027c6:	b8 00 00 00 00       	mov    $0x0,%eax
  8027cb:	e9 02 03 00 00       	jmp    802ad2 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8027d0:	8a 45 f7             	mov    -0x9(%ebp),%al
  8027d3:	88 45 f6             	mov    %al,-0xa(%ebp)
  8027d6:	eb 19                	jmp    8027f1 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8027d8:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8027dc:	c1 e0 04             	shl    $0x4,%eax
  8027df:	05 60 40 90 00       	add    $0x904060,%eax
  8027e4:	8b 00                	mov    (%eax),%eax
  8027e6:	85 c0                	test   %eax,%eax
  8027e8:	75 0f                	jne    8027f9 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8027ea:	8a 45 f6             	mov    -0xa(%ebp),%al
  8027ed:	40                   	inc    %eax
  8027ee:	88 45 f6             	mov    %al,-0xa(%ebp)
  8027f1:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8027f5:	76 e1                	jbe    8027d8 <alloc_block+0x6a>
  8027f7:	eb 01                	jmp    8027fa <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8027f9:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  8027fa:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8027fe:	0f 86 0b 01 00 00    	jbe    80290f <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802804:	e8 19 ed ff ff       	call   801522 <create_buddy_space>
  802809:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  80280c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802810:	75 0a                	jne    80281c <alloc_block+0xae>
  802812:	b8 00 00 00 00       	mov    $0x0,%eax
  802817:	e9 b6 02 00 00       	jmp    802ad2 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  80281c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80281f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802822:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802825:	05 00 08 00 00       	add    $0x800,%eax
  80282a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  80282d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802830:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  802833:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802836:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  80283a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80283d:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  802840:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802843:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802847:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80284b:	75 14                	jne    802861 <alloc_block+0xf3>
  80284d:	83 ec 04             	sub    $0x4,%esp
  802850:	68 f4 3b 80 00       	push   $0x803bf4
  802855:	6a 55                	push   $0x55
  802857:	68 17 3c 80 00       	push   $0x803c17
  80285c:	e8 9e 08 00 00       	call   8030ff <_panic>
  802861:	8b 15 10 41 90 00    	mov    0x904110,%edx
  802867:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80286a:	89 50 02             	mov    %edx,0x2(%eax)
  80286d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802870:	8b 40 02             	mov    0x2(%eax),%eax
  802873:	85 c0                	test   %eax,%eax
  802875:	74 0d                	je     802884 <alloc_block+0x116>
  802877:	a1 10 41 90 00       	mov    0x904110,%eax
  80287c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80287f:	89 50 06             	mov    %edx,0x6(%eax)
  802882:	eb 08                	jmp    80288c <alloc_block+0x11e>
  802884:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802887:	a3 14 41 90 00       	mov    %eax,0x904114
  80288c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80288f:	a3 10 41 90 00       	mov    %eax,0x904110
  802894:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802897:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80289e:	a1 1c 41 90 00       	mov    0x90411c,%eax
  8028a3:	40                   	inc    %eax
  8028a4:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  8028a9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8028ad:	75 14                	jne    8028c3 <alloc_block+0x155>
  8028af:	83 ec 04             	sub    $0x4,%esp
  8028b2:	68 f4 3b 80 00       	push   $0x803bf4
  8028b7:	6a 56                	push   $0x56
  8028b9:	68 17 3c 80 00       	push   $0x803c17
  8028be:	e8 3c 08 00 00       	call   8030ff <_panic>
  8028c3:	8b 15 10 41 90 00    	mov    0x904110,%edx
  8028c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028cc:	89 50 02             	mov    %edx,0x2(%eax)
  8028cf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028d2:	8b 40 02             	mov    0x2(%eax),%eax
  8028d5:	85 c0                	test   %eax,%eax
  8028d7:	74 0d                	je     8028e6 <alloc_block+0x178>
  8028d9:	a1 10 41 90 00       	mov    0x904110,%eax
  8028de:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8028e1:	89 50 06             	mov    %edx,0x6(%eax)
  8028e4:	eb 08                	jmp    8028ee <alloc_block+0x180>
  8028e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028e9:	a3 14 41 90 00       	mov    %eax,0x904114
  8028ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028f1:	a3 10 41 90 00       	mov    %eax,0x904110
  8028f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028f9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802900:	a1 1c 41 90 00       	mov    0x90411c,%eax
  802905:	40                   	inc    %eax
  802906:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  80290b:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  80290f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802913:	c1 e0 04             	shl    $0x4,%eax
  802916:	05 60 40 90 00       	add    $0x904060,%eax
  80291b:	8b 00                	mov    (%eax),%eax
  80291d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  802920:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802924:	75 14                	jne    80293a <alloc_block+0x1cc>
  802926:	83 ec 04             	sub    $0x4,%esp
  802929:	68 2f 3c 80 00       	push   $0x803c2f
  80292e:	6a 5a                	push   $0x5a
  802930:	68 17 3c 80 00       	push   $0x803c17
  802935:	e8 c5 07 00 00       	call   8030ff <_panic>
  80293a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80293d:	8b 40 02             	mov    0x2(%eax),%eax
  802940:	85 c0                	test   %eax,%eax
  802942:	74 11                	je     802955 <alloc_block+0x1e7>
  802944:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802947:	8b 40 02             	mov    0x2(%eax),%eax
  80294a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80294d:	8b 52 06             	mov    0x6(%edx),%edx
  802950:	89 50 06             	mov    %edx,0x6(%eax)
  802953:	eb 15                	jmp    80296a <alloc_block+0x1fc>
  802955:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802959:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80295c:	8b 40 06             	mov    0x6(%eax),%eax
  80295f:	c1 e2 04             	shl    $0x4,%edx
  802962:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802968:	89 02                	mov    %eax,(%edx)
  80296a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80296d:	8b 40 06             	mov    0x6(%eax),%eax
  802970:	85 c0                	test   %eax,%eax
  802972:	74 11                	je     802985 <alloc_block+0x217>
  802974:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802977:	8b 40 06             	mov    0x6(%eax),%eax
  80297a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80297d:	8b 52 02             	mov    0x2(%edx),%edx
  802980:	89 50 02             	mov    %edx,0x2(%eax)
  802983:	eb 15                	jmp    80299a <alloc_block+0x22c>
  802985:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802989:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80298c:	8b 40 02             	mov    0x2(%eax),%eax
  80298f:	c1 e2 04             	shl    $0x4,%edx
  802992:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802998:	89 02                	mov    %eax,(%edx)
  80299a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80299d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029ae:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8029b2:	89 c2                	mov    %eax,%edx
  8029b4:	c1 e2 04             	shl    $0x4,%edx
  8029b7:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  8029bd:	8b 12                	mov    (%edx),%edx
  8029bf:	4a                   	dec    %edx
  8029c0:	c1 e0 04             	shl    $0x4,%eax
  8029c3:	05 6c 40 90 00       	add    $0x90406c,%eax
  8029c8:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  8029ca:	e9 e2 00 00 00       	jmp    802ab1 <alloc_block+0x343>
		foundLevel--;
  8029cf:	8a 45 f6             	mov    -0xa(%ebp),%al
  8029d2:	48                   	dec    %eax
  8029d3:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  8029d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d9:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  8029dc:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8029e0:	ba 01 00 00 00       	mov    $0x1,%edx
  8029e5:	88 c1                	mov    %al,%cl
  8029e7:	d3 e2                	shl    %cl,%edx
  8029e9:	89 d0                	mov    %edx,%eax
  8029eb:	89 c2                	mov    %eax,%edx
  8029ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f0:	01 d0                	add    %edx,%eax
  8029f2:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  8029f5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8029f8:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8029fb:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  8029fd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a00:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  802a04:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a07:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802a0a:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  802a0c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a0f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  802a13:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802a17:	75 14                	jne    802a2d <alloc_block+0x2bf>
  802a19:	83 ec 04             	sub    $0x4,%esp
  802a1c:	68 f4 3b 80 00       	push   $0x803bf4
  802a21:	6a 63                	push   $0x63
  802a23:	68 17 3c 80 00       	push   $0x803c17
  802a28:	e8 d2 06 00 00       	call   8030ff <_panic>
  802a2d:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a31:	c1 e0 04             	shl    $0x4,%eax
  802a34:	05 60 40 90 00       	add    $0x904060,%eax
  802a39:	8b 10                	mov    (%eax),%edx
  802a3b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a3e:	89 50 02             	mov    %edx,0x2(%eax)
  802a41:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a44:	8b 40 02             	mov    0x2(%eax),%eax
  802a47:	85 c0                	test   %eax,%eax
  802a49:	74 16                	je     802a61 <alloc_block+0x2f3>
  802a4b:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a4f:	c1 e0 04             	shl    $0x4,%eax
  802a52:	05 60 40 90 00       	add    $0x904060,%eax
  802a57:	8b 00                	mov    (%eax),%eax
  802a59:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802a5c:	89 50 06             	mov    %edx,0x6(%eax)
  802a5f:	eb 12                	jmp    802a73 <alloc_block+0x305>
  802a61:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a65:	c1 e0 04             	shl    $0x4,%eax
  802a68:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802a6e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a71:	89 02                	mov    %eax,(%edx)
  802a73:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a77:	c1 e0 04             	shl    $0x4,%eax
  802a7a:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802a80:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a83:	89 02                	mov    %eax,(%edx)
  802a85:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a88:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a8f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a93:	89 c2                	mov    %eax,%edx
  802a95:	c1 e2 04             	shl    $0x4,%edx
  802a98:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802a9e:	8b 12                	mov    (%edx),%edx
  802aa0:	42                   	inc    %edx
  802aa1:	c1 e0 04             	shl    $0x4,%eax
  802aa4:	05 6c 40 90 00       	add    $0x90406c,%eax
  802aa9:	89 10                	mov    %edx,(%eax)
	    block =left;
  802aab:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802aae:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  802ab1:	8a 45 f6             	mov    -0xa(%ebp),%al
  802ab4:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802ab7:	0f 87 12 ff ff ff    	ja     8029cf <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  802abd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac0:	8a 55 f7             	mov    -0x9(%ebp),%dl
  802ac3:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  802ac5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac8:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  802acc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802acf:	83 c0 0a             	add    $0xa,%eax
}
  802ad2:	c9                   	leave  
  802ad3:	c3                   	ret    

00802ad4 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  802ad4:	55                   	push   %ebp
  802ad5:	89 e5                	mov    %esp,%ebp
  802ad7:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802ada:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ade:	0f 84 3c 02 00 00    	je     802d20 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  802ae4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae7:	83 e8 0a             	sub    $0xa,%eax
  802aea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  802aed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802af0:	8a 40 01             	mov    0x1(%eax),%al
  802af3:	3c 01                	cmp    $0x1,%al
  802af5:	0f 84 28 02 00 00    	je     802d23 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  802afb:	e9 5b 01 00 00       	jmp    802c5b <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  802b00:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b03:	8a 00                	mov    (%eax),%al
  802b05:	0f b6 c0             	movzbl %al,%eax
  802b08:	ba 01 00 00 00       	mov    $0x1,%edx
  802b0d:	88 c1                	mov    %al,%cl
  802b0f:	d3 e2                	shl    %cl,%edx
  802b11:	89 d0                	mov    %edx,%eax
  802b13:	89 c2                	mov    %eax,%edx
  802b15:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b18:	31 d0                	xor    %edx,%eax
  802b1a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  802b1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b20:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  802b23:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b26:	8a 40 01             	mov    0x1(%eax),%al
  802b29:	84 c0                	test   %al,%al
  802b2b:	0f 84 37 01 00 00    	je     802c68 <free_block+0x194>
  802b31:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b34:	8a 10                	mov    (%eax),%dl
  802b36:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b39:	8a 00                	mov    (%eax),%al
  802b3b:	38 c2                	cmp    %al,%dl
  802b3d:	0f 85 25 01 00 00    	jne    802c68 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  802b43:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802b47:	75 14                	jne    802b5d <free_block+0x89>
  802b49:	83 ec 04             	sub    $0x4,%esp
  802b4c:	68 2f 3c 80 00       	push   $0x803c2f
  802b51:	6a 7a                	push   $0x7a
  802b53:	68 17 3c 80 00       	push   $0x803c17
  802b58:	e8 a2 05 00 00       	call   8030ff <_panic>
  802b5d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b60:	8b 40 02             	mov    0x2(%eax),%eax
  802b63:	85 c0                	test   %eax,%eax
  802b65:	74 11                	je     802b78 <free_block+0xa4>
  802b67:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b6a:	8b 40 02             	mov    0x2(%eax),%eax
  802b6d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b70:	8b 52 06             	mov    0x6(%edx),%edx
  802b73:	89 50 06             	mov    %edx,0x6(%eax)
  802b76:	eb 19                	jmp    802b91 <free_block+0xbd>
  802b78:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b7b:	8a 00                	mov    (%eax),%al
  802b7d:	0f b6 d0             	movzbl %al,%edx
  802b80:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b83:	8b 40 06             	mov    0x6(%eax),%eax
  802b86:	c1 e2 04             	shl    $0x4,%edx
  802b89:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802b8f:	89 02                	mov    %eax,(%edx)
  802b91:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b94:	8b 40 06             	mov    0x6(%eax),%eax
  802b97:	85 c0                	test   %eax,%eax
  802b99:	74 11                	je     802bac <free_block+0xd8>
  802b9b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b9e:	8b 40 06             	mov    0x6(%eax),%eax
  802ba1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802ba4:	8b 52 02             	mov    0x2(%edx),%edx
  802ba7:	89 50 02             	mov    %edx,0x2(%eax)
  802baa:	eb 19                	jmp    802bc5 <free_block+0xf1>
  802bac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802baf:	8a 00                	mov    (%eax),%al
  802bb1:	0f b6 d0             	movzbl %al,%edx
  802bb4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bb7:	8b 40 02             	mov    0x2(%eax),%eax
  802bba:	c1 e2 04             	shl    $0x4,%edx
  802bbd:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802bc3:	89 02                	mov    %eax,(%edx)
  802bc5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bc8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802bcf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bd2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bd9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bdc:	8a 00                	mov    (%eax),%al
  802bde:	0f b6 c0             	movzbl %al,%eax
  802be1:	89 c2                	mov    %eax,%edx
  802be3:	c1 e2 04             	shl    $0x4,%edx
  802be6:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802bec:	8b 12                	mov    (%edx),%edx
  802bee:	4a                   	dec    %edx
  802bef:	c1 e0 04             	shl    $0x4,%eax
  802bf2:	05 6c 40 90 00       	add    $0x90406c,%eax
  802bf7:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  802bf9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802bfc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bff:	39 c2                	cmp    %eax,%edx
  802c01:	73 15                	jae    802c18 <free_block+0x144>
			block->level =0;
  802c03:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c06:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802c09:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c0c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  802c10:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c13:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802c16:	eb 0d                	jmp    802c25 <free_block+0x151>
		} else {
			buddy->level =0;
  802c18:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c1b:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  802c1e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c21:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  802c25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c28:	8a 00                	mov    (%eax),%al
  802c2a:	3c 0b                	cmp    $0xb,%al
  802c2c:	75 20                	jne    802c4e <free_block+0x17a>
			block->level =0;
  802c2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c31:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802c34:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c37:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  802c3b:	83 ec 0c             	sub    $0xc,%esp
  802c3e:	ff 75 f4             	pushl  -0xc(%ebp)
  802c41:	e8 23 e9 ff ff       	call   801569 <delete_buddy_space>
  802c46:	83 c4 10             	add    $0x10,%esp
			return;
  802c49:	e9 d6 00 00 00       	jmp    802d24 <free_block+0x250>
		}
		block->level++;
  802c4e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c51:	8a 00                	mov    (%eax),%al
  802c53:	8d 50 01             	lea    0x1(%eax),%edx
  802c56:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c59:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  802c5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c5e:	8a 00                	mov    (%eax),%al
  802c60:	3c 0b                	cmp    $0xb,%al
  802c62:	0f 86 98 fe ff ff    	jbe    802b00 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  802c68:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c6b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  802c6f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802c73:	75 17                	jne    802c8c <free_block+0x1b8>
  802c75:	83 ec 04             	sub    $0x4,%esp
  802c78:	68 50 3c 80 00       	push   $0x803c50
  802c7d:	68 8c 00 00 00       	push   $0x8c
  802c82:	68 17 3c 80 00       	push   $0x803c17
  802c87:	e8 73 04 00 00       	call   8030ff <_panic>
  802c8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c8f:	8a 00                	mov    (%eax),%al
  802c91:	0f b6 c0             	movzbl %al,%eax
  802c94:	c1 e0 04             	shl    $0x4,%eax
  802c97:	05 64 40 90 00       	add    $0x904064,%eax
  802c9c:	8b 10                	mov    (%eax),%edx
  802c9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ca1:	89 50 06             	mov    %edx,0x6(%eax)
  802ca4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ca7:	8b 40 06             	mov    0x6(%eax),%eax
  802caa:	85 c0                	test   %eax,%eax
  802cac:	74 1a                	je     802cc8 <free_block+0x1f4>
  802cae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cb1:	8a 00                	mov    (%eax),%al
  802cb3:	0f b6 c0             	movzbl %al,%eax
  802cb6:	c1 e0 04             	shl    $0x4,%eax
  802cb9:	05 64 40 90 00       	add    $0x904064,%eax
  802cbe:	8b 00                	mov    (%eax),%eax
  802cc0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802cc3:	89 50 02             	mov    %edx,0x2(%eax)
  802cc6:	eb 16                	jmp    802cde <free_block+0x20a>
  802cc8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ccb:	8a 00                	mov    (%eax),%al
  802ccd:	0f b6 c0             	movzbl %al,%eax
  802cd0:	c1 e0 04             	shl    $0x4,%eax
  802cd3:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802cd9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cdc:	89 02                	mov    %eax,(%edx)
  802cde:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ce1:	8a 00                	mov    (%eax),%al
  802ce3:	0f b6 c0             	movzbl %al,%eax
  802ce6:	c1 e0 04             	shl    $0x4,%eax
  802ce9:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802cef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cf2:	89 02                	mov    %eax,(%edx)
  802cf4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cf7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802cfe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d01:	8a 00                	mov    (%eax),%al
  802d03:	0f b6 c0             	movzbl %al,%eax
  802d06:	89 c2                	mov    %eax,%edx
  802d08:	c1 e2 04             	shl    $0x4,%edx
  802d0b:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802d11:	8b 12                	mov    (%edx),%edx
  802d13:	42                   	inc    %edx
  802d14:	c1 e0 04             	shl    $0x4,%eax
  802d17:	05 6c 40 90 00       	add    $0x90406c,%eax
  802d1c:	89 10                	mov    %edx,(%eax)
  802d1e:	eb 04                	jmp    802d24 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802d20:	90                   	nop
  802d21:	eb 01                	jmp    802d24 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  802d23:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  802d24:	c9                   	leave  
  802d25:	c3                   	ret    

00802d26 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  802d26:	55                   	push   %ebp
  802d27:	89 e5                	mov    %esp,%ebp
  802d29:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  802d2c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d30:	75 13                	jne    802d45 <realloc_block+0x1f>
  802d32:	83 ec 0c             	sub    $0xc,%esp
  802d35:	ff 75 0c             	pushl  0xc(%ebp)
  802d38:	e8 31 fa ff ff       	call   80276e <alloc_block>
  802d3d:	83 c4 10             	add    $0x10,%esp
  802d40:	e9 cb 01 00 00       	jmp    802f10 <realloc_block+0x1ea>
	if (newSize == 0) {
  802d45:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802d49:	75 18                	jne    802d63 <realloc_block+0x3d>
		free_block(va);
  802d4b:	83 ec 0c             	sub    $0xc,%esp
  802d4e:	ff 75 08             	pushl  0x8(%ebp)
  802d51:	e8 7e fd ff ff       	call   802ad4 <free_block>
  802d56:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802d59:	b8 00 00 00 00       	mov    $0x0,%eax
  802d5e:	e9 ad 01 00 00       	jmp    802f10 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  802d63:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  802d6a:	76 0a                	jbe    802d76 <realloc_block+0x50>
  802d6c:	b8 00 00 00 00       	mov    $0x0,%eax
  802d71:	e9 9a 01 00 00       	jmp    802f10 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802d76:	8b 45 08             	mov    0x8(%ebp),%eax
  802d79:	83 e8 0a             	sub    $0xa,%eax
  802d7c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  802d7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d82:	83 c0 0a             	add    $0xa,%eax
  802d85:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  802d88:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  802d8c:	eb 07                	jmp    802d95 <realloc_block+0x6f>
  802d8e:	8a 45 f7             	mov    -0x9(%ebp),%al
  802d91:	40                   	inc    %eax
  802d92:	88 45 f7             	mov    %al,-0x9(%ebp)
  802d95:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802d99:	ba 01 00 00 00       	mov    $0x1,%edx
  802d9e:	88 c1                	mov    %al,%cl
  802da0:	d3 e2                	shl    %cl,%edx
  802da2:	89 d0                	mov    %edx,%eax
  802da4:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802da7:	72 e5                	jb     802d8e <realloc_block+0x68>
	if (newLevel <= block->level) {
  802da9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dac:	8a 00                	mov    (%eax),%al
  802dae:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802db1:	0f 82 02 01 00 00    	jb     802eb9 <realloc_block+0x193>
		while (block->level > newLevel) {
  802db7:	e9 ea 00 00 00       	jmp    802ea6 <realloc_block+0x180>
			block->level--;
  802dbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dbf:	8a 00                	mov    (%eax),%al
  802dc1:	8d 50 ff             	lea    -0x1(%eax),%edx
  802dc4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dc7:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  802dc9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dcc:	8a 00                	mov    (%eax),%al
  802dce:	0f b6 c0             	movzbl %al,%eax
  802dd1:	ba 01 00 00 00       	mov    $0x1,%edx
  802dd6:	88 c1                	mov    %al,%cl
  802dd8:	d3 e2                	shl    %cl,%edx
  802dda:	89 d0                	mov    %edx,%eax
  802ddc:	89 c2                	mov    %eax,%edx
  802dde:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802de1:	01 d0                	add    %edx,%eax
  802de3:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  802de6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802de9:	8a 10                	mov    (%eax),%dl
  802deb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802dee:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  802df0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802df3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  802df7:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802dfb:	75 17                	jne    802e14 <realloc_block+0xee>
  802dfd:	83 ec 04             	sub    $0x4,%esp
  802e00:	68 f4 3b 80 00       	push   $0x803bf4
  802e05:	68 ab 00 00 00       	push   $0xab
  802e0a:	68 17 3c 80 00       	push   $0x803c17
  802e0f:	e8 eb 02 00 00       	call   8030ff <_panic>
  802e14:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e17:	8a 00                	mov    (%eax),%al
  802e19:	0f b6 c0             	movzbl %al,%eax
  802e1c:	c1 e0 04             	shl    $0x4,%eax
  802e1f:	05 60 40 90 00       	add    $0x904060,%eax
  802e24:	8b 10                	mov    (%eax),%edx
  802e26:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e29:	89 50 02             	mov    %edx,0x2(%eax)
  802e2c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e2f:	8b 40 02             	mov    0x2(%eax),%eax
  802e32:	85 c0                	test   %eax,%eax
  802e34:	74 1a                	je     802e50 <realloc_block+0x12a>
  802e36:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e39:	8a 00                	mov    (%eax),%al
  802e3b:	0f b6 c0             	movzbl %al,%eax
  802e3e:	c1 e0 04             	shl    $0x4,%eax
  802e41:	05 60 40 90 00       	add    $0x904060,%eax
  802e46:	8b 00                	mov    (%eax),%eax
  802e48:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802e4b:	89 50 06             	mov    %edx,0x6(%eax)
  802e4e:	eb 16                	jmp    802e66 <realloc_block+0x140>
  802e50:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e53:	8a 00                	mov    (%eax),%al
  802e55:	0f b6 c0             	movzbl %al,%eax
  802e58:	c1 e0 04             	shl    $0x4,%eax
  802e5b:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802e61:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e64:	89 02                	mov    %eax,(%edx)
  802e66:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e69:	8a 00                	mov    (%eax),%al
  802e6b:	0f b6 c0             	movzbl %al,%eax
  802e6e:	c1 e0 04             	shl    $0x4,%eax
  802e71:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802e77:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e7a:	89 02                	mov    %eax,(%edx)
  802e7c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e7f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e86:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e89:	8a 00                	mov    (%eax),%al
  802e8b:	0f b6 c0             	movzbl %al,%eax
  802e8e:	89 c2                	mov    %eax,%edx
  802e90:	c1 e2 04             	shl    $0x4,%edx
  802e93:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802e99:	8b 12                	mov    (%edx),%edx
  802e9b:	42                   	inc    %edx
  802e9c:	c1 e0 04             	shl    $0x4,%eax
  802e9f:	05 6c 40 90 00       	add    $0x90406c,%eax
  802ea4:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  802ea6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea9:	8a 00                	mov    (%eax),%al
  802eab:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802eae:	0f 87 08 ff ff ff    	ja     802dbc <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  802eb4:	8b 45 08             	mov    0x8(%ebp),%eax
  802eb7:	eb 57                	jmp    802f10 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  802eb9:	83 ec 0c             	sub    $0xc,%esp
  802ebc:	ff 75 0c             	pushl  0xc(%ebp)
  802ebf:	e8 aa f8 ff ff       	call   80276e <alloc_block>
  802ec4:	83 c4 10             	add    $0x10,%esp
  802ec7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  802eca:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802ece:	75 07                	jne    802ed7 <realloc_block+0x1b1>
  802ed0:	b8 00 00 00 00       	mov    $0x0,%eax
  802ed5:	eb 39                	jmp    802f10 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  802ed7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eda:	8a 00                	mov    (%eax),%al
  802edc:	0f b6 c0             	movzbl %al,%eax
  802edf:	ba 01 00 00 00       	mov    $0x1,%edx
  802ee4:	88 c1                	mov    %al,%cl
  802ee6:	d3 e2                	shl    %cl,%edx
  802ee8:	89 d0                	mov    %edx,%eax
  802eea:	83 e8 0a             	sub    $0xa,%eax
  802eed:	83 ec 04             	sub    $0x4,%esp
  802ef0:	50                   	push   %eax
  802ef1:	ff 75 08             	pushl  0x8(%ebp)
  802ef4:	ff 75 e4             	pushl  -0x1c(%ebp)
  802ef7:	e8 6c e0 ff ff       	call   800f68 <memcpy>
  802efc:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  802eff:	83 ec 0c             	sub    $0xc,%esp
  802f02:	ff 75 08             	pushl  0x8(%ebp)
  802f05:	e8 ca fb ff ff       	call   802ad4 <free_block>
  802f0a:	83 c4 10             	add    $0x10,%esp
	return newVA;
  802f0d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  802f10:	c9                   	leave  
  802f11:	c3                   	ret    

00802f12 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  802f12:	55                   	push   %ebp
  802f13:	89 e5                	mov    %esp,%ebp
  802f15:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802f18:	83 ec 04             	sub    $0x4,%esp
  802f1b:	68 74 3c 80 00       	push   $0x803c74
  802f20:	6a 07                	push   $0x7
  802f22:	68 a3 3c 80 00       	push   $0x803ca3
  802f27:	e8 d3 01 00 00       	call   8030ff <_panic>

00802f2c <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802f2c:	55                   	push   %ebp
  802f2d:	89 e5                	mov    %esp,%ebp
  802f2f:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  802f32:	83 ec 04             	sub    $0x4,%esp
  802f35:	68 b4 3c 80 00       	push   $0x803cb4
  802f3a:	6a 0b                	push   $0xb
  802f3c:	68 a3 3c 80 00       	push   $0x803ca3
  802f41:	e8 b9 01 00 00       	call   8030ff <_panic>

00802f46 <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  802f46:	55                   	push   %ebp
  802f47:	89 e5                	mov    %esp,%ebp
  802f49:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802f4c:	83 ec 04             	sub    $0x4,%esp
  802f4f:	68 e0 3c 80 00       	push   $0x803ce0
  802f54:	6a 10                	push   $0x10
  802f56:	68 a3 3c 80 00       	push   $0x803ca3
  802f5b:	e8 9f 01 00 00       	call   8030ff <_panic>

00802f60 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802f60:	55                   	push   %ebp
  802f61:	89 e5                	mov    %esp,%ebp
  802f63:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802f66:	83 ec 04             	sub    $0x4,%esp
  802f69:	68 10 3d 80 00       	push   $0x803d10
  802f6e:	6a 15                	push   $0x15
  802f70:	68 a3 3c 80 00       	push   $0x803ca3
  802f75:	e8 85 01 00 00       	call   8030ff <_panic>

00802f7a <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802f7a:	55                   	push   %ebp
  802f7b:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802f7d:	8b 45 08             	mov    0x8(%ebp),%eax
  802f80:	8b 40 10             	mov    0x10(%eax),%eax
}
  802f83:	5d                   	pop    %ebp
  802f84:	c3                   	ret    

00802f85 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  802f85:	55                   	push   %ebp
  802f86:	89 e5                	mov    %esp,%ebp
  802f88:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802f8b:	8b 55 08             	mov    0x8(%ebp),%edx
  802f8e:	89 d0                	mov    %edx,%eax
  802f90:	c1 e0 02             	shl    $0x2,%eax
  802f93:	01 d0                	add    %edx,%eax
  802f95:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f9c:	01 d0                	add    %edx,%eax
  802f9e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802fa5:	01 d0                	add    %edx,%eax
  802fa7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802fae:	01 d0                	add    %edx,%eax
  802fb0:	c1 e0 04             	shl    $0x4,%eax
  802fb3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  802fb6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802fbd:	0f 31                	rdtsc  
  802fbf:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802fc2:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802fc5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fc8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802fcb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802fce:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802fd1:	eb 46                	jmp    803019 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802fd3:	0f 31                	rdtsc  
  802fd5:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802fd8:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802fdb:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802fde:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802fe1:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802fe4:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  802fe7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802fea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fed:	29 c2                	sub    %eax,%edx
  802fef:	89 d0                	mov    %edx,%eax
  802ff1:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  802ff4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802ff7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ffa:	89 d1                	mov    %edx,%ecx
  802ffc:	29 c1                	sub    %eax,%ecx
  802ffe:	8b 55 d8             	mov    -0x28(%ebp),%edx
  803001:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803004:	39 c2                	cmp    %eax,%edx
  803006:	0f 97 c0             	seta   %al
  803009:	0f b6 c0             	movzbl %al,%eax
  80300c:	29 c1                	sub    %eax,%ecx
  80300e:	89 c8                	mov    %ecx,%eax
  803010:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  803013:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803016:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  803019:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80301c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80301f:	72 b2                	jb     802fd3 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  803021:	90                   	nop
  803022:	c9                   	leave  
  803023:	c3                   	ret    

00803024 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  803024:	55                   	push   %ebp
  803025:	89 e5                	mov    %esp,%ebp
  803027:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  80302a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  803031:	eb 03                	jmp    803036 <busy_wait+0x12>
  803033:	ff 45 fc             	incl   -0x4(%ebp)
  803036:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803039:	3b 45 08             	cmp    0x8(%ebp),%eax
  80303c:	72 f5                	jb     803033 <busy_wait+0xf>
	return i;
  80303e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  803041:	c9                   	leave  
  803042:	c3                   	ret    

00803043 <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  803043:	55                   	push   %ebp
  803044:	89 e5                	mov    %esp,%ebp
  803046:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  803049:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80304d:	74 1c                	je     80306b <init_uspinlock+0x28>
  80304f:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  803053:	74 16                	je     80306b <init_uspinlock+0x28>
  803055:	68 40 3d 80 00       	push   $0x803d40
  80305a:	68 5f 3d 80 00       	push   $0x803d5f
  80305f:	6a 15                	push   $0x15
  803061:	68 74 3d 80 00       	push   $0x803d74
  803066:	e8 94 00 00 00       	call   8030ff <_panic>
	strcpy(lk->name, name);
  80306b:	8b 45 08             	mov    0x8(%ebp),%eax
  80306e:	83 c0 04             	add    $0x4,%eax
  803071:	83 ec 08             	sub    $0x8,%esp
  803074:	ff 75 0c             	pushl  0xc(%ebp)
  803077:	50                   	push   %eax
  803078:	e8 a9 dc ff ff       	call   800d26 <strcpy>
  80307d:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  803080:	b8 01 00 00 00       	mov    $0x1,%eax
  803085:	2b 45 10             	sub    0x10(%ebp),%eax
  803088:	89 c2                	mov    %eax,%edx
  80308a:	8b 45 08             	mov    0x8(%ebp),%eax
  80308d:	89 10                	mov    %edx,(%eax)
}
  80308f:	90                   	nop
  803090:	c9                   	leave  
  803091:	c3                   	ret    

00803092 <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  803092:	55                   	push   %ebp
  803093:	89 e5                	mov    %esp,%ebp
  803095:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  803098:	90                   	nop
  803099:	8b 45 08             	mov    0x8(%ebp),%eax
  80309c:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80309f:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  8030a6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8030a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8030ac:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8030af:	f0 87 02             	lock xchg %eax,(%edx)
  8030b2:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  8030b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030b8:	85 c0                	test   %eax,%eax
  8030ba:	75 dd                	jne    803099 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  8030bc:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  8030c1:	90                   	nop
  8030c2:	c9                   	leave  
  8030c3:	c3                   	ret    

008030c4 <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  8030c4:	55                   	push   %ebp
  8030c5:	89 e5                	mov    %esp,%ebp
  8030c7:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  8030ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8030cd:	8b 00                	mov    (%eax),%eax
  8030cf:	85 c0                	test   %eax,%eax
  8030d1:	75 18                	jne    8030eb <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  8030d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d6:	83 c0 04             	add    $0x4,%eax
  8030d9:	50                   	push   %eax
  8030da:	68 84 3d 80 00       	push   $0x803d84
  8030df:	6a 30                	push   $0x30
  8030e1:	68 74 3d 80 00       	push   $0x803d74
  8030e6:	e8 14 00 00 00       	call   8030ff <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  8030eb:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  8030f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8030f3:	8b 55 08             	mov    0x8(%ebp),%edx
  8030f6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  8030fc:	90                   	nop
  8030fd:	c9                   	leave  
  8030fe:	c3                   	ret    

008030ff <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8030ff:	55                   	push   %ebp
  803100:	89 e5                	mov    %esp,%ebp
  803102:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  803105:	8d 45 10             	lea    0x10(%ebp),%eax
  803108:	83 c0 04             	add    $0x4,%eax
  80310b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80310e:	a1 2c 41 90 00       	mov    0x90412c,%eax
  803113:	85 c0                	test   %eax,%eax
  803115:	74 16                	je     80312d <_panic+0x2e>
		cprintf("%s: ", argv0);
  803117:	a1 2c 41 90 00       	mov    0x90412c,%eax
  80311c:	83 ec 08             	sub    $0x8,%esp
  80311f:	50                   	push   %eax
  803120:	68 a4 3d 80 00       	push   $0x803da4
  803125:	e8 d4 d4 ff ff       	call   8005fe <cprintf>
  80312a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80312d:	a1 04 40 80 00       	mov    0x804004,%eax
  803132:	83 ec 0c             	sub    $0xc,%esp
  803135:	ff 75 0c             	pushl  0xc(%ebp)
  803138:	ff 75 08             	pushl  0x8(%ebp)
  80313b:	50                   	push   %eax
  80313c:	68 ac 3d 80 00       	push   $0x803dac
  803141:	6a 74                	push   $0x74
  803143:	e8 e3 d4 ff ff       	call   80062b <cprintf_colored>
  803148:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80314b:	8b 45 10             	mov    0x10(%ebp),%eax
  80314e:	83 ec 08             	sub    $0x8,%esp
  803151:	ff 75 f4             	pushl  -0xc(%ebp)
  803154:	50                   	push   %eax
  803155:	e8 35 d4 ff ff       	call   80058f <vcprintf>
  80315a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80315d:	83 ec 08             	sub    $0x8,%esp
  803160:	6a 00                	push   $0x0
  803162:	68 d4 3d 80 00       	push   $0x803dd4
  803167:	e8 23 d4 ff ff       	call   80058f <vcprintf>
  80316c:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80316f:	e8 9c d3 ff ff       	call   800510 <exit>

	// should not return here
	while (1) ;
  803174:	eb fe                	jmp    803174 <_panic+0x75>

00803176 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  803176:	55                   	push   %ebp
  803177:	89 e5                	mov    %esp,%ebp
  803179:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80317c:	a1 20 40 80 00       	mov    0x804020,%eax
  803181:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  803187:	8b 45 0c             	mov    0xc(%ebp),%eax
  80318a:	39 c2                	cmp    %eax,%edx
  80318c:	74 14                	je     8031a2 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80318e:	83 ec 04             	sub    $0x4,%esp
  803191:	68 d8 3d 80 00       	push   $0x803dd8
  803196:	6a 26                	push   $0x26
  803198:	68 24 3e 80 00       	push   $0x803e24
  80319d:	e8 5d ff ff ff       	call   8030ff <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8031a2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8031a9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8031b0:	e9 c5 00 00 00       	jmp    80327a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8031b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031b8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8031bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8031c2:	01 d0                	add    %edx,%eax
  8031c4:	8b 00                	mov    (%eax),%eax
  8031c6:	85 c0                	test   %eax,%eax
  8031c8:	75 08                	jne    8031d2 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8031ca:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8031cd:	e9 a5 00 00 00       	jmp    803277 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8031d2:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8031d9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8031e0:	eb 69                	jmp    80324b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8031e2:	a1 20 40 80 00       	mov    0x804020,%eax
  8031e7:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8031ed:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8031f0:	89 d0                	mov    %edx,%eax
  8031f2:	01 c0                	add    %eax,%eax
  8031f4:	01 d0                	add    %edx,%eax
  8031f6:	c1 e0 03             	shl    $0x3,%eax
  8031f9:	01 c8                	add    %ecx,%eax
  8031fb:	8a 40 04             	mov    0x4(%eax),%al
  8031fe:	84 c0                	test   %al,%al
  803200:	75 46                	jne    803248 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803202:	a1 20 40 80 00       	mov    0x804020,%eax
  803207:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80320d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803210:	89 d0                	mov    %edx,%eax
  803212:	01 c0                	add    %eax,%eax
  803214:	01 d0                	add    %edx,%eax
  803216:	c1 e0 03             	shl    $0x3,%eax
  803219:	01 c8                	add    %ecx,%eax
  80321b:	8b 00                	mov    (%eax),%eax
  80321d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  803220:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803223:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803228:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80322a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80322d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  803234:	8b 45 08             	mov    0x8(%ebp),%eax
  803237:	01 c8                	add    %ecx,%eax
  803239:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80323b:	39 c2                	cmp    %eax,%edx
  80323d:	75 09                	jne    803248 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80323f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  803246:	eb 15                	jmp    80325d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803248:	ff 45 e8             	incl   -0x18(%ebp)
  80324b:	a1 20 40 80 00       	mov    0x804020,%eax
  803250:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  803256:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803259:	39 c2                	cmp    %eax,%edx
  80325b:	77 85                	ja     8031e2 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80325d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803261:	75 14                	jne    803277 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  803263:	83 ec 04             	sub    $0x4,%esp
  803266:	68 30 3e 80 00       	push   $0x803e30
  80326b:	6a 3a                	push   $0x3a
  80326d:	68 24 3e 80 00       	push   $0x803e24
  803272:	e8 88 fe ff ff       	call   8030ff <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  803277:	ff 45 f0             	incl   -0x10(%ebp)
  80327a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80327d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803280:	0f 8c 2f ff ff ff    	jl     8031b5 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  803286:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80328d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  803294:	eb 26                	jmp    8032bc <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  803296:	a1 20 40 80 00       	mov    0x804020,%eax
  80329b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8032a1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8032a4:	89 d0                	mov    %edx,%eax
  8032a6:	01 c0                	add    %eax,%eax
  8032a8:	01 d0                	add    %edx,%eax
  8032aa:	c1 e0 03             	shl    $0x3,%eax
  8032ad:	01 c8                	add    %ecx,%eax
  8032af:	8a 40 04             	mov    0x4(%eax),%al
  8032b2:	3c 01                	cmp    $0x1,%al
  8032b4:	75 03                	jne    8032b9 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8032b6:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8032b9:	ff 45 e0             	incl   -0x20(%ebp)
  8032bc:	a1 20 40 80 00       	mov    0x804020,%eax
  8032c1:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8032c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032ca:	39 c2                	cmp    %eax,%edx
  8032cc:	77 c8                	ja     803296 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8032ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032d1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8032d4:	74 14                	je     8032ea <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8032d6:	83 ec 04             	sub    $0x4,%esp
  8032d9:	68 84 3e 80 00       	push   $0x803e84
  8032de:	6a 44                	push   $0x44
  8032e0:	68 24 3e 80 00       	push   $0x803e24
  8032e5:	e8 15 fe ff ff       	call   8030ff <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8032ea:	90                   	nop
  8032eb:	c9                   	leave  
  8032ec:	c3                   	ret    
  8032ed:	66 90                	xchg   %ax,%ax
  8032ef:	90                   	nop

008032f0 <__udivdi3>:
  8032f0:	55                   	push   %ebp
  8032f1:	57                   	push   %edi
  8032f2:	56                   	push   %esi
  8032f3:	53                   	push   %ebx
  8032f4:	83 ec 1c             	sub    $0x1c,%esp
  8032f7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8032fb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8032ff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803303:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803307:	89 ca                	mov    %ecx,%edx
  803309:	89 f8                	mov    %edi,%eax
  80330b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80330f:	85 f6                	test   %esi,%esi
  803311:	75 2d                	jne    803340 <__udivdi3+0x50>
  803313:	39 cf                	cmp    %ecx,%edi
  803315:	77 65                	ja     80337c <__udivdi3+0x8c>
  803317:	89 fd                	mov    %edi,%ebp
  803319:	85 ff                	test   %edi,%edi
  80331b:	75 0b                	jne    803328 <__udivdi3+0x38>
  80331d:	b8 01 00 00 00       	mov    $0x1,%eax
  803322:	31 d2                	xor    %edx,%edx
  803324:	f7 f7                	div    %edi
  803326:	89 c5                	mov    %eax,%ebp
  803328:	31 d2                	xor    %edx,%edx
  80332a:	89 c8                	mov    %ecx,%eax
  80332c:	f7 f5                	div    %ebp
  80332e:	89 c1                	mov    %eax,%ecx
  803330:	89 d8                	mov    %ebx,%eax
  803332:	f7 f5                	div    %ebp
  803334:	89 cf                	mov    %ecx,%edi
  803336:	89 fa                	mov    %edi,%edx
  803338:	83 c4 1c             	add    $0x1c,%esp
  80333b:	5b                   	pop    %ebx
  80333c:	5e                   	pop    %esi
  80333d:	5f                   	pop    %edi
  80333e:	5d                   	pop    %ebp
  80333f:	c3                   	ret    
  803340:	39 ce                	cmp    %ecx,%esi
  803342:	77 28                	ja     80336c <__udivdi3+0x7c>
  803344:	0f bd fe             	bsr    %esi,%edi
  803347:	83 f7 1f             	xor    $0x1f,%edi
  80334a:	75 40                	jne    80338c <__udivdi3+0x9c>
  80334c:	39 ce                	cmp    %ecx,%esi
  80334e:	72 0a                	jb     80335a <__udivdi3+0x6a>
  803350:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803354:	0f 87 9e 00 00 00    	ja     8033f8 <__udivdi3+0x108>
  80335a:	b8 01 00 00 00       	mov    $0x1,%eax
  80335f:	89 fa                	mov    %edi,%edx
  803361:	83 c4 1c             	add    $0x1c,%esp
  803364:	5b                   	pop    %ebx
  803365:	5e                   	pop    %esi
  803366:	5f                   	pop    %edi
  803367:	5d                   	pop    %ebp
  803368:	c3                   	ret    
  803369:	8d 76 00             	lea    0x0(%esi),%esi
  80336c:	31 ff                	xor    %edi,%edi
  80336e:	31 c0                	xor    %eax,%eax
  803370:	89 fa                	mov    %edi,%edx
  803372:	83 c4 1c             	add    $0x1c,%esp
  803375:	5b                   	pop    %ebx
  803376:	5e                   	pop    %esi
  803377:	5f                   	pop    %edi
  803378:	5d                   	pop    %ebp
  803379:	c3                   	ret    
  80337a:	66 90                	xchg   %ax,%ax
  80337c:	89 d8                	mov    %ebx,%eax
  80337e:	f7 f7                	div    %edi
  803380:	31 ff                	xor    %edi,%edi
  803382:	89 fa                	mov    %edi,%edx
  803384:	83 c4 1c             	add    $0x1c,%esp
  803387:	5b                   	pop    %ebx
  803388:	5e                   	pop    %esi
  803389:	5f                   	pop    %edi
  80338a:	5d                   	pop    %ebp
  80338b:	c3                   	ret    
  80338c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803391:	89 eb                	mov    %ebp,%ebx
  803393:	29 fb                	sub    %edi,%ebx
  803395:	89 f9                	mov    %edi,%ecx
  803397:	d3 e6                	shl    %cl,%esi
  803399:	89 c5                	mov    %eax,%ebp
  80339b:	88 d9                	mov    %bl,%cl
  80339d:	d3 ed                	shr    %cl,%ebp
  80339f:	89 e9                	mov    %ebp,%ecx
  8033a1:	09 f1                	or     %esi,%ecx
  8033a3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8033a7:	89 f9                	mov    %edi,%ecx
  8033a9:	d3 e0                	shl    %cl,%eax
  8033ab:	89 c5                	mov    %eax,%ebp
  8033ad:	89 d6                	mov    %edx,%esi
  8033af:	88 d9                	mov    %bl,%cl
  8033b1:	d3 ee                	shr    %cl,%esi
  8033b3:	89 f9                	mov    %edi,%ecx
  8033b5:	d3 e2                	shl    %cl,%edx
  8033b7:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033bb:	88 d9                	mov    %bl,%cl
  8033bd:	d3 e8                	shr    %cl,%eax
  8033bf:	09 c2                	or     %eax,%edx
  8033c1:	89 d0                	mov    %edx,%eax
  8033c3:	89 f2                	mov    %esi,%edx
  8033c5:	f7 74 24 0c          	divl   0xc(%esp)
  8033c9:	89 d6                	mov    %edx,%esi
  8033cb:	89 c3                	mov    %eax,%ebx
  8033cd:	f7 e5                	mul    %ebp
  8033cf:	39 d6                	cmp    %edx,%esi
  8033d1:	72 19                	jb     8033ec <__udivdi3+0xfc>
  8033d3:	74 0b                	je     8033e0 <__udivdi3+0xf0>
  8033d5:	89 d8                	mov    %ebx,%eax
  8033d7:	31 ff                	xor    %edi,%edi
  8033d9:	e9 58 ff ff ff       	jmp    803336 <__udivdi3+0x46>
  8033de:	66 90                	xchg   %ax,%ax
  8033e0:	8b 54 24 08          	mov    0x8(%esp),%edx
  8033e4:	89 f9                	mov    %edi,%ecx
  8033e6:	d3 e2                	shl    %cl,%edx
  8033e8:	39 c2                	cmp    %eax,%edx
  8033ea:	73 e9                	jae    8033d5 <__udivdi3+0xe5>
  8033ec:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8033ef:	31 ff                	xor    %edi,%edi
  8033f1:	e9 40 ff ff ff       	jmp    803336 <__udivdi3+0x46>
  8033f6:	66 90                	xchg   %ax,%ax
  8033f8:	31 c0                	xor    %eax,%eax
  8033fa:	e9 37 ff ff ff       	jmp    803336 <__udivdi3+0x46>
  8033ff:	90                   	nop

00803400 <__umoddi3>:
  803400:	55                   	push   %ebp
  803401:	57                   	push   %edi
  803402:	56                   	push   %esi
  803403:	53                   	push   %ebx
  803404:	83 ec 1c             	sub    $0x1c,%esp
  803407:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80340b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80340f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803413:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803417:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80341b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80341f:	89 f3                	mov    %esi,%ebx
  803421:	89 fa                	mov    %edi,%edx
  803423:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803427:	89 34 24             	mov    %esi,(%esp)
  80342a:	85 c0                	test   %eax,%eax
  80342c:	75 1a                	jne    803448 <__umoddi3+0x48>
  80342e:	39 f7                	cmp    %esi,%edi
  803430:	0f 86 a2 00 00 00    	jbe    8034d8 <__umoddi3+0xd8>
  803436:	89 c8                	mov    %ecx,%eax
  803438:	89 f2                	mov    %esi,%edx
  80343a:	f7 f7                	div    %edi
  80343c:	89 d0                	mov    %edx,%eax
  80343e:	31 d2                	xor    %edx,%edx
  803440:	83 c4 1c             	add    $0x1c,%esp
  803443:	5b                   	pop    %ebx
  803444:	5e                   	pop    %esi
  803445:	5f                   	pop    %edi
  803446:	5d                   	pop    %ebp
  803447:	c3                   	ret    
  803448:	39 f0                	cmp    %esi,%eax
  80344a:	0f 87 ac 00 00 00    	ja     8034fc <__umoddi3+0xfc>
  803450:	0f bd e8             	bsr    %eax,%ebp
  803453:	83 f5 1f             	xor    $0x1f,%ebp
  803456:	0f 84 ac 00 00 00    	je     803508 <__umoddi3+0x108>
  80345c:	bf 20 00 00 00       	mov    $0x20,%edi
  803461:	29 ef                	sub    %ebp,%edi
  803463:	89 fe                	mov    %edi,%esi
  803465:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803469:	89 e9                	mov    %ebp,%ecx
  80346b:	d3 e0                	shl    %cl,%eax
  80346d:	89 d7                	mov    %edx,%edi
  80346f:	89 f1                	mov    %esi,%ecx
  803471:	d3 ef                	shr    %cl,%edi
  803473:	09 c7                	or     %eax,%edi
  803475:	89 e9                	mov    %ebp,%ecx
  803477:	d3 e2                	shl    %cl,%edx
  803479:	89 14 24             	mov    %edx,(%esp)
  80347c:	89 d8                	mov    %ebx,%eax
  80347e:	d3 e0                	shl    %cl,%eax
  803480:	89 c2                	mov    %eax,%edx
  803482:	8b 44 24 08          	mov    0x8(%esp),%eax
  803486:	d3 e0                	shl    %cl,%eax
  803488:	89 44 24 04          	mov    %eax,0x4(%esp)
  80348c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803490:	89 f1                	mov    %esi,%ecx
  803492:	d3 e8                	shr    %cl,%eax
  803494:	09 d0                	or     %edx,%eax
  803496:	d3 eb                	shr    %cl,%ebx
  803498:	89 da                	mov    %ebx,%edx
  80349a:	f7 f7                	div    %edi
  80349c:	89 d3                	mov    %edx,%ebx
  80349e:	f7 24 24             	mull   (%esp)
  8034a1:	89 c6                	mov    %eax,%esi
  8034a3:	89 d1                	mov    %edx,%ecx
  8034a5:	39 d3                	cmp    %edx,%ebx
  8034a7:	0f 82 87 00 00 00    	jb     803534 <__umoddi3+0x134>
  8034ad:	0f 84 91 00 00 00    	je     803544 <__umoddi3+0x144>
  8034b3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8034b7:	29 f2                	sub    %esi,%edx
  8034b9:	19 cb                	sbb    %ecx,%ebx
  8034bb:	89 d8                	mov    %ebx,%eax
  8034bd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8034c1:	d3 e0                	shl    %cl,%eax
  8034c3:	89 e9                	mov    %ebp,%ecx
  8034c5:	d3 ea                	shr    %cl,%edx
  8034c7:	09 d0                	or     %edx,%eax
  8034c9:	89 e9                	mov    %ebp,%ecx
  8034cb:	d3 eb                	shr    %cl,%ebx
  8034cd:	89 da                	mov    %ebx,%edx
  8034cf:	83 c4 1c             	add    $0x1c,%esp
  8034d2:	5b                   	pop    %ebx
  8034d3:	5e                   	pop    %esi
  8034d4:	5f                   	pop    %edi
  8034d5:	5d                   	pop    %ebp
  8034d6:	c3                   	ret    
  8034d7:	90                   	nop
  8034d8:	89 fd                	mov    %edi,%ebp
  8034da:	85 ff                	test   %edi,%edi
  8034dc:	75 0b                	jne    8034e9 <__umoddi3+0xe9>
  8034de:	b8 01 00 00 00       	mov    $0x1,%eax
  8034e3:	31 d2                	xor    %edx,%edx
  8034e5:	f7 f7                	div    %edi
  8034e7:	89 c5                	mov    %eax,%ebp
  8034e9:	89 f0                	mov    %esi,%eax
  8034eb:	31 d2                	xor    %edx,%edx
  8034ed:	f7 f5                	div    %ebp
  8034ef:	89 c8                	mov    %ecx,%eax
  8034f1:	f7 f5                	div    %ebp
  8034f3:	89 d0                	mov    %edx,%eax
  8034f5:	e9 44 ff ff ff       	jmp    80343e <__umoddi3+0x3e>
  8034fa:	66 90                	xchg   %ax,%ax
  8034fc:	89 c8                	mov    %ecx,%eax
  8034fe:	89 f2                	mov    %esi,%edx
  803500:	83 c4 1c             	add    $0x1c,%esp
  803503:	5b                   	pop    %ebx
  803504:	5e                   	pop    %esi
  803505:	5f                   	pop    %edi
  803506:	5d                   	pop    %ebp
  803507:	c3                   	ret    
  803508:	3b 04 24             	cmp    (%esp),%eax
  80350b:	72 06                	jb     803513 <__umoddi3+0x113>
  80350d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803511:	77 0f                	ja     803522 <__umoddi3+0x122>
  803513:	89 f2                	mov    %esi,%edx
  803515:	29 f9                	sub    %edi,%ecx
  803517:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80351b:	89 14 24             	mov    %edx,(%esp)
  80351e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803522:	8b 44 24 04          	mov    0x4(%esp),%eax
  803526:	8b 14 24             	mov    (%esp),%edx
  803529:	83 c4 1c             	add    $0x1c,%esp
  80352c:	5b                   	pop    %ebx
  80352d:	5e                   	pop    %esi
  80352e:	5f                   	pop    %edi
  80352f:	5d                   	pop    %ebp
  803530:	c3                   	ret    
  803531:	8d 76 00             	lea    0x0(%esi),%esi
  803534:	2b 04 24             	sub    (%esp),%eax
  803537:	19 fa                	sbb    %edi,%edx
  803539:	89 d1                	mov    %edx,%ecx
  80353b:	89 c6                	mov    %eax,%esi
  80353d:	e9 71 ff ff ff       	jmp    8034b3 <__umoddi3+0xb3>
  803542:	66 90                	xchg   %ax,%ax
  803544:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803548:	72 ea                	jb     803534 <__umoddi3+0x134>
  80354a:	89 d9                	mov    %ebx,%ecx
  80354c:	e9 62 ff ff ff       	jmp    8034b3 <__umoddi3+0xb3>
