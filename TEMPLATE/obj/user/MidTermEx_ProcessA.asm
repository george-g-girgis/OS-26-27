
obj/user/MidTermEx_ProcessA:     file format elf32-i386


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
  800031:	e8 6d 02 00 00       	call   8002a3 <libmain>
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
  800048:	e8 f4 23 00 00       	call   802441 <sys_getparentenvid>
  80004d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int delay;

	/*[1] GET SHARED VARIABLE, SEMAPHORE SEL, check-finishing counter*/
	int *X = sget(parentenvID, "X") ;
  800050:	83 ec 08             	sub    $0x8,%esp
  800053:	68 60 35 80 00       	push   $0x803560
  800058:	ff 75 ec             	pushl  -0x14(%ebp)
  80005b:	e8 fd 1b 00 00       	call   801c5d <sget>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int *protType = sget(parentenvID, "protType") ;
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	68 62 35 80 00       	push   $0x803562
  80006e:	ff 75 ec             	pushl  -0x14(%ebp)
  800071:	e8 e7 1b 00 00       	call   801c5d <sget>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int *finishedCount = sget(parentenvID, "finishedCount") ;
  80007c:	83 ec 08             	sub    $0x8,%esp
  80007f:	68 6b 35 80 00       	push   $0x80356b
  800084:	ff 75 ec             	pushl  -0x14(%ebp)
  800087:	e8 d1 1b 00 00       	call   801c5d <sget>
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
  8000ab:	e8 7d 2e 00 00       	call   802f2d <get_semaphore>
  8000b0:	83 c4 0c             	add    $0xc,%esp
		finished = get_semaphore(parentenvID, "finished");
  8000b3:	8d 45 b8             	lea    -0x48(%ebp),%eax
  8000b6:	83 ec 04             	sub    $0x4,%esp
  8000b9:	68 7b 35 80 00       	push   $0x80357b
  8000be:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c1:	50                   	push   %eax
  8000c2:	e8 66 2e 00 00       	call   802f2d <get_semaphore>
  8000c7:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = get_semaphore(parentenvID, "finishedCountMutex");
  8000ca:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8000cd:	83 ec 04             	sub    $0x4,%esp
  8000d0:	68 84 35 80 00       	push   $0x803584
  8000d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d8:	50                   	push   %eax
  8000d9:	e8 4f 2e 00 00       	call   802f2d <get_semaphore>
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
  8000f8:	e8 60 1b 00 00       	call   801c5d <sget>
  8000fd:	83 c4 10             	add    $0x10,%esp
  800100:	89 45 f4             	mov    %eax,-0xc(%ebp)
		sfinishedCountMutex = sget(parentenvID, "finishedCountMutex");
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	68 84 35 80 00       	push   $0x803584
  80010b:	ff 75 ec             	pushl  -0x14(%ebp)
  80010e:	e8 4a 1b 00 00       	call   801c5d <sget>
  800113:	83 c4 10             	add    $0x10,%esp
  800116:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800119:	0f 31                	rdtsc  
  80011b:	89 45 ac             	mov    %eax,-0x54(%ebp)
  80011e:	89 55 b0             	mov    %edx,-0x50(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800121:	8b 45 ac             	mov    -0x54(%ebp),%eax
  800124:	8b 55 b0             	mov    -0x50(%ebp),%edx
  800127:	89 45 c0             	mov    %eax,-0x40(%ebp)
  80012a:	89 55 c4             	mov    %edx,-0x3c(%ebp)
	}

	/*[2] DO THE JOB*/
	int Y ;
	//random delay
	delay = RAND(2000, 10000);
  80012d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  800130:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  800135:	ba 00 00 00 00       	mov    $0x0,%edx
  80013a:	f7 f1                	div    %ecx
  80013c:	89 d0                	mov    %edx,%eax
  80013e:	05 d0 07 00 00       	add    $0x7d0,%eax
  800143:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  800146:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800149:	83 ec 0c             	sub    $0xc,%esp
  80014c:	50                   	push   %eax
  80014d:	e8 34 2e 00 00       	call   802f86 <env_sleep>
  800152:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	Y = (*X) * 2 ;
  800155:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800158:	8b 00                	mov    (%eax),%eax
  80015a:	01 c0                	add    %eax,%eax
  80015c:	89 45 d8             	mov    %eax,-0x28(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  80015f:	0f 31                	rdtsc  
  800161:	89 45 a4             	mov    %eax,-0x5c(%ebp)
  800164:	89 55 a8             	mov    %edx,-0x58(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800167:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  80016a:	8b 55 a8             	mov    -0x58(%ebp),%edx
  80016d:	89 45 c8             	mov    %eax,-0x38(%ebp)
  800170:	89 55 cc             	mov    %edx,-0x34(%ebp)

	//random delay
	delay = RAND(2000, 10000);
  800173:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800176:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  80017b:	ba 00 00 00 00       	mov    $0x0,%edx
  800180:	f7 f1                	div    %ecx
  800182:	89 d0                	mov    %edx,%eax
  800184:	05 d0 07 00 00       	add    $0x7d0,%eax
  800189:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  80018c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80018f:	83 ec 0c             	sub    $0xc,%esp
  800192:	50                   	push   %eax
  800193:	e8 ee 2d 00 00       	call   802f86 <env_sleep>
  800198:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	(*X) = Y ;
  80019b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80019e:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8001a1:	89 10                	mov    %edx,(%eax)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8001a3:	0f 31                	rdtsc  
  8001a5:	89 45 9c             	mov    %eax,-0x64(%ebp)
  8001a8:	89 55 a0             	mov    %edx,-0x60(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8001ab:	8b 45 9c             	mov    -0x64(%ebp),%eax
  8001ae:	8b 55 a0             	mov    -0x60(%ebp),%edx
  8001b1:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8001b4:	89 55 d4             	mov    %edx,-0x2c(%ebp)

	//random delay
	delay = RAND(2000, 10000);
  8001b7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8001ba:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  8001bf:	ba 00 00 00 00       	mov    $0x0,%edx
  8001c4:	f7 f1                	div    %ecx
  8001c6:	89 d0                	mov    %edx,%eax
  8001c8:	05 d0 07 00 00       	add    $0x7d0,%eax
  8001cd:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  8001d0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8001d3:	83 ec 0c             	sub    $0xc,%esp
  8001d6:	50                   	push   %eax
  8001d7:	e8 aa 2d 00 00       	call   802f86 <env_sleep>
  8001dc:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	if (*protType == 1)
  8001df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001e2:	8b 00                	mov    (%eax),%eax
  8001e4:	83 f8 01             	cmp    $0x1,%eax
  8001e7:	75 10                	jne    8001f9 <_main+0x1c1>
	{
		signal_semaphore(T);
  8001e9:	83 ec 0c             	sub    $0xc,%esp
  8001ec:	ff 75 bc             	pushl  -0x44(%ebp)
  8001ef:	e8 6d 2d 00 00       	call   802f61 <signal_semaphore>
  8001f4:	83 c4 10             	add    $0x10,%esp
  8001f7:	eb 18                	jmp    800211 <_main+0x1d9>
	}
	else if (*protType == 2)
  8001f9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001fc:	8b 00                	mov    (%eax),%eax
  8001fe:	83 f8 02             	cmp    $0x2,%eax
  800201:	75 0e                	jne    800211 <_main+0x1d9>
	{
		release_uspinlock(sT);
  800203:	83 ec 0c             	sub    $0xc,%esp
  800206:	ff 75 f4             	pushl  -0xc(%ebp)
  800209:	e8 b7 2e 00 00       	call   8030c5 <release_uspinlock>
  80020e:	83 c4 10             	add    $0x10,%esp
	}
	/*[3] DECLARE FINISHING*/
	if (*protType == 1)
  800211:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800214:	8b 00                	mov    (%eax),%eax
  800216:	83 f8 01             	cmp    $0x1,%eax
  800219:	75 39                	jne    800254 <_main+0x21c>
	{
		signal_semaphore(finished);
  80021b:	83 ec 0c             	sub    $0xc,%esp
  80021e:	ff 75 b8             	pushl  -0x48(%ebp)
  800221:	e8 3b 2d 00 00       	call   802f61 <signal_semaphore>
  800226:	83 c4 10             	add    $0x10,%esp

		wait_semaphore(finishedCountMutex);
  800229:	83 ec 0c             	sub    $0xc,%esp
  80022c:	ff 75 b4             	pushl  -0x4c(%ebp)
  80022f:	e8 13 2d 00 00       	call   802f47 <wait_semaphore>
  800234:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
  800237:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80023a:	8b 00                	mov    (%eax),%eax
  80023c:	8d 50 01             	lea    0x1(%eax),%edx
  80023f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800242:	89 10                	mov    %edx,(%eax)
		}
		signal_semaphore(finishedCountMutex);
  800244:	83 ec 0c             	sub    $0xc,%esp
  800247:	ff 75 b4             	pushl  -0x4c(%ebp)
  80024a:	e8 12 2d 00 00       	call   802f61 <signal_semaphore>
  80024f:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
	}


}
  800252:	eb 4c                	jmp    8002a0 <_main+0x268>
		{
			(*finishedCount)++ ;
		}
		signal_semaphore(finishedCountMutex);
	}
	else if (*protType == 2)
  800254:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800257:	8b 00                	mov    (%eax),%eax
  800259:	83 f8 02             	cmp    $0x2,%eax
  80025c:	75 2b                	jne    800289 <_main+0x251>
	{
		acquire_uspinlock(sfinishedCountMutex);
  80025e:	83 ec 0c             	sub    $0xc,%esp
  800261:	ff 75 f0             	pushl  -0x10(%ebp)
  800264:	e8 2a 2e 00 00       	call   803093 <acquire_uspinlock>
  800269:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
  80026c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80026f:	8b 00                	mov    (%eax),%eax
  800271:	8d 50 01             	lea    0x1(%eax),%edx
  800274:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800277:	89 10                	mov    %edx,(%eax)
		}
		release_uspinlock(sfinishedCountMutex);
  800279:	83 ec 0c             	sub    $0xc,%esp
  80027c:	ff 75 f0             	pushl  -0x10(%ebp)
  80027f:	e8 41 2e 00 00       	call   8030c5 <release_uspinlock>
  800284:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
	}


}
  800287:	eb 17                	jmp    8002a0 <_main+0x268>
		}
		release_uspinlock(sfinishedCountMutex);
	}
	else
	{
		sys_lock_cons();
  800289:	e8 22 1f 00 00       	call   8021b0 <sys_lock_cons>
		{
			(*finishedCount)++ ;
  80028e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800291:	8b 00                	mov    (%eax),%eax
  800293:	8d 50 01             	lea    0x1(%eax),%edx
  800296:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800299:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  80029b:	e8 2a 1f 00 00       	call   8021ca <sys_unlock_cons>
	}


}
  8002a0:	90                   	nop
  8002a1:	c9                   	leave  
  8002a2:	c3                   	ret    

008002a3 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002a3:	55                   	push   %ebp
  8002a4:	89 e5                	mov    %esp,%ebp
  8002a6:	57                   	push   %edi
  8002a7:	56                   	push   %esi
  8002a8:	53                   	push   %ebx
  8002a9:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002af:	e8 74 21 00 00       	call   802428 <sys_getenvindex>
  8002b4:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002b7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002ba:	89 d0                	mov    %edx,%eax
  8002bc:	c1 e0 03             	shl    $0x3,%eax
  8002bf:	01 d0                	add    %edx,%eax
  8002c1:	c1 e0 05             	shl    $0x5,%eax
  8002c4:	01 d0                	add    %edx,%eax
  8002c6:	c1 e0 04             	shl    $0x4,%eax
  8002c9:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002ce:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d8:	8a 40 10             	mov    0x10(%eax),%al
  8002db:	84 c0                	test   %al,%al
  8002dd:	74 0d                	je     8002ec <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002df:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e4:	83 c0 10             	add    $0x10,%eax
  8002e7:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002ec:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002f0:	7e 0a                	jle    8002fc <libmain+0x59>
		binaryname = argv[0];
  8002f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f5:	8b 00                	mov    (%eax),%eax
  8002f7:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8002fc:	83 ec 08             	sub    $0x8,%esp
  8002ff:	ff 75 0c             	pushl  0xc(%ebp)
  800302:	ff 75 08             	pushl  0x8(%ebp)
  800305:	e8 2e fd ff ff       	call   800038 <_main>
  80030a:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80030d:	a1 00 40 80 00       	mov    0x804000,%eax
  800312:	85 c0                	test   %eax,%eax
  800314:	0f 84 d3 01 00 00    	je     8004ed <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80031a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800320:	bb 13 37 80 00       	mov    $0x803713,%ebx
  800325:	ba 0e 00 00 00       	mov    $0xe,%edx
  80032a:	89 c7                	mov    %eax,%edi
  80032c:	89 de                	mov    %ebx,%esi
  80032e:	89 d1                	mov    %edx,%ecx
  800330:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800332:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800338:	b9 56 00 00 00       	mov    $0x56,%ecx
  80033d:	b0 00                	mov    $0x0,%al
  80033f:	89 d7                	mov    %edx,%edi
  800341:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800343:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80034a:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80034d:	83 ec 08             	sub    $0x8,%esp
  800350:	50                   	push   %eax
  800351:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800357:	50                   	push   %eax
  800358:	e8 cb 22 00 00       	call   802628 <sys_utilities>
  80035d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800360:	e8 4b 1e 00 00       	call   8021b0 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800365:	83 ec 0c             	sub    $0xc,%esp
  800368:	68 b0 35 80 00       	push   $0x8035b0
  80036d:	e8 8d 02 00 00       	call   8005ff <cprintf>
  800372:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800375:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800378:	85 c0                	test   %eax,%eax
  80037a:	74 58                	je     8003d4 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037c:	e8 c5 22 00 00       	call   802646 <sys_get_optimal_num_faults>
  800381:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800384:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80038a:	bb 77 37 80 00       	mov    $0x803777,%ebx
  80038f:	ba 11 00 00 00       	mov    $0x11,%edx
  800394:	89 c7                	mov    %eax,%edi
  800396:	89 de                	mov    %ebx,%esi
  800398:	89 d1                	mov    %edx,%ecx
  80039a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80039c:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80039f:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003a4:	b0 00                	mov    $0x0,%al
  8003a6:	89 d7                	mov    %edx,%edi
  8003a8:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003aa:	83 ec 08             	sub    $0x8,%esp
  8003ad:	ff 75 dc             	pushl  -0x24(%ebp)
  8003b0:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003b6:	50                   	push   %eax
  8003b7:	e8 6c 22 00 00       	call   802628 <sys_utilities>
  8003bc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003bf:	83 ec 08             	sub    $0x8,%esp
  8003c2:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c5:	68 d8 35 80 00       	push   $0x8035d8
  8003ca:	e8 30 02 00 00       	call   8005ff <cprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
  8003d2:	eb 59                	jmp    80042d <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003d4:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d9:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8003df:	a1 20 40 80 00       	mov    0x804020,%eax
  8003e4:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8003ea:	83 ec 04             	sub    $0x4,%esp
  8003ed:	52                   	push   %edx
  8003ee:	50                   	push   %eax
  8003ef:	68 fc 35 80 00       	push   $0x8035fc
  8003f4:	e8 06 02 00 00       	call   8005ff <cprintf>
  8003f9:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003fc:	a1 20 40 80 00       	mov    0x804020,%eax
  800401:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800407:	a1 20 40 80 00       	mov    0x804020,%eax
  80040c:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800412:	a1 20 40 80 00       	mov    0x804020,%eax
  800417:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80041d:	51                   	push   %ecx
  80041e:	52                   	push   %edx
  80041f:	50                   	push   %eax
  800420:	68 28 36 80 00       	push   $0x803628
  800425:	e8 d5 01 00 00       	call   8005ff <cprintf>
  80042a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80042d:	a1 20 40 80 00       	mov    0x804020,%eax
  800432:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800438:	83 ec 08             	sub    $0x8,%esp
  80043b:	50                   	push   %eax
  80043c:	68 85 36 80 00       	push   $0x803685
  800441:	e8 b9 01 00 00       	call   8005ff <cprintf>
  800446:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800449:	83 ec 0c             	sub    $0xc,%esp
  80044c:	68 9e 36 80 00       	push   $0x80369e
  800451:	e8 a9 01 00 00       	call   8005ff <cprintf>
  800456:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800459:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800460:	eb 28                	jmp    80048a <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800462:	a1 20 40 80 00       	mov    0x804020,%eax
  800467:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80046a:	81 c2 74 04 00 00    	add    $0x474,%edx
  800470:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800473:	83 ec 04             	sub    $0x4,%esp
  800476:	50                   	push   %eax
  800477:	ff 75 e4             	pushl  -0x1c(%ebp)
  80047a:	68 ba 36 80 00       	push   $0x8036ba
  80047f:	e8 7b 01 00 00       	call   8005ff <cprintf>
  800484:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800487:	ff 45 e4             	incl   -0x1c(%ebp)
  80048a:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80048e:	7e d2                	jle    800462 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800490:	83 ec 0c             	sub    $0xc,%esp
  800493:	68 c9 36 80 00       	push   $0x8036c9
  800498:	e8 62 01 00 00       	call   8005ff <cprintf>
  80049d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004a0:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a5:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	50                   	push   %eax
  8004af:	68 d0 36 80 00       	push   $0x8036d0
  8004b4:	e8 46 01 00 00       	call   8005ff <cprintf>
  8004b9:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004bc:	a1 20 40 80 00       	mov    0x804020,%eax
  8004c1:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004c7:	83 ec 08             	sub    $0x8,%esp
  8004ca:	50                   	push   %eax
  8004cb:	68 f0 36 80 00       	push   $0x8036f0
  8004d0:	e8 2a 01 00 00       	call   8005ff <cprintf>
  8004d5:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004d8:	83 ec 0c             	sub    $0xc,%esp
  8004db:	68 b0 35 80 00       	push   $0x8035b0
  8004e0:	e8 1a 01 00 00       	call   8005ff <cprintf>
  8004e5:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e8:	e8 dd 1c 00 00       	call   8021ca <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004ed:	e8 1f 00 00 00       	call   800511 <exit>
}
  8004f2:	90                   	nop
  8004f3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004f6:	5b                   	pop    %ebx
  8004f7:	5e                   	pop    %esi
  8004f8:	5f                   	pop    %edi
  8004f9:	5d                   	pop    %ebp
  8004fa:	c3                   	ret    

008004fb <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004fb:	55                   	push   %ebp
  8004fc:	89 e5                	mov    %esp,%ebp
  8004fe:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800501:	83 ec 0c             	sub    $0xc,%esp
  800504:	6a 00                	push   $0x0
  800506:	e8 e9 1e 00 00       	call   8023f4 <sys_destroy_env>
  80050b:	83 c4 10             	add    $0x10,%esp
}
  80050e:	90                   	nop
  80050f:	c9                   	leave  
  800510:	c3                   	ret    

00800511 <exit>:

void
exit(void)
{
  800511:	55                   	push   %ebp
  800512:	89 e5                	mov    %esp,%ebp
  800514:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800517:	e8 3e 1f 00 00       	call   80245a <sys_exit_env>
}
  80051c:	90                   	nop
  80051d:	c9                   	leave  
  80051e:	c3                   	ret    

0080051f <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80051f:	55                   	push   %ebp
  800520:	89 e5                	mov    %esp,%ebp
  800522:	53                   	push   %ebx
  800523:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800526:	8b 45 0c             	mov    0xc(%ebp),%eax
  800529:	8b 00                	mov    (%eax),%eax
  80052b:	8d 48 01             	lea    0x1(%eax),%ecx
  80052e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800531:	89 0a                	mov    %ecx,(%edx)
  800533:	8b 55 08             	mov    0x8(%ebp),%edx
  800536:	88 d1                	mov    %dl,%cl
  800538:	8b 55 0c             	mov    0xc(%ebp),%edx
  80053b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80053f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800542:	8b 00                	mov    (%eax),%eax
  800544:	3d ff 00 00 00       	cmp    $0xff,%eax
  800549:	75 30                	jne    80057b <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80054b:	8b 15 28 41 90 00    	mov    0x904128,%edx
  800551:	a0 40 40 90 00       	mov    0x904040,%al
  800556:	0f b6 c0             	movzbl %al,%eax
  800559:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80055c:	8b 09                	mov    (%ecx),%ecx
  80055e:	89 cb                	mov    %ecx,%ebx
  800560:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800563:	83 c1 08             	add    $0x8,%ecx
  800566:	52                   	push   %edx
  800567:	50                   	push   %eax
  800568:	53                   	push   %ebx
  800569:	51                   	push   %ecx
  80056a:	e8 fd 1b 00 00       	call   80216c <sys_cputs>
  80056f:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800572:	8b 45 0c             	mov    0xc(%ebp),%eax
  800575:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80057b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057e:	8b 40 04             	mov    0x4(%eax),%eax
  800581:	8d 50 01             	lea    0x1(%eax),%edx
  800584:	8b 45 0c             	mov    0xc(%ebp),%eax
  800587:	89 50 04             	mov    %edx,0x4(%eax)
}
  80058a:	90                   	nop
  80058b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80058e:	c9                   	leave  
  80058f:	c3                   	ret    

00800590 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800590:	55                   	push   %ebp
  800591:	89 e5                	mov    %esp,%ebp
  800593:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800599:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005a0:	00 00 00 
	b.cnt = 0;
  8005a3:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005aa:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005ad:	ff 75 0c             	pushl  0xc(%ebp)
  8005b0:	ff 75 08             	pushl  0x8(%ebp)
  8005b3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005b9:	50                   	push   %eax
  8005ba:	68 1f 05 80 00       	push   $0x80051f
  8005bf:	e8 5a 02 00 00       	call   80081e <vprintfmt>
  8005c4:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005c7:	8b 15 28 41 90 00    	mov    0x904128,%edx
  8005cd:	a0 40 40 90 00       	mov    0x904040,%al
  8005d2:	0f b6 c0             	movzbl %al,%eax
  8005d5:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005db:	52                   	push   %edx
  8005dc:	50                   	push   %eax
  8005dd:	51                   	push   %ecx
  8005de:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005e4:	83 c0 08             	add    $0x8,%eax
  8005e7:	50                   	push   %eax
  8005e8:	e8 7f 1b 00 00       	call   80216c <sys_cputs>
  8005ed:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005f0:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
	return b.cnt;
  8005f7:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005fd:	c9                   	leave  
  8005fe:	c3                   	ret    

008005ff <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005ff:	55                   	push   %ebp
  800600:	89 e5                	mov    %esp,%ebp
  800602:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800605:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	va_start(ap, fmt);
  80060c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80060f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800612:	8b 45 08             	mov    0x8(%ebp),%eax
  800615:	83 ec 08             	sub    $0x8,%esp
  800618:	ff 75 f4             	pushl  -0xc(%ebp)
  80061b:	50                   	push   %eax
  80061c:	e8 6f ff ff ff       	call   800590 <vcprintf>
  800621:	83 c4 10             	add    $0x10,%esp
  800624:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800627:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80062a:	c9                   	leave  
  80062b:	c3                   	ret    

0080062c <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80062c:	55                   	push   %ebp
  80062d:	89 e5                	mov    %esp,%ebp
  80062f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800632:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800639:	8b 45 08             	mov    0x8(%ebp),%eax
  80063c:	c1 e0 08             	shl    $0x8,%eax
  80063f:	a3 28 41 90 00       	mov    %eax,0x904128
	va_start(ap, fmt);
  800644:	8d 45 0c             	lea    0xc(%ebp),%eax
  800647:	83 c0 04             	add    $0x4,%eax
  80064a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80064d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800650:	83 ec 08             	sub    $0x8,%esp
  800653:	ff 75 f4             	pushl  -0xc(%ebp)
  800656:	50                   	push   %eax
  800657:	e8 34 ff ff ff       	call   800590 <vcprintf>
  80065c:	83 c4 10             	add    $0x10,%esp
  80065f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800662:	c7 05 28 41 90 00 00 	movl   $0x700,0x904128
  800669:	07 00 00 

	return cnt;
  80066c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80066f:	c9                   	leave  
  800670:	c3                   	ret    

00800671 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800671:	55                   	push   %ebp
  800672:	89 e5                	mov    %esp,%ebp
  800674:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800677:	e8 34 1b 00 00       	call   8021b0 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80067c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80067f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800682:	8b 45 08             	mov    0x8(%ebp),%eax
  800685:	83 ec 08             	sub    $0x8,%esp
  800688:	ff 75 f4             	pushl  -0xc(%ebp)
  80068b:	50                   	push   %eax
  80068c:	e8 ff fe ff ff       	call   800590 <vcprintf>
  800691:	83 c4 10             	add    $0x10,%esp
  800694:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800697:	e8 2e 1b 00 00       	call   8021ca <sys_unlock_cons>
	return cnt;
  80069c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80069f:	c9                   	leave  
  8006a0:	c3                   	ret    

008006a1 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006a1:	55                   	push   %ebp
  8006a2:	89 e5                	mov    %esp,%ebp
  8006a4:	53                   	push   %ebx
  8006a5:	83 ec 14             	sub    $0x14,%esp
  8006a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8006ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8006b1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006b4:	8b 45 18             	mov    0x18(%ebp),%eax
  8006b7:	ba 00 00 00 00       	mov    $0x0,%edx
  8006bc:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006bf:	77 55                	ja     800716 <printnum+0x75>
  8006c1:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006c4:	72 05                	jb     8006cb <printnum+0x2a>
  8006c6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006c9:	77 4b                	ja     800716 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006cb:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006ce:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006d1:	8b 45 18             	mov    0x18(%ebp),%eax
  8006d4:	ba 00 00 00 00       	mov    $0x0,%edx
  8006d9:	52                   	push   %edx
  8006da:	50                   	push   %eax
  8006db:	ff 75 f4             	pushl  -0xc(%ebp)
  8006de:	ff 75 f0             	pushl  -0x10(%ebp)
  8006e1:	e8 0a 2c 00 00       	call   8032f0 <__udivdi3>
  8006e6:	83 c4 10             	add    $0x10,%esp
  8006e9:	83 ec 04             	sub    $0x4,%esp
  8006ec:	ff 75 20             	pushl  0x20(%ebp)
  8006ef:	53                   	push   %ebx
  8006f0:	ff 75 18             	pushl  0x18(%ebp)
  8006f3:	52                   	push   %edx
  8006f4:	50                   	push   %eax
  8006f5:	ff 75 0c             	pushl  0xc(%ebp)
  8006f8:	ff 75 08             	pushl  0x8(%ebp)
  8006fb:	e8 a1 ff ff ff       	call   8006a1 <printnum>
  800700:	83 c4 20             	add    $0x20,%esp
  800703:	eb 1a                	jmp    80071f <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800705:	83 ec 08             	sub    $0x8,%esp
  800708:	ff 75 0c             	pushl  0xc(%ebp)
  80070b:	ff 75 20             	pushl  0x20(%ebp)
  80070e:	8b 45 08             	mov    0x8(%ebp),%eax
  800711:	ff d0                	call   *%eax
  800713:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800716:	ff 4d 1c             	decl   0x1c(%ebp)
  800719:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80071d:	7f e6                	jg     800705 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80071f:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800722:	bb 00 00 00 00       	mov    $0x0,%ebx
  800727:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80072a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80072d:	53                   	push   %ebx
  80072e:	51                   	push   %ecx
  80072f:	52                   	push   %edx
  800730:	50                   	push   %eax
  800731:	e8 ca 2c 00 00       	call   803400 <__umoddi3>
  800736:	83 c4 10             	add    $0x10,%esp
  800739:	05 f4 39 80 00       	add    $0x8039f4,%eax
  80073e:	8a 00                	mov    (%eax),%al
  800740:	0f be c0             	movsbl %al,%eax
  800743:	83 ec 08             	sub    $0x8,%esp
  800746:	ff 75 0c             	pushl  0xc(%ebp)
  800749:	50                   	push   %eax
  80074a:	8b 45 08             	mov    0x8(%ebp),%eax
  80074d:	ff d0                	call   *%eax
  80074f:	83 c4 10             	add    $0x10,%esp
}
  800752:	90                   	nop
  800753:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800756:	c9                   	leave  
  800757:	c3                   	ret    

00800758 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800758:	55                   	push   %ebp
  800759:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80075b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80075f:	7e 1c                	jle    80077d <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800761:	8b 45 08             	mov    0x8(%ebp),%eax
  800764:	8b 00                	mov    (%eax),%eax
  800766:	8d 50 08             	lea    0x8(%eax),%edx
  800769:	8b 45 08             	mov    0x8(%ebp),%eax
  80076c:	89 10                	mov    %edx,(%eax)
  80076e:	8b 45 08             	mov    0x8(%ebp),%eax
  800771:	8b 00                	mov    (%eax),%eax
  800773:	83 e8 08             	sub    $0x8,%eax
  800776:	8b 50 04             	mov    0x4(%eax),%edx
  800779:	8b 00                	mov    (%eax),%eax
  80077b:	eb 40                	jmp    8007bd <getuint+0x65>
	else if (lflag)
  80077d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800781:	74 1e                	je     8007a1 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800783:	8b 45 08             	mov    0x8(%ebp),%eax
  800786:	8b 00                	mov    (%eax),%eax
  800788:	8d 50 04             	lea    0x4(%eax),%edx
  80078b:	8b 45 08             	mov    0x8(%ebp),%eax
  80078e:	89 10                	mov    %edx,(%eax)
  800790:	8b 45 08             	mov    0x8(%ebp),%eax
  800793:	8b 00                	mov    (%eax),%eax
  800795:	83 e8 04             	sub    $0x4,%eax
  800798:	8b 00                	mov    (%eax),%eax
  80079a:	ba 00 00 00 00       	mov    $0x0,%edx
  80079f:	eb 1c                	jmp    8007bd <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a4:	8b 00                	mov    (%eax),%eax
  8007a6:	8d 50 04             	lea    0x4(%eax),%edx
  8007a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ac:	89 10                	mov    %edx,(%eax)
  8007ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b1:	8b 00                	mov    (%eax),%eax
  8007b3:	83 e8 04             	sub    $0x4,%eax
  8007b6:	8b 00                	mov    (%eax),%eax
  8007b8:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007bd:	5d                   	pop    %ebp
  8007be:	c3                   	ret    

008007bf <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007bf:	55                   	push   %ebp
  8007c0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007c2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007c6:	7e 1c                	jle    8007e4 <getint+0x25>
		return va_arg(*ap, long long);
  8007c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cb:	8b 00                	mov    (%eax),%eax
  8007cd:	8d 50 08             	lea    0x8(%eax),%edx
  8007d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d3:	89 10                	mov    %edx,(%eax)
  8007d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d8:	8b 00                	mov    (%eax),%eax
  8007da:	83 e8 08             	sub    $0x8,%eax
  8007dd:	8b 50 04             	mov    0x4(%eax),%edx
  8007e0:	8b 00                	mov    (%eax),%eax
  8007e2:	eb 38                	jmp    80081c <getint+0x5d>
	else if (lflag)
  8007e4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007e8:	74 1a                	je     800804 <getint+0x45>
		return va_arg(*ap, long);
  8007ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ed:	8b 00                	mov    (%eax),%eax
  8007ef:	8d 50 04             	lea    0x4(%eax),%edx
  8007f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f5:	89 10                	mov    %edx,(%eax)
  8007f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fa:	8b 00                	mov    (%eax),%eax
  8007fc:	83 e8 04             	sub    $0x4,%eax
  8007ff:	8b 00                	mov    (%eax),%eax
  800801:	99                   	cltd   
  800802:	eb 18                	jmp    80081c <getint+0x5d>
	else
		return va_arg(*ap, int);
  800804:	8b 45 08             	mov    0x8(%ebp),%eax
  800807:	8b 00                	mov    (%eax),%eax
  800809:	8d 50 04             	lea    0x4(%eax),%edx
  80080c:	8b 45 08             	mov    0x8(%ebp),%eax
  80080f:	89 10                	mov    %edx,(%eax)
  800811:	8b 45 08             	mov    0x8(%ebp),%eax
  800814:	8b 00                	mov    (%eax),%eax
  800816:	83 e8 04             	sub    $0x4,%eax
  800819:	8b 00                	mov    (%eax),%eax
  80081b:	99                   	cltd   
}
  80081c:	5d                   	pop    %ebp
  80081d:	c3                   	ret    

0080081e <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80081e:	55                   	push   %ebp
  80081f:	89 e5                	mov    %esp,%ebp
  800821:	56                   	push   %esi
  800822:	53                   	push   %ebx
  800823:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800826:	eb 17                	jmp    80083f <vprintfmt+0x21>
			if (ch == '\0')
  800828:	85 db                	test   %ebx,%ebx
  80082a:	0f 84 c1 03 00 00    	je     800bf1 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800830:	83 ec 08             	sub    $0x8,%esp
  800833:	ff 75 0c             	pushl  0xc(%ebp)
  800836:	53                   	push   %ebx
  800837:	8b 45 08             	mov    0x8(%ebp),%eax
  80083a:	ff d0                	call   *%eax
  80083c:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80083f:	8b 45 10             	mov    0x10(%ebp),%eax
  800842:	8d 50 01             	lea    0x1(%eax),%edx
  800845:	89 55 10             	mov    %edx,0x10(%ebp)
  800848:	8a 00                	mov    (%eax),%al
  80084a:	0f b6 d8             	movzbl %al,%ebx
  80084d:	83 fb 25             	cmp    $0x25,%ebx
  800850:	75 d6                	jne    800828 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800852:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800856:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80085d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800864:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80086b:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800872:	8b 45 10             	mov    0x10(%ebp),%eax
  800875:	8d 50 01             	lea    0x1(%eax),%edx
  800878:	89 55 10             	mov    %edx,0x10(%ebp)
  80087b:	8a 00                	mov    (%eax),%al
  80087d:	0f b6 d8             	movzbl %al,%ebx
  800880:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800883:	83 f8 5b             	cmp    $0x5b,%eax
  800886:	0f 87 3d 03 00 00    	ja     800bc9 <vprintfmt+0x3ab>
  80088c:	8b 04 85 18 3a 80 00 	mov    0x803a18(,%eax,4),%eax
  800893:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800895:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800899:	eb d7                	jmp    800872 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80089b:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80089f:	eb d1                	jmp    800872 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008a1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008a8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008ab:	89 d0                	mov    %edx,%eax
  8008ad:	c1 e0 02             	shl    $0x2,%eax
  8008b0:	01 d0                	add    %edx,%eax
  8008b2:	01 c0                	add    %eax,%eax
  8008b4:	01 d8                	add    %ebx,%eax
  8008b6:	83 e8 30             	sub    $0x30,%eax
  8008b9:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8008bf:	8a 00                	mov    (%eax),%al
  8008c1:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008c4:	83 fb 2f             	cmp    $0x2f,%ebx
  8008c7:	7e 3e                	jle    800907 <vprintfmt+0xe9>
  8008c9:	83 fb 39             	cmp    $0x39,%ebx
  8008cc:	7f 39                	jg     800907 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008ce:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008d1:	eb d5                	jmp    8008a8 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d6:	83 c0 04             	add    $0x4,%eax
  8008d9:	89 45 14             	mov    %eax,0x14(%ebp)
  8008dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8008df:	83 e8 04             	sub    $0x4,%eax
  8008e2:	8b 00                	mov    (%eax),%eax
  8008e4:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008e7:	eb 1f                	jmp    800908 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008e9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008ed:	79 83                	jns    800872 <vprintfmt+0x54>
				width = 0;
  8008ef:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008f6:	e9 77 ff ff ff       	jmp    800872 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008fb:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800902:	e9 6b ff ff ff       	jmp    800872 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800907:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800908:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80090c:	0f 89 60 ff ff ff    	jns    800872 <vprintfmt+0x54>
				width = precision, precision = -1;
  800912:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800915:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800918:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80091f:	e9 4e ff ff ff       	jmp    800872 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800924:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800927:	e9 46 ff ff ff       	jmp    800872 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80092c:	8b 45 14             	mov    0x14(%ebp),%eax
  80092f:	83 c0 04             	add    $0x4,%eax
  800932:	89 45 14             	mov    %eax,0x14(%ebp)
  800935:	8b 45 14             	mov    0x14(%ebp),%eax
  800938:	83 e8 04             	sub    $0x4,%eax
  80093b:	8b 00                	mov    (%eax),%eax
  80093d:	83 ec 08             	sub    $0x8,%esp
  800940:	ff 75 0c             	pushl  0xc(%ebp)
  800943:	50                   	push   %eax
  800944:	8b 45 08             	mov    0x8(%ebp),%eax
  800947:	ff d0                	call   *%eax
  800949:	83 c4 10             	add    $0x10,%esp
			break;
  80094c:	e9 9b 02 00 00       	jmp    800bec <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800951:	8b 45 14             	mov    0x14(%ebp),%eax
  800954:	83 c0 04             	add    $0x4,%eax
  800957:	89 45 14             	mov    %eax,0x14(%ebp)
  80095a:	8b 45 14             	mov    0x14(%ebp),%eax
  80095d:	83 e8 04             	sub    $0x4,%eax
  800960:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800962:	85 db                	test   %ebx,%ebx
  800964:	79 02                	jns    800968 <vprintfmt+0x14a>
				err = -err;
  800966:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800968:	83 fb 64             	cmp    $0x64,%ebx
  80096b:	7f 0b                	jg     800978 <vprintfmt+0x15a>
  80096d:	8b 34 9d 60 38 80 00 	mov    0x803860(,%ebx,4),%esi
  800974:	85 f6                	test   %esi,%esi
  800976:	75 19                	jne    800991 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800978:	53                   	push   %ebx
  800979:	68 05 3a 80 00       	push   $0x803a05
  80097e:	ff 75 0c             	pushl  0xc(%ebp)
  800981:	ff 75 08             	pushl  0x8(%ebp)
  800984:	e8 70 02 00 00       	call   800bf9 <printfmt>
  800989:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80098c:	e9 5b 02 00 00       	jmp    800bec <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800991:	56                   	push   %esi
  800992:	68 0e 3a 80 00       	push   $0x803a0e
  800997:	ff 75 0c             	pushl  0xc(%ebp)
  80099a:	ff 75 08             	pushl  0x8(%ebp)
  80099d:	e8 57 02 00 00       	call   800bf9 <printfmt>
  8009a2:	83 c4 10             	add    $0x10,%esp
			break;
  8009a5:	e9 42 02 00 00       	jmp    800bec <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009aa:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ad:	83 c0 04             	add    $0x4,%eax
  8009b0:	89 45 14             	mov    %eax,0x14(%ebp)
  8009b3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b6:	83 e8 04             	sub    $0x4,%eax
  8009b9:	8b 30                	mov    (%eax),%esi
  8009bb:	85 f6                	test   %esi,%esi
  8009bd:	75 05                	jne    8009c4 <vprintfmt+0x1a6>
				p = "(null)";
  8009bf:	be 11 3a 80 00       	mov    $0x803a11,%esi
			if (width > 0 && padc != '-')
  8009c4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009c8:	7e 6d                	jle    800a37 <vprintfmt+0x219>
  8009ca:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009ce:	74 67                	je     800a37 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009d3:	83 ec 08             	sub    $0x8,%esp
  8009d6:	50                   	push   %eax
  8009d7:	56                   	push   %esi
  8009d8:	e8 1e 03 00 00       	call   800cfb <strnlen>
  8009dd:	83 c4 10             	add    $0x10,%esp
  8009e0:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009e3:	eb 16                	jmp    8009fb <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009e5:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009e9:	83 ec 08             	sub    $0x8,%esp
  8009ec:	ff 75 0c             	pushl  0xc(%ebp)
  8009ef:	50                   	push   %eax
  8009f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f3:	ff d0                	call   *%eax
  8009f5:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009f8:	ff 4d e4             	decl   -0x1c(%ebp)
  8009fb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009ff:	7f e4                	jg     8009e5 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a01:	eb 34                	jmp    800a37 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a03:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a07:	74 1c                	je     800a25 <vprintfmt+0x207>
  800a09:	83 fb 1f             	cmp    $0x1f,%ebx
  800a0c:	7e 05                	jle    800a13 <vprintfmt+0x1f5>
  800a0e:	83 fb 7e             	cmp    $0x7e,%ebx
  800a11:	7e 12                	jle    800a25 <vprintfmt+0x207>
					putch('?', putdat);
  800a13:	83 ec 08             	sub    $0x8,%esp
  800a16:	ff 75 0c             	pushl  0xc(%ebp)
  800a19:	6a 3f                	push   $0x3f
  800a1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1e:	ff d0                	call   *%eax
  800a20:	83 c4 10             	add    $0x10,%esp
  800a23:	eb 0f                	jmp    800a34 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a25:	83 ec 08             	sub    $0x8,%esp
  800a28:	ff 75 0c             	pushl  0xc(%ebp)
  800a2b:	53                   	push   %ebx
  800a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2f:	ff d0                	call   *%eax
  800a31:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a34:	ff 4d e4             	decl   -0x1c(%ebp)
  800a37:	89 f0                	mov    %esi,%eax
  800a39:	8d 70 01             	lea    0x1(%eax),%esi
  800a3c:	8a 00                	mov    (%eax),%al
  800a3e:	0f be d8             	movsbl %al,%ebx
  800a41:	85 db                	test   %ebx,%ebx
  800a43:	74 24                	je     800a69 <vprintfmt+0x24b>
  800a45:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a49:	78 b8                	js     800a03 <vprintfmt+0x1e5>
  800a4b:	ff 4d e0             	decl   -0x20(%ebp)
  800a4e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a52:	79 af                	jns    800a03 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a54:	eb 13                	jmp    800a69 <vprintfmt+0x24b>
				putch(' ', putdat);
  800a56:	83 ec 08             	sub    $0x8,%esp
  800a59:	ff 75 0c             	pushl  0xc(%ebp)
  800a5c:	6a 20                	push   $0x20
  800a5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a61:	ff d0                	call   *%eax
  800a63:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a66:	ff 4d e4             	decl   -0x1c(%ebp)
  800a69:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a6d:	7f e7                	jg     800a56 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a6f:	e9 78 01 00 00       	jmp    800bec <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a74:	83 ec 08             	sub    $0x8,%esp
  800a77:	ff 75 e8             	pushl  -0x18(%ebp)
  800a7a:	8d 45 14             	lea    0x14(%ebp),%eax
  800a7d:	50                   	push   %eax
  800a7e:	e8 3c fd ff ff       	call   8007bf <getint>
  800a83:	83 c4 10             	add    $0x10,%esp
  800a86:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a89:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a8f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a92:	85 d2                	test   %edx,%edx
  800a94:	79 23                	jns    800ab9 <vprintfmt+0x29b>
				putch('-', putdat);
  800a96:	83 ec 08             	sub    $0x8,%esp
  800a99:	ff 75 0c             	pushl  0xc(%ebp)
  800a9c:	6a 2d                	push   $0x2d
  800a9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa1:	ff d0                	call   *%eax
  800aa3:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800aa6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aa9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800aac:	f7 d8                	neg    %eax
  800aae:	83 d2 00             	adc    $0x0,%edx
  800ab1:	f7 da                	neg    %edx
  800ab3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ab6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ab9:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ac0:	e9 bc 00 00 00       	jmp    800b81 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ac5:	83 ec 08             	sub    $0x8,%esp
  800ac8:	ff 75 e8             	pushl  -0x18(%ebp)
  800acb:	8d 45 14             	lea    0x14(%ebp),%eax
  800ace:	50                   	push   %eax
  800acf:	e8 84 fc ff ff       	call   800758 <getuint>
  800ad4:	83 c4 10             	add    $0x10,%esp
  800ad7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ada:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800add:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ae4:	e9 98 00 00 00       	jmp    800b81 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ae9:	83 ec 08             	sub    $0x8,%esp
  800aec:	ff 75 0c             	pushl  0xc(%ebp)
  800aef:	6a 58                	push   $0x58
  800af1:	8b 45 08             	mov    0x8(%ebp),%eax
  800af4:	ff d0                	call   *%eax
  800af6:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800af9:	83 ec 08             	sub    $0x8,%esp
  800afc:	ff 75 0c             	pushl  0xc(%ebp)
  800aff:	6a 58                	push   $0x58
  800b01:	8b 45 08             	mov    0x8(%ebp),%eax
  800b04:	ff d0                	call   *%eax
  800b06:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b09:	83 ec 08             	sub    $0x8,%esp
  800b0c:	ff 75 0c             	pushl  0xc(%ebp)
  800b0f:	6a 58                	push   $0x58
  800b11:	8b 45 08             	mov    0x8(%ebp),%eax
  800b14:	ff d0                	call   *%eax
  800b16:	83 c4 10             	add    $0x10,%esp
			break;
  800b19:	e9 ce 00 00 00       	jmp    800bec <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b1e:	83 ec 08             	sub    $0x8,%esp
  800b21:	ff 75 0c             	pushl  0xc(%ebp)
  800b24:	6a 30                	push   $0x30
  800b26:	8b 45 08             	mov    0x8(%ebp),%eax
  800b29:	ff d0                	call   *%eax
  800b2b:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b2e:	83 ec 08             	sub    $0x8,%esp
  800b31:	ff 75 0c             	pushl  0xc(%ebp)
  800b34:	6a 78                	push   $0x78
  800b36:	8b 45 08             	mov    0x8(%ebp),%eax
  800b39:	ff d0                	call   *%eax
  800b3b:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b41:	83 c0 04             	add    $0x4,%eax
  800b44:	89 45 14             	mov    %eax,0x14(%ebp)
  800b47:	8b 45 14             	mov    0x14(%ebp),%eax
  800b4a:	83 e8 04             	sub    $0x4,%eax
  800b4d:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b4f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b52:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b59:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b60:	eb 1f                	jmp    800b81 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b62:	83 ec 08             	sub    $0x8,%esp
  800b65:	ff 75 e8             	pushl  -0x18(%ebp)
  800b68:	8d 45 14             	lea    0x14(%ebp),%eax
  800b6b:	50                   	push   %eax
  800b6c:	e8 e7 fb ff ff       	call   800758 <getuint>
  800b71:	83 c4 10             	add    $0x10,%esp
  800b74:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b77:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b7a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b81:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b85:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b88:	83 ec 04             	sub    $0x4,%esp
  800b8b:	52                   	push   %edx
  800b8c:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b8f:	50                   	push   %eax
  800b90:	ff 75 f4             	pushl  -0xc(%ebp)
  800b93:	ff 75 f0             	pushl  -0x10(%ebp)
  800b96:	ff 75 0c             	pushl  0xc(%ebp)
  800b99:	ff 75 08             	pushl  0x8(%ebp)
  800b9c:	e8 00 fb ff ff       	call   8006a1 <printnum>
  800ba1:	83 c4 20             	add    $0x20,%esp
			break;
  800ba4:	eb 46                	jmp    800bec <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800ba6:	83 ec 08             	sub    $0x8,%esp
  800ba9:	ff 75 0c             	pushl  0xc(%ebp)
  800bac:	53                   	push   %ebx
  800bad:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb0:	ff d0                	call   *%eax
  800bb2:	83 c4 10             	add    $0x10,%esp
			break;
  800bb5:	eb 35                	jmp    800bec <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bb7:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
			break;
  800bbe:	eb 2c                	jmp    800bec <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800bc0:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
			break;
  800bc7:	eb 23                	jmp    800bec <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bc9:	83 ec 08             	sub    $0x8,%esp
  800bcc:	ff 75 0c             	pushl  0xc(%ebp)
  800bcf:	6a 25                	push   $0x25
  800bd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd4:	ff d0                	call   *%eax
  800bd6:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bd9:	ff 4d 10             	decl   0x10(%ebp)
  800bdc:	eb 03                	jmp    800be1 <vprintfmt+0x3c3>
  800bde:	ff 4d 10             	decl   0x10(%ebp)
  800be1:	8b 45 10             	mov    0x10(%ebp),%eax
  800be4:	48                   	dec    %eax
  800be5:	8a 00                	mov    (%eax),%al
  800be7:	3c 25                	cmp    $0x25,%al
  800be9:	75 f3                	jne    800bde <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800beb:	90                   	nop
		}
	}
  800bec:	e9 35 fc ff ff       	jmp    800826 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800bf1:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800bf2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800bf5:	5b                   	pop    %ebx
  800bf6:	5e                   	pop    %esi
  800bf7:	5d                   	pop    %ebp
  800bf8:	c3                   	ret    

00800bf9 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800bf9:	55                   	push   %ebp
  800bfa:	89 e5                	mov    %esp,%ebp
  800bfc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800bff:	8d 45 10             	lea    0x10(%ebp),%eax
  800c02:	83 c0 04             	add    $0x4,%eax
  800c05:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c08:	8b 45 10             	mov    0x10(%ebp),%eax
  800c0b:	ff 75 f4             	pushl  -0xc(%ebp)
  800c0e:	50                   	push   %eax
  800c0f:	ff 75 0c             	pushl  0xc(%ebp)
  800c12:	ff 75 08             	pushl  0x8(%ebp)
  800c15:	e8 04 fc ff ff       	call   80081e <vprintfmt>
  800c1a:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c1d:	90                   	nop
  800c1e:	c9                   	leave  
  800c1f:	c3                   	ret    

00800c20 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c20:	55                   	push   %ebp
  800c21:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c26:	8b 40 08             	mov    0x8(%eax),%eax
  800c29:	8d 50 01             	lea    0x1(%eax),%edx
  800c2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2f:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c32:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c35:	8b 10                	mov    (%eax),%edx
  800c37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3a:	8b 40 04             	mov    0x4(%eax),%eax
  800c3d:	39 c2                	cmp    %eax,%edx
  800c3f:	73 12                	jae    800c53 <sprintputch+0x33>
		*b->buf++ = ch;
  800c41:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c44:	8b 00                	mov    (%eax),%eax
  800c46:	8d 48 01             	lea    0x1(%eax),%ecx
  800c49:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c4c:	89 0a                	mov    %ecx,(%edx)
  800c4e:	8b 55 08             	mov    0x8(%ebp),%edx
  800c51:	88 10                	mov    %dl,(%eax)
}
  800c53:	90                   	nop
  800c54:	5d                   	pop    %ebp
  800c55:	c3                   	ret    

00800c56 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c56:	55                   	push   %ebp
  800c57:	89 e5                	mov    %esp,%ebp
  800c59:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c62:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c65:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c68:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6b:	01 d0                	add    %edx,%eax
  800c6d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c70:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c77:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c7b:	74 06                	je     800c83 <vsnprintf+0x2d>
  800c7d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c81:	7f 07                	jg     800c8a <vsnprintf+0x34>
		return -E_INVAL;
  800c83:	b8 03 00 00 00       	mov    $0x3,%eax
  800c88:	eb 20                	jmp    800caa <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c8a:	ff 75 14             	pushl  0x14(%ebp)
  800c8d:	ff 75 10             	pushl  0x10(%ebp)
  800c90:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c93:	50                   	push   %eax
  800c94:	68 20 0c 80 00       	push   $0x800c20
  800c99:	e8 80 fb ff ff       	call   80081e <vprintfmt>
  800c9e:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ca1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ca4:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ca7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800caa:	c9                   	leave  
  800cab:	c3                   	ret    

00800cac <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800cac:	55                   	push   %ebp
  800cad:	89 e5                	mov    %esp,%ebp
  800caf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800cb2:	8d 45 10             	lea    0x10(%ebp),%eax
  800cb5:	83 c0 04             	add    $0x4,%eax
  800cb8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cbb:	8b 45 10             	mov    0x10(%ebp),%eax
  800cbe:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc1:	50                   	push   %eax
  800cc2:	ff 75 0c             	pushl  0xc(%ebp)
  800cc5:	ff 75 08             	pushl  0x8(%ebp)
  800cc8:	e8 89 ff ff ff       	call   800c56 <vsnprintf>
  800ccd:	83 c4 10             	add    $0x10,%esp
  800cd0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cd3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cd6:	c9                   	leave  
  800cd7:	c3                   	ret    

00800cd8 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cd8:	55                   	push   %ebp
  800cd9:	89 e5                	mov    %esp,%ebp
  800cdb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800cde:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ce5:	eb 06                	jmp    800ced <strlen+0x15>
		n++;
  800ce7:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800cea:	ff 45 08             	incl   0x8(%ebp)
  800ced:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf0:	8a 00                	mov    (%eax),%al
  800cf2:	84 c0                	test   %al,%al
  800cf4:	75 f1                	jne    800ce7 <strlen+0xf>
		n++;
	return n;
  800cf6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cf9:	c9                   	leave  
  800cfa:	c3                   	ret    

00800cfb <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800cfb:	55                   	push   %ebp
  800cfc:	89 e5                	mov    %esp,%ebp
  800cfe:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d01:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d08:	eb 09                	jmp    800d13 <strnlen+0x18>
		n++;
  800d0a:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d0d:	ff 45 08             	incl   0x8(%ebp)
  800d10:	ff 4d 0c             	decl   0xc(%ebp)
  800d13:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d17:	74 09                	je     800d22 <strnlen+0x27>
  800d19:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1c:	8a 00                	mov    (%eax),%al
  800d1e:	84 c0                	test   %al,%al
  800d20:	75 e8                	jne    800d0a <strnlen+0xf>
		n++;
	return n;
  800d22:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d25:	c9                   	leave  
  800d26:	c3                   	ret    

00800d27 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d27:	55                   	push   %ebp
  800d28:	89 e5                	mov    %esp,%ebp
  800d2a:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d30:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d33:	90                   	nop
  800d34:	8b 45 08             	mov    0x8(%ebp),%eax
  800d37:	8d 50 01             	lea    0x1(%eax),%edx
  800d3a:	89 55 08             	mov    %edx,0x8(%ebp)
  800d3d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d40:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d43:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d46:	8a 12                	mov    (%edx),%dl
  800d48:	88 10                	mov    %dl,(%eax)
  800d4a:	8a 00                	mov    (%eax),%al
  800d4c:	84 c0                	test   %al,%al
  800d4e:	75 e4                	jne    800d34 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d50:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d53:	c9                   	leave  
  800d54:	c3                   	ret    

00800d55 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d55:	55                   	push   %ebp
  800d56:	89 e5                	mov    %esp,%ebp
  800d58:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d61:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d68:	eb 1f                	jmp    800d89 <strncpy+0x34>
		*dst++ = *src;
  800d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6d:	8d 50 01             	lea    0x1(%eax),%edx
  800d70:	89 55 08             	mov    %edx,0x8(%ebp)
  800d73:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d76:	8a 12                	mov    (%edx),%dl
  800d78:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d7a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d7d:	8a 00                	mov    (%eax),%al
  800d7f:	84 c0                	test   %al,%al
  800d81:	74 03                	je     800d86 <strncpy+0x31>
			src++;
  800d83:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d86:	ff 45 fc             	incl   -0x4(%ebp)
  800d89:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d8c:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d8f:	72 d9                	jb     800d6a <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d91:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d94:	c9                   	leave  
  800d95:	c3                   	ret    

00800d96 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d96:	55                   	push   %ebp
  800d97:	89 e5                	mov    %esp,%ebp
  800d99:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800da2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800da6:	74 30                	je     800dd8 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800da8:	eb 16                	jmp    800dc0 <strlcpy+0x2a>
			*dst++ = *src++;
  800daa:	8b 45 08             	mov    0x8(%ebp),%eax
  800dad:	8d 50 01             	lea    0x1(%eax),%edx
  800db0:	89 55 08             	mov    %edx,0x8(%ebp)
  800db3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800db9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dbc:	8a 12                	mov    (%edx),%dl
  800dbe:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800dc0:	ff 4d 10             	decl   0x10(%ebp)
  800dc3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dc7:	74 09                	je     800dd2 <strlcpy+0x3c>
  800dc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dcc:	8a 00                	mov    (%eax),%al
  800dce:	84 c0                	test   %al,%al
  800dd0:	75 d8                	jne    800daa <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd5:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dd8:	8b 55 08             	mov    0x8(%ebp),%edx
  800ddb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dde:	29 c2                	sub    %eax,%edx
  800de0:	89 d0                	mov    %edx,%eax
}
  800de2:	c9                   	leave  
  800de3:	c3                   	ret    

00800de4 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800de4:	55                   	push   %ebp
  800de5:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800de7:	eb 06                	jmp    800def <strcmp+0xb>
		p++, q++;
  800de9:	ff 45 08             	incl   0x8(%ebp)
  800dec:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800def:	8b 45 08             	mov    0x8(%ebp),%eax
  800df2:	8a 00                	mov    (%eax),%al
  800df4:	84 c0                	test   %al,%al
  800df6:	74 0e                	je     800e06 <strcmp+0x22>
  800df8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfb:	8a 10                	mov    (%eax),%dl
  800dfd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e00:	8a 00                	mov    (%eax),%al
  800e02:	38 c2                	cmp    %al,%dl
  800e04:	74 e3                	je     800de9 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e06:	8b 45 08             	mov    0x8(%ebp),%eax
  800e09:	8a 00                	mov    (%eax),%al
  800e0b:	0f b6 d0             	movzbl %al,%edx
  800e0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e11:	8a 00                	mov    (%eax),%al
  800e13:	0f b6 c0             	movzbl %al,%eax
  800e16:	29 c2                	sub    %eax,%edx
  800e18:	89 d0                	mov    %edx,%eax
}
  800e1a:	5d                   	pop    %ebp
  800e1b:	c3                   	ret    

00800e1c <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e1c:	55                   	push   %ebp
  800e1d:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e1f:	eb 09                	jmp    800e2a <strncmp+0xe>
		n--, p++, q++;
  800e21:	ff 4d 10             	decl   0x10(%ebp)
  800e24:	ff 45 08             	incl   0x8(%ebp)
  800e27:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e2a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e2e:	74 17                	je     800e47 <strncmp+0x2b>
  800e30:	8b 45 08             	mov    0x8(%ebp),%eax
  800e33:	8a 00                	mov    (%eax),%al
  800e35:	84 c0                	test   %al,%al
  800e37:	74 0e                	je     800e47 <strncmp+0x2b>
  800e39:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3c:	8a 10                	mov    (%eax),%dl
  800e3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e41:	8a 00                	mov    (%eax),%al
  800e43:	38 c2                	cmp    %al,%dl
  800e45:	74 da                	je     800e21 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e47:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e4b:	75 07                	jne    800e54 <strncmp+0x38>
		return 0;
  800e4d:	b8 00 00 00 00       	mov    $0x0,%eax
  800e52:	eb 14                	jmp    800e68 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e54:	8b 45 08             	mov    0x8(%ebp),%eax
  800e57:	8a 00                	mov    (%eax),%al
  800e59:	0f b6 d0             	movzbl %al,%edx
  800e5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5f:	8a 00                	mov    (%eax),%al
  800e61:	0f b6 c0             	movzbl %al,%eax
  800e64:	29 c2                	sub    %eax,%edx
  800e66:	89 d0                	mov    %edx,%eax
}
  800e68:	5d                   	pop    %ebp
  800e69:	c3                   	ret    

00800e6a <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e6a:	55                   	push   %ebp
  800e6b:	89 e5                	mov    %esp,%ebp
  800e6d:	83 ec 04             	sub    $0x4,%esp
  800e70:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e73:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e76:	eb 12                	jmp    800e8a <strchr+0x20>
		if (*s == c)
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	8a 00                	mov    (%eax),%al
  800e7d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e80:	75 05                	jne    800e87 <strchr+0x1d>
			return (char *) s;
  800e82:	8b 45 08             	mov    0x8(%ebp),%eax
  800e85:	eb 11                	jmp    800e98 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e87:	ff 45 08             	incl   0x8(%ebp)
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	8a 00                	mov    (%eax),%al
  800e8f:	84 c0                	test   %al,%al
  800e91:	75 e5                	jne    800e78 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e93:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e98:	c9                   	leave  
  800e99:	c3                   	ret    

00800e9a <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e9a:	55                   	push   %ebp
  800e9b:	89 e5                	mov    %esp,%ebp
  800e9d:	83 ec 04             	sub    $0x4,%esp
  800ea0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ea6:	eb 0d                	jmp    800eb5 <strfind+0x1b>
		if (*s == c)
  800ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eab:	8a 00                	mov    (%eax),%al
  800ead:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eb0:	74 0e                	je     800ec0 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800eb2:	ff 45 08             	incl   0x8(%ebp)
  800eb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb8:	8a 00                	mov    (%eax),%al
  800eba:	84 c0                	test   %al,%al
  800ebc:	75 ea                	jne    800ea8 <strfind+0xe>
  800ebe:	eb 01                	jmp    800ec1 <strfind+0x27>
		if (*s == c)
			break;
  800ec0:	90                   	nop
	return (char *) s;
  800ec1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ec4:	c9                   	leave  
  800ec5:	c3                   	ret    

00800ec6 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ec6:	55                   	push   %ebp
  800ec7:	89 e5                	mov    %esp,%ebp
  800ec9:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ecc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ed2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ed6:	76 63                	jbe    800f3b <memset+0x75>
		uint64 data_block = c;
  800ed8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edb:	99                   	cltd   
  800edc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800edf:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ee2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ee5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ee8:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800eec:	c1 e0 08             	shl    $0x8,%eax
  800eef:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ef2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ef5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ef8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800efb:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800eff:	c1 e0 10             	shl    $0x10,%eax
  800f02:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f05:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f0b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f0e:	89 c2                	mov    %eax,%edx
  800f10:	b8 00 00 00 00       	mov    $0x0,%eax
  800f15:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f18:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f1b:	eb 18                	jmp    800f35 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f1d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f20:	8d 41 08             	lea    0x8(%ecx),%eax
  800f23:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f29:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f2c:	89 01                	mov    %eax,(%ecx)
  800f2e:	89 51 04             	mov    %edx,0x4(%ecx)
  800f31:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f35:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f39:	77 e2                	ja     800f1d <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f3b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f3f:	74 23                	je     800f64 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f41:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f44:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f47:	eb 0e                	jmp    800f57 <memset+0x91>
			*p8++ = (uint8)c;
  800f49:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f4c:	8d 50 01             	lea    0x1(%eax),%edx
  800f4f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f52:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f55:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f57:	8b 45 10             	mov    0x10(%ebp),%eax
  800f5a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f5d:	89 55 10             	mov    %edx,0x10(%ebp)
  800f60:	85 c0                	test   %eax,%eax
  800f62:	75 e5                	jne    800f49 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f64:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f67:	c9                   	leave  
  800f68:	c3                   	ret    

00800f69 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f69:	55                   	push   %ebp
  800f6a:	89 e5                	mov    %esp,%ebp
  800f6c:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f72:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f75:	8b 45 08             	mov    0x8(%ebp),%eax
  800f78:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f7b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f7f:	76 24                	jbe    800fa5 <memcpy+0x3c>
		while(n >= 8){
  800f81:	eb 1c                	jmp    800f9f <memcpy+0x36>
			*d64 = *s64;
  800f83:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f86:	8b 50 04             	mov    0x4(%eax),%edx
  800f89:	8b 00                	mov    (%eax),%eax
  800f8b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f8e:	89 01                	mov    %eax,(%ecx)
  800f90:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f93:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f97:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f9b:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f9f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fa3:	77 de                	ja     800f83 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fa5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa9:	74 31                	je     800fdc <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fae:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fb1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fb4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fb7:	eb 16                	jmp    800fcf <memcpy+0x66>
			*d8++ = *s8++;
  800fb9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fbc:	8d 50 01             	lea    0x1(%eax),%edx
  800fbf:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fc2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc5:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fc8:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fcb:	8a 12                	mov    (%edx),%dl
  800fcd:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fcf:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd2:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fd5:	89 55 10             	mov    %edx,0x10(%ebp)
  800fd8:	85 c0                	test   %eax,%eax
  800fda:	75 dd                	jne    800fb9 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fdc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fdf:	c9                   	leave  
  800fe0:	c3                   	ret    

00800fe1 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fe1:	55                   	push   %ebp
  800fe2:	89 e5                	mov    %esp,%ebp
  800fe4:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fe7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fea:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800ff3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800ff9:	73 50                	jae    80104b <memmove+0x6a>
  800ffb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ffe:	8b 45 10             	mov    0x10(%ebp),%eax
  801001:	01 d0                	add    %edx,%eax
  801003:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801006:	76 43                	jbe    80104b <memmove+0x6a>
		s += n;
  801008:	8b 45 10             	mov    0x10(%ebp),%eax
  80100b:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80100e:	8b 45 10             	mov    0x10(%ebp),%eax
  801011:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801014:	eb 10                	jmp    801026 <memmove+0x45>
			*--d = *--s;
  801016:	ff 4d f8             	decl   -0x8(%ebp)
  801019:	ff 4d fc             	decl   -0x4(%ebp)
  80101c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80101f:	8a 10                	mov    (%eax),%dl
  801021:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801024:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801026:	8b 45 10             	mov    0x10(%ebp),%eax
  801029:	8d 50 ff             	lea    -0x1(%eax),%edx
  80102c:	89 55 10             	mov    %edx,0x10(%ebp)
  80102f:	85 c0                	test   %eax,%eax
  801031:	75 e3                	jne    801016 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801033:	eb 23                	jmp    801058 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801035:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801038:	8d 50 01             	lea    0x1(%eax),%edx
  80103b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80103e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801041:	8d 4a 01             	lea    0x1(%edx),%ecx
  801044:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801047:	8a 12                	mov    (%edx),%dl
  801049:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80104b:	8b 45 10             	mov    0x10(%ebp),%eax
  80104e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801051:	89 55 10             	mov    %edx,0x10(%ebp)
  801054:	85 c0                	test   %eax,%eax
  801056:	75 dd                	jne    801035 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801058:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80105b:	c9                   	leave  
  80105c:	c3                   	ret    

0080105d <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80105d:	55                   	push   %ebp
  80105e:	89 e5                	mov    %esp,%ebp
  801060:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801063:	8b 45 08             	mov    0x8(%ebp),%eax
  801066:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801069:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106c:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80106f:	eb 2a                	jmp    80109b <memcmp+0x3e>
		if (*s1 != *s2)
  801071:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801074:	8a 10                	mov    (%eax),%dl
  801076:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801079:	8a 00                	mov    (%eax),%al
  80107b:	38 c2                	cmp    %al,%dl
  80107d:	74 16                	je     801095 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80107f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801082:	8a 00                	mov    (%eax),%al
  801084:	0f b6 d0             	movzbl %al,%edx
  801087:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108a:	8a 00                	mov    (%eax),%al
  80108c:	0f b6 c0             	movzbl %al,%eax
  80108f:	29 c2                	sub    %eax,%edx
  801091:	89 d0                	mov    %edx,%eax
  801093:	eb 18                	jmp    8010ad <memcmp+0x50>
		s1++, s2++;
  801095:	ff 45 fc             	incl   -0x4(%ebp)
  801098:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80109b:	8b 45 10             	mov    0x10(%ebp),%eax
  80109e:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010a1:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a4:	85 c0                	test   %eax,%eax
  8010a6:	75 c9                	jne    801071 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010a8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010ad:	c9                   	leave  
  8010ae:	c3                   	ret    

008010af <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010af:	55                   	push   %ebp
  8010b0:	89 e5                	mov    %esp,%ebp
  8010b2:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010b5:	8b 55 08             	mov    0x8(%ebp),%edx
  8010b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8010bb:	01 d0                	add    %edx,%eax
  8010bd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010c0:	eb 15                	jmp    8010d7 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c5:	8a 00                	mov    (%eax),%al
  8010c7:	0f b6 d0             	movzbl %al,%edx
  8010ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010cd:	0f b6 c0             	movzbl %al,%eax
  8010d0:	39 c2                	cmp    %eax,%edx
  8010d2:	74 0d                	je     8010e1 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010d4:	ff 45 08             	incl   0x8(%ebp)
  8010d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010da:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010dd:	72 e3                	jb     8010c2 <memfind+0x13>
  8010df:	eb 01                	jmp    8010e2 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010e1:	90                   	nop
	return (void *) s;
  8010e2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010e5:	c9                   	leave  
  8010e6:	c3                   	ret    

008010e7 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010e7:	55                   	push   %ebp
  8010e8:	89 e5                	mov    %esp,%ebp
  8010ea:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010ed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010f4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010fb:	eb 03                	jmp    801100 <strtol+0x19>
		s++;
  8010fd:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801100:	8b 45 08             	mov    0x8(%ebp),%eax
  801103:	8a 00                	mov    (%eax),%al
  801105:	3c 20                	cmp    $0x20,%al
  801107:	74 f4                	je     8010fd <strtol+0x16>
  801109:	8b 45 08             	mov    0x8(%ebp),%eax
  80110c:	8a 00                	mov    (%eax),%al
  80110e:	3c 09                	cmp    $0x9,%al
  801110:	74 eb                	je     8010fd <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801112:	8b 45 08             	mov    0x8(%ebp),%eax
  801115:	8a 00                	mov    (%eax),%al
  801117:	3c 2b                	cmp    $0x2b,%al
  801119:	75 05                	jne    801120 <strtol+0x39>
		s++;
  80111b:	ff 45 08             	incl   0x8(%ebp)
  80111e:	eb 13                	jmp    801133 <strtol+0x4c>
	else if (*s == '-')
  801120:	8b 45 08             	mov    0x8(%ebp),%eax
  801123:	8a 00                	mov    (%eax),%al
  801125:	3c 2d                	cmp    $0x2d,%al
  801127:	75 0a                	jne    801133 <strtol+0x4c>
		s++, neg = 1;
  801129:	ff 45 08             	incl   0x8(%ebp)
  80112c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801133:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801137:	74 06                	je     80113f <strtol+0x58>
  801139:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80113d:	75 20                	jne    80115f <strtol+0x78>
  80113f:	8b 45 08             	mov    0x8(%ebp),%eax
  801142:	8a 00                	mov    (%eax),%al
  801144:	3c 30                	cmp    $0x30,%al
  801146:	75 17                	jne    80115f <strtol+0x78>
  801148:	8b 45 08             	mov    0x8(%ebp),%eax
  80114b:	40                   	inc    %eax
  80114c:	8a 00                	mov    (%eax),%al
  80114e:	3c 78                	cmp    $0x78,%al
  801150:	75 0d                	jne    80115f <strtol+0x78>
		s += 2, base = 16;
  801152:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801156:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80115d:	eb 28                	jmp    801187 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80115f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801163:	75 15                	jne    80117a <strtol+0x93>
  801165:	8b 45 08             	mov    0x8(%ebp),%eax
  801168:	8a 00                	mov    (%eax),%al
  80116a:	3c 30                	cmp    $0x30,%al
  80116c:	75 0c                	jne    80117a <strtol+0x93>
		s++, base = 8;
  80116e:	ff 45 08             	incl   0x8(%ebp)
  801171:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801178:	eb 0d                	jmp    801187 <strtol+0xa0>
	else if (base == 0)
  80117a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80117e:	75 07                	jne    801187 <strtol+0xa0>
		base = 10;
  801180:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801187:	8b 45 08             	mov    0x8(%ebp),%eax
  80118a:	8a 00                	mov    (%eax),%al
  80118c:	3c 2f                	cmp    $0x2f,%al
  80118e:	7e 19                	jle    8011a9 <strtol+0xc2>
  801190:	8b 45 08             	mov    0x8(%ebp),%eax
  801193:	8a 00                	mov    (%eax),%al
  801195:	3c 39                	cmp    $0x39,%al
  801197:	7f 10                	jg     8011a9 <strtol+0xc2>
			dig = *s - '0';
  801199:	8b 45 08             	mov    0x8(%ebp),%eax
  80119c:	8a 00                	mov    (%eax),%al
  80119e:	0f be c0             	movsbl %al,%eax
  8011a1:	83 e8 30             	sub    $0x30,%eax
  8011a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011a7:	eb 42                	jmp    8011eb <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ac:	8a 00                	mov    (%eax),%al
  8011ae:	3c 60                	cmp    $0x60,%al
  8011b0:	7e 19                	jle    8011cb <strtol+0xe4>
  8011b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b5:	8a 00                	mov    (%eax),%al
  8011b7:	3c 7a                	cmp    $0x7a,%al
  8011b9:	7f 10                	jg     8011cb <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011be:	8a 00                	mov    (%eax),%al
  8011c0:	0f be c0             	movsbl %al,%eax
  8011c3:	83 e8 57             	sub    $0x57,%eax
  8011c6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011c9:	eb 20                	jmp    8011eb <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ce:	8a 00                	mov    (%eax),%al
  8011d0:	3c 40                	cmp    $0x40,%al
  8011d2:	7e 39                	jle    80120d <strtol+0x126>
  8011d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d7:	8a 00                	mov    (%eax),%al
  8011d9:	3c 5a                	cmp    $0x5a,%al
  8011db:	7f 30                	jg     80120d <strtol+0x126>
			dig = *s - 'A' + 10;
  8011dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e0:	8a 00                	mov    (%eax),%al
  8011e2:	0f be c0             	movsbl %al,%eax
  8011e5:	83 e8 37             	sub    $0x37,%eax
  8011e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011ee:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011f1:	7d 19                	jge    80120c <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011f3:	ff 45 08             	incl   0x8(%ebp)
  8011f6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f9:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011fd:	89 c2                	mov    %eax,%edx
  8011ff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801202:	01 d0                	add    %edx,%eax
  801204:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801207:	e9 7b ff ff ff       	jmp    801187 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80120c:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80120d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801211:	74 08                	je     80121b <strtol+0x134>
		*endptr = (char *) s;
  801213:	8b 45 0c             	mov    0xc(%ebp),%eax
  801216:	8b 55 08             	mov    0x8(%ebp),%edx
  801219:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80121b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80121f:	74 07                	je     801228 <strtol+0x141>
  801221:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801224:	f7 d8                	neg    %eax
  801226:	eb 03                	jmp    80122b <strtol+0x144>
  801228:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80122b:	c9                   	leave  
  80122c:	c3                   	ret    

0080122d <ltostr>:

void
ltostr(long value, char *str)
{
  80122d:	55                   	push   %ebp
  80122e:	89 e5                	mov    %esp,%ebp
  801230:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801233:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80123a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801241:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801245:	79 13                	jns    80125a <ltostr+0x2d>
	{
		neg = 1;
  801247:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80124e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801251:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801254:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801257:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80125a:	8b 45 08             	mov    0x8(%ebp),%eax
  80125d:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801262:	99                   	cltd   
  801263:	f7 f9                	idiv   %ecx
  801265:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801268:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80126b:	8d 50 01             	lea    0x1(%eax),%edx
  80126e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801271:	89 c2                	mov    %eax,%edx
  801273:	8b 45 0c             	mov    0xc(%ebp),%eax
  801276:	01 d0                	add    %edx,%eax
  801278:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80127b:	83 c2 30             	add    $0x30,%edx
  80127e:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801280:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801283:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801288:	f7 e9                	imul   %ecx
  80128a:	c1 fa 02             	sar    $0x2,%edx
  80128d:	89 c8                	mov    %ecx,%eax
  80128f:	c1 f8 1f             	sar    $0x1f,%eax
  801292:	29 c2                	sub    %eax,%edx
  801294:	89 d0                	mov    %edx,%eax
  801296:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801299:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80129d:	75 bb                	jne    80125a <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80129f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012a6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a9:	48                   	dec    %eax
  8012aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012ad:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012b1:	74 3d                	je     8012f0 <ltostr+0xc3>
		start = 1 ;
  8012b3:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012ba:	eb 34                	jmp    8012f0 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c2:	01 d0                	add    %edx,%eax
  8012c4:	8a 00                	mov    (%eax),%al
  8012c6:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012c9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cf:	01 c2                	add    %eax,%edx
  8012d1:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d7:	01 c8                	add    %ecx,%eax
  8012d9:	8a 00                	mov    (%eax),%al
  8012db:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012dd:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e3:	01 c2                	add    %eax,%edx
  8012e5:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012e8:	88 02                	mov    %al,(%edx)
		start++ ;
  8012ea:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012ed:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012f3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012f6:	7c c4                	jl     8012bc <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012f8:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fe:	01 d0                	add    %edx,%eax
  801300:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801303:	90                   	nop
  801304:	c9                   	leave  
  801305:	c3                   	ret    

00801306 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801306:	55                   	push   %ebp
  801307:	89 e5                	mov    %esp,%ebp
  801309:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80130c:	ff 75 08             	pushl  0x8(%ebp)
  80130f:	e8 c4 f9 ff ff       	call   800cd8 <strlen>
  801314:	83 c4 04             	add    $0x4,%esp
  801317:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80131a:	ff 75 0c             	pushl  0xc(%ebp)
  80131d:	e8 b6 f9 ff ff       	call   800cd8 <strlen>
  801322:	83 c4 04             	add    $0x4,%esp
  801325:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801328:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80132f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801336:	eb 17                	jmp    80134f <strcconcat+0x49>
		final[s] = str1[s] ;
  801338:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80133b:	8b 45 10             	mov    0x10(%ebp),%eax
  80133e:	01 c2                	add    %eax,%edx
  801340:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801343:	8b 45 08             	mov    0x8(%ebp),%eax
  801346:	01 c8                	add    %ecx,%eax
  801348:	8a 00                	mov    (%eax),%al
  80134a:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80134c:	ff 45 fc             	incl   -0x4(%ebp)
  80134f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801352:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801355:	7c e1                	jl     801338 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801357:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80135e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801365:	eb 1f                	jmp    801386 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801367:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80136a:	8d 50 01             	lea    0x1(%eax),%edx
  80136d:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801370:	89 c2                	mov    %eax,%edx
  801372:	8b 45 10             	mov    0x10(%ebp),%eax
  801375:	01 c2                	add    %eax,%edx
  801377:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80137a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137d:	01 c8                	add    %ecx,%eax
  80137f:	8a 00                	mov    (%eax),%al
  801381:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801383:	ff 45 f8             	incl   -0x8(%ebp)
  801386:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801389:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80138c:	7c d9                	jl     801367 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80138e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801391:	8b 45 10             	mov    0x10(%ebp),%eax
  801394:	01 d0                	add    %edx,%eax
  801396:	c6 00 00             	movb   $0x0,(%eax)
}
  801399:	90                   	nop
  80139a:	c9                   	leave  
  80139b:	c3                   	ret    

0080139c <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80139c:	55                   	push   %ebp
  80139d:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80139f:	8b 45 14             	mov    0x14(%ebp),%eax
  8013a2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8013ab:	8b 00                	mov    (%eax),%eax
  8013ad:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b7:	01 d0                	add    %edx,%eax
  8013b9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013bf:	eb 0c                	jmp    8013cd <strsplit+0x31>
			*string++ = 0;
  8013c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c4:	8d 50 01             	lea    0x1(%eax),%edx
  8013c7:	89 55 08             	mov    %edx,0x8(%ebp)
  8013ca:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d0:	8a 00                	mov    (%eax),%al
  8013d2:	84 c0                	test   %al,%al
  8013d4:	74 18                	je     8013ee <strsplit+0x52>
  8013d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d9:	8a 00                	mov    (%eax),%al
  8013db:	0f be c0             	movsbl %al,%eax
  8013de:	50                   	push   %eax
  8013df:	ff 75 0c             	pushl  0xc(%ebp)
  8013e2:	e8 83 fa ff ff       	call   800e6a <strchr>
  8013e7:	83 c4 08             	add    $0x8,%esp
  8013ea:	85 c0                	test   %eax,%eax
  8013ec:	75 d3                	jne    8013c1 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f1:	8a 00                	mov    (%eax),%al
  8013f3:	84 c0                	test   %al,%al
  8013f5:	74 5a                	je     801451 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013f7:	8b 45 14             	mov    0x14(%ebp),%eax
  8013fa:	8b 00                	mov    (%eax),%eax
  8013fc:	83 f8 0f             	cmp    $0xf,%eax
  8013ff:	75 07                	jne    801408 <strsplit+0x6c>
		{
			return 0;
  801401:	b8 00 00 00 00       	mov    $0x0,%eax
  801406:	eb 66                	jmp    80146e <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801408:	8b 45 14             	mov    0x14(%ebp),%eax
  80140b:	8b 00                	mov    (%eax),%eax
  80140d:	8d 48 01             	lea    0x1(%eax),%ecx
  801410:	8b 55 14             	mov    0x14(%ebp),%edx
  801413:	89 0a                	mov    %ecx,(%edx)
  801415:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80141c:	8b 45 10             	mov    0x10(%ebp),%eax
  80141f:	01 c2                	add    %eax,%edx
  801421:	8b 45 08             	mov    0x8(%ebp),%eax
  801424:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801426:	eb 03                	jmp    80142b <strsplit+0x8f>
			string++;
  801428:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80142b:	8b 45 08             	mov    0x8(%ebp),%eax
  80142e:	8a 00                	mov    (%eax),%al
  801430:	84 c0                	test   %al,%al
  801432:	74 8b                	je     8013bf <strsplit+0x23>
  801434:	8b 45 08             	mov    0x8(%ebp),%eax
  801437:	8a 00                	mov    (%eax),%al
  801439:	0f be c0             	movsbl %al,%eax
  80143c:	50                   	push   %eax
  80143d:	ff 75 0c             	pushl  0xc(%ebp)
  801440:	e8 25 fa ff ff       	call   800e6a <strchr>
  801445:	83 c4 08             	add    $0x8,%esp
  801448:	85 c0                	test   %eax,%eax
  80144a:	74 dc                	je     801428 <strsplit+0x8c>
			string++;
	}
  80144c:	e9 6e ff ff ff       	jmp    8013bf <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801451:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801452:	8b 45 14             	mov    0x14(%ebp),%eax
  801455:	8b 00                	mov    (%eax),%eax
  801457:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80145e:	8b 45 10             	mov    0x10(%ebp),%eax
  801461:	01 d0                	add    %edx,%eax
  801463:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801469:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80146e:	c9                   	leave  
  80146f:	c3                   	ret    

00801470 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801470:	55                   	push   %ebp
  801471:	89 e5                	mov    %esp,%ebp
  801473:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801476:	8b 45 08             	mov    0x8(%ebp),%eax
  801479:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80147c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801483:	eb 4a                	jmp    8014cf <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801485:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801488:	8b 45 08             	mov    0x8(%ebp),%eax
  80148b:	01 c2                	add    %eax,%edx
  80148d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801490:	8b 45 0c             	mov    0xc(%ebp),%eax
  801493:	01 c8                	add    %ecx,%eax
  801495:	8a 00                	mov    (%eax),%al
  801497:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801499:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80149c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149f:	01 d0                	add    %edx,%eax
  8014a1:	8a 00                	mov    (%eax),%al
  8014a3:	3c 40                	cmp    $0x40,%al
  8014a5:	7e 25                	jle    8014cc <str2lower+0x5c>
  8014a7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ad:	01 d0                	add    %edx,%eax
  8014af:	8a 00                	mov    (%eax),%al
  8014b1:	3c 5a                	cmp    $0x5a,%al
  8014b3:	7f 17                	jg     8014cc <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014b5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bb:	01 d0                	add    %edx,%eax
  8014bd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014c0:	8b 55 08             	mov    0x8(%ebp),%edx
  8014c3:	01 ca                	add    %ecx,%edx
  8014c5:	8a 12                	mov    (%edx),%dl
  8014c7:	83 c2 20             	add    $0x20,%edx
  8014ca:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014cc:	ff 45 fc             	incl   -0x4(%ebp)
  8014cf:	ff 75 0c             	pushl  0xc(%ebp)
  8014d2:	e8 01 f8 ff ff       	call   800cd8 <strlen>
  8014d7:	83 c4 04             	add    $0x4,%esp
  8014da:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014dd:	7f a6                	jg     801485 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014df:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014e2:	c9                   	leave  
  8014e3:	c3                   	ret    

008014e4 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8014e4:	55                   	push   %ebp
  8014e5:	89 e5                	mov    %esp,%ebp
  8014e7:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8014ea:	a1 08 40 80 00       	mov    0x804008,%eax
  8014ef:	85 c0                	test   %eax,%eax
  8014f1:	74 2d                	je     801520 <uheap_init+0x3c>
	{
		buddy_init();
  8014f3:	e8 bc 11 00 00       	call   8026b4 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8014f8:	e8 66 10 00 00       	call   802563 <sys_get_uheap_strategy>
  8014fd:	a3 48 40 90 00       	mov    %eax,0x904048
		uheapPageAllocStart = USER_HEAP_START;
  801502:	c7 05 20 41 90 00 00 	movl   $0x80000000,0x904120
  801509:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  80150c:	c7 05 4c 40 90 00 00 	movl   $0x80000000,0x90404c
  801513:	00 00 80 
		__firstTimeFlag = 0;
  801516:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  80151d:	00 00 00 
	}
}
  801520:	90                   	nop
  801521:	c9                   	leave  
  801522:	c3                   	ret    

00801523 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801523:	55                   	push   %ebp
  801524:	89 e5                	mov    %esp,%ebp
  801526:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801529:	83 ec 0c             	sub    $0xc,%esp
  80152c:	68 00 10 00 00       	push   $0x1000
  801531:	e8 67 00 00 00       	call   80159d <malloc>
  801536:	83 c4 10             	add    $0x10,%esp
  801539:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  80153c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801540:	75 07                	jne    801549 <create_buddy_space+0x26>
  801542:	b8 00 00 00 00       	mov    $0x0,%eax
  801547:	eb 1f                	jmp    801568 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801549:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80154c:	05 00 00 00 80       	add    $0x80000000,%eax
  801551:	c1 e8 0c             	shr    $0xc,%eax
  801554:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801557:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80155a:	c7 04 85 40 40 88 00 	movl   $0x3,0x884040(,%eax,4)
  801561:	03 00 00 00 
	return va;
  801565:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801568:	c9                   	leave  
  801569:	c3                   	ret    

0080156a <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  80156a:	55                   	push   %ebp
  80156b:	89 e5                	mov    %esp,%ebp
  80156d:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801570:	8b 45 08             	mov    0x8(%ebp),%eax
  801573:	05 00 00 00 80       	add    $0x80000000,%eax
  801578:	c1 e8 0c             	shr    $0xc,%eax
  80157b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  80157e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801581:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801588:	01 00 00 00 
	free(va);
  80158c:	83 ec 0c             	sub    $0xc,%esp
  80158f:	ff 75 08             	pushl  0x8(%ebp)
  801592:	e8 c2 01 00 00       	call   801759 <free>
  801597:	83 c4 10             	add    $0x10,%esp

}
  80159a:	90                   	nop
  80159b:	c9                   	leave  
  80159c:	c3                   	ret    

0080159d <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  80159d:	55                   	push   %ebp
  80159e:	89 e5                	mov    %esp,%ebp
  8015a0:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8015a3:	e8 3c ff ff ff       	call   8014e4 <uheap_init>
	if (size == 0) return NULL ;
  8015a8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8015ac:	75 0a                	jne    8015b8 <malloc+0x1b>
  8015ae:	b8 00 00 00 00       	mov    $0x0,%eax
  8015b3:	e9 9f 01 00 00       	jmp    801757 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8015b8:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8015bf:	77 13                	ja     8015d4 <malloc+0x37>
  8015c1:	83 ec 0c             	sub    $0xc,%esp
  8015c4:	ff 75 08             	pushl  0x8(%ebp)
  8015c7:	e8 a3 11 00 00       	call   80276f <alloc_block>
  8015cc:	83 c4 10             	add    $0x10,%esp
  8015cf:	e9 83 01 00 00       	jmp    801757 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  8015d4:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  8015db:	8b 55 08             	mov    0x8(%ebp),%edx
  8015de:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8015e1:	01 d0                	add    %edx,%eax
  8015e3:	48                   	dec    %eax
  8015e4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8015e7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8015ea:	ba 00 00 00 00       	mov    $0x0,%edx
  8015ef:	f7 75 e4             	divl   -0x1c(%ebp)
  8015f2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8015f5:	29 d0                	sub    %edx,%eax
  8015f7:	c1 e8 0c             	shr    $0xc,%eax
  8015fa:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  8015fd:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801602:	05 00 00 00 80       	add    $0x80000000,%eax
  801607:	c1 e8 0c             	shr    $0xc,%eax
  80160a:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  80160d:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801614:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  80161b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801622:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801629:	eb 64                	jmp    80168f <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  80162b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80162e:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801635:	83 f8 02             	cmp    $0x2,%eax
  801638:	75 48                	jne    801682 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  80163a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80163d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801644:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801647:	75 08                	jne    801651 <malloc+0xb4>
				start=i;
  801649:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80164c:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  80164f:	eb 46                	jmp    801697 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801651:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801654:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80165b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80165e:	76 22                	jbe    801682 <malloc+0xe5>
  801660:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801663:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80166a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80166d:	76 13                	jbe    801682 <malloc+0xe5>
				worstIndex = i;
  80166f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801672:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801675:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801678:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80167f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801682:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801685:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80168c:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  80168f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801692:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801695:	72 94                	jb     80162b <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801697:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80169b:	75 36                	jne    8016d3 <malloc+0x136>
  80169d:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8016a1:	74 30                	je     8016d3 <malloc+0x136>
		start = worstIndex;
  8016a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  8016a9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016ac:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8016af:	01 c2                	add    %eax,%edx
  8016b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8016b4:	2b 45 dc             	sub    -0x24(%ebp),%eax
  8016b7:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  8016be:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016c1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8016c4:	01 d0                	add    %edx,%eax
  8016c6:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8016cd:	02 00 00 00 
  8016d1:	eb 43                	jmp    801716 <malloc+0x179>

	else if (start ==NO_AREA){
  8016d3:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8016d7:	75 3d                	jne    801716 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  8016d9:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8016de:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8016e3:	29 c2                	sub    %eax,%edx
  8016e5:	89 d0                	mov    %edx,%eax
  8016e7:	c1 e8 0c             	shr    $0xc,%eax
  8016ea:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  8016ed:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8016f0:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  8016f3:	76 07                	jbe    8016fc <malloc+0x15f>
  8016f5:	b8 00 00 00 00       	mov    $0x0,%eax
  8016fa:	eb 5b                	jmp    801757 <malloc+0x1ba>

		start=usedPages;
  8016fc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8016ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801702:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801705:	c1 e0 0c             	shl    $0xc,%eax
  801708:	89 c2                	mov    %eax,%edx
  80170a:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80170f:	01 d0                	add    %edx,%eax
  801711:	a3 4c 40 90 00       	mov    %eax,0x90404c

	areaSize[start]= needed;
  801716:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801719:	8b 55 dc             	mov    -0x24(%ebp),%edx
  80171c:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[start]= AREA_USED;
  801723:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801726:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  80172d:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801731:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801734:	05 00 00 08 00       	add    $0x80000,%eax
  801739:	c1 e0 0c             	shl    $0xc,%eax
  80173c:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  80173f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801742:	c1 e0 0c             	shl    $0xc,%eax
  801745:	83 ec 08             	sub    $0x8,%esp
  801748:	50                   	push   %eax
  801749:	ff 75 d0             	pushl  -0x30(%ebp)
  80174c:	e8 47 0f 00 00       	call   802698 <sys_allocate_user_mem>
  801751:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801754:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801757:	c9                   	leave  
  801758:	c3                   	ret    

00801759 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801759:	55                   	push   %ebp
  80175a:	89 e5                	mov    %esp,%ebp
  80175c:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  80175f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801763:	0f 84 ea 01 00 00    	je     801953 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801769:	8b 45 08             	mov    0x8(%ebp),%eax
  80176c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  80176f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801772:	85 c0                	test   %eax,%eax
  801774:	79 0a                	jns    801780 <free+0x27>
  801776:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80177b:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  80177e:	72 17                	jb     801797 <free+0x3e>
  801780:	83 ec 04             	sub    $0x4,%esp
  801783:	68 88 3b 80 00       	push   $0x803b88
  801788:	68 86 00 00 00       	push   $0x86
  80178d:	68 9f 3b 80 00       	push   $0x803b9f
  801792:	e8 69 19 00 00       	call   803100 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801797:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80179a:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80179d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8017a0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8017a5:	05 00 00 00 80       	add    $0x80000000,%eax
  8017aa:	c1 e8 0c             	shr    $0xc,%eax
  8017ad:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  8017b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017b3:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8017ba:	83 f8 03             	cmp    $0x3,%eax
  8017bd:	75 13                	jne    8017d2 <free+0x79>
		free_block(virtual_address);
  8017bf:	83 ec 0c             	sub    $0xc,%esp
  8017c2:	ff 75 08             	pushl  0x8(%ebp)
  8017c5:	e8 0b 13 00 00       	call   802ad5 <free_block>
  8017ca:	83 c4 10             	add    $0x10,%esp
		return;}
  8017cd:	e9 82 01 00 00       	jmp    801954 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  8017d2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8017d5:	25 ff 0f 00 00       	and    $0xfff,%eax
  8017da:	85 c0                	test   %eax,%eax
  8017dc:	75 0f                	jne    8017ed <free+0x94>
  8017de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017e1:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8017e8:	83 f8 01             	cmp    $0x1,%eax
  8017eb:	74 17                	je     801804 <free+0xab>
  8017ed:	83 ec 04             	sub    $0x4,%esp
  8017f0:	68 88 3b 80 00       	push   $0x803b88
  8017f5:	68 8e 00 00 00       	push   $0x8e
  8017fa:	68 9f 3b 80 00       	push   $0x803b9f
  8017ff:	e8 fc 18 00 00       	call   803100 <_panic>

	uint32 n =areaSize[index];
  801804:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801807:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80180e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801811:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801814:	c1 e0 0c             	shl    $0xc,%eax
  801817:	83 ec 08             	sub    $0x8,%esp
  80181a:	50                   	push   %eax
  80181b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80181e:	e8 59 0e 00 00       	call   80267c <sys_free_user_mem>
  801823:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801826:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801829:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801830:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  801834:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801839:	05 00 00 00 80       	add    $0x80000000,%eax
  80183e:	c1 e8 0c             	shr    $0xc,%eax
  801841:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  801844:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801847:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80184a:	01 d0                	add    %edx,%eax
  80184c:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  80184f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801852:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801855:	73 45                	jae    80189c <free+0x143>
  801857:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80185a:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801861:	83 f8 02             	cmp    $0x2,%eax
  801864:	75 36                	jne    80189c <free+0x143>
		n +=areaSize[next];
  801866:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801869:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801870:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801873:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801876:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  80187d:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801881:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801884:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80188b:	00 00 00 00 
		areaSize[index] =n;}
  80188f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801892:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801895:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)

	uint32 prev =NO_AREA;
  80189c:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  8018a3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  8018aa:	eb 13                	jmp    8018bf <free+0x166>
		prev =i;
  8018ac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018af:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  8018b2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018b5:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8018bc:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  8018bf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018c2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8018c5:	72 e5                	jb     8018ac <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  8018c7:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  8018cb:	74 4b                	je     801918 <free+0x1bf>
  8018cd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018d0:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8018d7:	83 f8 02             	cmp    $0x2,%eax
  8018da:	75 3c                	jne    801918 <free+0x1bf>
		n +=areaSize[prev];
  8018dc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018df:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8018e6:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  8018e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018ec:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8018f3:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8018f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018fa:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801901:	00 00 00 00 
		areaSize[prev] =n;
  801905:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801908:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80190b:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		index = prev;}
  801912:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801915:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  801918:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80191b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80191e:	01 d0                	add    %edx,%eax
  801920:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801923:	75 2f                	jne    801954 <free+0x1fb>
		areaSize[index] =0;
  801925:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801928:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  80192f:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801933:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801936:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80193d:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  801941:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801944:	05 00 00 08 00       	add    $0x80000,%eax
  801949:	c1 e0 0c             	shl    $0xc,%eax
  80194c:	a3 4c 40 90 00       	mov    %eax,0x90404c
  801951:	eb 01                	jmp    801954 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801953:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  801954:	c9                   	leave  
  801955:	c3                   	ret    

00801956 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  801956:	55                   	push   %ebp
  801957:	89 e5                	mov    %esp,%ebp
  801959:	83 ec 58             	sub    $0x58,%esp
  80195c:	8b 45 10             	mov    0x10(%ebp),%eax
  80195f:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801962:	e8 7d fb ff ff       	call   8014e4 <uheap_init>
	if (size == 0) return NULL ;
  801967:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80196b:	75 0a                	jne    801977 <smalloc+0x21>
  80196d:	b8 00 00 00 00       	mov    $0x0,%eax
  801972:	e9 e4 02 00 00       	jmp    801c5b <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801977:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80197b:	75 0a                	jne    801987 <smalloc+0x31>
  80197d:	b8 00 00 00 00       	mov    $0x0,%eax
  801982:	e9 d4 02 00 00       	jmp    801c5b <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801987:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  80198e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801991:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801994:	01 d0                	add    %edx,%eax
  801996:	48                   	dec    %eax
  801997:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  80199a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80199d:	ba 00 00 00 00       	mov    $0x0,%edx
  8019a2:	f7 75 d8             	divl   -0x28(%ebp)
  8019a5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019a8:	29 d0                	sub    %edx,%eax
  8019aa:	c1 e8 0c             	shr    $0xc,%eax
  8019ad:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8019b0:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8019b5:	05 00 00 00 80       	add    $0x80000000,%eax
  8019ba:	c1 e8 0c             	shr    $0xc,%eax
  8019bd:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  8019c0:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  8019c7:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  8019ce:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  8019d5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  8019dc:	eb 64                	jmp    801a42 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  8019de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019e1:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8019e8:	83 f8 02             	cmp    $0x2,%eax
  8019eb:	75 48                	jne    801a35 <smalloc+0xdf>
		if (areaSize[i] == need){
  8019ed:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019f0:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8019f7:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8019fa:	75 08                	jne    801a04 <smalloc+0xae>
		 bgin = i;
  8019fc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  801a02:	eb 46                	jmp    801a4a <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  801a04:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a07:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a0e:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801a11:	76 22                	jbe    801a35 <smalloc+0xdf>
  801a13:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a16:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a1d:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801a20:	76 13                	jbe    801a35 <smalloc+0xdf>
				gindex=i;
  801a22:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a25:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  801a28:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a2b:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a32:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  801a35:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a38:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a3f:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  801a42:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a45:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801a48:	72 94                	jb     8019de <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  801a4a:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801a4e:	75 36                	jne    801a86 <smalloc+0x130>
  801a50:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801a54:	74 30                	je     801a86 <smalloc+0x130>
		bgin = gindex;
  801a56:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a59:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  801a5c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a5f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a62:	01 c2                	add    %eax,%edx
  801a64:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a67:	2b 45 d0             	sub    -0x30(%ebp),%eax
  801a6a:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  801a71:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a74:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a77:	01 d0                	add    %edx,%eax
  801a79:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801a80:	02 00 00 00 
  801a84:	eb 46                	jmp    801acc <smalloc+0x176>
	else if (bgin==NO_AREA) {
  801a86:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801a8a:	75 40                	jne    801acc <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801a8c:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801a91:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801a96:	29 c2                	sub    %eax,%edx
  801a98:	89 d0                	mov    %edx,%eax
  801a9a:	c1 e8 0c             	shr    $0xc,%eax
  801a9d:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  801aa0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801aa3:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801aa6:	76 0a                	jbe    801ab2 <smalloc+0x15c>
  801aa8:	b8 00 00 00 00       	mov    $0x0,%eax
  801aad:	e9 a9 01 00 00       	jmp    801c5b <smalloc+0x305>
	bgin = uPag;
  801ab2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ab5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  801ab8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801abb:	c1 e0 0c             	shl    $0xc,%eax
  801abe:	89 c2                	mov    %eax,%edx
  801ac0:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ac5:	01 d0                	add    %edx,%eax
  801ac7:	a3 4c 40 90 00       	mov    %eax,0x90404c
}
	areaSize[bgin]=need;
  801acc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801acf:	8b 55 d0             	mov    -0x30(%ebp),%edx
  801ad2:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin]=AREA_USED;
  801ad9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801adc:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801ae3:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  801ae7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aea:	05 00 00 08 00       	add    $0x80000,%eax
  801aef:	c1 e0 0c             	shl    $0xc,%eax
  801af2:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  801af5:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801af8:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  801afc:	52                   	push   %edx
  801afd:	50                   	push   %eax
  801afe:	ff 75 0c             	pushl  0xc(%ebp)
  801b01:	ff 75 08             	pushl  0x8(%ebp)
  801b04:	e8 2f 08 00 00       	call   802338 <sys_create_shared_object>
  801b09:	83 c4 10             	add    $0x10,%esp
  801b0c:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  801b0f:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  801b13:	0f 89 3f 01 00 00    	jns    801c58 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  801b19:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b1c:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b23:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  801b26:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b29:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801b30:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801b34:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801b39:	05 00 00 00 80       	add    $0x80000000,%eax
  801b3e:	c1 e8 0c             	shr    $0xc,%eax
  801b41:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  801b44:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b47:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801b4a:	01 d0                	add    %edx,%eax
  801b4c:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  801b4f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801b52:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801b55:	73 45                	jae    801b9c <smalloc+0x246>
  801b57:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801b5a:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801b61:	83 f8 02             	cmp    $0x2,%eax
  801b64:	75 36                	jne    801b9c <smalloc+0x246>
				n +=areaSize[next];
  801b66:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801b69:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b70:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  801b73:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801b76:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801b7d:	00 00 00 00 
				areaState[next] = AREA_NONE;
  801b81:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801b84:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801b8b:	00 00 00 00 
                areaSize[bgin] = n; }
  801b8f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b92:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b95:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			    uint32 pre = NO_AREA;
  801b9c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  801ba3:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  801baa:	eb 13                	jmp    801bbf <smalloc+0x269>
				pre = scann;
  801bac:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801baf:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  801bb2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801bb5:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801bbc:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  801bbf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801bc2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801bc5:	72 e5                	jb     801bac <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  801bc7:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801bcb:	74 4b                	je     801c18 <smalloc+0x2c2>
  801bcd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bd0:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801bd7:	83 f8 02             	cmp    $0x2,%eax
  801bda:	75 3c                	jne    801c18 <smalloc+0x2c2>
				n+=areaSize[pre];
  801bdc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bdf:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801be6:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  801be9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bec:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801bf3:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801bf7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bfa:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801c01:	00 00 00 00 
				areaSize[pre] = n;
  801c05:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c08:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c0b:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
				bgin = pre;
  801c12:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c15:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  801c18:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c1b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c1e:	01 d0                	add    %edx,%eax
  801c20:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801c23:	75 2c                	jne    801c51 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  801c25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c28:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801c2f:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801c33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c36:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801c3d:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801c41:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c44:	05 00 00 08 00       	add    $0x80000,%eax
  801c49:	c1 e0 0c             	shl    $0xc,%eax
  801c4c:	a3 4c 40 90 00       	mov    %eax,0x90404c
			return NULL; }
  801c51:	b8 00 00 00 00       	mov    $0x0,%eax
  801c56:	eb 03                	jmp    801c5b <smalloc+0x305>
	return (void*)address;
  801c58:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  801c5b:	c9                   	leave  
  801c5c:	c3                   	ret    

00801c5d <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  801c5d:	55                   	push   %ebp
  801c5e:	89 e5                	mov    %esp,%ebp
  801c60:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c63:	e8 7c f8 ff ff       	call   8014e4 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801c68:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c6c:	75 0a                	jne    801c78 <sget+0x1b>
  801c6e:	b8 00 00 00 00       	mov    $0x0,%eax
  801c73:	e9 08 03 00 00       	jmp    801f80 <sget+0x323>
	int size = 0;
  801c78:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801c7f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c82:	83 ec 04             	sub    $0x4,%esp
  801c85:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  801c88:	52                   	push   %edx
  801c89:	ff 75 0c             	pushl  0xc(%ebp)
  801c8c:	50                   	push   %eax
  801c8d:	e8 d0 06 00 00       	call   802362 <sys_get_share_info>
  801c92:	83 c4 10             	add    $0x10,%esp
  801c95:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  801c98:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  801c9c:	78 07                	js     801ca5 <sget+0x48>
  801c9e:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801ca1:	85 c0                	test   %eax,%eax
  801ca3:	7f 0a                	jg     801caf <sget+0x52>
  801ca5:	b8 00 00 00 00       	mov    $0x0,%eax
  801caa:	e9 d1 02 00 00       	jmp    801f80 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  801caf:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801cb6:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801cb9:	89 c2                	mov    %eax,%edx
  801cbb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801cbe:	01 d0                	add    %edx,%eax
  801cc0:	48                   	dec    %eax
  801cc1:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801cc4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801cc7:	ba 00 00 00 00       	mov    $0x0,%edx
  801ccc:	f7 75 d4             	divl   -0x2c(%ebp)
  801ccf:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801cd2:	29 d0                	sub    %edx,%eax
  801cd4:	c1 e8 0c             	shr    $0xc,%eax
  801cd7:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801cda:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801cdf:	05 00 00 00 80       	add    $0x80000000,%eax
  801ce4:	c1 e8 0c             	shr    $0xc,%eax
  801ce7:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  801cea:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801cf1:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  801cf8:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801cff:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  801d06:	eb 64                	jmp    801d6c <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  801d08:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d0b:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801d12:	83 f8 02             	cmp    $0x2,%eax
  801d15:	75 48                	jne    801d5f <sget+0x102>
		if (areaSize[i]==need) {
  801d17:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d1a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d21:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801d24:	75 08                	jne    801d2e <sget+0xd1>
			bgin =i;
  801d26:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d29:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  801d2c:	eb 46                	jmp    801d74 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  801d2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d31:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d38:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801d3b:	76 22                	jbe    801d5f <sget+0x102>
  801d3d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d40:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d47:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801d4a:	76 13                	jbe    801d5f <sget+0x102>
			gindex = i;
  801d4c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d4f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  801d52:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d55:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d5c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  801d5f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d62:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d69:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  801d6c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d6f:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801d72:	72 94                	jb     801d08 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  801d74:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801d78:	75 36                	jne    801db0 <sget+0x153>
  801d7a:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801d7e:	74 30                	je     801db0 <sget+0x153>
	 bgin = gindex;
  801d80:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d83:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  801d86:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d89:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801d8c:	01 c2                	add    %eax,%edx
  801d8e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d91:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801d94:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  801d9b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d9e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801da1:	01 d0                	add    %edx,%eax
  801da3:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801daa:	02 00 00 00 
  801dae:	eb 46                	jmp    801df6 <sget+0x199>
  801db0:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801db4:	75 40                	jne    801df6 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801db6:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801dbb:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801dc0:	29 c2                	sub    %eax,%edx
  801dc2:	89 d0                	mov    %edx,%eax
  801dc4:	c1 e8 0c             	shr    $0xc,%eax
  801dc7:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  801dca:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801dcd:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801dd0:	76 0a                	jbe    801ddc <sget+0x17f>
  801dd2:	b8 00 00 00 00       	mov    $0x0,%eax
  801dd7:	e9 a4 01 00 00       	jmp    801f80 <sget+0x323>
		bgin = usPag;
  801ddc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801ddf:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  801de2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801de5:	c1 e0 0c             	shl    $0xc,%eax
  801de8:	89 c2                	mov    %eax,%edx
  801dea:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801def:	01 d0                	add    %edx,%eax
  801df1:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
	areaSize[bgin] = need;
  801df6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801df9:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801dfc:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin] = AREA_USED;
  801e03:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e06:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801e0d:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  801e11:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e14:	05 00 00 08 00       	add    $0x80000,%eax
  801e19:	c1 e0 0c             	shl    $0xc,%eax
  801e1c:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  801e1f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801e22:	83 ec 08             	sub    $0x8,%esp
  801e25:	50                   	push   %eax
  801e26:	ff 75 d8             	pushl  -0x28(%ebp)
  801e29:	e8 52 05 00 00       	call   802380 <sys_get_shared_object>
  801e2e:	83 c4 10             	add    $0x10,%esp
  801e31:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  801e34:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  801e38:	0f 89 3f 01 00 00    	jns    801f7d <sget+0x320>
		uint32 n = areaSize[bgin];
  801e3e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e41:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e48:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  801e4b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e4e:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801e55:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801e59:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801e5e:	05 00 00 00 80       	add    $0x80000000,%eax
  801e63:	c1 e8 0c             	shr    $0xc,%eax
  801e66:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  801e69:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e6c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e6f:	01 d0                	add    %edx,%eax
  801e71:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  801e74:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801e77:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801e7a:	73 45                	jae    801ec1 <sget+0x264>
  801e7c:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801e7f:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801e86:	83 f8 02             	cmp    $0x2,%eax
  801e89:	75 36                	jne    801ec1 <sget+0x264>
		n += areaSize[next];
  801e8b:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801e8e:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e95:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  801e98:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801e9b:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801ea2:	00 00 00 00 
			areaState[next] = AREA_NONE;
  801ea6:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801ea9:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801eb0:	00 00 00 00 
			areaSize[bgin] = n;}
  801eb4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eb7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801eba:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		uint32 pre = NO_AREA;
  801ec1:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  801ec8:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  801ecf:	eb 13                	jmp    801ee4 <sget+0x287>
			 pre=scann;
  801ed1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ed4:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  801ed7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801eda:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ee1:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  801ee4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ee7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801eea:	72 e5                	jb     801ed1 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  801eec:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801ef0:	74 4b                	je     801f3d <sget+0x2e0>
  801ef2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ef5:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801efc:	83 f8 02             	cmp    $0x2,%eax
  801eff:	75 3c                	jne    801f3d <sget+0x2e0>
			n += areaSize[pre];
  801f01:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f04:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f0b:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  801f0e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f11:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801f18:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  801f1c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f1f:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801f26:	00 00 00 00 
			areaSize[pre]=n;
  801f2a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f2d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f30:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			bgin = pre;}
  801f37:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f3a:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  801f3d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f40:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f43:	01 d0                	add    %edx,%eax
  801f45:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801f48:	75 2c                	jne    801f76 <sget+0x319>
			areaSize[bgin] = 0;
  801f4a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f4d:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801f54:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  801f58:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f5b:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801f62:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801f66:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f69:	05 00 00 08 00       	add    $0x80000,%eax
  801f6e:	c1 e0 0c             	shl    $0xc,%eax
  801f71:	a3 4c 40 90 00       	mov    %eax,0x90404c
		return NULL;
  801f76:	b8 00 00 00 00       	mov    $0x0,%eax
  801f7b:	eb 03                	jmp    801f80 <sget+0x323>
	}
	    return (void*)address;
  801f7d:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  801f80:	c9                   	leave  
  801f81:	c3                   	ret    

00801f82 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801f82:	55                   	push   %ebp
  801f83:	89 e5                	mov    %esp,%ebp
  801f85:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801f88:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  801f8e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f91:	85 c0                	test   %eax,%eax
  801f93:	79 16                	jns    801fab <sfree+0x29>
  801f95:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801f9a:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801f9d:	73 0c                	jae    801fab <sfree+0x29>
  801f9f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fa2:	25 ff 0f 00 00       	and    $0xfff,%eax
  801fa7:	85 c0                	test   %eax,%eax
  801fa9:	74 17                	je     801fc2 <sfree+0x40>
  801fab:	83 ec 04             	sub    $0x4,%esp
  801fae:	68 ab 3b 80 00       	push   $0x803bab
  801fb3:	68 4e 01 00 00       	push   $0x14e
  801fb8:	68 9f 3b 80 00       	push   $0x803b9f
  801fbd:	e8 3e 11 00 00       	call   803100 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  801fc2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fc5:	05 00 00 00 80       	add    $0x80000000,%eax
  801fca:	c1 e8 0c             	shr    $0xc,%eax
  801fcd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  801fd0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fd3:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801fda:	83 f8 01             	cmp    $0x1,%eax
  801fdd:	74 17                	je     801ff6 <sfree+0x74>
  801fdf:	83 ec 04             	sub    $0x4,%esp
  801fe2:	68 ab 3b 80 00       	push   $0x803bab
  801fe7:	68 50 01 00 00       	push   $0x150
  801fec:	68 9f 3b 80 00       	push   $0x803b9f
  801ff1:	e8 0a 11 00 00       	call   803100 <_panic>
	sys_delete_shared_object(0, virtual_address);
  801ff6:	83 ec 08             	sub    $0x8,%esp
  801ff9:	ff 75 08             	pushl  0x8(%ebp)
  801ffc:	6a 00                	push   $0x0
  801ffe:	e8 9a 03 00 00       	call   80239d <sys_delete_shared_object>
  802003:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  802006:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802009:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802010:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  802013:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802016:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  80201d:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802021:	a1 4c 40 90 00       	mov    0x90404c,%eax
  802026:	05 00 00 00 80       	add    $0x80000000,%eax
  80202b:	c1 e8 0c             	shr    $0xc,%eax
  80202e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  802031:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802034:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802037:	01 d0                	add    %edx,%eax
  802039:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  80203c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80203f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802042:	73 45                	jae    802089 <sfree+0x107>
  802044:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802047:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80204e:	83 f8 02             	cmp    $0x2,%eax
  802051:	75 36                	jne    802089 <sfree+0x107>
			n += areaSize[next];
  802053:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802056:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80205d:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  802060:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802063:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  80206a:	00 00 00 00 
			areaState[next] = AREA_NONE;
  80206e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802071:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802078:	00 00 00 00 
			areaSize[start] = n;
  80207c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80207f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802082:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  802089:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  802090:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  802097:	eb 13                	jmp    8020ac <sfree+0x12a>
		prev = k;
  802099:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80209c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  80209f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020a2:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8020a9:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  8020ac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020af:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8020b2:	72 e5                	jb     802099 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  8020b4:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  8020b8:	74 4b                	je     802105 <sfree+0x183>
  8020ba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020bd:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8020c4:	83 f8 02             	cmp    $0x2,%eax
  8020c7:	75 3c                	jne    802105 <sfree+0x183>
		n += areaSize[prev];
  8020c9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020cc:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8020d3:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  8020d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020d9:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8020e0:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8020e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020e7:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8020ee:	00 00 00 00 
		areaSize[prev] = n;
  8020f2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020f5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8020f8:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		start = prev;
  8020ff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802102:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  802105:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802108:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80210b:	01 d0                	add    %edx,%eax
  80210d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802110:	75 2c                	jne    80213e <sfree+0x1bc>
		areaSize[start] = 0;
  802112:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802115:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  80211c:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802120:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802123:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80212a:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  80212e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802131:	05 00 00 08 00       	add    $0x80000,%eax
  802136:	c1 e0 0c             	shl    $0xc,%eax
  802139:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
}
  80213e:	90                   	nop
  80213f:	c9                   	leave  
  802140:	c3                   	ret    

00802141 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802141:	55                   	push   %ebp
  802142:	89 e5                	mov    %esp,%ebp
  802144:	57                   	push   %edi
  802145:	56                   	push   %esi
  802146:	53                   	push   %ebx
  802147:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80214a:	8b 45 08             	mov    0x8(%ebp),%eax
  80214d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802150:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802153:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802156:	8b 7d 18             	mov    0x18(%ebp),%edi
  802159:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80215c:	cd 30                	int    $0x30
  80215e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802161:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802164:	83 c4 10             	add    $0x10,%esp
  802167:	5b                   	pop    %ebx
  802168:	5e                   	pop    %esi
  802169:	5f                   	pop    %edi
  80216a:	5d                   	pop    %ebp
  80216b:	c3                   	ret    

0080216c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80216c:	55                   	push   %ebp
  80216d:	89 e5                	mov    %esp,%ebp
  80216f:	83 ec 04             	sub    $0x4,%esp
  802172:	8b 45 10             	mov    0x10(%ebp),%eax
  802175:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802178:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80217b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80217f:	8b 45 08             	mov    0x8(%ebp),%eax
  802182:	6a 00                	push   $0x0
  802184:	51                   	push   %ecx
  802185:	52                   	push   %edx
  802186:	ff 75 0c             	pushl  0xc(%ebp)
  802189:	50                   	push   %eax
  80218a:	6a 00                	push   $0x0
  80218c:	e8 b0 ff ff ff       	call   802141 <syscall>
  802191:	83 c4 18             	add    $0x18,%esp
}
  802194:	90                   	nop
  802195:	c9                   	leave  
  802196:	c3                   	ret    

00802197 <sys_cgetc>:

int
sys_cgetc(void)
{
  802197:	55                   	push   %ebp
  802198:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80219a:	6a 00                	push   $0x0
  80219c:	6a 00                	push   $0x0
  80219e:	6a 00                	push   $0x0
  8021a0:	6a 00                	push   $0x0
  8021a2:	6a 00                	push   $0x0
  8021a4:	6a 02                	push   $0x2
  8021a6:	e8 96 ff ff ff       	call   802141 <syscall>
  8021ab:	83 c4 18             	add    $0x18,%esp
}
  8021ae:	c9                   	leave  
  8021af:	c3                   	ret    

008021b0 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8021b0:	55                   	push   %ebp
  8021b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8021b3:	6a 00                	push   $0x0
  8021b5:	6a 00                	push   $0x0
  8021b7:	6a 00                	push   $0x0
  8021b9:	6a 00                	push   $0x0
  8021bb:	6a 00                	push   $0x0
  8021bd:	6a 03                	push   $0x3
  8021bf:	e8 7d ff ff ff       	call   802141 <syscall>
  8021c4:	83 c4 18             	add    $0x18,%esp
}
  8021c7:	90                   	nop
  8021c8:	c9                   	leave  
  8021c9:	c3                   	ret    

008021ca <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8021ca:	55                   	push   %ebp
  8021cb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8021cd:	6a 00                	push   $0x0
  8021cf:	6a 00                	push   $0x0
  8021d1:	6a 00                	push   $0x0
  8021d3:	6a 00                	push   $0x0
  8021d5:	6a 00                	push   $0x0
  8021d7:	6a 04                	push   $0x4
  8021d9:	e8 63 ff ff ff       	call   802141 <syscall>
  8021de:	83 c4 18             	add    $0x18,%esp
}
  8021e1:	90                   	nop
  8021e2:	c9                   	leave  
  8021e3:	c3                   	ret    

008021e4 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8021e4:	55                   	push   %ebp
  8021e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8021e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ed:	6a 00                	push   $0x0
  8021ef:	6a 00                	push   $0x0
  8021f1:	6a 00                	push   $0x0
  8021f3:	52                   	push   %edx
  8021f4:	50                   	push   %eax
  8021f5:	6a 08                	push   $0x8
  8021f7:	e8 45 ff ff ff       	call   802141 <syscall>
  8021fc:	83 c4 18             	add    $0x18,%esp
}
  8021ff:	c9                   	leave  
  802200:	c3                   	ret    

00802201 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802201:	55                   	push   %ebp
  802202:	89 e5                	mov    %esp,%ebp
  802204:	56                   	push   %esi
  802205:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802206:	8b 75 18             	mov    0x18(%ebp),%esi
  802209:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80220c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80220f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802212:	8b 45 08             	mov    0x8(%ebp),%eax
  802215:	56                   	push   %esi
  802216:	53                   	push   %ebx
  802217:	51                   	push   %ecx
  802218:	52                   	push   %edx
  802219:	50                   	push   %eax
  80221a:	6a 09                	push   $0x9
  80221c:	e8 20 ff ff ff       	call   802141 <syscall>
  802221:	83 c4 18             	add    $0x18,%esp
}
  802224:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802227:	5b                   	pop    %ebx
  802228:	5e                   	pop    %esi
  802229:	5d                   	pop    %ebp
  80222a:	c3                   	ret    

0080222b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80222b:	55                   	push   %ebp
  80222c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80222e:	6a 00                	push   $0x0
  802230:	6a 00                	push   $0x0
  802232:	6a 00                	push   $0x0
  802234:	6a 00                	push   $0x0
  802236:	ff 75 08             	pushl  0x8(%ebp)
  802239:	6a 0a                	push   $0xa
  80223b:	e8 01 ff ff ff       	call   802141 <syscall>
  802240:	83 c4 18             	add    $0x18,%esp
}
  802243:	c9                   	leave  
  802244:	c3                   	ret    

00802245 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802245:	55                   	push   %ebp
  802246:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802248:	6a 00                	push   $0x0
  80224a:	6a 00                	push   $0x0
  80224c:	6a 00                	push   $0x0
  80224e:	ff 75 0c             	pushl  0xc(%ebp)
  802251:	ff 75 08             	pushl  0x8(%ebp)
  802254:	6a 0b                	push   $0xb
  802256:	e8 e6 fe ff ff       	call   802141 <syscall>
  80225b:	83 c4 18             	add    $0x18,%esp
}
  80225e:	c9                   	leave  
  80225f:	c3                   	ret    

00802260 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802260:	55                   	push   %ebp
  802261:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802263:	6a 00                	push   $0x0
  802265:	6a 00                	push   $0x0
  802267:	6a 00                	push   $0x0
  802269:	6a 00                	push   $0x0
  80226b:	6a 00                	push   $0x0
  80226d:	6a 0c                	push   $0xc
  80226f:	e8 cd fe ff ff       	call   802141 <syscall>
  802274:	83 c4 18             	add    $0x18,%esp
}
  802277:	c9                   	leave  
  802278:	c3                   	ret    

00802279 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802279:	55                   	push   %ebp
  80227a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80227c:	6a 00                	push   $0x0
  80227e:	6a 00                	push   $0x0
  802280:	6a 00                	push   $0x0
  802282:	6a 00                	push   $0x0
  802284:	6a 00                	push   $0x0
  802286:	6a 0d                	push   $0xd
  802288:	e8 b4 fe ff ff       	call   802141 <syscall>
  80228d:	83 c4 18             	add    $0x18,%esp
}
  802290:	c9                   	leave  
  802291:	c3                   	ret    

00802292 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802292:	55                   	push   %ebp
  802293:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802295:	6a 00                	push   $0x0
  802297:	6a 00                	push   $0x0
  802299:	6a 00                	push   $0x0
  80229b:	6a 00                	push   $0x0
  80229d:	6a 00                	push   $0x0
  80229f:	6a 0e                	push   $0xe
  8022a1:	e8 9b fe ff ff       	call   802141 <syscall>
  8022a6:	83 c4 18             	add    $0x18,%esp
}
  8022a9:	c9                   	leave  
  8022aa:	c3                   	ret    

008022ab <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8022ab:	55                   	push   %ebp
  8022ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8022ae:	6a 00                	push   $0x0
  8022b0:	6a 00                	push   $0x0
  8022b2:	6a 00                	push   $0x0
  8022b4:	6a 00                	push   $0x0
  8022b6:	6a 00                	push   $0x0
  8022b8:	6a 0f                	push   $0xf
  8022ba:	e8 82 fe ff ff       	call   802141 <syscall>
  8022bf:	83 c4 18             	add    $0x18,%esp
}
  8022c2:	c9                   	leave  
  8022c3:	c3                   	ret    

008022c4 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8022c4:	55                   	push   %ebp
  8022c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8022c7:	6a 00                	push   $0x0
  8022c9:	6a 00                	push   $0x0
  8022cb:	6a 00                	push   $0x0
  8022cd:	6a 00                	push   $0x0
  8022cf:	ff 75 08             	pushl  0x8(%ebp)
  8022d2:	6a 10                	push   $0x10
  8022d4:	e8 68 fe ff ff       	call   802141 <syscall>
  8022d9:	83 c4 18             	add    $0x18,%esp
}
  8022dc:	c9                   	leave  
  8022dd:	c3                   	ret    

008022de <sys_scarce_memory>:

void sys_scarce_memory()
{
  8022de:	55                   	push   %ebp
  8022df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8022e1:	6a 00                	push   $0x0
  8022e3:	6a 00                	push   $0x0
  8022e5:	6a 00                	push   $0x0
  8022e7:	6a 00                	push   $0x0
  8022e9:	6a 00                	push   $0x0
  8022eb:	6a 11                	push   $0x11
  8022ed:	e8 4f fe ff ff       	call   802141 <syscall>
  8022f2:	83 c4 18             	add    $0x18,%esp
}
  8022f5:	90                   	nop
  8022f6:	c9                   	leave  
  8022f7:	c3                   	ret    

008022f8 <sys_cputc>:

void
sys_cputc(const char c)
{
  8022f8:	55                   	push   %ebp
  8022f9:	89 e5                	mov    %esp,%ebp
  8022fb:	83 ec 04             	sub    $0x4,%esp
  8022fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802301:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802304:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802308:	6a 00                	push   $0x0
  80230a:	6a 00                	push   $0x0
  80230c:	6a 00                	push   $0x0
  80230e:	6a 00                	push   $0x0
  802310:	50                   	push   %eax
  802311:	6a 01                	push   $0x1
  802313:	e8 29 fe ff ff       	call   802141 <syscall>
  802318:	83 c4 18             	add    $0x18,%esp
}
  80231b:	90                   	nop
  80231c:	c9                   	leave  
  80231d:	c3                   	ret    

0080231e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80231e:	55                   	push   %ebp
  80231f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802321:	6a 00                	push   $0x0
  802323:	6a 00                	push   $0x0
  802325:	6a 00                	push   $0x0
  802327:	6a 00                	push   $0x0
  802329:	6a 00                	push   $0x0
  80232b:	6a 14                	push   $0x14
  80232d:	e8 0f fe ff ff       	call   802141 <syscall>
  802332:	83 c4 18             	add    $0x18,%esp
}
  802335:	90                   	nop
  802336:	c9                   	leave  
  802337:	c3                   	ret    

00802338 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802338:	55                   	push   %ebp
  802339:	89 e5                	mov    %esp,%ebp
  80233b:	83 ec 04             	sub    $0x4,%esp
  80233e:	8b 45 10             	mov    0x10(%ebp),%eax
  802341:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802344:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802347:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80234b:	8b 45 08             	mov    0x8(%ebp),%eax
  80234e:	6a 00                	push   $0x0
  802350:	51                   	push   %ecx
  802351:	52                   	push   %edx
  802352:	ff 75 0c             	pushl  0xc(%ebp)
  802355:	50                   	push   %eax
  802356:	6a 15                	push   $0x15
  802358:	e8 e4 fd ff ff       	call   802141 <syscall>
  80235d:	83 c4 18             	add    $0x18,%esp
}
  802360:	c9                   	leave  
  802361:	c3                   	ret    

00802362 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802362:	55                   	push   %ebp
  802363:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802365:	8b 55 10             	mov    0x10(%ebp),%edx
  802368:	8b 45 0c             	mov    0xc(%ebp),%eax
  80236b:	6a 00                	push   $0x0
  80236d:	6a 00                	push   $0x0
  80236f:	52                   	push   %edx
  802370:	50                   	push   %eax
  802371:	ff 75 08             	pushl  0x8(%ebp)
  802374:	6a 16                	push   $0x16
  802376:	e8 c6 fd ff ff       	call   802141 <syscall>
  80237b:	83 c4 18             	add    $0x18,%esp
}
  80237e:	c9                   	leave  
  80237f:	c3                   	ret    

00802380 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802380:	55                   	push   %ebp
  802381:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802383:	8b 55 0c             	mov    0xc(%ebp),%edx
  802386:	8b 45 08             	mov    0x8(%ebp),%eax
  802389:	6a 00                	push   $0x0
  80238b:	6a 00                	push   $0x0
  80238d:	6a 00                	push   $0x0
  80238f:	52                   	push   %edx
  802390:	50                   	push   %eax
  802391:	6a 17                	push   $0x17
  802393:	e8 a9 fd ff ff       	call   802141 <syscall>
  802398:	83 c4 18             	add    $0x18,%esp
}
  80239b:	c9                   	leave  
  80239c:	c3                   	ret    

0080239d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80239d:	55                   	push   %ebp
  80239e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8023a0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a6:	6a 00                	push   $0x0
  8023a8:	6a 00                	push   $0x0
  8023aa:	6a 00                	push   $0x0
  8023ac:	52                   	push   %edx
  8023ad:	50                   	push   %eax
  8023ae:	6a 18                	push   $0x18
  8023b0:	e8 8c fd ff ff       	call   802141 <syscall>
  8023b5:	83 c4 18             	add    $0x18,%esp
}
  8023b8:	c9                   	leave  
  8023b9:	c3                   	ret    

008023ba <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8023ba:	55                   	push   %ebp
  8023bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8023bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c0:	6a 00                	push   $0x0
  8023c2:	ff 75 14             	pushl  0x14(%ebp)
  8023c5:	ff 75 10             	pushl  0x10(%ebp)
  8023c8:	ff 75 0c             	pushl  0xc(%ebp)
  8023cb:	50                   	push   %eax
  8023cc:	6a 19                	push   $0x19
  8023ce:	e8 6e fd ff ff       	call   802141 <syscall>
  8023d3:	83 c4 18             	add    $0x18,%esp
}
  8023d6:	c9                   	leave  
  8023d7:	c3                   	ret    

008023d8 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8023d8:	55                   	push   %ebp
  8023d9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8023db:	8b 45 08             	mov    0x8(%ebp),%eax
  8023de:	6a 00                	push   $0x0
  8023e0:	6a 00                	push   $0x0
  8023e2:	6a 00                	push   $0x0
  8023e4:	6a 00                	push   $0x0
  8023e6:	50                   	push   %eax
  8023e7:	6a 1a                	push   $0x1a
  8023e9:	e8 53 fd ff ff       	call   802141 <syscall>
  8023ee:	83 c4 18             	add    $0x18,%esp
}
  8023f1:	90                   	nop
  8023f2:	c9                   	leave  
  8023f3:	c3                   	ret    

008023f4 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8023f4:	55                   	push   %ebp
  8023f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8023f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023fa:	6a 00                	push   $0x0
  8023fc:	6a 00                	push   $0x0
  8023fe:	6a 00                	push   $0x0
  802400:	6a 00                	push   $0x0
  802402:	50                   	push   %eax
  802403:	6a 1b                	push   $0x1b
  802405:	e8 37 fd ff ff       	call   802141 <syscall>
  80240a:	83 c4 18             	add    $0x18,%esp
}
  80240d:	c9                   	leave  
  80240e:	c3                   	ret    

0080240f <sys_getenvid>:

int32 sys_getenvid(void)
{
  80240f:	55                   	push   %ebp
  802410:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802412:	6a 00                	push   $0x0
  802414:	6a 00                	push   $0x0
  802416:	6a 00                	push   $0x0
  802418:	6a 00                	push   $0x0
  80241a:	6a 00                	push   $0x0
  80241c:	6a 05                	push   $0x5
  80241e:	e8 1e fd ff ff       	call   802141 <syscall>
  802423:	83 c4 18             	add    $0x18,%esp
}
  802426:	c9                   	leave  
  802427:	c3                   	ret    

00802428 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802428:	55                   	push   %ebp
  802429:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80242b:	6a 00                	push   $0x0
  80242d:	6a 00                	push   $0x0
  80242f:	6a 00                	push   $0x0
  802431:	6a 00                	push   $0x0
  802433:	6a 00                	push   $0x0
  802435:	6a 06                	push   $0x6
  802437:	e8 05 fd ff ff       	call   802141 <syscall>
  80243c:	83 c4 18             	add    $0x18,%esp
}
  80243f:	c9                   	leave  
  802440:	c3                   	ret    

00802441 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802441:	55                   	push   %ebp
  802442:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802444:	6a 00                	push   $0x0
  802446:	6a 00                	push   $0x0
  802448:	6a 00                	push   $0x0
  80244a:	6a 00                	push   $0x0
  80244c:	6a 00                	push   $0x0
  80244e:	6a 07                	push   $0x7
  802450:	e8 ec fc ff ff       	call   802141 <syscall>
  802455:	83 c4 18             	add    $0x18,%esp
}
  802458:	c9                   	leave  
  802459:	c3                   	ret    

0080245a <sys_exit_env>:


void sys_exit_env(void)
{
  80245a:	55                   	push   %ebp
  80245b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80245d:	6a 00                	push   $0x0
  80245f:	6a 00                	push   $0x0
  802461:	6a 00                	push   $0x0
  802463:	6a 00                	push   $0x0
  802465:	6a 00                	push   $0x0
  802467:	6a 1c                	push   $0x1c
  802469:	e8 d3 fc ff ff       	call   802141 <syscall>
  80246e:	83 c4 18             	add    $0x18,%esp
}
  802471:	90                   	nop
  802472:	c9                   	leave  
  802473:	c3                   	ret    

00802474 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802474:	55                   	push   %ebp
  802475:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802477:	6a 00                	push   $0x0
  802479:	6a 00                	push   $0x0
  80247b:	ff 75 10             	pushl  0x10(%ebp)
  80247e:	ff 75 0c             	pushl  0xc(%ebp)
  802481:	ff 75 08             	pushl  0x8(%ebp)
  802484:	6a 13                	push   $0x13
  802486:	e8 b6 fc ff ff       	call   802141 <syscall>
  80248b:	83 c4 18             	add    $0x18,%esp
	return ;
  80248e:	90                   	nop
}
  80248f:	c9                   	leave  
  802490:	c3                   	ret    

00802491 <sys_rcr2>:
uint32 sys_rcr2()
{
  802491:	55                   	push   %ebp
  802492:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802494:	6a 00                	push   $0x0
  802496:	6a 00                	push   $0x0
  802498:	6a 00                	push   $0x0
  80249a:	6a 00                	push   $0x0
  80249c:	6a 00                	push   $0x0
  80249e:	6a 1e                	push   $0x1e
  8024a0:	e8 9c fc ff ff       	call   802141 <syscall>
  8024a5:	83 c4 18             	add    $0x18,%esp
}
  8024a8:	c9                   	leave  
  8024a9:	c3                   	ret    

008024aa <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8024aa:	55                   	push   %ebp
  8024ab:	89 e5                	mov    %esp,%ebp
  8024ad:	83 ec 04             	sub    $0x4,%esp
  8024b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8024b6:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8024ba:	6a 00                	push   $0x0
  8024bc:	6a 00                	push   $0x0
  8024be:	6a 00                	push   $0x0
  8024c0:	6a 00                	push   $0x0
  8024c2:	50                   	push   %eax
  8024c3:	6a 1f                	push   $0x1f
  8024c5:	e8 77 fc ff ff       	call   802141 <syscall>
  8024ca:	83 c4 18             	add    $0x18,%esp
	return ;
  8024cd:	90                   	nop
}
  8024ce:	c9                   	leave  
  8024cf:	c3                   	ret    

008024d0 <rsttst>:
void rsttst()
{
  8024d0:	55                   	push   %ebp
  8024d1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8024d3:	6a 00                	push   $0x0
  8024d5:	6a 00                	push   $0x0
  8024d7:	6a 00                	push   $0x0
  8024d9:	6a 00                	push   $0x0
  8024db:	6a 00                	push   $0x0
  8024dd:	6a 21                	push   $0x21
  8024df:	e8 5d fc ff ff       	call   802141 <syscall>
  8024e4:	83 c4 18             	add    $0x18,%esp
	return ;
  8024e7:	90                   	nop
}
  8024e8:	c9                   	leave  
  8024e9:	c3                   	ret    

008024ea <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8024ea:	55                   	push   %ebp
  8024eb:	89 e5                	mov    %esp,%ebp
  8024ed:	83 ec 04             	sub    $0x4,%esp
  8024f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8024f3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8024f6:	8b 55 18             	mov    0x18(%ebp),%edx
  8024f9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8024fd:	52                   	push   %edx
  8024fe:	50                   	push   %eax
  8024ff:	ff 75 10             	pushl  0x10(%ebp)
  802502:	ff 75 0c             	pushl  0xc(%ebp)
  802505:	ff 75 08             	pushl  0x8(%ebp)
  802508:	6a 20                	push   $0x20
  80250a:	e8 32 fc ff ff       	call   802141 <syscall>
  80250f:	83 c4 18             	add    $0x18,%esp
	return ;
  802512:	90                   	nop
}
  802513:	c9                   	leave  
  802514:	c3                   	ret    

00802515 <chktst>:
void chktst(uint32 n)
{
  802515:	55                   	push   %ebp
  802516:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802518:	6a 00                	push   $0x0
  80251a:	6a 00                	push   $0x0
  80251c:	6a 00                	push   $0x0
  80251e:	6a 00                	push   $0x0
  802520:	ff 75 08             	pushl  0x8(%ebp)
  802523:	6a 22                	push   $0x22
  802525:	e8 17 fc ff ff       	call   802141 <syscall>
  80252a:	83 c4 18             	add    $0x18,%esp
	return ;
  80252d:	90                   	nop
}
  80252e:	c9                   	leave  
  80252f:	c3                   	ret    

00802530 <inctst>:

void inctst()
{
  802530:	55                   	push   %ebp
  802531:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802533:	6a 00                	push   $0x0
  802535:	6a 00                	push   $0x0
  802537:	6a 00                	push   $0x0
  802539:	6a 00                	push   $0x0
  80253b:	6a 00                	push   $0x0
  80253d:	6a 23                	push   $0x23
  80253f:	e8 fd fb ff ff       	call   802141 <syscall>
  802544:	83 c4 18             	add    $0x18,%esp
	return ;
  802547:	90                   	nop
}
  802548:	c9                   	leave  
  802549:	c3                   	ret    

0080254a <gettst>:
uint32 gettst()
{
  80254a:	55                   	push   %ebp
  80254b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80254d:	6a 00                	push   $0x0
  80254f:	6a 00                	push   $0x0
  802551:	6a 00                	push   $0x0
  802553:	6a 00                	push   $0x0
  802555:	6a 00                	push   $0x0
  802557:	6a 24                	push   $0x24
  802559:	e8 e3 fb ff ff       	call   802141 <syscall>
  80255e:	83 c4 18             	add    $0x18,%esp
}
  802561:	c9                   	leave  
  802562:	c3                   	ret    

00802563 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802563:	55                   	push   %ebp
  802564:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802566:	6a 00                	push   $0x0
  802568:	6a 00                	push   $0x0
  80256a:	6a 00                	push   $0x0
  80256c:	6a 00                	push   $0x0
  80256e:	6a 00                	push   $0x0
  802570:	6a 25                	push   $0x25
  802572:	e8 ca fb ff ff       	call   802141 <syscall>
  802577:	83 c4 18             	add    $0x18,%esp
  80257a:	a3 48 40 90 00       	mov    %eax,0x904048
	return uheapPlaceStrategy ;
  80257f:	a1 48 40 90 00       	mov    0x904048,%eax
}
  802584:	c9                   	leave  
  802585:	c3                   	ret    

00802586 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802586:	55                   	push   %ebp
  802587:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802589:	8b 45 08             	mov    0x8(%ebp),%eax
  80258c:	a3 48 40 90 00       	mov    %eax,0x904048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802591:	6a 00                	push   $0x0
  802593:	6a 00                	push   $0x0
  802595:	6a 00                	push   $0x0
  802597:	6a 00                	push   $0x0
  802599:	ff 75 08             	pushl  0x8(%ebp)
  80259c:	6a 26                	push   $0x26
  80259e:	e8 9e fb ff ff       	call   802141 <syscall>
  8025a3:	83 c4 18             	add    $0x18,%esp
	return ;
  8025a6:	90                   	nop
}
  8025a7:	c9                   	leave  
  8025a8:	c3                   	ret    

008025a9 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8025a9:	55                   	push   %ebp
  8025aa:	89 e5                	mov    %esp,%ebp
  8025ac:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8025ad:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8025b0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8025b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b9:	6a 00                	push   $0x0
  8025bb:	53                   	push   %ebx
  8025bc:	51                   	push   %ecx
  8025bd:	52                   	push   %edx
  8025be:	50                   	push   %eax
  8025bf:	6a 27                	push   $0x27
  8025c1:	e8 7b fb ff ff       	call   802141 <syscall>
  8025c6:	83 c4 18             	add    $0x18,%esp
}
  8025c9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8025cc:	c9                   	leave  
  8025cd:	c3                   	ret    

008025ce <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8025ce:	55                   	push   %ebp
  8025cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8025d1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d7:	6a 00                	push   $0x0
  8025d9:	6a 00                	push   $0x0
  8025db:	6a 00                	push   $0x0
  8025dd:	52                   	push   %edx
  8025de:	50                   	push   %eax
  8025df:	6a 28                	push   $0x28
  8025e1:	e8 5b fb ff ff       	call   802141 <syscall>
  8025e6:	83 c4 18             	add    $0x18,%esp
}
  8025e9:	c9                   	leave  
  8025ea:	c3                   	ret    

008025eb <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8025eb:	55                   	push   %ebp
  8025ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8025ee:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8025f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f7:	6a 00                	push   $0x0
  8025f9:	51                   	push   %ecx
  8025fa:	ff 75 10             	pushl  0x10(%ebp)
  8025fd:	52                   	push   %edx
  8025fe:	50                   	push   %eax
  8025ff:	6a 29                	push   $0x29
  802601:	e8 3b fb ff ff       	call   802141 <syscall>
  802606:	83 c4 18             	add    $0x18,%esp
}
  802609:	c9                   	leave  
  80260a:	c3                   	ret    

0080260b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80260b:	55                   	push   %ebp
  80260c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80260e:	6a 00                	push   $0x0
  802610:	6a 00                	push   $0x0
  802612:	ff 75 10             	pushl  0x10(%ebp)
  802615:	ff 75 0c             	pushl  0xc(%ebp)
  802618:	ff 75 08             	pushl  0x8(%ebp)
  80261b:	6a 12                	push   $0x12
  80261d:	e8 1f fb ff ff       	call   802141 <syscall>
  802622:	83 c4 18             	add    $0x18,%esp
	return ;
  802625:	90                   	nop
}
  802626:	c9                   	leave  
  802627:	c3                   	ret    

00802628 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802628:	55                   	push   %ebp
  802629:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80262b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80262e:	8b 45 08             	mov    0x8(%ebp),%eax
  802631:	6a 00                	push   $0x0
  802633:	6a 00                	push   $0x0
  802635:	6a 00                	push   $0x0
  802637:	52                   	push   %edx
  802638:	50                   	push   %eax
  802639:	6a 2a                	push   $0x2a
  80263b:	e8 01 fb ff ff       	call   802141 <syscall>
  802640:	83 c4 18             	add    $0x18,%esp
	return;
  802643:	90                   	nop
}
  802644:	c9                   	leave  
  802645:	c3                   	ret    

00802646 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802646:	55                   	push   %ebp
  802647:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802649:	6a 00                	push   $0x0
  80264b:	6a 00                	push   $0x0
  80264d:	6a 00                	push   $0x0
  80264f:	6a 00                	push   $0x0
  802651:	6a 00                	push   $0x0
  802653:	6a 2b                	push   $0x2b
  802655:	e8 e7 fa ff ff       	call   802141 <syscall>
  80265a:	83 c4 18             	add    $0x18,%esp
}
  80265d:	c9                   	leave  
  80265e:	c3                   	ret    

0080265f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80265f:	55                   	push   %ebp
  802660:	89 e5                	mov    %esp,%ebp
  802662:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802665:	83 ec 04             	sub    $0x4,%esp
  802668:	68 c3 3b 80 00       	push   $0x803bc3
  80266d:	68 0a 01 00 00       	push   $0x10a
  802672:	68 d3 3b 80 00       	push   $0x803bd3
  802677:	e8 84 0a 00 00       	call   803100 <_panic>

0080267c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80267c:	55                   	push   %ebp
  80267d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80267f:	6a 00                	push   $0x0
  802681:	6a 00                	push   $0x0
  802683:	6a 00                	push   $0x0
  802685:	ff 75 0c             	pushl  0xc(%ebp)
  802688:	ff 75 08             	pushl  0x8(%ebp)
  80268b:	6a 33                	push   $0x33
  80268d:	e8 af fa ff ff       	call   802141 <syscall>
  802692:	83 c4 18             	add    $0x18,%esp
	return;
  802695:	90                   	nop
}
  802696:	c9                   	leave  
  802697:	c3                   	ret    

00802698 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802698:	55                   	push   %ebp
  802699:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80269b:	6a 00                	push   $0x0
  80269d:	6a 00                	push   $0x0
  80269f:	6a 00                	push   $0x0
  8026a1:	ff 75 0c             	pushl  0xc(%ebp)
  8026a4:	ff 75 08             	pushl  0x8(%ebp)
  8026a7:	6a 34                	push   $0x34
  8026a9:	e8 93 fa ff ff       	call   802141 <syscall>
  8026ae:	83 c4 18             	add    $0x18,%esp
	return ;
  8026b1:	90                   	nop
}
  8026b2:	c9                   	leave  
  8026b3:	c3                   	ret    

008026b4 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8026b4:	55                   	push   %ebp
  8026b5:	89 e5                	mov    %esp,%ebp
  8026b7:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8026ba:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8026c1:	eb 36                	jmp    8026f9 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8026c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8026c6:	c1 e0 04             	shl    $0x4,%eax
  8026c9:	05 60 40 90 00       	add    $0x904060,%eax
  8026ce:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8026d4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8026d7:	c1 e0 04             	shl    $0x4,%eax
  8026da:	05 64 40 90 00       	add    $0x904064,%eax
  8026df:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8026e5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8026e8:	c1 e0 04             	shl    $0x4,%eax
  8026eb:	05 6c 40 90 00       	add    $0x90406c,%eax
  8026f0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8026f6:	ff 45 fc             	incl   -0x4(%ebp)
  8026f9:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8026fd:	7e c4                	jle    8026c3 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8026ff:	90                   	nop
  802700:	c9                   	leave  
  802701:	c3                   	ret    

00802702 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802702:	55                   	push   %ebp
  802703:	89 e5                	mov    %esp,%ebp
  802705:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802708:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80270f:	eb 24                	jmp    802735 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802711:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802714:	c1 e0 04             	shl    $0x4,%eax
  802717:	05 6c 40 90 00       	add    $0x90406c,%eax
  80271c:	8b 00                	mov    (%eax),%eax
  80271e:	83 ec 04             	sub    $0x4,%esp
  802721:	50                   	push   %eax
  802722:	ff 75 f4             	pushl  -0xc(%ebp)
  802725:	68 e4 3b 80 00       	push   $0x803be4
  80272a:	e8 d0 de ff ff       	call   8005ff <cprintf>
  80272f:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802732:	ff 45 f4             	incl   -0xc(%ebp)
  802735:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802739:	7e d6                	jle    802711 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80273b:	90                   	nop
  80273c:	c9                   	leave  
  80273d:	c3                   	ret    

0080273e <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  80273e:	55                   	push   %ebp
  80273f:	89 e5                	mov    %esp,%ebp
  802741:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  802744:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802748:	75 07                	jne    802751 <get_block_size+0x13>
  80274a:	b8 00 00 00 00       	mov    $0x0,%eax
  80274f:	eb 1c                	jmp    80276d <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802751:	8b 45 08             	mov    0x8(%ebp),%eax
  802754:	83 e8 0a             	sub    $0xa,%eax
  802757:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  80275a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80275d:	8a 00                	mov    (%eax),%al
  80275f:	0f b6 c0             	movzbl %al,%eax
  802762:	ba 01 00 00 00       	mov    $0x1,%edx
  802767:	88 c1                	mov    %al,%cl
  802769:	d3 e2                	shl    %cl,%edx
  80276b:	89 d0                	mov    %edx,%eax
}
  80276d:	c9                   	leave  
  80276e:	c3                   	ret    

0080276f <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  80276f:	55                   	push   %ebp
  802770:	89 e5                	mov    %esp,%ebp
  802772:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  802775:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802779:	74 09                	je     802784 <alloc_block+0x15>
  80277b:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802782:	76 0a                	jbe    80278e <alloc_block+0x1f>
  802784:	b8 00 00 00 00       	mov    $0x0,%eax
  802789:	e9 45 03 00 00       	jmp    802ad3 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  80278e:	8b 45 08             	mov    0x8(%ebp),%eax
  802791:	83 c0 0a             	add    $0xa,%eax
  802794:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802797:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  80279b:	eb 1b                	jmp    8027b8 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  80279d:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  8027a1:	ba 01 00 00 00       	mov    $0x1,%edx
  8027a6:	88 c1                	mov    %al,%cl
  8027a8:	d3 e2                	shl    %cl,%edx
  8027aa:	89 d0                	mov    %edx,%eax
  8027ac:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8027af:	73 0f                	jae    8027c0 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  8027b1:	8a 45 f7             	mov    -0x9(%ebp),%al
  8027b4:	40                   	inc    %eax
  8027b5:	88 45 f7             	mov    %al,-0x9(%ebp)
  8027b8:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8027bc:	76 df                	jbe    80279d <alloc_block+0x2e>
  8027be:	eb 01                	jmp    8027c1 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  8027c0:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  8027c1:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8027c5:	76 0a                	jbe    8027d1 <alloc_block+0x62>
  8027c7:	b8 00 00 00 00       	mov    $0x0,%eax
  8027cc:	e9 02 03 00 00       	jmp    802ad3 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8027d1:	8a 45 f7             	mov    -0x9(%ebp),%al
  8027d4:	88 45 f6             	mov    %al,-0xa(%ebp)
  8027d7:	eb 19                	jmp    8027f2 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8027d9:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8027dd:	c1 e0 04             	shl    $0x4,%eax
  8027e0:	05 60 40 90 00       	add    $0x904060,%eax
  8027e5:	8b 00                	mov    (%eax),%eax
  8027e7:	85 c0                	test   %eax,%eax
  8027e9:	75 0f                	jne    8027fa <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8027eb:	8a 45 f6             	mov    -0xa(%ebp),%al
  8027ee:	40                   	inc    %eax
  8027ef:	88 45 f6             	mov    %al,-0xa(%ebp)
  8027f2:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8027f6:	76 e1                	jbe    8027d9 <alloc_block+0x6a>
  8027f8:	eb 01                	jmp    8027fb <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8027fa:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  8027fb:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8027ff:	0f 86 0b 01 00 00    	jbe    802910 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802805:	e8 19 ed ff ff       	call   801523 <create_buddy_space>
  80280a:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  80280d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802811:	75 0a                	jne    80281d <alloc_block+0xae>
  802813:	b8 00 00 00 00       	mov    $0x0,%eax
  802818:	e9 b6 02 00 00       	jmp    802ad3 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  80281d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802820:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802823:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802826:	05 00 08 00 00       	add    $0x800,%eax
  80282b:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  80282e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802831:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  802834:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802837:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  80283b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80283e:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  802841:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802844:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802848:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80284c:	75 14                	jne    802862 <alloc_block+0xf3>
  80284e:	83 ec 04             	sub    $0x4,%esp
  802851:	68 f4 3b 80 00       	push   $0x803bf4
  802856:	6a 55                	push   $0x55
  802858:	68 17 3c 80 00       	push   $0x803c17
  80285d:	e8 9e 08 00 00       	call   803100 <_panic>
  802862:	8b 15 10 41 90 00    	mov    0x904110,%edx
  802868:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80286b:	89 50 02             	mov    %edx,0x2(%eax)
  80286e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802871:	8b 40 02             	mov    0x2(%eax),%eax
  802874:	85 c0                	test   %eax,%eax
  802876:	74 0d                	je     802885 <alloc_block+0x116>
  802878:	a1 10 41 90 00       	mov    0x904110,%eax
  80287d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802880:	89 50 06             	mov    %edx,0x6(%eax)
  802883:	eb 08                	jmp    80288d <alloc_block+0x11e>
  802885:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802888:	a3 14 41 90 00       	mov    %eax,0x904114
  80288d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802890:	a3 10 41 90 00       	mov    %eax,0x904110
  802895:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802898:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80289f:	a1 1c 41 90 00       	mov    0x90411c,%eax
  8028a4:	40                   	inc    %eax
  8028a5:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  8028aa:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8028ae:	75 14                	jne    8028c4 <alloc_block+0x155>
  8028b0:	83 ec 04             	sub    $0x4,%esp
  8028b3:	68 f4 3b 80 00       	push   $0x803bf4
  8028b8:	6a 56                	push   $0x56
  8028ba:	68 17 3c 80 00       	push   $0x803c17
  8028bf:	e8 3c 08 00 00       	call   803100 <_panic>
  8028c4:	8b 15 10 41 90 00    	mov    0x904110,%edx
  8028ca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028cd:	89 50 02             	mov    %edx,0x2(%eax)
  8028d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028d3:	8b 40 02             	mov    0x2(%eax),%eax
  8028d6:	85 c0                	test   %eax,%eax
  8028d8:	74 0d                	je     8028e7 <alloc_block+0x178>
  8028da:	a1 10 41 90 00       	mov    0x904110,%eax
  8028df:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8028e2:	89 50 06             	mov    %edx,0x6(%eax)
  8028e5:	eb 08                	jmp    8028ef <alloc_block+0x180>
  8028e7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028ea:	a3 14 41 90 00       	mov    %eax,0x904114
  8028ef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028f2:	a3 10 41 90 00       	mov    %eax,0x904110
  8028f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028fa:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802901:	a1 1c 41 90 00       	mov    0x90411c,%eax
  802906:	40                   	inc    %eax
  802907:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  80290c:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  802910:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802914:	c1 e0 04             	shl    $0x4,%eax
  802917:	05 60 40 90 00       	add    $0x904060,%eax
  80291c:	8b 00                	mov    (%eax),%eax
  80291e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  802921:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802925:	75 14                	jne    80293b <alloc_block+0x1cc>
  802927:	83 ec 04             	sub    $0x4,%esp
  80292a:	68 2f 3c 80 00       	push   $0x803c2f
  80292f:	6a 5a                	push   $0x5a
  802931:	68 17 3c 80 00       	push   $0x803c17
  802936:	e8 c5 07 00 00       	call   803100 <_panic>
  80293b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80293e:	8b 40 02             	mov    0x2(%eax),%eax
  802941:	85 c0                	test   %eax,%eax
  802943:	74 11                	je     802956 <alloc_block+0x1e7>
  802945:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802948:	8b 40 02             	mov    0x2(%eax),%eax
  80294b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80294e:	8b 52 06             	mov    0x6(%edx),%edx
  802951:	89 50 06             	mov    %edx,0x6(%eax)
  802954:	eb 15                	jmp    80296b <alloc_block+0x1fc>
  802956:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  80295a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80295d:	8b 40 06             	mov    0x6(%eax),%eax
  802960:	c1 e2 04             	shl    $0x4,%edx
  802963:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802969:	89 02                	mov    %eax,(%edx)
  80296b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80296e:	8b 40 06             	mov    0x6(%eax),%eax
  802971:	85 c0                	test   %eax,%eax
  802973:	74 11                	je     802986 <alloc_block+0x217>
  802975:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802978:	8b 40 06             	mov    0x6(%eax),%eax
  80297b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80297e:	8b 52 02             	mov    0x2(%edx),%edx
  802981:	89 50 02             	mov    %edx,0x2(%eax)
  802984:	eb 15                	jmp    80299b <alloc_block+0x22c>
  802986:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  80298a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80298d:	8b 40 02             	mov    0x2(%eax),%eax
  802990:	c1 e2 04             	shl    $0x4,%edx
  802993:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802999:	89 02                	mov    %eax,(%edx)
  80299b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80299e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029af:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8029b3:	89 c2                	mov    %eax,%edx
  8029b5:	c1 e2 04             	shl    $0x4,%edx
  8029b8:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  8029be:	8b 12                	mov    (%edx),%edx
  8029c0:	4a                   	dec    %edx
  8029c1:	c1 e0 04             	shl    $0x4,%eax
  8029c4:	05 6c 40 90 00       	add    $0x90406c,%eax
  8029c9:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  8029cb:	e9 e2 00 00 00       	jmp    802ab2 <alloc_block+0x343>
		foundLevel--;
  8029d0:	8a 45 f6             	mov    -0xa(%ebp),%al
  8029d3:	48                   	dec    %eax
  8029d4:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  8029d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029da:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  8029dd:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8029e1:	ba 01 00 00 00       	mov    $0x1,%edx
  8029e6:	88 c1                	mov    %al,%cl
  8029e8:	d3 e2                	shl    %cl,%edx
  8029ea:	89 d0                	mov    %edx,%eax
  8029ec:	89 c2                	mov    %eax,%edx
  8029ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f1:	01 d0                	add    %edx,%eax
  8029f3:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  8029f6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8029f9:	8a 55 f6             	mov    -0xa(%ebp),%dl
  8029fc:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  8029fe:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a01:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  802a05:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a08:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802a0b:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  802a0d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a10:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  802a14:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802a18:	75 14                	jne    802a2e <alloc_block+0x2bf>
  802a1a:	83 ec 04             	sub    $0x4,%esp
  802a1d:	68 f4 3b 80 00       	push   $0x803bf4
  802a22:	6a 63                	push   $0x63
  802a24:	68 17 3c 80 00       	push   $0x803c17
  802a29:	e8 d2 06 00 00       	call   803100 <_panic>
  802a2e:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a32:	c1 e0 04             	shl    $0x4,%eax
  802a35:	05 60 40 90 00       	add    $0x904060,%eax
  802a3a:	8b 10                	mov    (%eax),%edx
  802a3c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a3f:	89 50 02             	mov    %edx,0x2(%eax)
  802a42:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a45:	8b 40 02             	mov    0x2(%eax),%eax
  802a48:	85 c0                	test   %eax,%eax
  802a4a:	74 16                	je     802a62 <alloc_block+0x2f3>
  802a4c:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a50:	c1 e0 04             	shl    $0x4,%eax
  802a53:	05 60 40 90 00       	add    $0x904060,%eax
  802a58:	8b 00                	mov    (%eax),%eax
  802a5a:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802a5d:	89 50 06             	mov    %edx,0x6(%eax)
  802a60:	eb 12                	jmp    802a74 <alloc_block+0x305>
  802a62:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a66:	c1 e0 04             	shl    $0x4,%eax
  802a69:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802a6f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a72:	89 02                	mov    %eax,(%edx)
  802a74:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a78:	c1 e0 04             	shl    $0x4,%eax
  802a7b:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802a81:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a84:	89 02                	mov    %eax,(%edx)
  802a86:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a89:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a90:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a94:	89 c2                	mov    %eax,%edx
  802a96:	c1 e2 04             	shl    $0x4,%edx
  802a99:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802a9f:	8b 12                	mov    (%edx),%edx
  802aa1:	42                   	inc    %edx
  802aa2:	c1 e0 04             	shl    $0x4,%eax
  802aa5:	05 6c 40 90 00       	add    $0x90406c,%eax
  802aaa:	89 10                	mov    %edx,(%eax)
	    block =left;
  802aac:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802aaf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  802ab2:	8a 45 f6             	mov    -0xa(%ebp),%al
  802ab5:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802ab8:	0f 87 12 ff ff ff    	ja     8029d0 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  802abe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac1:	8a 55 f7             	mov    -0x9(%ebp),%dl
  802ac4:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  802ac6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac9:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  802acd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad0:	83 c0 0a             	add    $0xa,%eax
}
  802ad3:	c9                   	leave  
  802ad4:	c3                   	ret    

00802ad5 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  802ad5:	55                   	push   %ebp
  802ad6:	89 e5                	mov    %esp,%ebp
  802ad8:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802adb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802adf:	0f 84 3c 02 00 00    	je     802d21 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  802ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae8:	83 e8 0a             	sub    $0xa,%eax
  802aeb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  802aee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802af1:	8a 40 01             	mov    0x1(%eax),%al
  802af4:	3c 01                	cmp    $0x1,%al
  802af6:	0f 84 28 02 00 00    	je     802d24 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  802afc:	e9 5b 01 00 00       	jmp    802c5c <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  802b01:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b04:	8a 00                	mov    (%eax),%al
  802b06:	0f b6 c0             	movzbl %al,%eax
  802b09:	ba 01 00 00 00       	mov    $0x1,%edx
  802b0e:	88 c1                	mov    %al,%cl
  802b10:	d3 e2                	shl    %cl,%edx
  802b12:	89 d0                	mov    %edx,%eax
  802b14:	89 c2                	mov    %eax,%edx
  802b16:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b19:	31 d0                	xor    %edx,%eax
  802b1b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  802b1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b21:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  802b24:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b27:	8a 40 01             	mov    0x1(%eax),%al
  802b2a:	84 c0                	test   %al,%al
  802b2c:	0f 84 37 01 00 00    	je     802c69 <free_block+0x194>
  802b32:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b35:	8a 10                	mov    (%eax),%dl
  802b37:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b3a:	8a 00                	mov    (%eax),%al
  802b3c:	38 c2                	cmp    %al,%dl
  802b3e:	0f 85 25 01 00 00    	jne    802c69 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  802b44:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802b48:	75 14                	jne    802b5e <free_block+0x89>
  802b4a:	83 ec 04             	sub    $0x4,%esp
  802b4d:	68 2f 3c 80 00       	push   $0x803c2f
  802b52:	6a 7a                	push   $0x7a
  802b54:	68 17 3c 80 00       	push   $0x803c17
  802b59:	e8 a2 05 00 00       	call   803100 <_panic>
  802b5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b61:	8b 40 02             	mov    0x2(%eax),%eax
  802b64:	85 c0                	test   %eax,%eax
  802b66:	74 11                	je     802b79 <free_block+0xa4>
  802b68:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b6b:	8b 40 02             	mov    0x2(%eax),%eax
  802b6e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b71:	8b 52 06             	mov    0x6(%edx),%edx
  802b74:	89 50 06             	mov    %edx,0x6(%eax)
  802b77:	eb 19                	jmp    802b92 <free_block+0xbd>
  802b79:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b7c:	8a 00                	mov    (%eax),%al
  802b7e:	0f b6 d0             	movzbl %al,%edx
  802b81:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b84:	8b 40 06             	mov    0x6(%eax),%eax
  802b87:	c1 e2 04             	shl    $0x4,%edx
  802b8a:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802b90:	89 02                	mov    %eax,(%edx)
  802b92:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b95:	8b 40 06             	mov    0x6(%eax),%eax
  802b98:	85 c0                	test   %eax,%eax
  802b9a:	74 11                	je     802bad <free_block+0xd8>
  802b9c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b9f:	8b 40 06             	mov    0x6(%eax),%eax
  802ba2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802ba5:	8b 52 02             	mov    0x2(%edx),%edx
  802ba8:	89 50 02             	mov    %edx,0x2(%eax)
  802bab:	eb 19                	jmp    802bc6 <free_block+0xf1>
  802bad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bb0:	8a 00                	mov    (%eax),%al
  802bb2:	0f b6 d0             	movzbl %al,%edx
  802bb5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bb8:	8b 40 02             	mov    0x2(%eax),%eax
  802bbb:	c1 e2 04             	shl    $0x4,%edx
  802bbe:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802bc4:	89 02                	mov    %eax,(%edx)
  802bc6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bc9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802bd0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bd3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bda:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bdd:	8a 00                	mov    (%eax),%al
  802bdf:	0f b6 c0             	movzbl %al,%eax
  802be2:	89 c2                	mov    %eax,%edx
  802be4:	c1 e2 04             	shl    $0x4,%edx
  802be7:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802bed:	8b 12                	mov    (%edx),%edx
  802bef:	4a                   	dec    %edx
  802bf0:	c1 e0 04             	shl    $0x4,%eax
  802bf3:	05 6c 40 90 00       	add    $0x90406c,%eax
  802bf8:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  802bfa:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802bfd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c00:	39 c2                	cmp    %eax,%edx
  802c02:	73 15                	jae    802c19 <free_block+0x144>
			block->level =0;
  802c04:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c07:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802c0a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c0d:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  802c11:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c14:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802c17:	eb 0d                	jmp    802c26 <free_block+0x151>
		} else {
			buddy->level =0;
  802c19:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c1c:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  802c1f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c22:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  802c26:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c29:	8a 00                	mov    (%eax),%al
  802c2b:	3c 0b                	cmp    $0xb,%al
  802c2d:	75 20                	jne    802c4f <free_block+0x17a>
			block->level =0;
  802c2f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c32:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802c35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c38:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  802c3c:	83 ec 0c             	sub    $0xc,%esp
  802c3f:	ff 75 f4             	pushl  -0xc(%ebp)
  802c42:	e8 23 e9 ff ff       	call   80156a <delete_buddy_space>
  802c47:	83 c4 10             	add    $0x10,%esp
			return;
  802c4a:	e9 d6 00 00 00       	jmp    802d25 <free_block+0x250>
		}
		block->level++;
  802c4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c52:	8a 00                	mov    (%eax),%al
  802c54:	8d 50 01             	lea    0x1(%eax),%edx
  802c57:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c5a:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  802c5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c5f:	8a 00                	mov    (%eax),%al
  802c61:	3c 0b                	cmp    $0xb,%al
  802c63:	0f 86 98 fe ff ff    	jbe    802b01 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  802c69:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c6c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  802c70:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802c74:	75 17                	jne    802c8d <free_block+0x1b8>
  802c76:	83 ec 04             	sub    $0x4,%esp
  802c79:	68 50 3c 80 00       	push   $0x803c50
  802c7e:	68 8c 00 00 00       	push   $0x8c
  802c83:	68 17 3c 80 00       	push   $0x803c17
  802c88:	e8 73 04 00 00       	call   803100 <_panic>
  802c8d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c90:	8a 00                	mov    (%eax),%al
  802c92:	0f b6 c0             	movzbl %al,%eax
  802c95:	c1 e0 04             	shl    $0x4,%eax
  802c98:	05 64 40 90 00       	add    $0x904064,%eax
  802c9d:	8b 10                	mov    (%eax),%edx
  802c9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ca2:	89 50 06             	mov    %edx,0x6(%eax)
  802ca5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ca8:	8b 40 06             	mov    0x6(%eax),%eax
  802cab:	85 c0                	test   %eax,%eax
  802cad:	74 1a                	je     802cc9 <free_block+0x1f4>
  802caf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cb2:	8a 00                	mov    (%eax),%al
  802cb4:	0f b6 c0             	movzbl %al,%eax
  802cb7:	c1 e0 04             	shl    $0x4,%eax
  802cba:	05 64 40 90 00       	add    $0x904064,%eax
  802cbf:	8b 00                	mov    (%eax),%eax
  802cc1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802cc4:	89 50 02             	mov    %edx,0x2(%eax)
  802cc7:	eb 16                	jmp    802cdf <free_block+0x20a>
  802cc9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ccc:	8a 00                	mov    (%eax),%al
  802cce:	0f b6 c0             	movzbl %al,%eax
  802cd1:	c1 e0 04             	shl    $0x4,%eax
  802cd4:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802cda:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cdd:	89 02                	mov    %eax,(%edx)
  802cdf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ce2:	8a 00                	mov    (%eax),%al
  802ce4:	0f b6 c0             	movzbl %al,%eax
  802ce7:	c1 e0 04             	shl    $0x4,%eax
  802cea:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802cf0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cf3:	89 02                	mov    %eax,(%edx)
  802cf5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cf8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802cff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d02:	8a 00                	mov    (%eax),%al
  802d04:	0f b6 c0             	movzbl %al,%eax
  802d07:	89 c2                	mov    %eax,%edx
  802d09:	c1 e2 04             	shl    $0x4,%edx
  802d0c:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802d12:	8b 12                	mov    (%edx),%edx
  802d14:	42                   	inc    %edx
  802d15:	c1 e0 04             	shl    $0x4,%eax
  802d18:	05 6c 40 90 00       	add    $0x90406c,%eax
  802d1d:	89 10                	mov    %edx,(%eax)
  802d1f:	eb 04                	jmp    802d25 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802d21:	90                   	nop
  802d22:	eb 01                	jmp    802d25 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  802d24:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  802d25:	c9                   	leave  
  802d26:	c3                   	ret    

00802d27 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  802d27:	55                   	push   %ebp
  802d28:	89 e5                	mov    %esp,%ebp
  802d2a:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  802d2d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d31:	75 13                	jne    802d46 <realloc_block+0x1f>
  802d33:	83 ec 0c             	sub    $0xc,%esp
  802d36:	ff 75 0c             	pushl  0xc(%ebp)
  802d39:	e8 31 fa ff ff       	call   80276f <alloc_block>
  802d3e:	83 c4 10             	add    $0x10,%esp
  802d41:	e9 cb 01 00 00       	jmp    802f11 <realloc_block+0x1ea>
	if (newSize == 0) {
  802d46:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802d4a:	75 18                	jne    802d64 <realloc_block+0x3d>
		free_block(va);
  802d4c:	83 ec 0c             	sub    $0xc,%esp
  802d4f:	ff 75 08             	pushl  0x8(%ebp)
  802d52:	e8 7e fd ff ff       	call   802ad5 <free_block>
  802d57:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802d5a:	b8 00 00 00 00       	mov    $0x0,%eax
  802d5f:	e9 ad 01 00 00       	jmp    802f11 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  802d64:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  802d6b:	76 0a                	jbe    802d77 <realloc_block+0x50>
  802d6d:	b8 00 00 00 00       	mov    $0x0,%eax
  802d72:	e9 9a 01 00 00       	jmp    802f11 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802d77:	8b 45 08             	mov    0x8(%ebp),%eax
  802d7a:	83 e8 0a             	sub    $0xa,%eax
  802d7d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  802d80:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d83:	83 c0 0a             	add    $0xa,%eax
  802d86:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  802d89:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  802d8d:	eb 07                	jmp    802d96 <realloc_block+0x6f>
  802d8f:	8a 45 f7             	mov    -0x9(%ebp),%al
  802d92:	40                   	inc    %eax
  802d93:	88 45 f7             	mov    %al,-0x9(%ebp)
  802d96:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802d9a:	ba 01 00 00 00       	mov    $0x1,%edx
  802d9f:	88 c1                	mov    %al,%cl
  802da1:	d3 e2                	shl    %cl,%edx
  802da3:	89 d0                	mov    %edx,%eax
  802da5:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802da8:	72 e5                	jb     802d8f <realloc_block+0x68>
	if (newLevel <= block->level) {
  802daa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dad:	8a 00                	mov    (%eax),%al
  802daf:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802db2:	0f 82 02 01 00 00    	jb     802eba <realloc_block+0x193>
		while (block->level > newLevel) {
  802db8:	e9 ea 00 00 00       	jmp    802ea7 <realloc_block+0x180>
			block->level--;
  802dbd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dc0:	8a 00                	mov    (%eax),%al
  802dc2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802dc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dc8:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  802dca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dcd:	8a 00                	mov    (%eax),%al
  802dcf:	0f b6 c0             	movzbl %al,%eax
  802dd2:	ba 01 00 00 00       	mov    $0x1,%edx
  802dd7:	88 c1                	mov    %al,%cl
  802dd9:	d3 e2                	shl    %cl,%edx
  802ddb:	89 d0                	mov    %edx,%eax
  802ddd:	89 c2                	mov    %eax,%edx
  802ddf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802de2:	01 d0                	add    %edx,%eax
  802de4:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  802de7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dea:	8a 10                	mov    (%eax),%dl
  802dec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802def:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  802df1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802df4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  802df8:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802dfc:	75 17                	jne    802e15 <realloc_block+0xee>
  802dfe:	83 ec 04             	sub    $0x4,%esp
  802e01:	68 f4 3b 80 00       	push   $0x803bf4
  802e06:	68 ab 00 00 00       	push   $0xab
  802e0b:	68 17 3c 80 00       	push   $0x803c17
  802e10:	e8 eb 02 00 00       	call   803100 <_panic>
  802e15:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e18:	8a 00                	mov    (%eax),%al
  802e1a:	0f b6 c0             	movzbl %al,%eax
  802e1d:	c1 e0 04             	shl    $0x4,%eax
  802e20:	05 60 40 90 00       	add    $0x904060,%eax
  802e25:	8b 10                	mov    (%eax),%edx
  802e27:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e2a:	89 50 02             	mov    %edx,0x2(%eax)
  802e2d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e30:	8b 40 02             	mov    0x2(%eax),%eax
  802e33:	85 c0                	test   %eax,%eax
  802e35:	74 1a                	je     802e51 <realloc_block+0x12a>
  802e37:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e3a:	8a 00                	mov    (%eax),%al
  802e3c:	0f b6 c0             	movzbl %al,%eax
  802e3f:	c1 e0 04             	shl    $0x4,%eax
  802e42:	05 60 40 90 00       	add    $0x904060,%eax
  802e47:	8b 00                	mov    (%eax),%eax
  802e49:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802e4c:	89 50 06             	mov    %edx,0x6(%eax)
  802e4f:	eb 16                	jmp    802e67 <realloc_block+0x140>
  802e51:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e54:	8a 00                	mov    (%eax),%al
  802e56:	0f b6 c0             	movzbl %al,%eax
  802e59:	c1 e0 04             	shl    $0x4,%eax
  802e5c:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802e62:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e65:	89 02                	mov    %eax,(%edx)
  802e67:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e6a:	8a 00                	mov    (%eax),%al
  802e6c:	0f b6 c0             	movzbl %al,%eax
  802e6f:	c1 e0 04             	shl    $0x4,%eax
  802e72:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802e78:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e7b:	89 02                	mov    %eax,(%edx)
  802e7d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e80:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e87:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e8a:	8a 00                	mov    (%eax),%al
  802e8c:	0f b6 c0             	movzbl %al,%eax
  802e8f:	89 c2                	mov    %eax,%edx
  802e91:	c1 e2 04             	shl    $0x4,%edx
  802e94:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802e9a:	8b 12                	mov    (%edx),%edx
  802e9c:	42                   	inc    %edx
  802e9d:	c1 e0 04             	shl    $0x4,%eax
  802ea0:	05 6c 40 90 00       	add    $0x90406c,%eax
  802ea5:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  802ea7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eaa:	8a 00                	mov    (%eax),%al
  802eac:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802eaf:	0f 87 08 ff ff ff    	ja     802dbd <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  802eb5:	8b 45 08             	mov    0x8(%ebp),%eax
  802eb8:	eb 57                	jmp    802f11 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  802eba:	83 ec 0c             	sub    $0xc,%esp
  802ebd:	ff 75 0c             	pushl  0xc(%ebp)
  802ec0:	e8 aa f8 ff ff       	call   80276f <alloc_block>
  802ec5:	83 c4 10             	add    $0x10,%esp
  802ec8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  802ecb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802ecf:	75 07                	jne    802ed8 <realloc_block+0x1b1>
  802ed1:	b8 00 00 00 00       	mov    $0x0,%eax
  802ed6:	eb 39                	jmp    802f11 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  802ed8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802edb:	8a 00                	mov    (%eax),%al
  802edd:	0f b6 c0             	movzbl %al,%eax
  802ee0:	ba 01 00 00 00       	mov    $0x1,%edx
  802ee5:	88 c1                	mov    %al,%cl
  802ee7:	d3 e2                	shl    %cl,%edx
  802ee9:	89 d0                	mov    %edx,%eax
  802eeb:	83 e8 0a             	sub    $0xa,%eax
  802eee:	83 ec 04             	sub    $0x4,%esp
  802ef1:	50                   	push   %eax
  802ef2:	ff 75 08             	pushl  0x8(%ebp)
  802ef5:	ff 75 e4             	pushl  -0x1c(%ebp)
  802ef8:	e8 6c e0 ff ff       	call   800f69 <memcpy>
  802efd:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  802f00:	83 ec 0c             	sub    $0xc,%esp
  802f03:	ff 75 08             	pushl  0x8(%ebp)
  802f06:	e8 ca fb ff ff       	call   802ad5 <free_block>
  802f0b:	83 c4 10             	add    $0x10,%esp
	return newVA;
  802f0e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  802f11:	c9                   	leave  
  802f12:	c3                   	ret    

00802f13 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  802f13:	55                   	push   %ebp
  802f14:	89 e5                	mov    %esp,%ebp
  802f16:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802f19:	83 ec 04             	sub    $0x4,%esp
  802f1c:	68 74 3c 80 00       	push   $0x803c74
  802f21:	6a 07                	push   $0x7
  802f23:	68 a3 3c 80 00       	push   $0x803ca3
  802f28:	e8 d3 01 00 00       	call   803100 <_panic>

00802f2d <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802f2d:	55                   	push   %ebp
  802f2e:	89 e5                	mov    %esp,%ebp
  802f30:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  802f33:	83 ec 04             	sub    $0x4,%esp
  802f36:	68 b4 3c 80 00       	push   $0x803cb4
  802f3b:	6a 0b                	push   $0xb
  802f3d:	68 a3 3c 80 00       	push   $0x803ca3
  802f42:	e8 b9 01 00 00       	call   803100 <_panic>

00802f47 <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  802f47:	55                   	push   %ebp
  802f48:	89 e5                	mov    %esp,%ebp
  802f4a:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802f4d:	83 ec 04             	sub    $0x4,%esp
  802f50:	68 e0 3c 80 00       	push   $0x803ce0
  802f55:	6a 10                	push   $0x10
  802f57:	68 a3 3c 80 00       	push   $0x803ca3
  802f5c:	e8 9f 01 00 00       	call   803100 <_panic>

00802f61 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802f61:	55                   	push   %ebp
  802f62:	89 e5                	mov    %esp,%ebp
  802f64:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802f67:	83 ec 04             	sub    $0x4,%esp
  802f6a:	68 10 3d 80 00       	push   $0x803d10
  802f6f:	6a 15                	push   $0x15
  802f71:	68 a3 3c 80 00       	push   $0x803ca3
  802f76:	e8 85 01 00 00       	call   803100 <_panic>

00802f7b <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802f7b:	55                   	push   %ebp
  802f7c:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802f7e:	8b 45 08             	mov    0x8(%ebp),%eax
  802f81:	8b 40 10             	mov    0x10(%eax),%eax
}
  802f84:	5d                   	pop    %ebp
  802f85:	c3                   	ret    

00802f86 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  802f86:	55                   	push   %ebp
  802f87:	89 e5                	mov    %esp,%ebp
  802f89:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802f8c:	8b 55 08             	mov    0x8(%ebp),%edx
  802f8f:	89 d0                	mov    %edx,%eax
  802f91:	c1 e0 02             	shl    $0x2,%eax
  802f94:	01 d0                	add    %edx,%eax
  802f96:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f9d:	01 d0                	add    %edx,%eax
  802f9f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802fa6:	01 d0                	add    %edx,%eax
  802fa8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802faf:	01 d0                	add    %edx,%eax
  802fb1:	c1 e0 04             	shl    $0x4,%eax
  802fb4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  802fb7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802fbe:	0f 31                	rdtsc  
  802fc0:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802fc3:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802fc6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fc9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802fcc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802fcf:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802fd2:	eb 46                	jmp    80301a <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802fd4:	0f 31                	rdtsc  
  802fd6:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802fd9:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802fdc:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802fdf:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802fe2:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802fe5:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  802fe8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802feb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fee:	29 c2                	sub    %eax,%edx
  802ff0:	89 d0                	mov    %edx,%eax
  802ff2:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  802ff5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802ff8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ffb:	89 d1                	mov    %edx,%ecx
  802ffd:	29 c1                	sub    %eax,%ecx
  802fff:	8b 55 d8             	mov    -0x28(%ebp),%edx
  803002:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803005:	39 c2                	cmp    %eax,%edx
  803007:	0f 97 c0             	seta   %al
  80300a:	0f b6 c0             	movzbl %al,%eax
  80300d:	29 c1                	sub    %eax,%ecx
  80300f:	89 c8                	mov    %ecx,%eax
  803011:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  803014:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803017:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  80301a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80301d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  803020:	72 b2                	jb     802fd4 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  803022:	90                   	nop
  803023:	c9                   	leave  
  803024:	c3                   	ret    

00803025 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  803025:	55                   	push   %ebp
  803026:	89 e5                	mov    %esp,%ebp
  803028:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  80302b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  803032:	eb 03                	jmp    803037 <busy_wait+0x12>
  803034:	ff 45 fc             	incl   -0x4(%ebp)
  803037:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80303a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80303d:	72 f5                	jb     803034 <busy_wait+0xf>
	return i;
  80303f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  803042:	c9                   	leave  
  803043:	c3                   	ret    

00803044 <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  803044:	55                   	push   %ebp
  803045:	89 e5                	mov    %esp,%ebp
  803047:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  80304a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80304e:	74 1c                	je     80306c <init_uspinlock+0x28>
  803050:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  803054:	74 16                	je     80306c <init_uspinlock+0x28>
  803056:	68 40 3d 80 00       	push   $0x803d40
  80305b:	68 5f 3d 80 00       	push   $0x803d5f
  803060:	6a 15                	push   $0x15
  803062:	68 74 3d 80 00       	push   $0x803d74
  803067:	e8 94 00 00 00       	call   803100 <_panic>
	strcpy(lk->name, name);
  80306c:	8b 45 08             	mov    0x8(%ebp),%eax
  80306f:	83 c0 04             	add    $0x4,%eax
  803072:	83 ec 08             	sub    $0x8,%esp
  803075:	ff 75 0c             	pushl  0xc(%ebp)
  803078:	50                   	push   %eax
  803079:	e8 a9 dc ff ff       	call   800d27 <strcpy>
  80307e:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  803081:	b8 01 00 00 00       	mov    $0x1,%eax
  803086:	2b 45 10             	sub    0x10(%ebp),%eax
  803089:	89 c2                	mov    %eax,%edx
  80308b:	8b 45 08             	mov    0x8(%ebp),%eax
  80308e:	89 10                	mov    %edx,(%eax)
}
  803090:	90                   	nop
  803091:	c9                   	leave  
  803092:	c3                   	ret    

00803093 <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  803093:	55                   	push   %ebp
  803094:	89 e5                	mov    %esp,%ebp
  803096:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  803099:	90                   	nop
  80309a:	8b 45 08             	mov    0x8(%ebp),%eax
  80309d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8030a0:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  8030a7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8030aa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8030ad:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8030b0:	f0 87 02             	lock xchg %eax,(%edx)
  8030b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  8030b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030b9:	85 c0                	test   %eax,%eax
  8030bb:	75 dd                	jne    80309a <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  8030bd:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  8030c2:	90                   	nop
  8030c3:	c9                   	leave  
  8030c4:	c3                   	ret    

008030c5 <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  8030c5:	55                   	push   %ebp
  8030c6:	89 e5                	mov    %esp,%ebp
  8030c8:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  8030cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8030ce:	8b 00                	mov    (%eax),%eax
  8030d0:	85 c0                	test   %eax,%eax
  8030d2:	75 18                	jne    8030ec <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  8030d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d7:	83 c0 04             	add    $0x4,%eax
  8030da:	50                   	push   %eax
  8030db:	68 84 3d 80 00       	push   $0x803d84
  8030e0:	6a 30                	push   $0x30
  8030e2:	68 74 3d 80 00       	push   $0x803d74
  8030e7:	e8 14 00 00 00       	call   803100 <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  8030ec:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  8030f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8030f4:	8b 55 08             	mov    0x8(%ebp),%edx
  8030f7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  8030fd:	90                   	nop
  8030fe:	c9                   	leave  
  8030ff:	c3                   	ret    

00803100 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  803100:	55                   	push   %ebp
  803101:	89 e5                	mov    %esp,%ebp
  803103:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  803106:	8d 45 10             	lea    0x10(%ebp),%eax
  803109:	83 c0 04             	add    $0x4,%eax
  80310c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80310f:	a1 2c 41 90 00       	mov    0x90412c,%eax
  803114:	85 c0                	test   %eax,%eax
  803116:	74 16                	je     80312e <_panic+0x2e>
		cprintf("%s: ", argv0);
  803118:	a1 2c 41 90 00       	mov    0x90412c,%eax
  80311d:	83 ec 08             	sub    $0x8,%esp
  803120:	50                   	push   %eax
  803121:	68 a4 3d 80 00       	push   $0x803da4
  803126:	e8 d4 d4 ff ff       	call   8005ff <cprintf>
  80312b:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80312e:	a1 04 40 80 00       	mov    0x804004,%eax
  803133:	83 ec 0c             	sub    $0xc,%esp
  803136:	ff 75 0c             	pushl  0xc(%ebp)
  803139:	ff 75 08             	pushl  0x8(%ebp)
  80313c:	50                   	push   %eax
  80313d:	68 ac 3d 80 00       	push   $0x803dac
  803142:	6a 74                	push   $0x74
  803144:	e8 e3 d4 ff ff       	call   80062c <cprintf_colored>
  803149:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80314c:	8b 45 10             	mov    0x10(%ebp),%eax
  80314f:	83 ec 08             	sub    $0x8,%esp
  803152:	ff 75 f4             	pushl  -0xc(%ebp)
  803155:	50                   	push   %eax
  803156:	e8 35 d4 ff ff       	call   800590 <vcprintf>
  80315b:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80315e:	83 ec 08             	sub    $0x8,%esp
  803161:	6a 00                	push   $0x0
  803163:	68 d4 3d 80 00       	push   $0x803dd4
  803168:	e8 23 d4 ff ff       	call   800590 <vcprintf>
  80316d:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  803170:	e8 9c d3 ff ff       	call   800511 <exit>

	// should not return here
	while (1) ;
  803175:	eb fe                	jmp    803175 <_panic+0x75>

00803177 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  803177:	55                   	push   %ebp
  803178:	89 e5                	mov    %esp,%ebp
  80317a:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80317d:	a1 20 40 80 00       	mov    0x804020,%eax
  803182:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  803188:	8b 45 0c             	mov    0xc(%ebp),%eax
  80318b:	39 c2                	cmp    %eax,%edx
  80318d:	74 14                	je     8031a3 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80318f:	83 ec 04             	sub    $0x4,%esp
  803192:	68 d8 3d 80 00       	push   $0x803dd8
  803197:	6a 26                	push   $0x26
  803199:	68 24 3e 80 00       	push   $0x803e24
  80319e:	e8 5d ff ff ff       	call   803100 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8031a3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8031aa:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8031b1:	e9 c5 00 00 00       	jmp    80327b <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8031b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031b9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8031c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8031c3:	01 d0                	add    %edx,%eax
  8031c5:	8b 00                	mov    (%eax),%eax
  8031c7:	85 c0                	test   %eax,%eax
  8031c9:	75 08                	jne    8031d3 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8031cb:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8031ce:	e9 a5 00 00 00       	jmp    803278 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8031d3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8031da:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8031e1:	eb 69                	jmp    80324c <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8031e3:	a1 20 40 80 00       	mov    0x804020,%eax
  8031e8:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8031ee:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8031f1:	89 d0                	mov    %edx,%eax
  8031f3:	01 c0                	add    %eax,%eax
  8031f5:	01 d0                	add    %edx,%eax
  8031f7:	c1 e0 03             	shl    $0x3,%eax
  8031fa:	01 c8                	add    %ecx,%eax
  8031fc:	8a 40 04             	mov    0x4(%eax),%al
  8031ff:	84 c0                	test   %al,%al
  803201:	75 46                	jne    803249 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803203:	a1 20 40 80 00       	mov    0x804020,%eax
  803208:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80320e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803211:	89 d0                	mov    %edx,%eax
  803213:	01 c0                	add    %eax,%eax
  803215:	01 d0                	add    %edx,%eax
  803217:	c1 e0 03             	shl    $0x3,%eax
  80321a:	01 c8                	add    %ecx,%eax
  80321c:	8b 00                	mov    (%eax),%eax
  80321e:	89 45 dc             	mov    %eax,-0x24(%ebp)
  803221:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803224:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803229:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80322b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80322e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  803235:	8b 45 08             	mov    0x8(%ebp),%eax
  803238:	01 c8                	add    %ecx,%eax
  80323a:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80323c:	39 c2                	cmp    %eax,%edx
  80323e:	75 09                	jne    803249 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  803240:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  803247:	eb 15                	jmp    80325e <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803249:	ff 45 e8             	incl   -0x18(%ebp)
  80324c:	a1 20 40 80 00       	mov    0x804020,%eax
  803251:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  803257:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80325a:	39 c2                	cmp    %eax,%edx
  80325c:	77 85                	ja     8031e3 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80325e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803262:	75 14                	jne    803278 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  803264:	83 ec 04             	sub    $0x4,%esp
  803267:	68 30 3e 80 00       	push   $0x803e30
  80326c:	6a 3a                	push   $0x3a
  80326e:	68 24 3e 80 00       	push   $0x803e24
  803273:	e8 88 fe ff ff       	call   803100 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  803278:	ff 45 f0             	incl   -0x10(%ebp)
  80327b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80327e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803281:	0f 8c 2f ff ff ff    	jl     8031b6 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  803287:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80328e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  803295:	eb 26                	jmp    8032bd <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  803297:	a1 20 40 80 00       	mov    0x804020,%eax
  80329c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8032a2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8032a5:	89 d0                	mov    %edx,%eax
  8032a7:	01 c0                	add    %eax,%eax
  8032a9:	01 d0                	add    %edx,%eax
  8032ab:	c1 e0 03             	shl    $0x3,%eax
  8032ae:	01 c8                	add    %ecx,%eax
  8032b0:	8a 40 04             	mov    0x4(%eax),%al
  8032b3:	3c 01                	cmp    $0x1,%al
  8032b5:	75 03                	jne    8032ba <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8032b7:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8032ba:	ff 45 e0             	incl   -0x20(%ebp)
  8032bd:	a1 20 40 80 00       	mov    0x804020,%eax
  8032c2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8032c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032cb:	39 c2                	cmp    %eax,%edx
  8032cd:	77 c8                	ja     803297 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8032cf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032d2:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8032d5:	74 14                	je     8032eb <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8032d7:	83 ec 04             	sub    $0x4,%esp
  8032da:	68 84 3e 80 00       	push   $0x803e84
  8032df:	6a 44                	push   $0x44
  8032e1:	68 24 3e 80 00       	push   $0x803e24
  8032e6:	e8 15 fe ff ff       	call   803100 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8032eb:	90                   	nop
  8032ec:	c9                   	leave  
  8032ed:	c3                   	ret    
  8032ee:	66 90                	xchg   %ax,%ax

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
