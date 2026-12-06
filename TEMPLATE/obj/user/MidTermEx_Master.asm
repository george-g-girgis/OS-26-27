
obj/user/MidTermEx_Master:     file format elf32-i386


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
  800031:	e8 de 02 00 00       	call   800314 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
// Scenario that tests the usage of shared variables
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 38             	sub    $0x38,%esp
	/*[1] CREATE SHARED VARIABLE & INITIALIZE IT*/
	int *X = smalloc("X", sizeof(int) , 1) ;
  80003e:	83 ec 04             	sub    $0x4,%esp
  800041:	6a 01                	push   $0x1
  800043:	6a 04                	push   $0x4
  800045:	68 20 35 80 00       	push   $0x803520
  80004a:	e8 78 19 00 00       	call   8019c7 <smalloc>
  80004f:	83 c4 10             	add    $0x10,%esp
  800052:	89 45 f4             	mov    %eax,-0xc(%ebp)
	*X = 5 ;
  800055:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800058:	c7 00 05 00 00 00    	movl   $0x5,(%eax)

	/*[2] SPECIFY WHETHER TO USE SEMAPHORE OR NOT*/
	char select;
	sys_lock_cons();
  80005e:	e8 be 21 00 00       	call   802221 <sys_lock_cons>
	{
		cprintf("%~Which type of concurrency protection do you want to use? \n") ;
  800063:	83 ec 0c             	sub    $0xc,%esp
  800066:	68 24 35 80 00       	push   $0x803524
  80006b:	e8 00 06 00 00       	call   800670 <cprintf>
  800070:	83 c4 10             	add    $0x10,%esp
		cprintf("%~0) Nothing\n") ;
  800073:	83 ec 0c             	sub    $0xc,%esp
  800076:	68 61 35 80 00       	push   $0x803561
  80007b:	e8 f0 05 00 00       	call   800670 <cprintf>
  800080:	83 c4 10             	add    $0x10,%esp
		cprintf("%~1) Semaphores\n") ;
  800083:	83 ec 0c             	sub    $0xc,%esp
  800086:	68 6f 35 80 00       	push   $0x80356f
  80008b:	e8 e0 05 00 00       	call   800670 <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
		cprintf("%~2) SpinLock\n") ;
  800093:	83 ec 0c             	sub    $0xc,%esp
  800096:	68 80 35 80 00       	push   $0x803580
  80009b:	e8 d0 05 00 00       	call   800670 <cprintf>
  8000a0:	83 c4 10             	add    $0x10,%esp
		cprintf("%~your choice (0, 1, 2): ") ;
  8000a3:	83 ec 0c             	sub    $0xc,%esp
  8000a6:	68 8f 35 80 00       	push   $0x80358f
  8000ab:	e8 c0 05 00 00       	call   800670 <cprintf>
  8000b0:	83 c4 10             	add    $0x10,%esp
		select = getchar() ;
  8000b3:	e8 39 02 00 00       	call   8002f1 <getchar>
  8000b8:	88 45 f3             	mov    %al,-0xd(%ebp)
		cputchar(select);
  8000bb:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  8000bf:	83 ec 0c             	sub    $0xc,%esp
  8000c2:	50                   	push   %eax
  8000c3:	e8 0a 02 00 00       	call   8002d2 <cputchar>
  8000c8:	83 c4 10             	add    $0x10,%esp
		cputchar('\n');
  8000cb:	83 ec 0c             	sub    $0xc,%esp
  8000ce:	6a 0a                	push   $0xa
  8000d0:	e8 fd 01 00 00       	call   8002d2 <cputchar>
  8000d5:	83 c4 10             	add    $0x10,%esp
	}
	sys_unlock_cons();
  8000d8:	e8 5e 21 00 00       	call   80223b <sys_unlock_cons>

	/*[3] SHARE THIS SELECTION WITH OTHER PROCESSES*/
	int *protType = smalloc("protType", sizeof(int) , 0) ;
  8000dd:	83 ec 04             	sub    $0x4,%esp
  8000e0:	6a 00                	push   $0x0
  8000e2:	6a 04                	push   $0x4
  8000e4:	68 a9 35 80 00       	push   $0x8035a9
  8000e9:	e8 d9 18 00 00       	call   8019c7 <smalloc>
  8000ee:	83 c4 10             	add    $0x10,%esp
  8000f1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	*protType = 0 ;
  8000f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000f7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	if (select == '1') 		*protType = 1 ;
  8000fd:	80 7d f3 31          	cmpb   $0x31,-0xd(%ebp)
  800101:	75 0b                	jne    80010e <_main+0xd6>
  800103:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800106:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  80010c:	eb 0f                	jmp    80011d <_main+0xe5>
	else if (select == '2') *protType = 2 ;
  80010e:	80 7d f3 32          	cmpb   $0x32,-0xd(%ebp)
  800112:	75 09                	jne    80011d <_main+0xe5>
  800114:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800117:	c7 00 02 00 00 00    	movl   $0x2,(%eax)

	struct semaphore T, finished, finishedCountMutex;
	struct uspinlock *sT, *sfinishedCountMutex;
	int *numOfFinished ;
	if (*protType == 1)
  80011d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800120:	8b 00                	mov    (%eax),%eax
  800122:	83 f8 01             	cmp    $0x1,%eax
  800125:	75 44                	jne    80016b <_main+0x133>
	{
		T = create_semaphore("T", 0);
  800127:	8d 45 d4             	lea    -0x2c(%ebp),%eax
  80012a:	83 ec 04             	sub    $0x4,%esp
  80012d:	6a 00                	push   $0x0
  80012f:	68 b2 35 80 00       	push   $0x8035b2
  800134:	50                   	push   %eax
  800135:	e8 4a 2e 00 00       	call   802f84 <create_semaphore>
  80013a:	83 c4 0c             	add    $0xc,%esp
		finished = create_semaphore("finished", 0);
  80013d:	8d 45 d0             	lea    -0x30(%ebp),%eax
  800140:	83 ec 04             	sub    $0x4,%esp
  800143:	6a 00                	push   $0x0
  800145:	68 b4 35 80 00       	push   $0x8035b4
  80014a:	50                   	push   %eax
  80014b:	e8 34 2e 00 00       	call   802f84 <create_semaphore>
  800150:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = create_semaphore("finishedCountMutex", 1);
  800153:	8d 45 cc             	lea    -0x34(%ebp),%eax
  800156:	83 ec 04             	sub    $0x4,%esp
  800159:	6a 01                	push   $0x1
  80015b:	68 bd 35 80 00       	push   $0x8035bd
  800160:	50                   	push   %eax
  800161:	e8 1e 2e 00 00       	call   802f84 <create_semaphore>
  800166:	83 c4 0c             	add    $0xc,%esp
  800169:	eb 62                	jmp    8001cd <_main+0x195>
	}
	else if (*protType == 2)
  80016b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80016e:	8b 00                	mov    (%eax),%eax
  800170:	83 f8 02             	cmp    $0x2,%eax
  800173:	75 58                	jne    8001cd <_main+0x195>
	{
		sT = smalloc("T", sizeof(struct uspinlock), 1);
  800175:	83 ec 04             	sub    $0x4,%esp
  800178:	6a 01                	push   $0x1
  80017a:	6a 44                	push   $0x44
  80017c:	68 b2 35 80 00       	push   $0x8035b2
  800181:	e8 41 18 00 00       	call   8019c7 <smalloc>
  800186:	83 c4 10             	add    $0x10,%esp
  800189:	89 45 e8             	mov    %eax,-0x18(%ebp)
		init_uspinlock(sT, "T", 0);
  80018c:	83 ec 04             	sub    $0x4,%esp
  80018f:	6a 00                	push   $0x0
  800191:	68 b2 35 80 00       	push   $0x8035b2
  800196:	ff 75 e8             	pushl  -0x18(%ebp)
  800199:	e8 59 2e 00 00       	call   802ff7 <init_uspinlock>
  80019e:	83 c4 10             	add    $0x10,%esp
		sfinishedCountMutex = smalloc("finishedCountMutex", sizeof(struct uspinlock), 1);
  8001a1:	83 ec 04             	sub    $0x4,%esp
  8001a4:	6a 01                	push   $0x1
  8001a6:	6a 44                	push   $0x44
  8001a8:	68 bd 35 80 00       	push   $0x8035bd
  8001ad:	e8 15 18 00 00       	call   8019c7 <smalloc>
  8001b2:	83 c4 10             	add    $0x10,%esp
  8001b5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		init_uspinlock(sfinishedCountMutex, "finishedCountMutex", 1);
  8001b8:	83 ec 04             	sub    $0x4,%esp
  8001bb:	6a 01                	push   $0x1
  8001bd:	68 bd 35 80 00       	push   $0x8035bd
  8001c2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8001c5:	e8 2d 2e 00 00       	call   802ff7 <init_uspinlock>
  8001ca:	83 c4 10             	add    $0x10,%esp
	}
	//Create the check-finishing counter
	numOfFinished = smalloc("finishedCount", sizeof(int), 1) ;
  8001cd:	83 ec 04             	sub    $0x4,%esp
  8001d0:	6a 01                	push   $0x1
  8001d2:	6a 04                	push   $0x4
  8001d4:	68 d0 35 80 00       	push   $0x8035d0
  8001d9:	e8 e9 17 00 00       	call   8019c7 <smalloc>
  8001de:	83 c4 10             	add    $0x10,%esp
  8001e1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	*numOfFinished = 0 ;
  8001e4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8001e7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	/*[4] CREATE AND RUN ProcessA & ProcessB*/

	//Create the 2 processes
	int32 envIdProcessA = sys_create_env("midterm_a", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  8001ed:	a1 20 40 80 00       	mov    0x804020,%eax
  8001f2:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  8001f8:	a1 20 40 80 00       	mov    0x804020,%eax
  8001fd:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800203:	a1 20 40 80 00       	mov    0x804020,%eax
  800208:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80020e:	51                   	push   %ecx
  80020f:	52                   	push   %edx
  800210:	50                   	push   %eax
  800211:	68 de 35 80 00       	push   $0x8035de
  800216:	e8 10 22 00 00       	call   80242b <sys_create_env>
  80021b:	83 c4 10             	add    $0x10,%esp
  80021e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int32 envIdProcessB = sys_create_env("midterm_b", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  800221:	a1 20 40 80 00       	mov    0x804020,%eax
  800226:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  80022c:	a1 20 40 80 00       	mov    0x804020,%eax
  800231:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800237:	a1 20 40 80 00       	mov    0x804020,%eax
  80023c:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800242:	51                   	push   %ecx
  800243:	52                   	push   %edx
  800244:	50                   	push   %eax
  800245:	68 e8 35 80 00       	push   $0x8035e8
  80024a:	e8 dc 21 00 00       	call   80242b <sys_create_env>
  80024f:	83 c4 10             	add    $0x10,%esp
  800252:	89 45 d8             	mov    %eax,-0x28(%ebp)

	//Run the 2 processes
	sys_run_env(envIdProcessA);
  800255:	83 ec 0c             	sub    $0xc,%esp
  800258:	ff 75 dc             	pushl  -0x24(%ebp)
  80025b:	e8 e9 21 00 00       	call   802449 <sys_run_env>
  800260:	83 c4 10             	add    $0x10,%esp
	sys_run_env(envIdProcessB);
  800263:	83 ec 0c             	sub    $0xc,%esp
  800266:	ff 75 d8             	pushl  -0x28(%ebp)
  800269:	e8 db 21 00 00       	call   802449 <sys_run_env>
  80026e:	83 c4 10             	add    $0x10,%esp

	/*[5] WAIT TILL FINISHING BOTH PROCESSES*/
	if (*protType == 1)
  800271:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800274:	8b 00                	mov    (%eax),%eax
  800276:	83 f8 01             	cmp    $0x1,%eax
  800279:	75 1c                	jne    800297 <_main+0x25f>
	{
		wait_semaphore(finished);
  80027b:	83 ec 0c             	sub    $0xc,%esp
  80027e:	ff 75 d0             	pushl  -0x30(%ebp)
  800281:	e8 32 2d 00 00       	call   802fb8 <wait_semaphore>
  800286:	83 c4 10             	add    $0x10,%esp
		wait_semaphore(finished);
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	ff 75 d0             	pushl  -0x30(%ebp)
  80028f:	e8 24 2d 00 00       	call   802fb8 <wait_semaphore>
  800294:	83 c4 10             	add    $0x10,%esp
	}
	if (*protType == 2)
  800297:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80029a:	8b 00                	mov    (%eax),%eax
  80029c:	83 f8 02             	cmp    $0x2,%eax
  80029f:	75 0d                	jne    8002ae <_main+0x276>
	{
		while (*numOfFinished != 2) ;
  8002a1:	90                   	nop
  8002a2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8002a5:	8b 00                	mov    (%eax),%eax
  8002a7:	83 f8 02             	cmp    $0x2,%eax
  8002aa:	75 f6                	jne    8002a2 <_main+0x26a>
  8002ac:	eb 0b                	jmp    8002b9 <_main+0x281>
	}
	else
	{
		while (*numOfFinished != 2) ;
  8002ae:	90                   	nop
  8002af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8002b2:	8b 00                	mov    (%eax),%eax
  8002b4:	83 f8 02             	cmp    $0x2,%eax
  8002b7:	75 f6                	jne    8002af <_main+0x277>
	}

	/*[6] PRINT X*/
	atomic_cprintf("%~Final value of X = %d\n", *X);
  8002b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8002bc:	8b 00                	mov    (%eax),%eax
  8002be:	83 ec 08             	sub    $0x8,%esp
  8002c1:	50                   	push   %eax
  8002c2:	68 f2 35 80 00       	push   $0x8035f2
  8002c7:	e8 16 04 00 00       	call   8006e2 <atomic_cprintf>
  8002cc:	83 c4 10             	add    $0x10,%esp

	return;
  8002cf:	90                   	nop
}
  8002d0:	c9                   	leave  
  8002d1:	c3                   	ret    

008002d2 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8002d2:	55                   	push   %ebp
  8002d3:	89 e5                	mov    %esp,%ebp
  8002d5:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8002d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8002db:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8002de:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8002e2:	83 ec 0c             	sub    $0xc,%esp
  8002e5:	50                   	push   %eax
  8002e6:	e8 7e 20 00 00       	call   802369 <sys_cputc>
  8002eb:	83 c4 10             	add    $0x10,%esp
}
  8002ee:	90                   	nop
  8002ef:	c9                   	leave  
  8002f0:	c3                   	ret    

008002f1 <getchar>:


int
getchar(void)
{
  8002f1:	55                   	push   %ebp
  8002f2:	89 e5                	mov    %esp,%ebp
  8002f4:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8002f7:	e8 0c 1f 00 00       	call   802208 <sys_cgetc>
  8002fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8002ff:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800303:	74 f2                	je     8002f7 <getchar+0x6>
	return c;
  800305:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800308:	c9                   	leave  
  800309:	c3                   	ret    

0080030a <iscons>:

int iscons(int fdnum)
{
  80030a:	55                   	push   %ebp
  80030b:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80030d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800312:	5d                   	pop    %ebp
  800313:	c3                   	ret    

00800314 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800314:	55                   	push   %ebp
  800315:	89 e5                	mov    %esp,%ebp
  800317:	57                   	push   %edi
  800318:	56                   	push   %esi
  800319:	53                   	push   %ebx
  80031a:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800320:	e8 74 21 00 00       	call   802499 <sys_getenvindex>
  800325:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800328:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80032b:	89 d0                	mov    %edx,%eax
  80032d:	c1 e0 03             	shl    $0x3,%eax
  800330:	01 d0                	add    %edx,%eax
  800332:	c1 e0 05             	shl    $0x5,%eax
  800335:	01 d0                	add    %edx,%eax
  800337:	c1 e0 04             	shl    $0x4,%eax
  80033a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80033f:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800344:	a1 20 40 80 00       	mov    0x804020,%eax
  800349:	8a 40 10             	mov    0x10(%eax),%al
  80034c:	84 c0                	test   %al,%al
  80034e:	74 0d                	je     80035d <libmain+0x49>
		binaryname = myEnv->prog_name;
  800350:	a1 20 40 80 00       	mov    0x804020,%eax
  800355:	83 c0 10             	add    $0x10,%eax
  800358:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80035d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800361:	7e 0a                	jle    80036d <libmain+0x59>
		binaryname = argv[0];
  800363:	8b 45 0c             	mov    0xc(%ebp),%eax
  800366:	8b 00                	mov    (%eax),%eax
  800368:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  80036d:	83 ec 08             	sub    $0x8,%esp
  800370:	ff 75 0c             	pushl  0xc(%ebp)
  800373:	ff 75 08             	pushl  0x8(%ebp)
  800376:	e8 bd fc ff ff       	call   800038 <_main>
  80037b:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80037e:	a1 00 40 80 00       	mov    0x804000,%eax
  800383:	85 c0                	test   %eax,%eax
  800385:	0f 84 d3 01 00 00    	je     80055e <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80038b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800391:	bb 87 37 80 00       	mov    $0x803787,%ebx
  800396:	ba 0e 00 00 00       	mov    $0xe,%edx
  80039b:	89 c7                	mov    %eax,%edi
  80039d:	89 de                	mov    %ebx,%esi
  80039f:	89 d1                	mov    %edx,%ecx
  8003a1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003a3:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8003a9:	b9 56 00 00 00       	mov    $0x56,%ecx
  8003ae:	b0 00                	mov    $0x0,%al
  8003b0:	89 d7                	mov    %edx,%edi
  8003b2:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8003b4:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8003bb:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	50                   	push   %eax
  8003c2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8003c8:	50                   	push   %eax
  8003c9:	e8 cb 22 00 00       	call   802699 <sys_utilities>
  8003ce:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8003d1:	e8 4b 1e 00 00       	call   802221 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8003d6:	83 ec 0c             	sub    $0xc,%esp
  8003d9:	68 24 36 80 00       	push   $0x803624
  8003de:	e8 8d 02 00 00       	call   800670 <cprintf>
  8003e3:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8003e6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003e9:	85 c0                	test   %eax,%eax
  8003eb:	74 58                	je     800445 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8003ed:	e8 c5 22 00 00       	call   8026b7 <sys_get_optimal_num_faults>
  8003f2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8003f5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003fb:	bb eb 37 80 00       	mov    $0x8037eb,%ebx
  800400:	ba 11 00 00 00       	mov    $0x11,%edx
  800405:	89 c7                	mov    %eax,%edi
  800407:	89 de                	mov    %ebx,%esi
  800409:	89 d1                	mov    %edx,%ecx
  80040b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80040d:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800410:	b9 53 00 00 00       	mov    $0x53,%ecx
  800415:	b0 00                	mov    $0x0,%al
  800417:	89 d7                	mov    %edx,%edi
  800419:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80041b:	83 ec 08             	sub    $0x8,%esp
  80041e:	ff 75 dc             	pushl  -0x24(%ebp)
  800421:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800427:	50                   	push   %eax
  800428:	e8 6c 22 00 00       	call   802699 <sys_utilities>
  80042d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800430:	83 ec 08             	sub    $0x8,%esp
  800433:	ff 75 dc             	pushl  -0x24(%ebp)
  800436:	68 4c 36 80 00       	push   $0x80364c
  80043b:	e8 30 02 00 00       	call   800670 <cprintf>
  800440:	83 c4 10             	add    $0x10,%esp
  800443:	eb 59                	jmp    80049e <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800445:	a1 20 40 80 00       	mov    0x804020,%eax
  80044a:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800450:	a1 20 40 80 00       	mov    0x804020,%eax
  800455:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80045b:	83 ec 04             	sub    $0x4,%esp
  80045e:	52                   	push   %edx
  80045f:	50                   	push   %eax
  800460:	68 70 36 80 00       	push   $0x803670
  800465:	e8 06 02 00 00       	call   800670 <cprintf>
  80046a:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80046d:	a1 20 40 80 00       	mov    0x804020,%eax
  800472:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800478:	a1 20 40 80 00       	mov    0x804020,%eax
  80047d:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800483:	a1 20 40 80 00       	mov    0x804020,%eax
  800488:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80048e:	51                   	push   %ecx
  80048f:	52                   	push   %edx
  800490:	50                   	push   %eax
  800491:	68 9c 36 80 00       	push   $0x80369c
  800496:	e8 d5 01 00 00       	call   800670 <cprintf>
  80049b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80049e:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a3:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8004a9:	83 ec 08             	sub    $0x8,%esp
  8004ac:	50                   	push   %eax
  8004ad:	68 f9 36 80 00       	push   $0x8036f9
  8004b2:	e8 b9 01 00 00       	call   800670 <cprintf>
  8004b7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8004ba:	83 ec 0c             	sub    $0xc,%esp
  8004bd:	68 12 37 80 00       	push   $0x803712
  8004c2:	e8 a9 01 00 00       	call   800670 <cprintf>
  8004c7:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004ca:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8004d1:	eb 28                	jmp    8004fb <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8004d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8004d8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8004db:	81 c2 74 04 00 00    	add    $0x474,%edx
  8004e1:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8004e4:	83 ec 04             	sub    $0x4,%esp
  8004e7:	50                   	push   %eax
  8004e8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8004eb:	68 2e 37 80 00       	push   $0x80372e
  8004f0:	e8 7b 01 00 00       	call   800670 <cprintf>
  8004f5:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004f8:	ff 45 e4             	incl   -0x1c(%ebp)
  8004fb:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8004ff:	7e d2                	jle    8004d3 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800501:	83 ec 0c             	sub    $0xc,%esp
  800504:	68 3d 37 80 00       	push   $0x80373d
  800509:	e8 62 01 00 00       	call   800670 <cprintf>
  80050e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800511:	a1 20 40 80 00       	mov    0x804020,%eax
  800516:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80051c:	83 ec 08             	sub    $0x8,%esp
  80051f:	50                   	push   %eax
  800520:	68 44 37 80 00       	push   $0x803744
  800525:	e8 46 01 00 00       	call   800670 <cprintf>
  80052a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80052d:	a1 20 40 80 00       	mov    0x804020,%eax
  800532:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800538:	83 ec 08             	sub    $0x8,%esp
  80053b:	50                   	push   %eax
  80053c:	68 64 37 80 00       	push   $0x803764
  800541:	e8 2a 01 00 00       	call   800670 <cprintf>
  800546:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800549:	83 ec 0c             	sub    $0xc,%esp
  80054c:	68 24 36 80 00       	push   $0x803624
  800551:	e8 1a 01 00 00       	call   800670 <cprintf>
  800556:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800559:	e8 dd 1c 00 00       	call   80223b <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80055e:	e8 1f 00 00 00       	call   800582 <exit>
}
  800563:	90                   	nop
  800564:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800567:	5b                   	pop    %ebx
  800568:	5e                   	pop    %esi
  800569:	5f                   	pop    %edi
  80056a:	5d                   	pop    %ebp
  80056b:	c3                   	ret    

0080056c <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80056c:	55                   	push   %ebp
  80056d:	89 e5                	mov    %esp,%ebp
  80056f:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800572:	83 ec 0c             	sub    $0xc,%esp
  800575:	6a 00                	push   $0x0
  800577:	e8 e9 1e 00 00       	call   802465 <sys_destroy_env>
  80057c:	83 c4 10             	add    $0x10,%esp
}
  80057f:	90                   	nop
  800580:	c9                   	leave  
  800581:	c3                   	ret    

00800582 <exit>:

void
exit(void)
{
  800582:	55                   	push   %ebp
  800583:	89 e5                	mov    %esp,%ebp
  800585:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800588:	e8 3e 1f 00 00       	call   8024cb <sys_exit_env>
}
  80058d:	90                   	nop
  80058e:	c9                   	leave  
  80058f:	c3                   	ret    

00800590 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800590:	55                   	push   %ebp
  800591:	89 e5                	mov    %esp,%ebp
  800593:	53                   	push   %ebx
  800594:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800597:	8b 45 0c             	mov    0xc(%ebp),%eax
  80059a:	8b 00                	mov    (%eax),%eax
  80059c:	8d 48 01             	lea    0x1(%eax),%ecx
  80059f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005a2:	89 0a                	mov    %ecx,(%edx)
  8005a4:	8b 55 08             	mov    0x8(%ebp),%edx
  8005a7:	88 d1                	mov    %dl,%cl
  8005a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005ac:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005b3:	8b 00                	mov    (%eax),%eax
  8005b5:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005ba:	75 30                	jne    8005ec <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005bc:	8b 15 28 41 90 00    	mov    0x904128,%edx
  8005c2:	a0 40 40 90 00       	mov    0x904040,%al
  8005c7:	0f b6 c0             	movzbl %al,%eax
  8005ca:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005cd:	8b 09                	mov    (%ecx),%ecx
  8005cf:	89 cb                	mov    %ecx,%ebx
  8005d1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005d4:	83 c1 08             	add    $0x8,%ecx
  8005d7:	52                   	push   %edx
  8005d8:	50                   	push   %eax
  8005d9:	53                   	push   %ebx
  8005da:	51                   	push   %ecx
  8005db:	e8 fd 1b 00 00       	call   8021dd <sys_cputs>
  8005e0:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ef:	8b 40 04             	mov    0x4(%eax),%eax
  8005f2:	8d 50 01             	lea    0x1(%eax),%edx
  8005f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f8:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005fb:	90                   	nop
  8005fc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005ff:	c9                   	leave  
  800600:	c3                   	ret    

00800601 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800601:	55                   	push   %ebp
  800602:	89 e5                	mov    %esp,%ebp
  800604:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80060a:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800611:	00 00 00 
	b.cnt = 0;
  800614:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80061b:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80061e:	ff 75 0c             	pushl  0xc(%ebp)
  800621:	ff 75 08             	pushl  0x8(%ebp)
  800624:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80062a:	50                   	push   %eax
  80062b:	68 90 05 80 00       	push   $0x800590
  800630:	e8 5a 02 00 00       	call   80088f <vprintfmt>
  800635:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800638:	8b 15 28 41 90 00    	mov    0x904128,%edx
  80063e:	a0 40 40 90 00       	mov    0x904040,%al
  800643:	0f b6 c0             	movzbl %al,%eax
  800646:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80064c:	52                   	push   %edx
  80064d:	50                   	push   %eax
  80064e:	51                   	push   %ecx
  80064f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800655:	83 c0 08             	add    $0x8,%eax
  800658:	50                   	push   %eax
  800659:	e8 7f 1b 00 00       	call   8021dd <sys_cputs>
  80065e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800661:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
	return b.cnt;
  800668:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80066e:	c9                   	leave  
  80066f:	c3                   	ret    

00800670 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800670:	55                   	push   %ebp
  800671:	89 e5                	mov    %esp,%ebp
  800673:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800676:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	va_start(ap, fmt);
  80067d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800680:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800683:	8b 45 08             	mov    0x8(%ebp),%eax
  800686:	83 ec 08             	sub    $0x8,%esp
  800689:	ff 75 f4             	pushl  -0xc(%ebp)
  80068c:	50                   	push   %eax
  80068d:	e8 6f ff ff ff       	call   800601 <vcprintf>
  800692:	83 c4 10             	add    $0x10,%esp
  800695:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800698:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80069b:	c9                   	leave  
  80069c:	c3                   	ret    

0080069d <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80069d:	55                   	push   %ebp
  80069e:	89 e5                	mov    %esp,%ebp
  8006a0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006a3:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ad:	c1 e0 08             	shl    $0x8,%eax
  8006b0:	a3 28 41 90 00       	mov    %eax,0x904128
	va_start(ap, fmt);
  8006b5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006b8:	83 c0 04             	add    $0x4,%eax
  8006bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006c1:	83 ec 08             	sub    $0x8,%esp
  8006c4:	ff 75 f4             	pushl  -0xc(%ebp)
  8006c7:	50                   	push   %eax
  8006c8:	e8 34 ff ff ff       	call   800601 <vcprintf>
  8006cd:	83 c4 10             	add    $0x10,%esp
  8006d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006d3:	c7 05 28 41 90 00 00 	movl   $0x700,0x904128
  8006da:	07 00 00 

	return cnt;
  8006dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006e0:	c9                   	leave  
  8006e1:	c3                   	ret    

008006e2 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006e2:	55                   	push   %ebp
  8006e3:	89 e5                	mov    %esp,%ebp
  8006e5:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006e8:	e8 34 1b 00 00       	call   802221 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006ed:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f6:	83 ec 08             	sub    $0x8,%esp
  8006f9:	ff 75 f4             	pushl  -0xc(%ebp)
  8006fc:	50                   	push   %eax
  8006fd:	e8 ff fe ff ff       	call   800601 <vcprintf>
  800702:	83 c4 10             	add    $0x10,%esp
  800705:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800708:	e8 2e 1b 00 00       	call   80223b <sys_unlock_cons>
	return cnt;
  80070d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800710:	c9                   	leave  
  800711:	c3                   	ret    

00800712 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800712:	55                   	push   %ebp
  800713:	89 e5                	mov    %esp,%ebp
  800715:	53                   	push   %ebx
  800716:	83 ec 14             	sub    $0x14,%esp
  800719:	8b 45 10             	mov    0x10(%ebp),%eax
  80071c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80071f:	8b 45 14             	mov    0x14(%ebp),%eax
  800722:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800725:	8b 45 18             	mov    0x18(%ebp),%eax
  800728:	ba 00 00 00 00       	mov    $0x0,%edx
  80072d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800730:	77 55                	ja     800787 <printnum+0x75>
  800732:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800735:	72 05                	jb     80073c <printnum+0x2a>
  800737:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80073a:	77 4b                	ja     800787 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80073c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80073f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800742:	8b 45 18             	mov    0x18(%ebp),%eax
  800745:	ba 00 00 00 00       	mov    $0x0,%edx
  80074a:	52                   	push   %edx
  80074b:	50                   	push   %eax
  80074c:	ff 75 f4             	pushl  -0xc(%ebp)
  80074f:	ff 75 f0             	pushl  -0x10(%ebp)
  800752:	e8 4d 2b 00 00       	call   8032a4 <__udivdi3>
  800757:	83 c4 10             	add    $0x10,%esp
  80075a:	83 ec 04             	sub    $0x4,%esp
  80075d:	ff 75 20             	pushl  0x20(%ebp)
  800760:	53                   	push   %ebx
  800761:	ff 75 18             	pushl  0x18(%ebp)
  800764:	52                   	push   %edx
  800765:	50                   	push   %eax
  800766:	ff 75 0c             	pushl  0xc(%ebp)
  800769:	ff 75 08             	pushl  0x8(%ebp)
  80076c:	e8 a1 ff ff ff       	call   800712 <printnum>
  800771:	83 c4 20             	add    $0x20,%esp
  800774:	eb 1a                	jmp    800790 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800776:	83 ec 08             	sub    $0x8,%esp
  800779:	ff 75 0c             	pushl  0xc(%ebp)
  80077c:	ff 75 20             	pushl  0x20(%ebp)
  80077f:	8b 45 08             	mov    0x8(%ebp),%eax
  800782:	ff d0                	call   *%eax
  800784:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800787:	ff 4d 1c             	decl   0x1c(%ebp)
  80078a:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80078e:	7f e6                	jg     800776 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800790:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800793:	bb 00 00 00 00       	mov    $0x0,%ebx
  800798:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80079b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80079e:	53                   	push   %ebx
  80079f:	51                   	push   %ecx
  8007a0:	52                   	push   %edx
  8007a1:	50                   	push   %eax
  8007a2:	e8 0d 2c 00 00       	call   8033b4 <__umoddi3>
  8007a7:	83 c4 10             	add    $0x10,%esp
  8007aa:	05 74 3a 80 00       	add    $0x803a74,%eax
  8007af:	8a 00                	mov    (%eax),%al
  8007b1:	0f be c0             	movsbl %al,%eax
  8007b4:	83 ec 08             	sub    $0x8,%esp
  8007b7:	ff 75 0c             	pushl  0xc(%ebp)
  8007ba:	50                   	push   %eax
  8007bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007be:	ff d0                	call   *%eax
  8007c0:	83 c4 10             	add    $0x10,%esp
}
  8007c3:	90                   	nop
  8007c4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007c7:	c9                   	leave  
  8007c8:	c3                   	ret    

008007c9 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007c9:	55                   	push   %ebp
  8007ca:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007cc:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007d0:	7e 1c                	jle    8007ee <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d5:	8b 00                	mov    (%eax),%eax
  8007d7:	8d 50 08             	lea    0x8(%eax),%edx
  8007da:	8b 45 08             	mov    0x8(%ebp),%eax
  8007dd:	89 10                	mov    %edx,(%eax)
  8007df:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e2:	8b 00                	mov    (%eax),%eax
  8007e4:	83 e8 08             	sub    $0x8,%eax
  8007e7:	8b 50 04             	mov    0x4(%eax),%edx
  8007ea:	8b 00                	mov    (%eax),%eax
  8007ec:	eb 40                	jmp    80082e <getuint+0x65>
	else if (lflag)
  8007ee:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007f2:	74 1e                	je     800812 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f7:	8b 00                	mov    (%eax),%eax
  8007f9:	8d 50 04             	lea    0x4(%eax),%edx
  8007fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ff:	89 10                	mov    %edx,(%eax)
  800801:	8b 45 08             	mov    0x8(%ebp),%eax
  800804:	8b 00                	mov    (%eax),%eax
  800806:	83 e8 04             	sub    $0x4,%eax
  800809:	8b 00                	mov    (%eax),%eax
  80080b:	ba 00 00 00 00       	mov    $0x0,%edx
  800810:	eb 1c                	jmp    80082e <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800812:	8b 45 08             	mov    0x8(%ebp),%eax
  800815:	8b 00                	mov    (%eax),%eax
  800817:	8d 50 04             	lea    0x4(%eax),%edx
  80081a:	8b 45 08             	mov    0x8(%ebp),%eax
  80081d:	89 10                	mov    %edx,(%eax)
  80081f:	8b 45 08             	mov    0x8(%ebp),%eax
  800822:	8b 00                	mov    (%eax),%eax
  800824:	83 e8 04             	sub    $0x4,%eax
  800827:	8b 00                	mov    (%eax),%eax
  800829:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80082e:	5d                   	pop    %ebp
  80082f:	c3                   	ret    

00800830 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800830:	55                   	push   %ebp
  800831:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800833:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800837:	7e 1c                	jle    800855 <getint+0x25>
		return va_arg(*ap, long long);
  800839:	8b 45 08             	mov    0x8(%ebp),%eax
  80083c:	8b 00                	mov    (%eax),%eax
  80083e:	8d 50 08             	lea    0x8(%eax),%edx
  800841:	8b 45 08             	mov    0x8(%ebp),%eax
  800844:	89 10                	mov    %edx,(%eax)
  800846:	8b 45 08             	mov    0x8(%ebp),%eax
  800849:	8b 00                	mov    (%eax),%eax
  80084b:	83 e8 08             	sub    $0x8,%eax
  80084e:	8b 50 04             	mov    0x4(%eax),%edx
  800851:	8b 00                	mov    (%eax),%eax
  800853:	eb 38                	jmp    80088d <getint+0x5d>
	else if (lflag)
  800855:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800859:	74 1a                	je     800875 <getint+0x45>
		return va_arg(*ap, long);
  80085b:	8b 45 08             	mov    0x8(%ebp),%eax
  80085e:	8b 00                	mov    (%eax),%eax
  800860:	8d 50 04             	lea    0x4(%eax),%edx
  800863:	8b 45 08             	mov    0x8(%ebp),%eax
  800866:	89 10                	mov    %edx,(%eax)
  800868:	8b 45 08             	mov    0x8(%ebp),%eax
  80086b:	8b 00                	mov    (%eax),%eax
  80086d:	83 e8 04             	sub    $0x4,%eax
  800870:	8b 00                	mov    (%eax),%eax
  800872:	99                   	cltd   
  800873:	eb 18                	jmp    80088d <getint+0x5d>
	else
		return va_arg(*ap, int);
  800875:	8b 45 08             	mov    0x8(%ebp),%eax
  800878:	8b 00                	mov    (%eax),%eax
  80087a:	8d 50 04             	lea    0x4(%eax),%edx
  80087d:	8b 45 08             	mov    0x8(%ebp),%eax
  800880:	89 10                	mov    %edx,(%eax)
  800882:	8b 45 08             	mov    0x8(%ebp),%eax
  800885:	8b 00                	mov    (%eax),%eax
  800887:	83 e8 04             	sub    $0x4,%eax
  80088a:	8b 00                	mov    (%eax),%eax
  80088c:	99                   	cltd   
}
  80088d:	5d                   	pop    %ebp
  80088e:	c3                   	ret    

0080088f <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80088f:	55                   	push   %ebp
  800890:	89 e5                	mov    %esp,%ebp
  800892:	56                   	push   %esi
  800893:	53                   	push   %ebx
  800894:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800897:	eb 17                	jmp    8008b0 <vprintfmt+0x21>
			if (ch == '\0')
  800899:	85 db                	test   %ebx,%ebx
  80089b:	0f 84 c1 03 00 00    	je     800c62 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008a1:	83 ec 08             	sub    $0x8,%esp
  8008a4:	ff 75 0c             	pushl  0xc(%ebp)
  8008a7:	53                   	push   %ebx
  8008a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ab:	ff d0                	call   *%eax
  8008ad:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b3:	8d 50 01             	lea    0x1(%eax),%edx
  8008b6:	89 55 10             	mov    %edx,0x10(%ebp)
  8008b9:	8a 00                	mov    (%eax),%al
  8008bb:	0f b6 d8             	movzbl %al,%ebx
  8008be:	83 fb 25             	cmp    $0x25,%ebx
  8008c1:	75 d6                	jne    800899 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008c3:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008c7:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008ce:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008d5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008dc:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8008e6:	8d 50 01             	lea    0x1(%eax),%edx
  8008e9:	89 55 10             	mov    %edx,0x10(%ebp)
  8008ec:	8a 00                	mov    (%eax),%al
  8008ee:	0f b6 d8             	movzbl %al,%ebx
  8008f1:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008f4:	83 f8 5b             	cmp    $0x5b,%eax
  8008f7:	0f 87 3d 03 00 00    	ja     800c3a <vprintfmt+0x3ab>
  8008fd:	8b 04 85 98 3a 80 00 	mov    0x803a98(,%eax,4),%eax
  800904:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800906:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80090a:	eb d7                	jmp    8008e3 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80090c:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800910:	eb d1                	jmp    8008e3 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800912:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800919:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80091c:	89 d0                	mov    %edx,%eax
  80091e:	c1 e0 02             	shl    $0x2,%eax
  800921:	01 d0                	add    %edx,%eax
  800923:	01 c0                	add    %eax,%eax
  800925:	01 d8                	add    %ebx,%eax
  800927:	83 e8 30             	sub    $0x30,%eax
  80092a:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80092d:	8b 45 10             	mov    0x10(%ebp),%eax
  800930:	8a 00                	mov    (%eax),%al
  800932:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800935:	83 fb 2f             	cmp    $0x2f,%ebx
  800938:	7e 3e                	jle    800978 <vprintfmt+0xe9>
  80093a:	83 fb 39             	cmp    $0x39,%ebx
  80093d:	7f 39                	jg     800978 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80093f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800942:	eb d5                	jmp    800919 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800944:	8b 45 14             	mov    0x14(%ebp),%eax
  800947:	83 c0 04             	add    $0x4,%eax
  80094a:	89 45 14             	mov    %eax,0x14(%ebp)
  80094d:	8b 45 14             	mov    0x14(%ebp),%eax
  800950:	83 e8 04             	sub    $0x4,%eax
  800953:	8b 00                	mov    (%eax),%eax
  800955:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800958:	eb 1f                	jmp    800979 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80095a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80095e:	79 83                	jns    8008e3 <vprintfmt+0x54>
				width = 0;
  800960:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800967:	e9 77 ff ff ff       	jmp    8008e3 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80096c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800973:	e9 6b ff ff ff       	jmp    8008e3 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800978:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800979:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80097d:	0f 89 60 ff ff ff    	jns    8008e3 <vprintfmt+0x54>
				width = precision, precision = -1;
  800983:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800986:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800989:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800990:	e9 4e ff ff ff       	jmp    8008e3 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800995:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800998:	e9 46 ff ff ff       	jmp    8008e3 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80099d:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a0:	83 c0 04             	add    $0x4,%eax
  8009a3:	89 45 14             	mov    %eax,0x14(%ebp)
  8009a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a9:	83 e8 04             	sub    $0x4,%eax
  8009ac:	8b 00                	mov    (%eax),%eax
  8009ae:	83 ec 08             	sub    $0x8,%esp
  8009b1:	ff 75 0c             	pushl  0xc(%ebp)
  8009b4:	50                   	push   %eax
  8009b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b8:	ff d0                	call   *%eax
  8009ba:	83 c4 10             	add    $0x10,%esp
			break;
  8009bd:	e9 9b 02 00 00       	jmp    800c5d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009c2:	8b 45 14             	mov    0x14(%ebp),%eax
  8009c5:	83 c0 04             	add    $0x4,%eax
  8009c8:	89 45 14             	mov    %eax,0x14(%ebp)
  8009cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ce:	83 e8 04             	sub    $0x4,%eax
  8009d1:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009d3:	85 db                	test   %ebx,%ebx
  8009d5:	79 02                	jns    8009d9 <vprintfmt+0x14a>
				err = -err;
  8009d7:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009d9:	83 fb 64             	cmp    $0x64,%ebx
  8009dc:	7f 0b                	jg     8009e9 <vprintfmt+0x15a>
  8009de:	8b 34 9d e0 38 80 00 	mov    0x8038e0(,%ebx,4),%esi
  8009e5:	85 f6                	test   %esi,%esi
  8009e7:	75 19                	jne    800a02 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009e9:	53                   	push   %ebx
  8009ea:	68 85 3a 80 00       	push   $0x803a85
  8009ef:	ff 75 0c             	pushl  0xc(%ebp)
  8009f2:	ff 75 08             	pushl  0x8(%ebp)
  8009f5:	e8 70 02 00 00       	call   800c6a <printfmt>
  8009fa:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009fd:	e9 5b 02 00 00       	jmp    800c5d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a02:	56                   	push   %esi
  800a03:	68 8e 3a 80 00       	push   $0x803a8e
  800a08:	ff 75 0c             	pushl  0xc(%ebp)
  800a0b:	ff 75 08             	pushl  0x8(%ebp)
  800a0e:	e8 57 02 00 00       	call   800c6a <printfmt>
  800a13:	83 c4 10             	add    $0x10,%esp
			break;
  800a16:	e9 42 02 00 00       	jmp    800c5d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a1b:	8b 45 14             	mov    0x14(%ebp),%eax
  800a1e:	83 c0 04             	add    $0x4,%eax
  800a21:	89 45 14             	mov    %eax,0x14(%ebp)
  800a24:	8b 45 14             	mov    0x14(%ebp),%eax
  800a27:	83 e8 04             	sub    $0x4,%eax
  800a2a:	8b 30                	mov    (%eax),%esi
  800a2c:	85 f6                	test   %esi,%esi
  800a2e:	75 05                	jne    800a35 <vprintfmt+0x1a6>
				p = "(null)";
  800a30:	be 91 3a 80 00       	mov    $0x803a91,%esi
			if (width > 0 && padc != '-')
  800a35:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a39:	7e 6d                	jle    800aa8 <vprintfmt+0x219>
  800a3b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a3f:	74 67                	je     800aa8 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a41:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a44:	83 ec 08             	sub    $0x8,%esp
  800a47:	50                   	push   %eax
  800a48:	56                   	push   %esi
  800a49:	e8 1e 03 00 00       	call   800d6c <strnlen>
  800a4e:	83 c4 10             	add    $0x10,%esp
  800a51:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a54:	eb 16                	jmp    800a6c <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a56:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a5a:	83 ec 08             	sub    $0x8,%esp
  800a5d:	ff 75 0c             	pushl  0xc(%ebp)
  800a60:	50                   	push   %eax
  800a61:	8b 45 08             	mov    0x8(%ebp),%eax
  800a64:	ff d0                	call   *%eax
  800a66:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a69:	ff 4d e4             	decl   -0x1c(%ebp)
  800a6c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a70:	7f e4                	jg     800a56 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a72:	eb 34                	jmp    800aa8 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a74:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a78:	74 1c                	je     800a96 <vprintfmt+0x207>
  800a7a:	83 fb 1f             	cmp    $0x1f,%ebx
  800a7d:	7e 05                	jle    800a84 <vprintfmt+0x1f5>
  800a7f:	83 fb 7e             	cmp    $0x7e,%ebx
  800a82:	7e 12                	jle    800a96 <vprintfmt+0x207>
					putch('?', putdat);
  800a84:	83 ec 08             	sub    $0x8,%esp
  800a87:	ff 75 0c             	pushl  0xc(%ebp)
  800a8a:	6a 3f                	push   $0x3f
  800a8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8f:	ff d0                	call   *%eax
  800a91:	83 c4 10             	add    $0x10,%esp
  800a94:	eb 0f                	jmp    800aa5 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a96:	83 ec 08             	sub    $0x8,%esp
  800a99:	ff 75 0c             	pushl  0xc(%ebp)
  800a9c:	53                   	push   %ebx
  800a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa0:	ff d0                	call   *%eax
  800aa2:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aa5:	ff 4d e4             	decl   -0x1c(%ebp)
  800aa8:	89 f0                	mov    %esi,%eax
  800aaa:	8d 70 01             	lea    0x1(%eax),%esi
  800aad:	8a 00                	mov    (%eax),%al
  800aaf:	0f be d8             	movsbl %al,%ebx
  800ab2:	85 db                	test   %ebx,%ebx
  800ab4:	74 24                	je     800ada <vprintfmt+0x24b>
  800ab6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800aba:	78 b8                	js     800a74 <vprintfmt+0x1e5>
  800abc:	ff 4d e0             	decl   -0x20(%ebp)
  800abf:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ac3:	79 af                	jns    800a74 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ac5:	eb 13                	jmp    800ada <vprintfmt+0x24b>
				putch(' ', putdat);
  800ac7:	83 ec 08             	sub    $0x8,%esp
  800aca:	ff 75 0c             	pushl  0xc(%ebp)
  800acd:	6a 20                	push   $0x20
  800acf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad2:	ff d0                	call   *%eax
  800ad4:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800ad7:	ff 4d e4             	decl   -0x1c(%ebp)
  800ada:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ade:	7f e7                	jg     800ac7 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800ae0:	e9 78 01 00 00       	jmp    800c5d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800ae5:	83 ec 08             	sub    $0x8,%esp
  800ae8:	ff 75 e8             	pushl  -0x18(%ebp)
  800aeb:	8d 45 14             	lea    0x14(%ebp),%eax
  800aee:	50                   	push   %eax
  800aef:	e8 3c fd ff ff       	call   800830 <getint>
  800af4:	83 c4 10             	add    $0x10,%esp
  800af7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800afa:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800afd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b00:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b03:	85 d2                	test   %edx,%edx
  800b05:	79 23                	jns    800b2a <vprintfmt+0x29b>
				putch('-', putdat);
  800b07:	83 ec 08             	sub    $0x8,%esp
  800b0a:	ff 75 0c             	pushl  0xc(%ebp)
  800b0d:	6a 2d                	push   $0x2d
  800b0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b12:	ff d0                	call   *%eax
  800b14:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b1a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b1d:	f7 d8                	neg    %eax
  800b1f:	83 d2 00             	adc    $0x0,%edx
  800b22:	f7 da                	neg    %edx
  800b24:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b27:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b2a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b31:	e9 bc 00 00 00       	jmp    800bf2 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b36:	83 ec 08             	sub    $0x8,%esp
  800b39:	ff 75 e8             	pushl  -0x18(%ebp)
  800b3c:	8d 45 14             	lea    0x14(%ebp),%eax
  800b3f:	50                   	push   %eax
  800b40:	e8 84 fc ff ff       	call   8007c9 <getuint>
  800b45:	83 c4 10             	add    $0x10,%esp
  800b48:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b4b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b4e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b55:	e9 98 00 00 00       	jmp    800bf2 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b5a:	83 ec 08             	sub    $0x8,%esp
  800b5d:	ff 75 0c             	pushl  0xc(%ebp)
  800b60:	6a 58                	push   $0x58
  800b62:	8b 45 08             	mov    0x8(%ebp),%eax
  800b65:	ff d0                	call   *%eax
  800b67:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b6a:	83 ec 08             	sub    $0x8,%esp
  800b6d:	ff 75 0c             	pushl  0xc(%ebp)
  800b70:	6a 58                	push   $0x58
  800b72:	8b 45 08             	mov    0x8(%ebp),%eax
  800b75:	ff d0                	call   *%eax
  800b77:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b7a:	83 ec 08             	sub    $0x8,%esp
  800b7d:	ff 75 0c             	pushl  0xc(%ebp)
  800b80:	6a 58                	push   $0x58
  800b82:	8b 45 08             	mov    0x8(%ebp),%eax
  800b85:	ff d0                	call   *%eax
  800b87:	83 c4 10             	add    $0x10,%esp
			break;
  800b8a:	e9 ce 00 00 00       	jmp    800c5d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b8f:	83 ec 08             	sub    $0x8,%esp
  800b92:	ff 75 0c             	pushl  0xc(%ebp)
  800b95:	6a 30                	push   $0x30
  800b97:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9a:	ff d0                	call   *%eax
  800b9c:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b9f:	83 ec 08             	sub    $0x8,%esp
  800ba2:	ff 75 0c             	pushl  0xc(%ebp)
  800ba5:	6a 78                	push   $0x78
  800ba7:	8b 45 08             	mov    0x8(%ebp),%eax
  800baa:	ff d0                	call   *%eax
  800bac:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800baf:	8b 45 14             	mov    0x14(%ebp),%eax
  800bb2:	83 c0 04             	add    $0x4,%eax
  800bb5:	89 45 14             	mov    %eax,0x14(%ebp)
  800bb8:	8b 45 14             	mov    0x14(%ebp),%eax
  800bbb:	83 e8 04             	sub    $0x4,%eax
  800bbe:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bc0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bc3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bca:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bd1:	eb 1f                	jmp    800bf2 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800bd3:	83 ec 08             	sub    $0x8,%esp
  800bd6:	ff 75 e8             	pushl  -0x18(%ebp)
  800bd9:	8d 45 14             	lea    0x14(%ebp),%eax
  800bdc:	50                   	push   %eax
  800bdd:	e8 e7 fb ff ff       	call   8007c9 <getuint>
  800be2:	83 c4 10             	add    $0x10,%esp
  800be5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800be8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800beb:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800bf2:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800bf6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bf9:	83 ec 04             	sub    $0x4,%esp
  800bfc:	52                   	push   %edx
  800bfd:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c00:	50                   	push   %eax
  800c01:	ff 75 f4             	pushl  -0xc(%ebp)
  800c04:	ff 75 f0             	pushl  -0x10(%ebp)
  800c07:	ff 75 0c             	pushl  0xc(%ebp)
  800c0a:	ff 75 08             	pushl  0x8(%ebp)
  800c0d:	e8 00 fb ff ff       	call   800712 <printnum>
  800c12:	83 c4 20             	add    $0x20,%esp
			break;
  800c15:	eb 46                	jmp    800c5d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c17:	83 ec 08             	sub    $0x8,%esp
  800c1a:	ff 75 0c             	pushl  0xc(%ebp)
  800c1d:	53                   	push   %ebx
  800c1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c21:	ff d0                	call   *%eax
  800c23:	83 c4 10             	add    $0x10,%esp
			break;
  800c26:	eb 35                	jmp    800c5d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c28:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
			break;
  800c2f:	eb 2c                	jmp    800c5d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c31:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
			break;
  800c38:	eb 23                	jmp    800c5d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c3a:	83 ec 08             	sub    $0x8,%esp
  800c3d:	ff 75 0c             	pushl  0xc(%ebp)
  800c40:	6a 25                	push   $0x25
  800c42:	8b 45 08             	mov    0x8(%ebp),%eax
  800c45:	ff d0                	call   *%eax
  800c47:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c4a:	ff 4d 10             	decl   0x10(%ebp)
  800c4d:	eb 03                	jmp    800c52 <vprintfmt+0x3c3>
  800c4f:	ff 4d 10             	decl   0x10(%ebp)
  800c52:	8b 45 10             	mov    0x10(%ebp),%eax
  800c55:	48                   	dec    %eax
  800c56:	8a 00                	mov    (%eax),%al
  800c58:	3c 25                	cmp    $0x25,%al
  800c5a:	75 f3                	jne    800c4f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c5c:	90                   	nop
		}
	}
  800c5d:	e9 35 fc ff ff       	jmp    800897 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c62:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c63:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c66:	5b                   	pop    %ebx
  800c67:	5e                   	pop    %esi
  800c68:	5d                   	pop    %ebp
  800c69:	c3                   	ret    

00800c6a <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c6a:	55                   	push   %ebp
  800c6b:	89 e5                	mov    %esp,%ebp
  800c6d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c70:	8d 45 10             	lea    0x10(%ebp),%eax
  800c73:	83 c0 04             	add    $0x4,%eax
  800c76:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c79:	8b 45 10             	mov    0x10(%ebp),%eax
  800c7c:	ff 75 f4             	pushl  -0xc(%ebp)
  800c7f:	50                   	push   %eax
  800c80:	ff 75 0c             	pushl  0xc(%ebp)
  800c83:	ff 75 08             	pushl  0x8(%ebp)
  800c86:	e8 04 fc ff ff       	call   80088f <vprintfmt>
  800c8b:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c8e:	90                   	nop
  800c8f:	c9                   	leave  
  800c90:	c3                   	ret    

00800c91 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c91:	55                   	push   %ebp
  800c92:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c94:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c97:	8b 40 08             	mov    0x8(%eax),%eax
  800c9a:	8d 50 01             	lea    0x1(%eax),%edx
  800c9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca0:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800ca3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca6:	8b 10                	mov    (%eax),%edx
  800ca8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cab:	8b 40 04             	mov    0x4(%eax),%eax
  800cae:	39 c2                	cmp    %eax,%edx
  800cb0:	73 12                	jae    800cc4 <sprintputch+0x33>
		*b->buf++ = ch;
  800cb2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb5:	8b 00                	mov    (%eax),%eax
  800cb7:	8d 48 01             	lea    0x1(%eax),%ecx
  800cba:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cbd:	89 0a                	mov    %ecx,(%edx)
  800cbf:	8b 55 08             	mov    0x8(%ebp),%edx
  800cc2:	88 10                	mov    %dl,(%eax)
}
  800cc4:	90                   	nop
  800cc5:	5d                   	pop    %ebp
  800cc6:	c3                   	ret    

00800cc7 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cc7:	55                   	push   %ebp
  800cc8:	89 e5                	mov    %esp,%ebp
  800cca:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800cd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd6:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdc:	01 d0                	add    %edx,%eax
  800cde:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ce1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ce8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cec:	74 06                	je     800cf4 <vsnprintf+0x2d>
  800cee:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cf2:	7f 07                	jg     800cfb <vsnprintf+0x34>
		return -E_INVAL;
  800cf4:	b8 03 00 00 00       	mov    $0x3,%eax
  800cf9:	eb 20                	jmp    800d1b <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800cfb:	ff 75 14             	pushl  0x14(%ebp)
  800cfe:	ff 75 10             	pushl  0x10(%ebp)
  800d01:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d04:	50                   	push   %eax
  800d05:	68 91 0c 80 00       	push   $0x800c91
  800d0a:	e8 80 fb ff ff       	call   80088f <vprintfmt>
  800d0f:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d12:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d15:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d18:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d1b:	c9                   	leave  
  800d1c:	c3                   	ret    

00800d1d <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d1d:	55                   	push   %ebp
  800d1e:	89 e5                	mov    %esp,%ebp
  800d20:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d23:	8d 45 10             	lea    0x10(%ebp),%eax
  800d26:	83 c0 04             	add    $0x4,%eax
  800d29:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d2c:	8b 45 10             	mov    0x10(%ebp),%eax
  800d2f:	ff 75 f4             	pushl  -0xc(%ebp)
  800d32:	50                   	push   %eax
  800d33:	ff 75 0c             	pushl  0xc(%ebp)
  800d36:	ff 75 08             	pushl  0x8(%ebp)
  800d39:	e8 89 ff ff ff       	call   800cc7 <vsnprintf>
  800d3e:	83 c4 10             	add    $0x10,%esp
  800d41:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d44:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d47:	c9                   	leave  
  800d48:	c3                   	ret    

00800d49 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d49:	55                   	push   %ebp
  800d4a:	89 e5                	mov    %esp,%ebp
  800d4c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d4f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d56:	eb 06                	jmp    800d5e <strlen+0x15>
		n++;
  800d58:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d5b:	ff 45 08             	incl   0x8(%ebp)
  800d5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d61:	8a 00                	mov    (%eax),%al
  800d63:	84 c0                	test   %al,%al
  800d65:	75 f1                	jne    800d58 <strlen+0xf>
		n++;
	return n;
  800d67:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d6a:	c9                   	leave  
  800d6b:	c3                   	ret    

00800d6c <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d6c:	55                   	push   %ebp
  800d6d:	89 e5                	mov    %esp,%ebp
  800d6f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d72:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d79:	eb 09                	jmp    800d84 <strnlen+0x18>
		n++;
  800d7b:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d7e:	ff 45 08             	incl   0x8(%ebp)
  800d81:	ff 4d 0c             	decl   0xc(%ebp)
  800d84:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d88:	74 09                	je     800d93 <strnlen+0x27>
  800d8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8d:	8a 00                	mov    (%eax),%al
  800d8f:	84 c0                	test   %al,%al
  800d91:	75 e8                	jne    800d7b <strnlen+0xf>
		n++;
	return n;
  800d93:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d96:	c9                   	leave  
  800d97:	c3                   	ret    

00800d98 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d98:	55                   	push   %ebp
  800d99:	89 e5                	mov    %esp,%ebp
  800d9b:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800da1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800da4:	90                   	nop
  800da5:	8b 45 08             	mov    0x8(%ebp),%eax
  800da8:	8d 50 01             	lea    0x1(%eax),%edx
  800dab:	89 55 08             	mov    %edx,0x8(%ebp)
  800dae:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db1:	8d 4a 01             	lea    0x1(%edx),%ecx
  800db4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800db7:	8a 12                	mov    (%edx),%dl
  800db9:	88 10                	mov    %dl,(%eax)
  800dbb:	8a 00                	mov    (%eax),%al
  800dbd:	84 c0                	test   %al,%al
  800dbf:	75 e4                	jne    800da5 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800dc1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dc4:	c9                   	leave  
  800dc5:	c3                   	ret    

00800dc6 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800dc6:	55                   	push   %ebp
  800dc7:	89 e5                	mov    %esp,%ebp
  800dc9:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800dcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800dd2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dd9:	eb 1f                	jmp    800dfa <strncpy+0x34>
		*dst++ = *src;
  800ddb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dde:	8d 50 01             	lea    0x1(%eax),%edx
  800de1:	89 55 08             	mov    %edx,0x8(%ebp)
  800de4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800de7:	8a 12                	mov    (%edx),%dl
  800de9:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800deb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dee:	8a 00                	mov    (%eax),%al
  800df0:	84 c0                	test   %al,%al
  800df2:	74 03                	je     800df7 <strncpy+0x31>
			src++;
  800df4:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800df7:	ff 45 fc             	incl   -0x4(%ebp)
  800dfa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dfd:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e00:	72 d9                	jb     800ddb <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e02:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e05:	c9                   	leave  
  800e06:	c3                   	ret    

00800e07 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e07:	55                   	push   %ebp
  800e08:	89 e5                	mov    %esp,%ebp
  800e0a:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e10:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e13:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e17:	74 30                	je     800e49 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e19:	eb 16                	jmp    800e31 <strlcpy+0x2a>
			*dst++ = *src++;
  800e1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1e:	8d 50 01             	lea    0x1(%eax),%edx
  800e21:	89 55 08             	mov    %edx,0x8(%ebp)
  800e24:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e27:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e2a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e2d:	8a 12                	mov    (%edx),%dl
  800e2f:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e31:	ff 4d 10             	decl   0x10(%ebp)
  800e34:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e38:	74 09                	je     800e43 <strlcpy+0x3c>
  800e3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3d:	8a 00                	mov    (%eax),%al
  800e3f:	84 c0                	test   %al,%al
  800e41:	75 d8                	jne    800e1b <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e43:	8b 45 08             	mov    0x8(%ebp),%eax
  800e46:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e49:	8b 55 08             	mov    0x8(%ebp),%edx
  800e4c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e4f:	29 c2                	sub    %eax,%edx
  800e51:	89 d0                	mov    %edx,%eax
}
  800e53:	c9                   	leave  
  800e54:	c3                   	ret    

00800e55 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e55:	55                   	push   %ebp
  800e56:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e58:	eb 06                	jmp    800e60 <strcmp+0xb>
		p++, q++;
  800e5a:	ff 45 08             	incl   0x8(%ebp)
  800e5d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e60:	8b 45 08             	mov    0x8(%ebp),%eax
  800e63:	8a 00                	mov    (%eax),%al
  800e65:	84 c0                	test   %al,%al
  800e67:	74 0e                	je     800e77 <strcmp+0x22>
  800e69:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6c:	8a 10                	mov    (%eax),%dl
  800e6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e71:	8a 00                	mov    (%eax),%al
  800e73:	38 c2                	cmp    %al,%dl
  800e75:	74 e3                	je     800e5a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e77:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7a:	8a 00                	mov    (%eax),%al
  800e7c:	0f b6 d0             	movzbl %al,%edx
  800e7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e82:	8a 00                	mov    (%eax),%al
  800e84:	0f b6 c0             	movzbl %al,%eax
  800e87:	29 c2                	sub    %eax,%edx
  800e89:	89 d0                	mov    %edx,%eax
}
  800e8b:	5d                   	pop    %ebp
  800e8c:	c3                   	ret    

00800e8d <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e8d:	55                   	push   %ebp
  800e8e:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e90:	eb 09                	jmp    800e9b <strncmp+0xe>
		n--, p++, q++;
  800e92:	ff 4d 10             	decl   0x10(%ebp)
  800e95:	ff 45 08             	incl   0x8(%ebp)
  800e98:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e9b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e9f:	74 17                	je     800eb8 <strncmp+0x2b>
  800ea1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea4:	8a 00                	mov    (%eax),%al
  800ea6:	84 c0                	test   %al,%al
  800ea8:	74 0e                	je     800eb8 <strncmp+0x2b>
  800eaa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ead:	8a 10                	mov    (%eax),%dl
  800eaf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb2:	8a 00                	mov    (%eax),%al
  800eb4:	38 c2                	cmp    %al,%dl
  800eb6:	74 da                	je     800e92 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800eb8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ebc:	75 07                	jne    800ec5 <strncmp+0x38>
		return 0;
  800ebe:	b8 00 00 00 00       	mov    $0x0,%eax
  800ec3:	eb 14                	jmp    800ed9 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ec5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec8:	8a 00                	mov    (%eax),%al
  800eca:	0f b6 d0             	movzbl %al,%edx
  800ecd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed0:	8a 00                	mov    (%eax),%al
  800ed2:	0f b6 c0             	movzbl %al,%eax
  800ed5:	29 c2                	sub    %eax,%edx
  800ed7:	89 d0                	mov    %edx,%eax
}
  800ed9:	5d                   	pop    %ebp
  800eda:	c3                   	ret    

00800edb <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800edb:	55                   	push   %ebp
  800edc:	89 e5                	mov    %esp,%ebp
  800ede:	83 ec 04             	sub    $0x4,%esp
  800ee1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ee7:	eb 12                	jmp    800efb <strchr+0x20>
		if (*s == c)
  800ee9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eec:	8a 00                	mov    (%eax),%al
  800eee:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ef1:	75 05                	jne    800ef8 <strchr+0x1d>
			return (char *) s;
  800ef3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef6:	eb 11                	jmp    800f09 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ef8:	ff 45 08             	incl   0x8(%ebp)
  800efb:	8b 45 08             	mov    0x8(%ebp),%eax
  800efe:	8a 00                	mov    (%eax),%al
  800f00:	84 c0                	test   %al,%al
  800f02:	75 e5                	jne    800ee9 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f04:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f09:	c9                   	leave  
  800f0a:	c3                   	ret    

00800f0b <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f0b:	55                   	push   %ebp
  800f0c:	89 e5                	mov    %esp,%ebp
  800f0e:	83 ec 04             	sub    $0x4,%esp
  800f11:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f14:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f17:	eb 0d                	jmp    800f26 <strfind+0x1b>
		if (*s == c)
  800f19:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1c:	8a 00                	mov    (%eax),%al
  800f1e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f21:	74 0e                	je     800f31 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f23:	ff 45 08             	incl   0x8(%ebp)
  800f26:	8b 45 08             	mov    0x8(%ebp),%eax
  800f29:	8a 00                	mov    (%eax),%al
  800f2b:	84 c0                	test   %al,%al
  800f2d:	75 ea                	jne    800f19 <strfind+0xe>
  800f2f:	eb 01                	jmp    800f32 <strfind+0x27>
		if (*s == c)
			break;
  800f31:	90                   	nop
	return (char *) s;
  800f32:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f35:	c9                   	leave  
  800f36:	c3                   	ret    

00800f37 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f37:	55                   	push   %ebp
  800f38:	89 e5                	mov    %esp,%ebp
  800f3a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f40:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f43:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f47:	76 63                	jbe    800fac <memset+0x75>
		uint64 data_block = c;
  800f49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4c:	99                   	cltd   
  800f4d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f50:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f56:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f59:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f5d:	c1 e0 08             	shl    $0x8,%eax
  800f60:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f63:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f66:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f69:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f6c:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f70:	c1 e0 10             	shl    $0x10,%eax
  800f73:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f76:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f7c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f7f:	89 c2                	mov    %eax,%edx
  800f81:	b8 00 00 00 00       	mov    $0x0,%eax
  800f86:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f89:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f8c:	eb 18                	jmp    800fa6 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f8e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f91:	8d 41 08             	lea    0x8(%ecx),%eax
  800f94:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f9a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f9d:	89 01                	mov    %eax,(%ecx)
  800f9f:	89 51 04             	mov    %edx,0x4(%ecx)
  800fa2:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fa6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800faa:	77 e2                	ja     800f8e <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fac:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb0:	74 23                	je     800fd5 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fb2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fb5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fb8:	eb 0e                	jmp    800fc8 <memset+0x91>
			*p8++ = (uint8)c;
  800fba:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fbd:	8d 50 01             	lea    0x1(%eax),%edx
  800fc0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fc3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fc6:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fc8:	8b 45 10             	mov    0x10(%ebp),%eax
  800fcb:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fce:	89 55 10             	mov    %edx,0x10(%ebp)
  800fd1:	85 c0                	test   %eax,%eax
  800fd3:	75 e5                	jne    800fba <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fd5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fd8:	c9                   	leave  
  800fd9:	c3                   	ret    

00800fda <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fda:	55                   	push   %ebp
  800fdb:	89 e5                	mov    %esp,%ebp
  800fdd:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fe0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fe6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fec:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff0:	76 24                	jbe    801016 <memcpy+0x3c>
		while(n >= 8){
  800ff2:	eb 1c                	jmp    801010 <memcpy+0x36>
			*d64 = *s64;
  800ff4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff7:	8b 50 04             	mov    0x4(%eax),%edx
  800ffa:	8b 00                	mov    (%eax),%eax
  800ffc:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fff:	89 01                	mov    %eax,(%ecx)
  801001:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801004:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801008:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80100c:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801010:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801014:	77 de                	ja     800ff4 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801016:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101a:	74 31                	je     80104d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80101c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80101f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801022:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801025:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801028:	eb 16                	jmp    801040 <memcpy+0x66>
			*d8++ = *s8++;
  80102a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80102d:	8d 50 01             	lea    0x1(%eax),%edx
  801030:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801033:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801036:	8d 4a 01             	lea    0x1(%edx),%ecx
  801039:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80103c:	8a 12                	mov    (%edx),%dl
  80103e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801040:	8b 45 10             	mov    0x10(%ebp),%eax
  801043:	8d 50 ff             	lea    -0x1(%eax),%edx
  801046:	89 55 10             	mov    %edx,0x10(%ebp)
  801049:	85 c0                	test   %eax,%eax
  80104b:	75 dd                	jne    80102a <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80104d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801050:	c9                   	leave  
  801051:	c3                   	ret    

00801052 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801052:	55                   	push   %ebp
  801053:	89 e5                	mov    %esp,%ebp
  801055:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801058:	8b 45 0c             	mov    0xc(%ebp),%eax
  80105b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80105e:	8b 45 08             	mov    0x8(%ebp),%eax
  801061:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801064:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801067:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80106a:	73 50                	jae    8010bc <memmove+0x6a>
  80106c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80106f:	8b 45 10             	mov    0x10(%ebp),%eax
  801072:	01 d0                	add    %edx,%eax
  801074:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801077:	76 43                	jbe    8010bc <memmove+0x6a>
		s += n;
  801079:	8b 45 10             	mov    0x10(%ebp),%eax
  80107c:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80107f:	8b 45 10             	mov    0x10(%ebp),%eax
  801082:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801085:	eb 10                	jmp    801097 <memmove+0x45>
			*--d = *--s;
  801087:	ff 4d f8             	decl   -0x8(%ebp)
  80108a:	ff 4d fc             	decl   -0x4(%ebp)
  80108d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801090:	8a 10                	mov    (%eax),%dl
  801092:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801095:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801097:	8b 45 10             	mov    0x10(%ebp),%eax
  80109a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80109d:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a0:	85 c0                	test   %eax,%eax
  8010a2:	75 e3                	jne    801087 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010a4:	eb 23                	jmp    8010c9 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010a6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010a9:	8d 50 01             	lea    0x1(%eax),%edx
  8010ac:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010af:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010b2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010b5:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010b8:	8a 12                	mov    (%edx),%dl
  8010ba:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8010bf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010c2:	89 55 10             	mov    %edx,0x10(%ebp)
  8010c5:	85 c0                	test   %eax,%eax
  8010c7:	75 dd                	jne    8010a6 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010c9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010cc:	c9                   	leave  
  8010cd:	c3                   	ret    

008010ce <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010ce:	55                   	push   %ebp
  8010cf:	89 e5                	mov    %esp,%ebp
  8010d1:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010dd:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010e0:	eb 2a                	jmp    80110c <memcmp+0x3e>
		if (*s1 != *s2)
  8010e2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e5:	8a 10                	mov    (%eax),%dl
  8010e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ea:	8a 00                	mov    (%eax),%al
  8010ec:	38 c2                	cmp    %al,%dl
  8010ee:	74 16                	je     801106 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010f3:	8a 00                	mov    (%eax),%al
  8010f5:	0f b6 d0             	movzbl %al,%edx
  8010f8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010fb:	8a 00                	mov    (%eax),%al
  8010fd:	0f b6 c0             	movzbl %al,%eax
  801100:	29 c2                	sub    %eax,%edx
  801102:	89 d0                	mov    %edx,%eax
  801104:	eb 18                	jmp    80111e <memcmp+0x50>
		s1++, s2++;
  801106:	ff 45 fc             	incl   -0x4(%ebp)
  801109:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80110c:	8b 45 10             	mov    0x10(%ebp),%eax
  80110f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801112:	89 55 10             	mov    %edx,0x10(%ebp)
  801115:	85 c0                	test   %eax,%eax
  801117:	75 c9                	jne    8010e2 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801119:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80111e:	c9                   	leave  
  80111f:	c3                   	ret    

00801120 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801120:	55                   	push   %ebp
  801121:	89 e5                	mov    %esp,%ebp
  801123:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801126:	8b 55 08             	mov    0x8(%ebp),%edx
  801129:	8b 45 10             	mov    0x10(%ebp),%eax
  80112c:	01 d0                	add    %edx,%eax
  80112e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801131:	eb 15                	jmp    801148 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801133:	8b 45 08             	mov    0x8(%ebp),%eax
  801136:	8a 00                	mov    (%eax),%al
  801138:	0f b6 d0             	movzbl %al,%edx
  80113b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113e:	0f b6 c0             	movzbl %al,%eax
  801141:	39 c2                	cmp    %eax,%edx
  801143:	74 0d                	je     801152 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801145:	ff 45 08             	incl   0x8(%ebp)
  801148:	8b 45 08             	mov    0x8(%ebp),%eax
  80114b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80114e:	72 e3                	jb     801133 <memfind+0x13>
  801150:	eb 01                	jmp    801153 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801152:	90                   	nop
	return (void *) s;
  801153:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801156:	c9                   	leave  
  801157:	c3                   	ret    

00801158 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801158:	55                   	push   %ebp
  801159:	89 e5                	mov    %esp,%ebp
  80115b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80115e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801165:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80116c:	eb 03                	jmp    801171 <strtol+0x19>
		s++;
  80116e:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801171:	8b 45 08             	mov    0x8(%ebp),%eax
  801174:	8a 00                	mov    (%eax),%al
  801176:	3c 20                	cmp    $0x20,%al
  801178:	74 f4                	je     80116e <strtol+0x16>
  80117a:	8b 45 08             	mov    0x8(%ebp),%eax
  80117d:	8a 00                	mov    (%eax),%al
  80117f:	3c 09                	cmp    $0x9,%al
  801181:	74 eb                	je     80116e <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801183:	8b 45 08             	mov    0x8(%ebp),%eax
  801186:	8a 00                	mov    (%eax),%al
  801188:	3c 2b                	cmp    $0x2b,%al
  80118a:	75 05                	jne    801191 <strtol+0x39>
		s++;
  80118c:	ff 45 08             	incl   0x8(%ebp)
  80118f:	eb 13                	jmp    8011a4 <strtol+0x4c>
	else if (*s == '-')
  801191:	8b 45 08             	mov    0x8(%ebp),%eax
  801194:	8a 00                	mov    (%eax),%al
  801196:	3c 2d                	cmp    $0x2d,%al
  801198:	75 0a                	jne    8011a4 <strtol+0x4c>
		s++, neg = 1;
  80119a:	ff 45 08             	incl   0x8(%ebp)
  80119d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011a4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011a8:	74 06                	je     8011b0 <strtol+0x58>
  8011aa:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011ae:	75 20                	jne    8011d0 <strtol+0x78>
  8011b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b3:	8a 00                	mov    (%eax),%al
  8011b5:	3c 30                	cmp    $0x30,%al
  8011b7:	75 17                	jne    8011d0 <strtol+0x78>
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	40                   	inc    %eax
  8011bd:	8a 00                	mov    (%eax),%al
  8011bf:	3c 78                	cmp    $0x78,%al
  8011c1:	75 0d                	jne    8011d0 <strtol+0x78>
		s += 2, base = 16;
  8011c3:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011c7:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011ce:	eb 28                	jmp    8011f8 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011d0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d4:	75 15                	jne    8011eb <strtol+0x93>
  8011d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d9:	8a 00                	mov    (%eax),%al
  8011db:	3c 30                	cmp    $0x30,%al
  8011dd:	75 0c                	jne    8011eb <strtol+0x93>
		s++, base = 8;
  8011df:	ff 45 08             	incl   0x8(%ebp)
  8011e2:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011e9:	eb 0d                	jmp    8011f8 <strtol+0xa0>
	else if (base == 0)
  8011eb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011ef:	75 07                	jne    8011f8 <strtol+0xa0>
		base = 10;
  8011f1:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fb:	8a 00                	mov    (%eax),%al
  8011fd:	3c 2f                	cmp    $0x2f,%al
  8011ff:	7e 19                	jle    80121a <strtol+0xc2>
  801201:	8b 45 08             	mov    0x8(%ebp),%eax
  801204:	8a 00                	mov    (%eax),%al
  801206:	3c 39                	cmp    $0x39,%al
  801208:	7f 10                	jg     80121a <strtol+0xc2>
			dig = *s - '0';
  80120a:	8b 45 08             	mov    0x8(%ebp),%eax
  80120d:	8a 00                	mov    (%eax),%al
  80120f:	0f be c0             	movsbl %al,%eax
  801212:	83 e8 30             	sub    $0x30,%eax
  801215:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801218:	eb 42                	jmp    80125c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
  80121d:	8a 00                	mov    (%eax),%al
  80121f:	3c 60                	cmp    $0x60,%al
  801221:	7e 19                	jle    80123c <strtol+0xe4>
  801223:	8b 45 08             	mov    0x8(%ebp),%eax
  801226:	8a 00                	mov    (%eax),%al
  801228:	3c 7a                	cmp    $0x7a,%al
  80122a:	7f 10                	jg     80123c <strtol+0xe4>
			dig = *s - 'a' + 10;
  80122c:	8b 45 08             	mov    0x8(%ebp),%eax
  80122f:	8a 00                	mov    (%eax),%al
  801231:	0f be c0             	movsbl %al,%eax
  801234:	83 e8 57             	sub    $0x57,%eax
  801237:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80123a:	eb 20                	jmp    80125c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80123c:	8b 45 08             	mov    0x8(%ebp),%eax
  80123f:	8a 00                	mov    (%eax),%al
  801241:	3c 40                	cmp    $0x40,%al
  801243:	7e 39                	jle    80127e <strtol+0x126>
  801245:	8b 45 08             	mov    0x8(%ebp),%eax
  801248:	8a 00                	mov    (%eax),%al
  80124a:	3c 5a                	cmp    $0x5a,%al
  80124c:	7f 30                	jg     80127e <strtol+0x126>
			dig = *s - 'A' + 10;
  80124e:	8b 45 08             	mov    0x8(%ebp),%eax
  801251:	8a 00                	mov    (%eax),%al
  801253:	0f be c0             	movsbl %al,%eax
  801256:	83 e8 37             	sub    $0x37,%eax
  801259:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80125c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80125f:	3b 45 10             	cmp    0x10(%ebp),%eax
  801262:	7d 19                	jge    80127d <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801264:	ff 45 08             	incl   0x8(%ebp)
  801267:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80126a:	0f af 45 10          	imul   0x10(%ebp),%eax
  80126e:	89 c2                	mov    %eax,%edx
  801270:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801273:	01 d0                	add    %edx,%eax
  801275:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801278:	e9 7b ff ff ff       	jmp    8011f8 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80127d:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80127e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801282:	74 08                	je     80128c <strtol+0x134>
		*endptr = (char *) s;
  801284:	8b 45 0c             	mov    0xc(%ebp),%eax
  801287:	8b 55 08             	mov    0x8(%ebp),%edx
  80128a:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80128c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801290:	74 07                	je     801299 <strtol+0x141>
  801292:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801295:	f7 d8                	neg    %eax
  801297:	eb 03                	jmp    80129c <strtol+0x144>
  801299:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80129c:	c9                   	leave  
  80129d:	c3                   	ret    

0080129e <ltostr>:

void
ltostr(long value, char *str)
{
  80129e:	55                   	push   %ebp
  80129f:	89 e5                	mov    %esp,%ebp
  8012a1:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012a4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012ab:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012b2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012b6:	79 13                	jns    8012cb <ltostr+0x2d>
	{
		neg = 1;
  8012b8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c2:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012c5:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012c8:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ce:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012d3:	99                   	cltd   
  8012d4:	f7 f9                	idiv   %ecx
  8012d6:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012d9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012dc:	8d 50 01             	lea    0x1(%eax),%edx
  8012df:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012e2:	89 c2                	mov    %eax,%edx
  8012e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e7:	01 d0                	add    %edx,%eax
  8012e9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012ec:	83 c2 30             	add    $0x30,%edx
  8012ef:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012f1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012f4:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012f9:	f7 e9                	imul   %ecx
  8012fb:	c1 fa 02             	sar    $0x2,%edx
  8012fe:	89 c8                	mov    %ecx,%eax
  801300:	c1 f8 1f             	sar    $0x1f,%eax
  801303:	29 c2                	sub    %eax,%edx
  801305:	89 d0                	mov    %edx,%eax
  801307:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80130a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80130e:	75 bb                	jne    8012cb <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801310:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801317:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80131a:	48                   	dec    %eax
  80131b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80131e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801322:	74 3d                	je     801361 <ltostr+0xc3>
		start = 1 ;
  801324:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80132b:	eb 34                	jmp    801361 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80132d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801330:	8b 45 0c             	mov    0xc(%ebp),%eax
  801333:	01 d0                	add    %edx,%eax
  801335:	8a 00                	mov    (%eax),%al
  801337:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80133a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80133d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801340:	01 c2                	add    %eax,%edx
  801342:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801345:	8b 45 0c             	mov    0xc(%ebp),%eax
  801348:	01 c8                	add    %ecx,%eax
  80134a:	8a 00                	mov    (%eax),%al
  80134c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80134e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801351:	8b 45 0c             	mov    0xc(%ebp),%eax
  801354:	01 c2                	add    %eax,%edx
  801356:	8a 45 eb             	mov    -0x15(%ebp),%al
  801359:	88 02                	mov    %al,(%edx)
		start++ ;
  80135b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80135e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801361:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801364:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801367:	7c c4                	jl     80132d <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801369:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80136c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136f:	01 d0                	add    %edx,%eax
  801371:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801374:	90                   	nop
  801375:	c9                   	leave  
  801376:	c3                   	ret    

00801377 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801377:	55                   	push   %ebp
  801378:	89 e5                	mov    %esp,%ebp
  80137a:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80137d:	ff 75 08             	pushl  0x8(%ebp)
  801380:	e8 c4 f9 ff ff       	call   800d49 <strlen>
  801385:	83 c4 04             	add    $0x4,%esp
  801388:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80138b:	ff 75 0c             	pushl  0xc(%ebp)
  80138e:	e8 b6 f9 ff ff       	call   800d49 <strlen>
  801393:	83 c4 04             	add    $0x4,%esp
  801396:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801399:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013a0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013a7:	eb 17                	jmp    8013c0 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013a9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8013af:	01 c2                	add    %eax,%edx
  8013b1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b7:	01 c8                	add    %ecx,%eax
  8013b9:	8a 00                	mov    (%eax),%al
  8013bb:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013bd:	ff 45 fc             	incl   -0x4(%ebp)
  8013c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013c3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013c6:	7c e1                	jl     8013a9 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013c8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013cf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013d6:	eb 1f                	jmp    8013f7 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013d8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013db:	8d 50 01             	lea    0x1(%eax),%edx
  8013de:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013e1:	89 c2                	mov    %eax,%edx
  8013e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8013e6:	01 c2                	add    %eax,%edx
  8013e8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ee:	01 c8                	add    %ecx,%eax
  8013f0:	8a 00                	mov    (%eax),%al
  8013f2:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013f4:	ff 45 f8             	incl   -0x8(%ebp)
  8013f7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013fa:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013fd:	7c d9                	jl     8013d8 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013ff:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801402:	8b 45 10             	mov    0x10(%ebp),%eax
  801405:	01 d0                	add    %edx,%eax
  801407:	c6 00 00             	movb   $0x0,(%eax)
}
  80140a:	90                   	nop
  80140b:	c9                   	leave  
  80140c:	c3                   	ret    

0080140d <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80140d:	55                   	push   %ebp
  80140e:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801410:	8b 45 14             	mov    0x14(%ebp),%eax
  801413:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801419:	8b 45 14             	mov    0x14(%ebp),%eax
  80141c:	8b 00                	mov    (%eax),%eax
  80141e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801425:	8b 45 10             	mov    0x10(%ebp),%eax
  801428:	01 d0                	add    %edx,%eax
  80142a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801430:	eb 0c                	jmp    80143e <strsplit+0x31>
			*string++ = 0;
  801432:	8b 45 08             	mov    0x8(%ebp),%eax
  801435:	8d 50 01             	lea    0x1(%eax),%edx
  801438:	89 55 08             	mov    %edx,0x8(%ebp)
  80143b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80143e:	8b 45 08             	mov    0x8(%ebp),%eax
  801441:	8a 00                	mov    (%eax),%al
  801443:	84 c0                	test   %al,%al
  801445:	74 18                	je     80145f <strsplit+0x52>
  801447:	8b 45 08             	mov    0x8(%ebp),%eax
  80144a:	8a 00                	mov    (%eax),%al
  80144c:	0f be c0             	movsbl %al,%eax
  80144f:	50                   	push   %eax
  801450:	ff 75 0c             	pushl  0xc(%ebp)
  801453:	e8 83 fa ff ff       	call   800edb <strchr>
  801458:	83 c4 08             	add    $0x8,%esp
  80145b:	85 c0                	test   %eax,%eax
  80145d:	75 d3                	jne    801432 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80145f:	8b 45 08             	mov    0x8(%ebp),%eax
  801462:	8a 00                	mov    (%eax),%al
  801464:	84 c0                	test   %al,%al
  801466:	74 5a                	je     8014c2 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801468:	8b 45 14             	mov    0x14(%ebp),%eax
  80146b:	8b 00                	mov    (%eax),%eax
  80146d:	83 f8 0f             	cmp    $0xf,%eax
  801470:	75 07                	jne    801479 <strsplit+0x6c>
		{
			return 0;
  801472:	b8 00 00 00 00       	mov    $0x0,%eax
  801477:	eb 66                	jmp    8014df <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801479:	8b 45 14             	mov    0x14(%ebp),%eax
  80147c:	8b 00                	mov    (%eax),%eax
  80147e:	8d 48 01             	lea    0x1(%eax),%ecx
  801481:	8b 55 14             	mov    0x14(%ebp),%edx
  801484:	89 0a                	mov    %ecx,(%edx)
  801486:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80148d:	8b 45 10             	mov    0x10(%ebp),%eax
  801490:	01 c2                	add    %eax,%edx
  801492:	8b 45 08             	mov    0x8(%ebp),%eax
  801495:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801497:	eb 03                	jmp    80149c <strsplit+0x8f>
			string++;
  801499:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80149c:	8b 45 08             	mov    0x8(%ebp),%eax
  80149f:	8a 00                	mov    (%eax),%al
  8014a1:	84 c0                	test   %al,%al
  8014a3:	74 8b                	je     801430 <strsplit+0x23>
  8014a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a8:	8a 00                	mov    (%eax),%al
  8014aa:	0f be c0             	movsbl %al,%eax
  8014ad:	50                   	push   %eax
  8014ae:	ff 75 0c             	pushl  0xc(%ebp)
  8014b1:	e8 25 fa ff ff       	call   800edb <strchr>
  8014b6:	83 c4 08             	add    $0x8,%esp
  8014b9:	85 c0                	test   %eax,%eax
  8014bb:	74 dc                	je     801499 <strsplit+0x8c>
			string++;
	}
  8014bd:	e9 6e ff ff ff       	jmp    801430 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014c2:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c6:	8b 00                	mov    (%eax),%eax
  8014c8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d2:	01 d0                	add    %edx,%eax
  8014d4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014da:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014df:	c9                   	leave  
  8014e0:	c3                   	ret    

008014e1 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014e1:	55                   	push   %ebp
  8014e2:	89 e5                	mov    %esp,%ebp
  8014e4:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ea:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014ed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014f4:	eb 4a                	jmp    801540 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014f6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fc:	01 c2                	add    %eax,%edx
  8014fe:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801501:	8b 45 0c             	mov    0xc(%ebp),%eax
  801504:	01 c8                	add    %ecx,%eax
  801506:	8a 00                	mov    (%eax),%al
  801508:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80150a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80150d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801510:	01 d0                	add    %edx,%eax
  801512:	8a 00                	mov    (%eax),%al
  801514:	3c 40                	cmp    $0x40,%al
  801516:	7e 25                	jle    80153d <str2lower+0x5c>
  801518:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80151b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151e:	01 d0                	add    %edx,%eax
  801520:	8a 00                	mov    (%eax),%al
  801522:	3c 5a                	cmp    $0x5a,%al
  801524:	7f 17                	jg     80153d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801526:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801529:	8b 45 08             	mov    0x8(%ebp),%eax
  80152c:	01 d0                	add    %edx,%eax
  80152e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801531:	8b 55 08             	mov    0x8(%ebp),%edx
  801534:	01 ca                	add    %ecx,%edx
  801536:	8a 12                	mov    (%edx),%dl
  801538:	83 c2 20             	add    $0x20,%edx
  80153b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80153d:	ff 45 fc             	incl   -0x4(%ebp)
  801540:	ff 75 0c             	pushl  0xc(%ebp)
  801543:	e8 01 f8 ff ff       	call   800d49 <strlen>
  801548:	83 c4 04             	add    $0x4,%esp
  80154b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80154e:	7f a6                	jg     8014f6 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801550:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801553:	c9                   	leave  
  801554:	c3                   	ret    

00801555 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801555:	55                   	push   %ebp
  801556:	89 e5                	mov    %esp,%ebp
  801558:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80155b:	a1 08 40 80 00       	mov    0x804008,%eax
  801560:	85 c0                	test   %eax,%eax
  801562:	74 2d                	je     801591 <uheap_init+0x3c>
	{
		buddy_init();
  801564:	e8 bc 11 00 00       	call   802725 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801569:	e8 66 10 00 00       	call   8025d4 <sys_get_uheap_strategy>
  80156e:	a3 48 40 90 00       	mov    %eax,0x904048
		uheapPageAllocStart = USER_HEAP_START;
  801573:	c7 05 20 41 90 00 00 	movl   $0x80000000,0x904120
  80157a:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  80157d:	c7 05 4c 40 90 00 00 	movl   $0x80000000,0x90404c
  801584:	00 00 80 
		__firstTimeFlag = 0;
  801587:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  80158e:	00 00 00 
	}
}
  801591:	90                   	nop
  801592:	c9                   	leave  
  801593:	c3                   	ret    

00801594 <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  801594:	55                   	push   %ebp
  801595:	89 e5                	mov    %esp,%ebp
  801597:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  80159a:	83 ec 0c             	sub    $0xc,%esp
  80159d:	68 00 10 00 00       	push   $0x1000
  8015a2:	e8 67 00 00 00       	call   80160e <malloc>
  8015a7:	83 c4 10             	add    $0x10,%esp
  8015aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  8015ad:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8015b1:	75 07                	jne    8015ba <create_buddy_space+0x26>
  8015b3:	b8 00 00 00 00       	mov    $0x0,%eax
  8015b8:	eb 1f                	jmp    8015d9 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  8015ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015bd:	05 00 00 00 80       	add    $0x80000000,%eax
  8015c2:	c1 e8 0c             	shr    $0xc,%eax
  8015c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  8015c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015cb:	c7 04 85 40 40 88 00 	movl   $0x3,0x884040(,%eax,4)
  8015d2:	03 00 00 00 
	return va;
  8015d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8015d9:	c9                   	leave  
  8015da:	c3                   	ret    

008015db <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  8015db:	55                   	push   %ebp
  8015dc:	89 e5                	mov    %esp,%ebp
  8015de:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  8015e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e4:	05 00 00 00 80       	add    $0x80000000,%eax
  8015e9:	c1 e8 0c             	shr    $0xc,%eax
  8015ec:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  8015ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8015f2:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  8015f9:	01 00 00 00 
	free(va);
  8015fd:	83 ec 0c             	sub    $0xc,%esp
  801600:	ff 75 08             	pushl  0x8(%ebp)
  801603:	e8 c2 01 00 00       	call   8017ca <free>
  801608:	83 c4 10             	add    $0x10,%esp

}
  80160b:	90                   	nop
  80160c:	c9                   	leave  
  80160d:	c3                   	ret    

0080160e <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  80160e:	55                   	push   %ebp
  80160f:	89 e5                	mov    %esp,%ebp
  801611:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801614:	e8 3c ff ff ff       	call   801555 <uheap_init>
	if (size == 0) return NULL ;
  801619:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80161d:	75 0a                	jne    801629 <malloc+0x1b>
  80161f:	b8 00 00 00 00       	mov    $0x0,%eax
  801624:	e9 9f 01 00 00       	jmp    8017c8 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801629:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801630:	77 13                	ja     801645 <malloc+0x37>
  801632:	83 ec 0c             	sub    $0xc,%esp
  801635:	ff 75 08             	pushl  0x8(%ebp)
  801638:	e8 a3 11 00 00       	call   8027e0 <alloc_block>
  80163d:	83 c4 10             	add    $0x10,%esp
  801640:	e9 83 01 00 00       	jmp    8017c8 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  801645:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  80164c:	8b 55 08             	mov    0x8(%ebp),%edx
  80164f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801652:	01 d0                	add    %edx,%eax
  801654:	48                   	dec    %eax
  801655:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801658:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80165b:	ba 00 00 00 00       	mov    $0x0,%edx
  801660:	f7 75 e4             	divl   -0x1c(%ebp)
  801663:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801666:	29 d0                	sub    %edx,%eax
  801668:	c1 e8 0c             	shr    $0xc,%eax
  80166b:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  80166e:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801673:	05 00 00 00 80       	add    $0x80000000,%eax
  801678:	c1 e8 0c             	shr    $0xc,%eax
  80167b:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  80167e:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  801685:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  80168c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801693:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  80169a:	eb 64                	jmp    801700 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  80169c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80169f:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8016a6:	83 f8 02             	cmp    $0x2,%eax
  8016a9:	75 48                	jne    8016f3 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  8016ab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8016ae:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8016b5:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8016b8:	75 08                	jne    8016c2 <malloc+0xb4>
				start=i;
  8016ba:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8016bd:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  8016c0:	eb 46                	jmp    801708 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  8016c2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8016c5:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8016cc:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8016cf:	76 22                	jbe    8016f3 <malloc+0xe5>
  8016d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8016d4:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8016db:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8016de:	76 13                	jbe    8016f3 <malloc+0xe5>
				worstIndex = i;
  8016e0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8016e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  8016e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8016e9:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8016f0:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  8016f3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8016f6:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8016fd:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801700:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801703:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801706:	72 94                	jb     80169c <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801708:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80170c:	75 36                	jne    801744 <malloc+0x136>
  80170e:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801712:	74 30                	je     801744 <malloc+0x136>
		start = worstIndex;
  801714:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801717:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  80171a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80171d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801720:	01 c2                	add    %eax,%edx
  801722:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801725:	2b 45 dc             	sub    -0x24(%ebp),%eax
  801728:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  80172f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801732:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801735:	01 d0                	add    %edx,%eax
  801737:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  80173e:	02 00 00 00 
  801742:	eb 43                	jmp    801787 <malloc+0x179>

	else if (start ==NO_AREA){
  801744:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801748:	75 3d                	jne    801787 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  80174a:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80174f:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801754:	29 c2                	sub    %eax,%edx
  801756:	89 d0                	mov    %edx,%eax
  801758:	c1 e8 0c             	shr    $0xc,%eax
  80175b:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  80175e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801761:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801764:	76 07                	jbe    80176d <malloc+0x15f>
  801766:	b8 00 00 00 00       	mov    $0x0,%eax
  80176b:	eb 5b                	jmp    8017c8 <malloc+0x1ba>

		start=usedPages;
  80176d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801770:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  801773:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801776:	c1 e0 0c             	shl    $0xc,%eax
  801779:	89 c2                	mov    %eax,%edx
  80177b:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801780:	01 d0                	add    %edx,%eax
  801782:	a3 4c 40 90 00       	mov    %eax,0x90404c

	areaSize[start]= needed;
  801787:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80178a:	8b 55 dc             	mov    -0x24(%ebp),%edx
  80178d:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[start]= AREA_USED;
  801794:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801797:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  80179e:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  8017a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017a5:	05 00 00 08 00       	add    $0x80000,%eax
  8017aa:	c1 e0 0c             	shl    $0xc,%eax
  8017ad:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  8017b0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017b3:	c1 e0 0c             	shl    $0xc,%eax
  8017b6:	83 ec 08             	sub    $0x8,%esp
  8017b9:	50                   	push   %eax
  8017ba:	ff 75 d0             	pushl  -0x30(%ebp)
  8017bd:	e8 47 0f 00 00       	call   802709 <sys_allocate_user_mem>
  8017c2:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  8017c5:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  8017c8:	c9                   	leave  
  8017c9:	c3                   	ret    

008017ca <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  8017ca:	55                   	push   %ebp
  8017cb:	89 e5                	mov    %esp,%ebp
  8017cd:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  8017d0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017d4:	0f 84 ea 01 00 00    	je     8019c4 <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  8017da:	8b 45 08             	mov    0x8(%ebp),%eax
  8017dd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  8017e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8017e3:	85 c0                	test   %eax,%eax
  8017e5:	79 0a                	jns    8017f1 <free+0x27>
  8017e7:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8017ec:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  8017ef:	72 17                	jb     801808 <free+0x3e>
  8017f1:	83 ec 04             	sub    $0x4,%esp
  8017f4:	68 08 3c 80 00       	push   $0x803c08
  8017f9:	68 86 00 00 00       	push   $0x86
  8017fe:	68 1f 3c 80 00       	push   $0x803c1f
  801803:	e8 ab 18 00 00       	call   8030b3 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801808:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80180b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80180e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801811:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801816:	05 00 00 00 80       	add    $0x80000000,%eax
  80181b:	c1 e8 0c             	shr    $0xc,%eax
  80181e:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801821:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801824:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80182b:	83 f8 03             	cmp    $0x3,%eax
  80182e:	75 13                	jne    801843 <free+0x79>
		free_block(virtual_address);
  801830:	83 ec 0c             	sub    $0xc,%esp
  801833:	ff 75 08             	pushl  0x8(%ebp)
  801836:	e8 0b 13 00 00       	call   802b46 <free_block>
  80183b:	83 c4 10             	add    $0x10,%esp
		return;}
  80183e:	e9 82 01 00 00       	jmp    8019c5 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  801843:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801846:	25 ff 0f 00 00       	and    $0xfff,%eax
  80184b:	85 c0                	test   %eax,%eax
  80184d:	75 0f                	jne    80185e <free+0x94>
  80184f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801852:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801859:	83 f8 01             	cmp    $0x1,%eax
  80185c:	74 17                	je     801875 <free+0xab>
  80185e:	83 ec 04             	sub    $0x4,%esp
  801861:	68 08 3c 80 00       	push   $0x803c08
  801866:	68 8e 00 00 00       	push   $0x8e
  80186b:	68 1f 3c 80 00       	push   $0x803c1f
  801870:	e8 3e 18 00 00       	call   8030b3 <_panic>

	uint32 n =areaSize[index];
  801875:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801878:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80187f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801882:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801885:	c1 e0 0c             	shl    $0xc,%eax
  801888:	83 ec 08             	sub    $0x8,%esp
  80188b:	50                   	push   %eax
  80188c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80188f:	e8 59 0e 00 00       	call   8026ed <sys_free_user_mem>
  801894:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801897:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80189a:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8018a1:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  8018a5:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8018aa:	05 00 00 00 80       	add    $0x80000000,%eax
  8018af:	c1 e8 0c             	shr    $0xc,%eax
  8018b2:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  8018b5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018bb:	01 d0                	add    %edx,%eax
  8018bd:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  8018c0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018c3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8018c6:	73 45                	jae    80190d <free+0x143>
  8018c8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018cb:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8018d2:	83 f8 02             	cmp    $0x2,%eax
  8018d5:	75 36                	jne    80190d <free+0x143>
		n +=areaSize[next];
  8018d7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018da:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8018e1:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  8018e4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018e7:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8018ee:	00 00 00 00 
		areaState[next] =AREA_NONE;
  8018f2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8018f5:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8018fc:	00 00 00 00 
		areaSize[index] =n;}
  801900:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801903:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801906:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)

	uint32 prev =NO_AREA;
  80190d:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  801914:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  80191b:	eb 13                	jmp    801930 <free+0x166>
		prev =i;
  80191d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801920:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  801923:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801926:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80192d:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  801930:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801933:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801936:	72 e5                	jb     80191d <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  801938:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  80193c:	74 4b                	je     801989 <free+0x1bf>
  80193e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801941:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801948:	83 f8 02             	cmp    $0x2,%eax
  80194b:	75 3c                	jne    801989 <free+0x1bf>
		n +=areaSize[prev];
  80194d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801950:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801957:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  80195a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80195d:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801964:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801968:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80196b:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801972:	00 00 00 00 
		areaSize[prev] =n;
  801976:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801979:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80197c:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		index = prev;}
  801983:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801986:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  801989:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80198c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80198f:	01 d0                	add    %edx,%eax
  801991:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801994:	75 2f                	jne    8019c5 <free+0x1fb>
		areaSize[index] =0;
  801996:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801999:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8019a0:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8019a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019a7:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8019ae:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  8019b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019b5:	05 00 00 08 00       	add    $0x80000,%eax
  8019ba:	c1 e0 0c             	shl    $0xc,%eax
  8019bd:	a3 4c 40 90 00       	mov    %eax,0x90404c
  8019c2:	eb 01                	jmp    8019c5 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  8019c4:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  8019c5:	c9                   	leave  
  8019c6:	c3                   	ret    

008019c7 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  8019c7:	55                   	push   %ebp
  8019c8:	89 e5                	mov    %esp,%ebp
  8019ca:	83 ec 58             	sub    $0x58,%esp
  8019cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d0:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8019d3:	e8 7d fb ff ff       	call   801555 <uheap_init>
	if (size == 0) return NULL ;
  8019d8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8019dc:	75 0a                	jne    8019e8 <smalloc+0x21>
  8019de:	b8 00 00 00 00       	mov    $0x0,%eax
  8019e3:	e9 e4 02 00 00       	jmp    801ccc <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  8019e8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019ec:	75 0a                	jne    8019f8 <smalloc+0x31>
  8019ee:	b8 00 00 00 00       	mov    $0x0,%eax
  8019f3:	e9 d4 02 00 00       	jmp    801ccc <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  8019f8:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  8019ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a02:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a05:	01 d0                	add    %edx,%eax
  801a07:	48                   	dec    %eax
  801a08:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  801a0b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a0e:	ba 00 00 00 00       	mov    $0x0,%edx
  801a13:	f7 75 d8             	divl   -0x28(%ebp)
  801a16:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a19:	29 d0                	sub    %edx,%eax
  801a1b:	c1 e8 0c             	shr    $0xc,%eax
  801a1e:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801a21:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801a26:	05 00 00 00 80       	add    $0x80000000,%eax
  801a2b:	c1 e8 0c             	shr    $0xc,%eax
  801a2e:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  801a31:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801a38:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  801a3f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801a46:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  801a4d:	eb 64                	jmp    801ab3 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  801a4f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a52:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801a59:	83 f8 02             	cmp    $0x2,%eax
  801a5c:	75 48                	jne    801aa6 <smalloc+0xdf>
		if (areaSize[i] == need){
  801a5e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a61:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a68:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801a6b:	75 08                	jne    801a75 <smalloc+0xae>
		 bgin = i;
  801a6d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a70:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  801a73:	eb 46                	jmp    801abb <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  801a75:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a78:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a7f:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801a82:	76 22                	jbe    801aa6 <smalloc+0xdf>
  801a84:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a87:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a8e:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801a91:	76 13                	jbe    801aa6 <smalloc+0xdf>
				gindex=i;
  801a93:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a96:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  801a99:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a9c:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801aa3:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  801aa6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801aa9:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ab0:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  801ab3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ab6:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801ab9:	72 94                	jb     801a4f <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  801abb:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801abf:	75 36                	jne    801af7 <smalloc+0x130>
  801ac1:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801ac5:	74 30                	je     801af7 <smalloc+0x130>
		bgin = gindex;
  801ac7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801aca:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  801acd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ad0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801ad3:	01 c2                	add    %eax,%edx
  801ad5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ad8:	2b 45 d0             	sub    -0x30(%ebp),%eax
  801adb:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  801ae2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ae5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801ae8:	01 d0                	add    %edx,%eax
  801aea:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801af1:	02 00 00 00 
  801af5:	eb 46                	jmp    801b3d <smalloc+0x176>
	else if (bgin==NO_AREA) {
  801af7:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801afb:	75 40                	jne    801b3d <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801afd:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801b02:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801b07:	29 c2                	sub    %eax,%edx
  801b09:	89 d0                	mov    %edx,%eax
  801b0b:	c1 e8 0c             	shr    $0xc,%eax
  801b0e:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  801b11:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b14:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801b17:	76 0a                	jbe    801b23 <smalloc+0x15c>
  801b19:	b8 00 00 00 00       	mov    $0x0,%eax
  801b1e:	e9 a9 01 00 00       	jmp    801ccc <smalloc+0x305>
	bgin = uPag;
  801b23:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801b26:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  801b29:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b2c:	c1 e0 0c             	shl    $0xc,%eax
  801b2f:	89 c2                	mov    %eax,%edx
  801b31:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801b36:	01 d0                	add    %edx,%eax
  801b38:	a3 4c 40 90 00       	mov    %eax,0x90404c
}
	areaSize[bgin]=need;
  801b3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b40:	8b 55 d0             	mov    -0x30(%ebp),%edx
  801b43:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin]=AREA_USED;
  801b4a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b4d:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801b54:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  801b58:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b5b:	05 00 00 08 00       	add    $0x80000,%eax
  801b60:	c1 e0 0c             	shl    $0xc,%eax
  801b63:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  801b66:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801b69:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  801b6d:	52                   	push   %edx
  801b6e:	50                   	push   %eax
  801b6f:	ff 75 0c             	pushl  0xc(%ebp)
  801b72:	ff 75 08             	pushl  0x8(%ebp)
  801b75:	e8 2f 08 00 00       	call   8023a9 <sys_create_shared_object>
  801b7a:	83 c4 10             	add    $0x10,%esp
  801b7d:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  801b80:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  801b84:	0f 89 3f 01 00 00    	jns    801cc9 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  801b8a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b8d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b94:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  801b97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b9a:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801ba1:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801ba5:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801baa:	05 00 00 00 80       	add    $0x80000000,%eax
  801baf:	c1 e8 0c             	shr    $0xc,%eax
  801bb2:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  801bb5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bb8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801bbb:	01 d0                	add    %edx,%eax
  801bbd:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  801bc0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801bc3:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801bc6:	73 45                	jae    801c0d <smalloc+0x246>
  801bc8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801bcb:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801bd2:	83 f8 02             	cmp    $0x2,%eax
  801bd5:	75 36                	jne    801c0d <smalloc+0x246>
				n +=areaSize[next];
  801bd7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801bda:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801be1:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  801be4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801be7:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801bee:	00 00 00 00 
				areaState[next] = AREA_NONE;
  801bf2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801bf5:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801bfc:	00 00 00 00 
                areaSize[bgin] = n; }
  801c00:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c03:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c06:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			    uint32 pre = NO_AREA;
  801c0d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  801c14:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  801c1b:	eb 13                	jmp    801c30 <smalloc+0x269>
				pre = scann;
  801c1d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c20:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  801c23:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c26:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c2d:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  801c30:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c33:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801c36:	72 e5                	jb     801c1d <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  801c38:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801c3c:	74 4b                	je     801c89 <smalloc+0x2c2>
  801c3e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c41:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801c48:	83 f8 02             	cmp    $0x2,%eax
  801c4b:	75 3c                	jne    801c89 <smalloc+0x2c2>
				n+=areaSize[pre];
  801c4d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c50:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c57:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  801c5a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c5d:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801c64:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801c68:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c6b:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801c72:	00 00 00 00 
				areaSize[pre] = n;
  801c76:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c79:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c7c:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
				bgin = pre;
  801c83:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c86:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  801c89:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c8c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c8f:	01 d0                	add    %edx,%eax
  801c91:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801c94:	75 2c                	jne    801cc2 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  801c96:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c99:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801ca0:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801ca4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ca7:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801cae:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801cb2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cb5:	05 00 00 08 00       	add    $0x80000,%eax
  801cba:	c1 e0 0c             	shl    $0xc,%eax
  801cbd:	a3 4c 40 90 00       	mov    %eax,0x90404c
			return NULL; }
  801cc2:	b8 00 00 00 00       	mov    $0x0,%eax
  801cc7:	eb 03                	jmp    801ccc <smalloc+0x305>
	return (void*)address;
  801cc9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  801ccc:	c9                   	leave  
  801ccd:	c3                   	ret    

00801cce <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  801cce:	55                   	push   %ebp
  801ccf:	89 e5                	mov    %esp,%ebp
  801cd1:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cd4:	e8 7c f8 ff ff       	call   801555 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801cd9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801cdd:	75 0a                	jne    801ce9 <sget+0x1b>
  801cdf:	b8 00 00 00 00       	mov    $0x0,%eax
  801ce4:	e9 08 03 00 00       	jmp    801ff1 <sget+0x323>
	int size = 0;
  801ce9:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801cf0:	8b 45 08             	mov    0x8(%ebp),%eax
  801cf3:	83 ec 04             	sub    $0x4,%esp
  801cf6:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  801cf9:	52                   	push   %edx
  801cfa:	ff 75 0c             	pushl  0xc(%ebp)
  801cfd:	50                   	push   %eax
  801cfe:	e8 d0 06 00 00       	call   8023d3 <sys_get_share_info>
  801d03:	83 c4 10             	add    $0x10,%esp
  801d06:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  801d09:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  801d0d:	78 07                	js     801d16 <sget+0x48>
  801d0f:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801d12:	85 c0                	test   %eax,%eax
  801d14:	7f 0a                	jg     801d20 <sget+0x52>
  801d16:	b8 00 00 00 00       	mov    $0x0,%eax
  801d1b:	e9 d1 02 00 00       	jmp    801ff1 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  801d20:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801d27:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801d2a:	89 c2                	mov    %eax,%edx
  801d2c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d2f:	01 d0                	add    %edx,%eax
  801d31:	48                   	dec    %eax
  801d32:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801d35:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801d38:	ba 00 00 00 00       	mov    $0x0,%edx
  801d3d:	f7 75 d4             	divl   -0x2c(%ebp)
  801d40:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801d43:	29 d0                	sub    %edx,%eax
  801d45:	c1 e8 0c             	shr    $0xc,%eax
  801d48:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801d4b:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801d50:	05 00 00 00 80       	add    $0x80000000,%eax
  801d55:	c1 e8 0c             	shr    $0xc,%eax
  801d58:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  801d5b:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801d62:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  801d69:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801d70:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  801d77:	eb 64                	jmp    801ddd <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  801d79:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d7c:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801d83:	83 f8 02             	cmp    $0x2,%eax
  801d86:	75 48                	jne    801dd0 <sget+0x102>
		if (areaSize[i]==need) {
  801d88:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d8b:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d92:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801d95:	75 08                	jne    801d9f <sget+0xd1>
			bgin =i;
  801d97:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d9a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  801d9d:	eb 46                	jmp    801de5 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  801d9f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801da2:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801da9:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801dac:	76 22                	jbe    801dd0 <sget+0x102>
  801dae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801db1:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801db8:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801dbb:	76 13                	jbe    801dd0 <sget+0x102>
			gindex = i;
  801dbd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dc0:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  801dc3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dc6:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801dcd:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  801dd0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dd3:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801dda:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  801ddd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de0:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801de3:	72 94                	jb     801d79 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  801de5:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801de9:	75 36                	jne    801e21 <sget+0x153>
  801deb:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801def:	74 30                	je     801e21 <sget+0x153>
	 bgin = gindex;
  801df1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801df4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  801df7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801dfa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801dfd:	01 c2                	add    %eax,%edx
  801dff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e02:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801e05:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  801e0c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e0f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e12:	01 d0                	add    %edx,%eax
  801e14:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801e1b:	02 00 00 00 
  801e1f:	eb 46                	jmp    801e67 <sget+0x199>
  801e21:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801e25:	75 40                	jne    801e67 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801e27:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801e2c:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801e31:	29 c2                	sub    %eax,%edx
  801e33:	89 d0                	mov    %edx,%eax
  801e35:	c1 e8 0c             	shr    $0xc,%eax
  801e38:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  801e3b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e3e:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801e41:	76 0a                	jbe    801e4d <sget+0x17f>
  801e43:	b8 00 00 00 00       	mov    $0x0,%eax
  801e48:	e9 a4 01 00 00       	jmp    801ff1 <sget+0x323>
		bgin = usPag;
  801e4d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801e50:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  801e53:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e56:	c1 e0 0c             	shl    $0xc,%eax
  801e59:	89 c2                	mov    %eax,%edx
  801e5b:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801e60:	01 d0                	add    %edx,%eax
  801e62:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
	areaSize[bgin] = need;
  801e67:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e6a:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801e6d:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin] = AREA_USED;
  801e74:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e77:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801e7e:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  801e82:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e85:	05 00 00 08 00       	add    $0x80000,%eax
  801e8a:	c1 e0 0c             	shl    $0xc,%eax
  801e8d:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  801e90:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801e93:	83 ec 08             	sub    $0x8,%esp
  801e96:	50                   	push   %eax
  801e97:	ff 75 d8             	pushl  -0x28(%ebp)
  801e9a:	e8 52 05 00 00       	call   8023f1 <sys_get_shared_object>
  801e9f:	83 c4 10             	add    $0x10,%esp
  801ea2:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  801ea5:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  801ea9:	0f 89 3f 01 00 00    	jns    801fee <sget+0x320>
		uint32 n = areaSize[bgin];
  801eaf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eb2:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801eb9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  801ebc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ebf:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801ec6:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801eca:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ecf:	05 00 00 00 80       	add    $0x80000000,%eax
  801ed4:	c1 e8 0c             	shr    $0xc,%eax
  801ed7:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  801eda:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801edd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ee0:	01 d0                	add    %edx,%eax
  801ee2:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  801ee5:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801ee8:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801eeb:	73 45                	jae    801f32 <sget+0x264>
  801eed:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801ef0:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801ef7:	83 f8 02             	cmp    $0x2,%eax
  801efa:	75 36                	jne    801f32 <sget+0x264>
		n += areaSize[next];
  801efc:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801eff:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f06:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  801f09:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f0c:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801f13:	00 00 00 00 
			areaState[next] = AREA_NONE;
  801f17:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f1a:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801f21:	00 00 00 00 
			areaSize[bgin] = n;}
  801f25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f28:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f2b:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		uint32 pre = NO_AREA;
  801f32:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  801f39:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  801f40:	eb 13                	jmp    801f55 <sget+0x287>
			 pre=scann;
  801f42:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f45:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  801f48:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f4b:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f52:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  801f55:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f58:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801f5b:	72 e5                	jb     801f42 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  801f5d:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801f61:	74 4b                	je     801fae <sget+0x2e0>
  801f63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f66:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801f6d:	83 f8 02             	cmp    $0x2,%eax
  801f70:	75 3c                	jne    801fae <sget+0x2e0>
			n += areaSize[pre];
  801f72:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f75:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f7c:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  801f7f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f82:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801f89:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  801f8d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f90:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801f97:	00 00 00 00 
			areaSize[pre]=n;
  801f9b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f9e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801fa1:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			bgin = pre;}
  801fa8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fab:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  801fae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fb1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fb4:	01 d0                	add    %edx,%eax
  801fb6:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801fb9:	75 2c                	jne    801fe7 <sget+0x319>
			areaSize[bgin] = 0;
  801fbb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fbe:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801fc5:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  801fc9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fcc:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801fd3:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801fd7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fda:	05 00 00 08 00       	add    $0x80000,%eax
  801fdf:	c1 e0 0c             	shl    $0xc,%eax
  801fe2:	a3 4c 40 90 00       	mov    %eax,0x90404c
		return NULL;
  801fe7:	b8 00 00 00 00       	mov    $0x0,%eax
  801fec:	eb 03                	jmp    801ff1 <sget+0x323>
	}
	    return (void*)address;
  801fee:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  801ff1:	c9                   	leave  
  801ff2:	c3                   	ret    

00801ff3 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801ff3:	55                   	push   %ebp
  801ff4:	89 e5                	mov    %esp,%ebp
  801ff6:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801ff9:	8b 45 08             	mov    0x8(%ebp),%eax
  801ffc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  801fff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802002:	85 c0                	test   %eax,%eax
  802004:	79 16                	jns    80201c <sfree+0x29>
  802006:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80200b:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  80200e:	73 0c                	jae    80201c <sfree+0x29>
  802010:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802013:	25 ff 0f 00 00       	and    $0xfff,%eax
  802018:	85 c0                	test   %eax,%eax
  80201a:	74 17                	je     802033 <sfree+0x40>
  80201c:	83 ec 04             	sub    $0x4,%esp
  80201f:	68 2b 3c 80 00       	push   $0x803c2b
  802024:	68 4e 01 00 00       	push   $0x14e
  802029:	68 1f 3c 80 00       	push   $0x803c1f
  80202e:	e8 80 10 00 00       	call   8030b3 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  802033:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802036:	05 00 00 00 80       	add    $0x80000000,%eax
  80203b:	c1 e8 0c             	shr    $0xc,%eax
  80203e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  802041:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802044:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80204b:	83 f8 01             	cmp    $0x1,%eax
  80204e:	74 17                	je     802067 <sfree+0x74>
  802050:	83 ec 04             	sub    $0x4,%esp
  802053:	68 2b 3c 80 00       	push   $0x803c2b
  802058:	68 50 01 00 00       	push   $0x150
  80205d:	68 1f 3c 80 00       	push   $0x803c1f
  802062:	e8 4c 10 00 00       	call   8030b3 <_panic>
	sys_delete_shared_object(0, virtual_address);
  802067:	83 ec 08             	sub    $0x8,%esp
  80206a:	ff 75 08             	pushl  0x8(%ebp)
  80206d:	6a 00                	push   $0x0
  80206f:	e8 9a 03 00 00       	call   80240e <sys_delete_shared_object>
  802074:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  802077:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80207a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802081:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  802084:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802087:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  80208e:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802092:	a1 4c 40 90 00       	mov    0x90404c,%eax
  802097:	05 00 00 00 80       	add    $0x80000000,%eax
  80209c:	c1 e8 0c             	shr    $0xc,%eax
  80209f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  8020a2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8020a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020a8:	01 d0                	add    %edx,%eax
  8020aa:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  8020ad:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020b0:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8020b3:	73 45                	jae    8020fa <sfree+0x107>
  8020b5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020b8:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8020bf:	83 f8 02             	cmp    $0x2,%eax
  8020c2:	75 36                	jne    8020fa <sfree+0x107>
			n += areaSize[next];
  8020c4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020c7:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8020ce:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  8020d1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020d4:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8020db:	00 00 00 00 
			areaState[next] = AREA_NONE;
  8020df:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020e2:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8020e9:	00 00 00 00 
			areaSize[start] = n;
  8020ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020f0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8020f3:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  8020fa:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  802101:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  802108:	eb 13                	jmp    80211d <sfree+0x12a>
		prev = k;
  80210a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80210d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  802110:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802113:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80211a:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  80211d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802120:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802123:	72 e5                	jb     80210a <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  802125:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  802129:	74 4b                	je     802176 <sfree+0x183>
  80212b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80212e:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  802135:	83 f8 02             	cmp    $0x2,%eax
  802138:	75 3c                	jne    802176 <sfree+0x183>
		n += areaSize[prev];
  80213a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80213d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802144:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  802147:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80214a:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802151:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802155:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802158:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80215f:	00 00 00 00 
		areaSize[prev] = n;
  802163:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802166:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802169:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		start = prev;
  802170:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802173:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  802176:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802179:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80217c:	01 d0                	add    %edx,%eax
  80217e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802181:	75 2c                	jne    8021af <sfree+0x1bc>
		areaSize[start] = 0;
  802183:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802186:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  80218d:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802191:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802194:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80219b:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  80219f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021a2:	05 00 00 08 00       	add    $0x80000,%eax
  8021a7:	c1 e0 0c             	shl    $0xc,%eax
  8021aa:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
}
  8021af:	90                   	nop
  8021b0:	c9                   	leave  
  8021b1:	c3                   	ret    

008021b2 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8021b2:	55                   	push   %ebp
  8021b3:	89 e5                	mov    %esp,%ebp
  8021b5:	57                   	push   %edi
  8021b6:	56                   	push   %esi
  8021b7:	53                   	push   %ebx
  8021b8:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8021bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8021be:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021c1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021c4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021c7:	8b 7d 18             	mov    0x18(%ebp),%edi
  8021ca:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8021cd:	cd 30                	int    $0x30
  8021cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8021d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8021d5:	83 c4 10             	add    $0x10,%esp
  8021d8:	5b                   	pop    %ebx
  8021d9:	5e                   	pop    %esi
  8021da:	5f                   	pop    %edi
  8021db:	5d                   	pop    %ebp
  8021dc:	c3                   	ret    

008021dd <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8021dd:	55                   	push   %ebp
  8021de:	89 e5                	mov    %esp,%ebp
  8021e0:	83 ec 04             	sub    $0x4,%esp
  8021e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8021e6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8021e9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8021ec:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8021f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f3:	6a 00                	push   $0x0
  8021f5:	51                   	push   %ecx
  8021f6:	52                   	push   %edx
  8021f7:	ff 75 0c             	pushl  0xc(%ebp)
  8021fa:	50                   	push   %eax
  8021fb:	6a 00                	push   $0x0
  8021fd:	e8 b0 ff ff ff       	call   8021b2 <syscall>
  802202:	83 c4 18             	add    $0x18,%esp
}
  802205:	90                   	nop
  802206:	c9                   	leave  
  802207:	c3                   	ret    

00802208 <sys_cgetc>:

int
sys_cgetc(void)
{
  802208:	55                   	push   %ebp
  802209:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80220b:	6a 00                	push   $0x0
  80220d:	6a 00                	push   $0x0
  80220f:	6a 00                	push   $0x0
  802211:	6a 00                	push   $0x0
  802213:	6a 00                	push   $0x0
  802215:	6a 02                	push   $0x2
  802217:	e8 96 ff ff ff       	call   8021b2 <syscall>
  80221c:	83 c4 18             	add    $0x18,%esp
}
  80221f:	c9                   	leave  
  802220:	c3                   	ret    

00802221 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802221:	55                   	push   %ebp
  802222:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802224:	6a 00                	push   $0x0
  802226:	6a 00                	push   $0x0
  802228:	6a 00                	push   $0x0
  80222a:	6a 00                	push   $0x0
  80222c:	6a 00                	push   $0x0
  80222e:	6a 03                	push   $0x3
  802230:	e8 7d ff ff ff       	call   8021b2 <syscall>
  802235:	83 c4 18             	add    $0x18,%esp
}
  802238:	90                   	nop
  802239:	c9                   	leave  
  80223a:	c3                   	ret    

0080223b <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80223b:	55                   	push   %ebp
  80223c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80223e:	6a 00                	push   $0x0
  802240:	6a 00                	push   $0x0
  802242:	6a 00                	push   $0x0
  802244:	6a 00                	push   $0x0
  802246:	6a 00                	push   $0x0
  802248:	6a 04                	push   $0x4
  80224a:	e8 63 ff ff ff       	call   8021b2 <syscall>
  80224f:	83 c4 18             	add    $0x18,%esp
}
  802252:	90                   	nop
  802253:	c9                   	leave  
  802254:	c3                   	ret    

00802255 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802255:	55                   	push   %ebp
  802256:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802258:	8b 55 0c             	mov    0xc(%ebp),%edx
  80225b:	8b 45 08             	mov    0x8(%ebp),%eax
  80225e:	6a 00                	push   $0x0
  802260:	6a 00                	push   $0x0
  802262:	6a 00                	push   $0x0
  802264:	52                   	push   %edx
  802265:	50                   	push   %eax
  802266:	6a 08                	push   $0x8
  802268:	e8 45 ff ff ff       	call   8021b2 <syscall>
  80226d:	83 c4 18             	add    $0x18,%esp
}
  802270:	c9                   	leave  
  802271:	c3                   	ret    

00802272 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802272:	55                   	push   %ebp
  802273:	89 e5                	mov    %esp,%ebp
  802275:	56                   	push   %esi
  802276:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802277:	8b 75 18             	mov    0x18(%ebp),%esi
  80227a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80227d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802280:	8b 55 0c             	mov    0xc(%ebp),%edx
  802283:	8b 45 08             	mov    0x8(%ebp),%eax
  802286:	56                   	push   %esi
  802287:	53                   	push   %ebx
  802288:	51                   	push   %ecx
  802289:	52                   	push   %edx
  80228a:	50                   	push   %eax
  80228b:	6a 09                	push   $0x9
  80228d:	e8 20 ff ff ff       	call   8021b2 <syscall>
  802292:	83 c4 18             	add    $0x18,%esp
}
  802295:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802298:	5b                   	pop    %ebx
  802299:	5e                   	pop    %esi
  80229a:	5d                   	pop    %ebp
  80229b:	c3                   	ret    

0080229c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80229c:	55                   	push   %ebp
  80229d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80229f:	6a 00                	push   $0x0
  8022a1:	6a 00                	push   $0x0
  8022a3:	6a 00                	push   $0x0
  8022a5:	6a 00                	push   $0x0
  8022a7:	ff 75 08             	pushl  0x8(%ebp)
  8022aa:	6a 0a                	push   $0xa
  8022ac:	e8 01 ff ff ff       	call   8021b2 <syscall>
  8022b1:	83 c4 18             	add    $0x18,%esp
}
  8022b4:	c9                   	leave  
  8022b5:	c3                   	ret    

008022b6 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8022b6:	55                   	push   %ebp
  8022b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8022b9:	6a 00                	push   $0x0
  8022bb:	6a 00                	push   $0x0
  8022bd:	6a 00                	push   $0x0
  8022bf:	ff 75 0c             	pushl  0xc(%ebp)
  8022c2:	ff 75 08             	pushl  0x8(%ebp)
  8022c5:	6a 0b                	push   $0xb
  8022c7:	e8 e6 fe ff ff       	call   8021b2 <syscall>
  8022cc:	83 c4 18             	add    $0x18,%esp
}
  8022cf:	c9                   	leave  
  8022d0:	c3                   	ret    

008022d1 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8022d1:	55                   	push   %ebp
  8022d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8022d4:	6a 00                	push   $0x0
  8022d6:	6a 00                	push   $0x0
  8022d8:	6a 00                	push   $0x0
  8022da:	6a 00                	push   $0x0
  8022dc:	6a 00                	push   $0x0
  8022de:	6a 0c                	push   $0xc
  8022e0:	e8 cd fe ff ff       	call   8021b2 <syscall>
  8022e5:	83 c4 18             	add    $0x18,%esp
}
  8022e8:	c9                   	leave  
  8022e9:	c3                   	ret    

008022ea <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8022ea:	55                   	push   %ebp
  8022eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8022ed:	6a 00                	push   $0x0
  8022ef:	6a 00                	push   $0x0
  8022f1:	6a 00                	push   $0x0
  8022f3:	6a 00                	push   $0x0
  8022f5:	6a 00                	push   $0x0
  8022f7:	6a 0d                	push   $0xd
  8022f9:	e8 b4 fe ff ff       	call   8021b2 <syscall>
  8022fe:	83 c4 18             	add    $0x18,%esp
}
  802301:	c9                   	leave  
  802302:	c3                   	ret    

00802303 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802303:	55                   	push   %ebp
  802304:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802306:	6a 00                	push   $0x0
  802308:	6a 00                	push   $0x0
  80230a:	6a 00                	push   $0x0
  80230c:	6a 00                	push   $0x0
  80230e:	6a 00                	push   $0x0
  802310:	6a 0e                	push   $0xe
  802312:	e8 9b fe ff ff       	call   8021b2 <syscall>
  802317:	83 c4 18             	add    $0x18,%esp
}
  80231a:	c9                   	leave  
  80231b:	c3                   	ret    

0080231c <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80231c:	55                   	push   %ebp
  80231d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80231f:	6a 00                	push   $0x0
  802321:	6a 00                	push   $0x0
  802323:	6a 00                	push   $0x0
  802325:	6a 00                	push   $0x0
  802327:	6a 00                	push   $0x0
  802329:	6a 0f                	push   $0xf
  80232b:	e8 82 fe ff ff       	call   8021b2 <syscall>
  802330:	83 c4 18             	add    $0x18,%esp
}
  802333:	c9                   	leave  
  802334:	c3                   	ret    

00802335 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802335:	55                   	push   %ebp
  802336:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802338:	6a 00                	push   $0x0
  80233a:	6a 00                	push   $0x0
  80233c:	6a 00                	push   $0x0
  80233e:	6a 00                	push   $0x0
  802340:	ff 75 08             	pushl  0x8(%ebp)
  802343:	6a 10                	push   $0x10
  802345:	e8 68 fe ff ff       	call   8021b2 <syscall>
  80234a:	83 c4 18             	add    $0x18,%esp
}
  80234d:	c9                   	leave  
  80234e:	c3                   	ret    

0080234f <sys_scarce_memory>:

void sys_scarce_memory()
{
  80234f:	55                   	push   %ebp
  802350:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802352:	6a 00                	push   $0x0
  802354:	6a 00                	push   $0x0
  802356:	6a 00                	push   $0x0
  802358:	6a 00                	push   $0x0
  80235a:	6a 00                	push   $0x0
  80235c:	6a 11                	push   $0x11
  80235e:	e8 4f fe ff ff       	call   8021b2 <syscall>
  802363:	83 c4 18             	add    $0x18,%esp
}
  802366:	90                   	nop
  802367:	c9                   	leave  
  802368:	c3                   	ret    

00802369 <sys_cputc>:

void
sys_cputc(const char c)
{
  802369:	55                   	push   %ebp
  80236a:	89 e5                	mov    %esp,%ebp
  80236c:	83 ec 04             	sub    $0x4,%esp
  80236f:	8b 45 08             	mov    0x8(%ebp),%eax
  802372:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802375:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802379:	6a 00                	push   $0x0
  80237b:	6a 00                	push   $0x0
  80237d:	6a 00                	push   $0x0
  80237f:	6a 00                	push   $0x0
  802381:	50                   	push   %eax
  802382:	6a 01                	push   $0x1
  802384:	e8 29 fe ff ff       	call   8021b2 <syscall>
  802389:	83 c4 18             	add    $0x18,%esp
}
  80238c:	90                   	nop
  80238d:	c9                   	leave  
  80238e:	c3                   	ret    

0080238f <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80238f:	55                   	push   %ebp
  802390:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802392:	6a 00                	push   $0x0
  802394:	6a 00                	push   $0x0
  802396:	6a 00                	push   $0x0
  802398:	6a 00                	push   $0x0
  80239a:	6a 00                	push   $0x0
  80239c:	6a 14                	push   $0x14
  80239e:	e8 0f fe ff ff       	call   8021b2 <syscall>
  8023a3:	83 c4 18             	add    $0x18,%esp
}
  8023a6:	90                   	nop
  8023a7:	c9                   	leave  
  8023a8:	c3                   	ret    

008023a9 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8023a9:	55                   	push   %ebp
  8023aa:	89 e5                	mov    %esp,%ebp
  8023ac:	83 ec 04             	sub    $0x4,%esp
  8023af:	8b 45 10             	mov    0x10(%ebp),%eax
  8023b2:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8023b5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023b8:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8023bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8023bf:	6a 00                	push   $0x0
  8023c1:	51                   	push   %ecx
  8023c2:	52                   	push   %edx
  8023c3:	ff 75 0c             	pushl  0xc(%ebp)
  8023c6:	50                   	push   %eax
  8023c7:	6a 15                	push   $0x15
  8023c9:	e8 e4 fd ff ff       	call   8021b2 <syscall>
  8023ce:	83 c4 18             	add    $0x18,%esp
}
  8023d1:	c9                   	leave  
  8023d2:	c3                   	ret    

008023d3 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8023d3:	55                   	push   %ebp
  8023d4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8023d6:	8b 55 10             	mov    0x10(%ebp),%edx
  8023d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023dc:	6a 00                	push   $0x0
  8023de:	6a 00                	push   $0x0
  8023e0:	52                   	push   %edx
  8023e1:	50                   	push   %eax
  8023e2:	ff 75 08             	pushl  0x8(%ebp)
  8023e5:	6a 16                	push   $0x16
  8023e7:	e8 c6 fd ff ff       	call   8021b2 <syscall>
  8023ec:	83 c4 18             	add    $0x18,%esp
}
  8023ef:	c9                   	leave  
  8023f0:	c3                   	ret    

008023f1 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8023f1:	55                   	push   %ebp
  8023f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8023f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023fa:	6a 00                	push   $0x0
  8023fc:	6a 00                	push   $0x0
  8023fe:	6a 00                	push   $0x0
  802400:	52                   	push   %edx
  802401:	50                   	push   %eax
  802402:	6a 17                	push   $0x17
  802404:	e8 a9 fd ff ff       	call   8021b2 <syscall>
  802409:	83 c4 18             	add    $0x18,%esp
}
  80240c:	c9                   	leave  
  80240d:	c3                   	ret    

0080240e <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80240e:	55                   	push   %ebp
  80240f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802411:	8b 55 0c             	mov    0xc(%ebp),%edx
  802414:	8b 45 08             	mov    0x8(%ebp),%eax
  802417:	6a 00                	push   $0x0
  802419:	6a 00                	push   $0x0
  80241b:	6a 00                	push   $0x0
  80241d:	52                   	push   %edx
  80241e:	50                   	push   %eax
  80241f:	6a 18                	push   $0x18
  802421:	e8 8c fd ff ff       	call   8021b2 <syscall>
  802426:	83 c4 18             	add    $0x18,%esp
}
  802429:	c9                   	leave  
  80242a:	c3                   	ret    

0080242b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80242b:	55                   	push   %ebp
  80242c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80242e:	8b 45 08             	mov    0x8(%ebp),%eax
  802431:	6a 00                	push   $0x0
  802433:	ff 75 14             	pushl  0x14(%ebp)
  802436:	ff 75 10             	pushl  0x10(%ebp)
  802439:	ff 75 0c             	pushl  0xc(%ebp)
  80243c:	50                   	push   %eax
  80243d:	6a 19                	push   $0x19
  80243f:	e8 6e fd ff ff       	call   8021b2 <syscall>
  802444:	83 c4 18             	add    $0x18,%esp
}
  802447:	c9                   	leave  
  802448:	c3                   	ret    

00802449 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802449:	55                   	push   %ebp
  80244a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80244c:	8b 45 08             	mov    0x8(%ebp),%eax
  80244f:	6a 00                	push   $0x0
  802451:	6a 00                	push   $0x0
  802453:	6a 00                	push   $0x0
  802455:	6a 00                	push   $0x0
  802457:	50                   	push   %eax
  802458:	6a 1a                	push   $0x1a
  80245a:	e8 53 fd ff ff       	call   8021b2 <syscall>
  80245f:	83 c4 18             	add    $0x18,%esp
}
  802462:	90                   	nop
  802463:	c9                   	leave  
  802464:	c3                   	ret    

00802465 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802465:	55                   	push   %ebp
  802466:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802468:	8b 45 08             	mov    0x8(%ebp),%eax
  80246b:	6a 00                	push   $0x0
  80246d:	6a 00                	push   $0x0
  80246f:	6a 00                	push   $0x0
  802471:	6a 00                	push   $0x0
  802473:	50                   	push   %eax
  802474:	6a 1b                	push   $0x1b
  802476:	e8 37 fd ff ff       	call   8021b2 <syscall>
  80247b:	83 c4 18             	add    $0x18,%esp
}
  80247e:	c9                   	leave  
  80247f:	c3                   	ret    

00802480 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802480:	55                   	push   %ebp
  802481:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802483:	6a 00                	push   $0x0
  802485:	6a 00                	push   $0x0
  802487:	6a 00                	push   $0x0
  802489:	6a 00                	push   $0x0
  80248b:	6a 00                	push   $0x0
  80248d:	6a 05                	push   $0x5
  80248f:	e8 1e fd ff ff       	call   8021b2 <syscall>
  802494:	83 c4 18             	add    $0x18,%esp
}
  802497:	c9                   	leave  
  802498:	c3                   	ret    

00802499 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802499:	55                   	push   %ebp
  80249a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80249c:	6a 00                	push   $0x0
  80249e:	6a 00                	push   $0x0
  8024a0:	6a 00                	push   $0x0
  8024a2:	6a 00                	push   $0x0
  8024a4:	6a 00                	push   $0x0
  8024a6:	6a 06                	push   $0x6
  8024a8:	e8 05 fd ff ff       	call   8021b2 <syscall>
  8024ad:	83 c4 18             	add    $0x18,%esp
}
  8024b0:	c9                   	leave  
  8024b1:	c3                   	ret    

008024b2 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8024b2:	55                   	push   %ebp
  8024b3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8024b5:	6a 00                	push   $0x0
  8024b7:	6a 00                	push   $0x0
  8024b9:	6a 00                	push   $0x0
  8024bb:	6a 00                	push   $0x0
  8024bd:	6a 00                	push   $0x0
  8024bf:	6a 07                	push   $0x7
  8024c1:	e8 ec fc ff ff       	call   8021b2 <syscall>
  8024c6:	83 c4 18             	add    $0x18,%esp
}
  8024c9:	c9                   	leave  
  8024ca:	c3                   	ret    

008024cb <sys_exit_env>:


void sys_exit_env(void)
{
  8024cb:	55                   	push   %ebp
  8024cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8024ce:	6a 00                	push   $0x0
  8024d0:	6a 00                	push   $0x0
  8024d2:	6a 00                	push   $0x0
  8024d4:	6a 00                	push   $0x0
  8024d6:	6a 00                	push   $0x0
  8024d8:	6a 1c                	push   $0x1c
  8024da:	e8 d3 fc ff ff       	call   8021b2 <syscall>
  8024df:	83 c4 18             	add    $0x18,%esp
}
  8024e2:	90                   	nop
  8024e3:	c9                   	leave  
  8024e4:	c3                   	ret    

008024e5 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8024e5:	55                   	push   %ebp
  8024e6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8024e8:	6a 00                	push   $0x0
  8024ea:	6a 00                	push   $0x0
  8024ec:	ff 75 10             	pushl  0x10(%ebp)
  8024ef:	ff 75 0c             	pushl  0xc(%ebp)
  8024f2:	ff 75 08             	pushl  0x8(%ebp)
  8024f5:	6a 13                	push   $0x13
  8024f7:	e8 b6 fc ff ff       	call   8021b2 <syscall>
  8024fc:	83 c4 18             	add    $0x18,%esp
	return ;
  8024ff:	90                   	nop
}
  802500:	c9                   	leave  
  802501:	c3                   	ret    

00802502 <sys_rcr2>:
uint32 sys_rcr2()
{
  802502:	55                   	push   %ebp
  802503:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802505:	6a 00                	push   $0x0
  802507:	6a 00                	push   $0x0
  802509:	6a 00                	push   $0x0
  80250b:	6a 00                	push   $0x0
  80250d:	6a 00                	push   $0x0
  80250f:	6a 1e                	push   $0x1e
  802511:	e8 9c fc ff ff       	call   8021b2 <syscall>
  802516:	83 c4 18             	add    $0x18,%esp
}
  802519:	c9                   	leave  
  80251a:	c3                   	ret    

0080251b <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80251b:	55                   	push   %ebp
  80251c:	89 e5                	mov    %esp,%ebp
  80251e:	83 ec 04             	sub    $0x4,%esp
  802521:	8b 45 08             	mov    0x8(%ebp),%eax
  802524:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802527:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80252b:	6a 00                	push   $0x0
  80252d:	6a 00                	push   $0x0
  80252f:	6a 00                	push   $0x0
  802531:	6a 00                	push   $0x0
  802533:	50                   	push   %eax
  802534:	6a 1f                	push   $0x1f
  802536:	e8 77 fc ff ff       	call   8021b2 <syscall>
  80253b:	83 c4 18             	add    $0x18,%esp
	return ;
  80253e:	90                   	nop
}
  80253f:	c9                   	leave  
  802540:	c3                   	ret    

00802541 <rsttst>:
void rsttst()
{
  802541:	55                   	push   %ebp
  802542:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802544:	6a 00                	push   $0x0
  802546:	6a 00                	push   $0x0
  802548:	6a 00                	push   $0x0
  80254a:	6a 00                	push   $0x0
  80254c:	6a 00                	push   $0x0
  80254e:	6a 21                	push   $0x21
  802550:	e8 5d fc ff ff       	call   8021b2 <syscall>
  802555:	83 c4 18             	add    $0x18,%esp
	return ;
  802558:	90                   	nop
}
  802559:	c9                   	leave  
  80255a:	c3                   	ret    

0080255b <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80255b:	55                   	push   %ebp
  80255c:	89 e5                	mov    %esp,%ebp
  80255e:	83 ec 04             	sub    $0x4,%esp
  802561:	8b 45 14             	mov    0x14(%ebp),%eax
  802564:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802567:	8b 55 18             	mov    0x18(%ebp),%edx
  80256a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80256e:	52                   	push   %edx
  80256f:	50                   	push   %eax
  802570:	ff 75 10             	pushl  0x10(%ebp)
  802573:	ff 75 0c             	pushl  0xc(%ebp)
  802576:	ff 75 08             	pushl  0x8(%ebp)
  802579:	6a 20                	push   $0x20
  80257b:	e8 32 fc ff ff       	call   8021b2 <syscall>
  802580:	83 c4 18             	add    $0x18,%esp
	return ;
  802583:	90                   	nop
}
  802584:	c9                   	leave  
  802585:	c3                   	ret    

00802586 <chktst>:
void chktst(uint32 n)
{
  802586:	55                   	push   %ebp
  802587:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802589:	6a 00                	push   $0x0
  80258b:	6a 00                	push   $0x0
  80258d:	6a 00                	push   $0x0
  80258f:	6a 00                	push   $0x0
  802591:	ff 75 08             	pushl  0x8(%ebp)
  802594:	6a 22                	push   $0x22
  802596:	e8 17 fc ff ff       	call   8021b2 <syscall>
  80259b:	83 c4 18             	add    $0x18,%esp
	return ;
  80259e:	90                   	nop
}
  80259f:	c9                   	leave  
  8025a0:	c3                   	ret    

008025a1 <inctst>:

void inctst()
{
  8025a1:	55                   	push   %ebp
  8025a2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8025a4:	6a 00                	push   $0x0
  8025a6:	6a 00                	push   $0x0
  8025a8:	6a 00                	push   $0x0
  8025aa:	6a 00                	push   $0x0
  8025ac:	6a 00                	push   $0x0
  8025ae:	6a 23                	push   $0x23
  8025b0:	e8 fd fb ff ff       	call   8021b2 <syscall>
  8025b5:	83 c4 18             	add    $0x18,%esp
	return ;
  8025b8:	90                   	nop
}
  8025b9:	c9                   	leave  
  8025ba:	c3                   	ret    

008025bb <gettst>:
uint32 gettst()
{
  8025bb:	55                   	push   %ebp
  8025bc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8025be:	6a 00                	push   $0x0
  8025c0:	6a 00                	push   $0x0
  8025c2:	6a 00                	push   $0x0
  8025c4:	6a 00                	push   $0x0
  8025c6:	6a 00                	push   $0x0
  8025c8:	6a 24                	push   $0x24
  8025ca:	e8 e3 fb ff ff       	call   8021b2 <syscall>
  8025cf:	83 c4 18             	add    $0x18,%esp
}
  8025d2:	c9                   	leave  
  8025d3:	c3                   	ret    

008025d4 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8025d4:	55                   	push   %ebp
  8025d5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8025d7:	6a 00                	push   $0x0
  8025d9:	6a 00                	push   $0x0
  8025db:	6a 00                	push   $0x0
  8025dd:	6a 00                	push   $0x0
  8025df:	6a 00                	push   $0x0
  8025e1:	6a 25                	push   $0x25
  8025e3:	e8 ca fb ff ff       	call   8021b2 <syscall>
  8025e8:	83 c4 18             	add    $0x18,%esp
  8025eb:	a3 48 40 90 00       	mov    %eax,0x904048
	return uheapPlaceStrategy ;
  8025f0:	a1 48 40 90 00       	mov    0x904048,%eax
}
  8025f5:	c9                   	leave  
  8025f6:	c3                   	ret    

008025f7 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8025f7:	55                   	push   %ebp
  8025f8:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8025fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8025fd:	a3 48 40 90 00       	mov    %eax,0x904048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802602:	6a 00                	push   $0x0
  802604:	6a 00                	push   $0x0
  802606:	6a 00                	push   $0x0
  802608:	6a 00                	push   $0x0
  80260a:	ff 75 08             	pushl  0x8(%ebp)
  80260d:	6a 26                	push   $0x26
  80260f:	e8 9e fb ff ff       	call   8021b2 <syscall>
  802614:	83 c4 18             	add    $0x18,%esp
	return ;
  802617:	90                   	nop
}
  802618:	c9                   	leave  
  802619:	c3                   	ret    

0080261a <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80261a:	55                   	push   %ebp
  80261b:	89 e5                	mov    %esp,%ebp
  80261d:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80261e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802621:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802624:	8b 55 0c             	mov    0xc(%ebp),%edx
  802627:	8b 45 08             	mov    0x8(%ebp),%eax
  80262a:	6a 00                	push   $0x0
  80262c:	53                   	push   %ebx
  80262d:	51                   	push   %ecx
  80262e:	52                   	push   %edx
  80262f:	50                   	push   %eax
  802630:	6a 27                	push   $0x27
  802632:	e8 7b fb ff ff       	call   8021b2 <syscall>
  802637:	83 c4 18             	add    $0x18,%esp
}
  80263a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80263d:	c9                   	leave  
  80263e:	c3                   	ret    

0080263f <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80263f:	55                   	push   %ebp
  802640:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802642:	8b 55 0c             	mov    0xc(%ebp),%edx
  802645:	8b 45 08             	mov    0x8(%ebp),%eax
  802648:	6a 00                	push   $0x0
  80264a:	6a 00                	push   $0x0
  80264c:	6a 00                	push   $0x0
  80264e:	52                   	push   %edx
  80264f:	50                   	push   %eax
  802650:	6a 28                	push   $0x28
  802652:	e8 5b fb ff ff       	call   8021b2 <syscall>
  802657:	83 c4 18             	add    $0x18,%esp
}
  80265a:	c9                   	leave  
  80265b:	c3                   	ret    

0080265c <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80265c:	55                   	push   %ebp
  80265d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80265f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802662:	8b 55 0c             	mov    0xc(%ebp),%edx
  802665:	8b 45 08             	mov    0x8(%ebp),%eax
  802668:	6a 00                	push   $0x0
  80266a:	51                   	push   %ecx
  80266b:	ff 75 10             	pushl  0x10(%ebp)
  80266e:	52                   	push   %edx
  80266f:	50                   	push   %eax
  802670:	6a 29                	push   $0x29
  802672:	e8 3b fb ff ff       	call   8021b2 <syscall>
  802677:	83 c4 18             	add    $0x18,%esp
}
  80267a:	c9                   	leave  
  80267b:	c3                   	ret    

0080267c <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80267c:	55                   	push   %ebp
  80267d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80267f:	6a 00                	push   $0x0
  802681:	6a 00                	push   $0x0
  802683:	ff 75 10             	pushl  0x10(%ebp)
  802686:	ff 75 0c             	pushl  0xc(%ebp)
  802689:	ff 75 08             	pushl  0x8(%ebp)
  80268c:	6a 12                	push   $0x12
  80268e:	e8 1f fb ff ff       	call   8021b2 <syscall>
  802693:	83 c4 18             	add    $0x18,%esp
	return ;
  802696:	90                   	nop
}
  802697:	c9                   	leave  
  802698:	c3                   	ret    

00802699 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802699:	55                   	push   %ebp
  80269a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80269c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80269f:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a2:	6a 00                	push   $0x0
  8026a4:	6a 00                	push   $0x0
  8026a6:	6a 00                	push   $0x0
  8026a8:	52                   	push   %edx
  8026a9:	50                   	push   %eax
  8026aa:	6a 2a                	push   $0x2a
  8026ac:	e8 01 fb ff ff       	call   8021b2 <syscall>
  8026b1:	83 c4 18             	add    $0x18,%esp
	return;
  8026b4:	90                   	nop
}
  8026b5:	c9                   	leave  
  8026b6:	c3                   	ret    

008026b7 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8026b7:	55                   	push   %ebp
  8026b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8026ba:	6a 00                	push   $0x0
  8026bc:	6a 00                	push   $0x0
  8026be:	6a 00                	push   $0x0
  8026c0:	6a 00                	push   $0x0
  8026c2:	6a 00                	push   $0x0
  8026c4:	6a 2b                	push   $0x2b
  8026c6:	e8 e7 fa ff ff       	call   8021b2 <syscall>
  8026cb:	83 c4 18             	add    $0x18,%esp
}
  8026ce:	c9                   	leave  
  8026cf:	c3                   	ret    

008026d0 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8026d0:	55                   	push   %ebp
  8026d1:	89 e5                	mov    %esp,%ebp
  8026d3:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8026d6:	83 ec 04             	sub    $0x4,%esp
  8026d9:	68 43 3c 80 00       	push   $0x803c43
  8026de:	68 0a 01 00 00       	push   $0x10a
  8026e3:	68 53 3c 80 00       	push   $0x803c53
  8026e8:	e8 c6 09 00 00       	call   8030b3 <_panic>

008026ed <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8026ed:	55                   	push   %ebp
  8026ee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8026f0:	6a 00                	push   $0x0
  8026f2:	6a 00                	push   $0x0
  8026f4:	6a 00                	push   $0x0
  8026f6:	ff 75 0c             	pushl  0xc(%ebp)
  8026f9:	ff 75 08             	pushl  0x8(%ebp)
  8026fc:	6a 33                	push   $0x33
  8026fe:	e8 af fa ff ff       	call   8021b2 <syscall>
  802703:	83 c4 18             	add    $0x18,%esp
	return;
  802706:	90                   	nop
}
  802707:	c9                   	leave  
  802708:	c3                   	ret    

00802709 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802709:	55                   	push   %ebp
  80270a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80270c:	6a 00                	push   $0x0
  80270e:	6a 00                	push   $0x0
  802710:	6a 00                	push   $0x0
  802712:	ff 75 0c             	pushl  0xc(%ebp)
  802715:	ff 75 08             	pushl  0x8(%ebp)
  802718:	6a 34                	push   $0x34
  80271a:	e8 93 fa ff ff       	call   8021b2 <syscall>
  80271f:	83 c4 18             	add    $0x18,%esp
	return ;
  802722:	90                   	nop
}
  802723:	c9                   	leave  
  802724:	c3                   	ret    

00802725 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802725:	55                   	push   %ebp
  802726:	89 e5                	mov    %esp,%ebp
  802728:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80272b:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802732:	eb 36                	jmp    80276a <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802734:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802737:	c1 e0 04             	shl    $0x4,%eax
  80273a:	05 60 40 90 00       	add    $0x904060,%eax
  80273f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802745:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802748:	c1 e0 04             	shl    $0x4,%eax
  80274b:	05 64 40 90 00       	add    $0x904064,%eax
  802750:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802756:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802759:	c1 e0 04             	shl    $0x4,%eax
  80275c:	05 6c 40 90 00       	add    $0x90406c,%eax
  802761:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802767:	ff 45 fc             	incl   -0x4(%ebp)
  80276a:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80276e:	7e c4                	jle    802734 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802770:	90                   	nop
  802771:	c9                   	leave  
  802772:	c3                   	ret    

00802773 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802773:	55                   	push   %ebp
  802774:	89 e5                	mov    %esp,%ebp
  802776:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802779:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802780:	eb 24                	jmp    8027a6 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802782:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802785:	c1 e0 04             	shl    $0x4,%eax
  802788:	05 6c 40 90 00       	add    $0x90406c,%eax
  80278d:	8b 00                	mov    (%eax),%eax
  80278f:	83 ec 04             	sub    $0x4,%esp
  802792:	50                   	push   %eax
  802793:	ff 75 f4             	pushl  -0xc(%ebp)
  802796:	68 64 3c 80 00       	push   $0x803c64
  80279b:	e8 d0 de ff ff       	call   800670 <cprintf>
  8027a0:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027a3:	ff 45 f4             	incl   -0xc(%ebp)
  8027a6:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8027aa:	7e d6                	jle    802782 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8027ac:	90                   	nop
  8027ad:	c9                   	leave  
  8027ae:	c3                   	ret    

008027af <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  8027af:	55                   	push   %ebp
  8027b0:	89 e5                	mov    %esp,%ebp
  8027b2:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  8027b5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8027b9:	75 07                	jne    8027c2 <get_block_size+0x13>
  8027bb:	b8 00 00 00 00       	mov    $0x0,%eax
  8027c0:	eb 1c                	jmp    8027de <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  8027c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c5:	83 e8 0a             	sub    $0xa,%eax
  8027c8:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  8027cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027ce:	8a 00                	mov    (%eax),%al
  8027d0:	0f b6 c0             	movzbl %al,%eax
  8027d3:	ba 01 00 00 00       	mov    $0x1,%edx
  8027d8:	88 c1                	mov    %al,%cl
  8027da:	d3 e2                	shl    %cl,%edx
  8027dc:	89 d0                	mov    %edx,%eax
}
  8027de:	c9                   	leave  
  8027df:	c3                   	ret    

008027e0 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  8027e0:	55                   	push   %ebp
  8027e1:	89 e5                	mov    %esp,%ebp
  8027e3:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  8027e6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8027ea:	74 09                	je     8027f5 <alloc_block+0x15>
  8027ec:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  8027f3:	76 0a                	jbe    8027ff <alloc_block+0x1f>
  8027f5:	b8 00 00 00 00       	mov    $0x0,%eax
  8027fa:	e9 45 03 00 00       	jmp    802b44 <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  8027ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802802:	83 c0 0a             	add    $0xa,%eax
  802805:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802808:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  80280c:	eb 1b                	jmp    802829 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  80280e:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802812:	ba 01 00 00 00       	mov    $0x1,%edx
  802817:	88 c1                	mov    %al,%cl
  802819:	d3 e2                	shl    %cl,%edx
  80281b:	89 d0                	mov    %edx,%eax
  80281d:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802820:	73 0f                	jae    802831 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802822:	8a 45 f7             	mov    -0x9(%ebp),%al
  802825:	40                   	inc    %eax
  802826:	88 45 f7             	mov    %al,-0x9(%ebp)
  802829:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  80282d:	76 df                	jbe    80280e <alloc_block+0x2e>
  80282f:	eb 01                	jmp    802832 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802831:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  802832:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802836:	76 0a                	jbe    802842 <alloc_block+0x62>
  802838:	b8 00 00 00 00       	mov    $0x0,%eax
  80283d:	e9 02 03 00 00       	jmp    802b44 <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802842:	8a 45 f7             	mov    -0x9(%ebp),%al
  802845:	88 45 f6             	mov    %al,-0xa(%ebp)
  802848:	eb 19                	jmp    802863 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  80284a:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  80284e:	c1 e0 04             	shl    $0x4,%eax
  802851:	05 60 40 90 00       	add    $0x904060,%eax
  802856:	8b 00                	mov    (%eax),%eax
  802858:	85 c0                	test   %eax,%eax
  80285a:	75 0f                	jne    80286b <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  80285c:	8a 45 f6             	mov    -0xa(%ebp),%al
  80285f:	40                   	inc    %eax
  802860:	88 45 f6             	mov    %al,-0xa(%ebp)
  802863:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802867:	76 e1                	jbe    80284a <alloc_block+0x6a>
  802869:	eb 01                	jmp    80286c <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  80286b:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  80286c:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802870:	0f 86 0b 01 00 00    	jbe    802981 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802876:	e8 19 ed ff ff       	call   801594 <create_buddy_space>
  80287b:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  80287e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802882:	75 0a                	jne    80288e <alloc_block+0xae>
  802884:	b8 00 00 00 00       	mov    $0x0,%eax
  802889:	e9 b6 02 00 00       	jmp    802b44 <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  80288e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802891:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802894:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802897:	05 00 08 00 00       	add    $0x800,%eax
  80289c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  80289f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028a2:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  8028a5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028a8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  8028ac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028af:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  8028b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028b5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  8028b9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8028bd:	75 14                	jne    8028d3 <alloc_block+0xf3>
  8028bf:	83 ec 04             	sub    $0x4,%esp
  8028c2:	68 74 3c 80 00       	push   $0x803c74
  8028c7:	6a 55                	push   $0x55
  8028c9:	68 97 3c 80 00       	push   $0x803c97
  8028ce:	e8 e0 07 00 00       	call   8030b3 <_panic>
  8028d3:	8b 15 10 41 90 00    	mov    0x904110,%edx
  8028d9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028dc:	89 50 02             	mov    %edx,0x2(%eax)
  8028df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028e2:	8b 40 02             	mov    0x2(%eax),%eax
  8028e5:	85 c0                	test   %eax,%eax
  8028e7:	74 0d                	je     8028f6 <alloc_block+0x116>
  8028e9:	a1 10 41 90 00       	mov    0x904110,%eax
  8028ee:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028f1:	89 50 06             	mov    %edx,0x6(%eax)
  8028f4:	eb 08                	jmp    8028fe <alloc_block+0x11e>
  8028f6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f9:	a3 14 41 90 00       	mov    %eax,0x904114
  8028fe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802901:	a3 10 41 90 00       	mov    %eax,0x904110
  802906:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802909:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802910:	a1 1c 41 90 00       	mov    0x90411c,%eax
  802915:	40                   	inc    %eax
  802916:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  80291b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80291f:	75 14                	jne    802935 <alloc_block+0x155>
  802921:	83 ec 04             	sub    $0x4,%esp
  802924:	68 74 3c 80 00       	push   $0x803c74
  802929:	6a 56                	push   $0x56
  80292b:	68 97 3c 80 00       	push   $0x803c97
  802930:	e8 7e 07 00 00       	call   8030b3 <_panic>
  802935:	8b 15 10 41 90 00    	mov    0x904110,%edx
  80293b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80293e:	89 50 02             	mov    %edx,0x2(%eax)
  802941:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802944:	8b 40 02             	mov    0x2(%eax),%eax
  802947:	85 c0                	test   %eax,%eax
  802949:	74 0d                	je     802958 <alloc_block+0x178>
  80294b:	a1 10 41 90 00       	mov    0x904110,%eax
  802950:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802953:	89 50 06             	mov    %edx,0x6(%eax)
  802956:	eb 08                	jmp    802960 <alloc_block+0x180>
  802958:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80295b:	a3 14 41 90 00       	mov    %eax,0x904114
  802960:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802963:	a3 10 41 90 00       	mov    %eax,0x904110
  802968:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80296b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802972:	a1 1c 41 90 00       	mov    0x90411c,%eax
  802977:	40                   	inc    %eax
  802978:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  80297d:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  802981:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802985:	c1 e0 04             	shl    $0x4,%eax
  802988:	05 60 40 90 00       	add    $0x904060,%eax
  80298d:	8b 00                	mov    (%eax),%eax
  80298f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  802992:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802996:	75 14                	jne    8029ac <alloc_block+0x1cc>
  802998:	83 ec 04             	sub    $0x4,%esp
  80299b:	68 af 3c 80 00       	push   $0x803caf
  8029a0:	6a 5a                	push   $0x5a
  8029a2:	68 97 3c 80 00       	push   $0x803c97
  8029a7:	e8 07 07 00 00       	call   8030b3 <_panic>
  8029ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029af:	8b 40 02             	mov    0x2(%eax),%eax
  8029b2:	85 c0                	test   %eax,%eax
  8029b4:	74 11                	je     8029c7 <alloc_block+0x1e7>
  8029b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b9:	8b 40 02             	mov    0x2(%eax),%eax
  8029bc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8029bf:	8b 52 06             	mov    0x6(%edx),%edx
  8029c2:	89 50 06             	mov    %edx,0x6(%eax)
  8029c5:	eb 15                	jmp    8029dc <alloc_block+0x1fc>
  8029c7:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  8029cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ce:	8b 40 06             	mov    0x6(%eax),%eax
  8029d1:	c1 e2 04             	shl    $0x4,%edx
  8029d4:	81 c2 64 40 90 00    	add    $0x904064,%edx
  8029da:	89 02                	mov    %eax,(%edx)
  8029dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029df:	8b 40 06             	mov    0x6(%eax),%eax
  8029e2:	85 c0                	test   %eax,%eax
  8029e4:	74 11                	je     8029f7 <alloc_block+0x217>
  8029e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e9:	8b 40 06             	mov    0x6(%eax),%eax
  8029ec:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8029ef:	8b 52 02             	mov    0x2(%edx),%edx
  8029f2:	89 50 02             	mov    %edx,0x2(%eax)
  8029f5:	eb 15                	jmp    802a0c <alloc_block+0x22c>
  8029f7:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  8029fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fe:	8b 40 02             	mov    0x2(%eax),%eax
  802a01:	c1 e2 04             	shl    $0x4,%edx
  802a04:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802a0a:	89 02                	mov    %eax,(%edx)
  802a0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a0f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a19:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a20:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a24:	89 c2                	mov    %eax,%edx
  802a26:	c1 e2 04             	shl    $0x4,%edx
  802a29:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802a2f:	8b 12                	mov    (%edx),%edx
  802a31:	4a                   	dec    %edx
  802a32:	c1 e0 04             	shl    $0x4,%eax
  802a35:	05 6c 40 90 00       	add    $0x90406c,%eax
  802a3a:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  802a3c:	e9 e2 00 00 00       	jmp    802b23 <alloc_block+0x343>
		foundLevel--;
  802a41:	8a 45 f6             	mov    -0xa(%ebp),%al
  802a44:	48                   	dec    %eax
  802a45:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  802a48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a4b:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  802a4e:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a52:	ba 01 00 00 00       	mov    $0x1,%edx
  802a57:	88 c1                	mov    %al,%cl
  802a59:	d3 e2                	shl    %cl,%edx
  802a5b:	89 d0                	mov    %edx,%eax
  802a5d:	89 c2                	mov    %eax,%edx
  802a5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a62:	01 d0                	add    %edx,%eax
  802a64:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  802a67:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a6a:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802a6d:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  802a6f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a72:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  802a76:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a79:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802a7c:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  802a7e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a81:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  802a85:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802a89:	75 14                	jne    802a9f <alloc_block+0x2bf>
  802a8b:	83 ec 04             	sub    $0x4,%esp
  802a8e:	68 74 3c 80 00       	push   $0x803c74
  802a93:	6a 63                	push   $0x63
  802a95:	68 97 3c 80 00       	push   $0x803c97
  802a9a:	e8 14 06 00 00       	call   8030b3 <_panic>
  802a9f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802aa3:	c1 e0 04             	shl    $0x4,%eax
  802aa6:	05 60 40 90 00       	add    $0x904060,%eax
  802aab:	8b 10                	mov    (%eax),%edx
  802aad:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ab0:	89 50 02             	mov    %edx,0x2(%eax)
  802ab3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ab6:	8b 40 02             	mov    0x2(%eax),%eax
  802ab9:	85 c0                	test   %eax,%eax
  802abb:	74 16                	je     802ad3 <alloc_block+0x2f3>
  802abd:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802ac1:	c1 e0 04             	shl    $0x4,%eax
  802ac4:	05 60 40 90 00       	add    $0x904060,%eax
  802ac9:	8b 00                	mov    (%eax),%eax
  802acb:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802ace:	89 50 06             	mov    %edx,0x6(%eax)
  802ad1:	eb 12                	jmp    802ae5 <alloc_block+0x305>
  802ad3:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802ad7:	c1 e0 04             	shl    $0x4,%eax
  802ada:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802ae0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ae3:	89 02                	mov    %eax,(%edx)
  802ae5:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802ae9:	c1 e0 04             	shl    $0x4,%eax
  802aec:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802af2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802af5:	89 02                	mov    %eax,(%edx)
  802af7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802afa:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b01:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b05:	89 c2                	mov    %eax,%edx
  802b07:	c1 e2 04             	shl    $0x4,%edx
  802b0a:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802b10:	8b 12                	mov    (%edx),%edx
  802b12:	42                   	inc    %edx
  802b13:	c1 e0 04             	shl    $0x4,%eax
  802b16:	05 6c 40 90 00       	add    $0x90406c,%eax
  802b1b:	89 10                	mov    %edx,(%eax)
	    block =left;
  802b1d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b20:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  802b23:	8a 45 f6             	mov    -0xa(%ebp),%al
  802b26:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802b29:	0f 87 12 ff ff ff    	ja     802a41 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  802b2f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b32:	8a 55 f7             	mov    -0x9(%ebp),%dl
  802b35:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  802b37:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b3a:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  802b3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b41:	83 c0 0a             	add    $0xa,%eax
}
  802b44:	c9                   	leave  
  802b45:	c3                   	ret    

00802b46 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  802b46:	55                   	push   %ebp
  802b47:	89 e5                	mov    %esp,%ebp
  802b49:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802b4c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b50:	0f 84 3c 02 00 00    	je     802d92 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  802b56:	8b 45 08             	mov    0x8(%ebp),%eax
  802b59:	83 e8 0a             	sub    $0xa,%eax
  802b5c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  802b5f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b62:	8a 40 01             	mov    0x1(%eax),%al
  802b65:	3c 01                	cmp    $0x1,%al
  802b67:	0f 84 28 02 00 00    	je     802d95 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  802b6d:	e9 5b 01 00 00       	jmp    802ccd <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  802b72:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b75:	8a 00                	mov    (%eax),%al
  802b77:	0f b6 c0             	movzbl %al,%eax
  802b7a:	ba 01 00 00 00       	mov    $0x1,%edx
  802b7f:	88 c1                	mov    %al,%cl
  802b81:	d3 e2                	shl    %cl,%edx
  802b83:	89 d0                	mov    %edx,%eax
  802b85:	89 c2                	mov    %eax,%edx
  802b87:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b8a:	31 d0                	xor    %edx,%eax
  802b8c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  802b8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b92:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  802b95:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b98:	8a 40 01             	mov    0x1(%eax),%al
  802b9b:	84 c0                	test   %al,%al
  802b9d:	0f 84 37 01 00 00    	je     802cda <free_block+0x194>
  802ba3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ba6:	8a 10                	mov    (%eax),%dl
  802ba8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bab:	8a 00                	mov    (%eax),%al
  802bad:	38 c2                	cmp    %al,%dl
  802baf:	0f 85 25 01 00 00    	jne    802cda <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  802bb5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802bb9:	75 14                	jne    802bcf <free_block+0x89>
  802bbb:	83 ec 04             	sub    $0x4,%esp
  802bbe:	68 af 3c 80 00       	push   $0x803caf
  802bc3:	6a 7a                	push   $0x7a
  802bc5:	68 97 3c 80 00       	push   $0x803c97
  802bca:	e8 e4 04 00 00       	call   8030b3 <_panic>
  802bcf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bd2:	8b 40 02             	mov    0x2(%eax),%eax
  802bd5:	85 c0                	test   %eax,%eax
  802bd7:	74 11                	je     802bea <free_block+0xa4>
  802bd9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bdc:	8b 40 02             	mov    0x2(%eax),%eax
  802bdf:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802be2:	8b 52 06             	mov    0x6(%edx),%edx
  802be5:	89 50 06             	mov    %edx,0x6(%eax)
  802be8:	eb 19                	jmp    802c03 <free_block+0xbd>
  802bea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bed:	8a 00                	mov    (%eax),%al
  802bef:	0f b6 d0             	movzbl %al,%edx
  802bf2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bf5:	8b 40 06             	mov    0x6(%eax),%eax
  802bf8:	c1 e2 04             	shl    $0x4,%edx
  802bfb:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802c01:	89 02                	mov    %eax,(%edx)
  802c03:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c06:	8b 40 06             	mov    0x6(%eax),%eax
  802c09:	85 c0                	test   %eax,%eax
  802c0b:	74 11                	je     802c1e <free_block+0xd8>
  802c0d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c10:	8b 40 06             	mov    0x6(%eax),%eax
  802c13:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c16:	8b 52 02             	mov    0x2(%edx),%edx
  802c19:	89 50 02             	mov    %edx,0x2(%eax)
  802c1c:	eb 19                	jmp    802c37 <free_block+0xf1>
  802c1e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c21:	8a 00                	mov    (%eax),%al
  802c23:	0f b6 d0             	movzbl %al,%edx
  802c26:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c29:	8b 40 02             	mov    0x2(%eax),%eax
  802c2c:	c1 e2 04             	shl    $0x4,%edx
  802c2f:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802c35:	89 02                	mov    %eax,(%edx)
  802c37:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c3a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c41:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c44:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c4b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c4e:	8a 00                	mov    (%eax),%al
  802c50:	0f b6 c0             	movzbl %al,%eax
  802c53:	89 c2                	mov    %eax,%edx
  802c55:	c1 e2 04             	shl    $0x4,%edx
  802c58:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802c5e:	8b 12                	mov    (%edx),%edx
  802c60:	4a                   	dec    %edx
  802c61:	c1 e0 04             	shl    $0x4,%eax
  802c64:	05 6c 40 90 00       	add    $0x90406c,%eax
  802c69:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  802c6b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c6e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c71:	39 c2                	cmp    %eax,%edx
  802c73:	73 15                	jae    802c8a <free_block+0x144>
			block->level =0;
  802c75:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c78:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802c7b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c7e:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  802c82:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c85:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802c88:	eb 0d                	jmp    802c97 <free_block+0x151>
		} else {
			buddy->level =0;
  802c8a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c8d:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  802c90:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c93:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  802c97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c9a:	8a 00                	mov    (%eax),%al
  802c9c:	3c 0b                	cmp    $0xb,%al
  802c9e:	75 20                	jne    802cc0 <free_block+0x17a>
			block->level =0;
  802ca0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ca3:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802ca6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ca9:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  802cad:	83 ec 0c             	sub    $0xc,%esp
  802cb0:	ff 75 f4             	pushl  -0xc(%ebp)
  802cb3:	e8 23 e9 ff ff       	call   8015db <delete_buddy_space>
  802cb8:	83 c4 10             	add    $0x10,%esp
			return;
  802cbb:	e9 d6 00 00 00       	jmp    802d96 <free_block+0x250>
		}
		block->level++;
  802cc0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cc3:	8a 00                	mov    (%eax),%al
  802cc5:	8d 50 01             	lea    0x1(%eax),%edx
  802cc8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ccb:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  802ccd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cd0:	8a 00                	mov    (%eax),%al
  802cd2:	3c 0b                	cmp    $0xb,%al
  802cd4:	0f 86 98 fe ff ff    	jbe    802b72 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  802cda:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cdd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  802ce1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802ce5:	75 17                	jne    802cfe <free_block+0x1b8>
  802ce7:	83 ec 04             	sub    $0x4,%esp
  802cea:	68 d0 3c 80 00       	push   $0x803cd0
  802cef:	68 8c 00 00 00       	push   $0x8c
  802cf4:	68 97 3c 80 00       	push   $0x803c97
  802cf9:	e8 b5 03 00 00       	call   8030b3 <_panic>
  802cfe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d01:	8a 00                	mov    (%eax),%al
  802d03:	0f b6 c0             	movzbl %al,%eax
  802d06:	c1 e0 04             	shl    $0x4,%eax
  802d09:	05 64 40 90 00       	add    $0x904064,%eax
  802d0e:	8b 10                	mov    (%eax),%edx
  802d10:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d13:	89 50 06             	mov    %edx,0x6(%eax)
  802d16:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d19:	8b 40 06             	mov    0x6(%eax),%eax
  802d1c:	85 c0                	test   %eax,%eax
  802d1e:	74 1a                	je     802d3a <free_block+0x1f4>
  802d20:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d23:	8a 00                	mov    (%eax),%al
  802d25:	0f b6 c0             	movzbl %al,%eax
  802d28:	c1 e0 04             	shl    $0x4,%eax
  802d2b:	05 64 40 90 00       	add    $0x904064,%eax
  802d30:	8b 00                	mov    (%eax),%eax
  802d32:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d35:	89 50 02             	mov    %edx,0x2(%eax)
  802d38:	eb 16                	jmp    802d50 <free_block+0x20a>
  802d3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d3d:	8a 00                	mov    (%eax),%al
  802d3f:	0f b6 c0             	movzbl %al,%eax
  802d42:	c1 e0 04             	shl    $0x4,%eax
  802d45:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802d4b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d4e:	89 02                	mov    %eax,(%edx)
  802d50:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d53:	8a 00                	mov    (%eax),%al
  802d55:	0f b6 c0             	movzbl %al,%eax
  802d58:	c1 e0 04             	shl    $0x4,%eax
  802d5b:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802d61:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d64:	89 02                	mov    %eax,(%edx)
  802d66:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d69:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d70:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d73:	8a 00                	mov    (%eax),%al
  802d75:	0f b6 c0             	movzbl %al,%eax
  802d78:	89 c2                	mov    %eax,%edx
  802d7a:	c1 e2 04             	shl    $0x4,%edx
  802d7d:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802d83:	8b 12                	mov    (%edx),%edx
  802d85:	42                   	inc    %edx
  802d86:	c1 e0 04             	shl    $0x4,%eax
  802d89:	05 6c 40 90 00       	add    $0x90406c,%eax
  802d8e:	89 10                	mov    %edx,(%eax)
  802d90:	eb 04                	jmp    802d96 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802d92:	90                   	nop
  802d93:	eb 01                	jmp    802d96 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  802d95:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  802d96:	c9                   	leave  
  802d97:	c3                   	ret    

00802d98 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  802d98:	55                   	push   %ebp
  802d99:	89 e5                	mov    %esp,%ebp
  802d9b:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  802d9e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802da2:	75 13                	jne    802db7 <realloc_block+0x1f>
  802da4:	83 ec 0c             	sub    $0xc,%esp
  802da7:	ff 75 0c             	pushl  0xc(%ebp)
  802daa:	e8 31 fa ff ff       	call   8027e0 <alloc_block>
  802daf:	83 c4 10             	add    $0x10,%esp
  802db2:	e9 cb 01 00 00       	jmp    802f82 <realloc_block+0x1ea>
	if (newSize == 0) {
  802db7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802dbb:	75 18                	jne    802dd5 <realloc_block+0x3d>
		free_block(va);
  802dbd:	83 ec 0c             	sub    $0xc,%esp
  802dc0:	ff 75 08             	pushl  0x8(%ebp)
  802dc3:	e8 7e fd ff ff       	call   802b46 <free_block>
  802dc8:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802dcb:	b8 00 00 00 00       	mov    $0x0,%eax
  802dd0:	e9 ad 01 00 00       	jmp    802f82 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  802dd5:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  802ddc:	76 0a                	jbe    802de8 <realloc_block+0x50>
  802dde:	b8 00 00 00 00       	mov    $0x0,%eax
  802de3:	e9 9a 01 00 00       	jmp    802f82 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802de8:	8b 45 08             	mov    0x8(%ebp),%eax
  802deb:	83 e8 0a             	sub    $0xa,%eax
  802dee:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  802df1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802df4:	83 c0 0a             	add    $0xa,%eax
  802df7:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  802dfa:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  802dfe:	eb 07                	jmp    802e07 <realloc_block+0x6f>
  802e00:	8a 45 f7             	mov    -0x9(%ebp),%al
  802e03:	40                   	inc    %eax
  802e04:	88 45 f7             	mov    %al,-0x9(%ebp)
  802e07:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802e0b:	ba 01 00 00 00       	mov    $0x1,%edx
  802e10:	88 c1                	mov    %al,%cl
  802e12:	d3 e2                	shl    %cl,%edx
  802e14:	89 d0                	mov    %edx,%eax
  802e16:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e19:	72 e5                	jb     802e00 <realloc_block+0x68>
	if (newLevel <= block->level) {
  802e1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e1e:	8a 00                	mov    (%eax),%al
  802e20:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802e23:	0f 82 02 01 00 00    	jb     802f2b <realloc_block+0x193>
		while (block->level > newLevel) {
  802e29:	e9 ea 00 00 00       	jmp    802f18 <realloc_block+0x180>
			block->level--;
  802e2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e31:	8a 00                	mov    (%eax),%al
  802e33:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e36:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e39:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  802e3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e3e:	8a 00                	mov    (%eax),%al
  802e40:	0f b6 c0             	movzbl %al,%eax
  802e43:	ba 01 00 00 00       	mov    $0x1,%edx
  802e48:	88 c1                	mov    %al,%cl
  802e4a:	d3 e2                	shl    %cl,%edx
  802e4c:	89 d0                	mov    %edx,%eax
  802e4e:	89 c2                	mov    %eax,%edx
  802e50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e53:	01 d0                	add    %edx,%eax
  802e55:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  802e58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e5b:	8a 10                	mov    (%eax),%dl
  802e5d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e60:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  802e62:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e65:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  802e69:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802e6d:	75 17                	jne    802e86 <realloc_block+0xee>
  802e6f:	83 ec 04             	sub    $0x4,%esp
  802e72:	68 74 3c 80 00       	push   $0x803c74
  802e77:	68 ab 00 00 00       	push   $0xab
  802e7c:	68 97 3c 80 00       	push   $0x803c97
  802e81:	e8 2d 02 00 00       	call   8030b3 <_panic>
  802e86:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e89:	8a 00                	mov    (%eax),%al
  802e8b:	0f b6 c0             	movzbl %al,%eax
  802e8e:	c1 e0 04             	shl    $0x4,%eax
  802e91:	05 60 40 90 00       	add    $0x904060,%eax
  802e96:	8b 10                	mov    (%eax),%edx
  802e98:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e9b:	89 50 02             	mov    %edx,0x2(%eax)
  802e9e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ea1:	8b 40 02             	mov    0x2(%eax),%eax
  802ea4:	85 c0                	test   %eax,%eax
  802ea6:	74 1a                	je     802ec2 <realloc_block+0x12a>
  802ea8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802eab:	8a 00                	mov    (%eax),%al
  802ead:	0f b6 c0             	movzbl %al,%eax
  802eb0:	c1 e0 04             	shl    $0x4,%eax
  802eb3:	05 60 40 90 00       	add    $0x904060,%eax
  802eb8:	8b 00                	mov    (%eax),%eax
  802eba:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802ebd:	89 50 06             	mov    %edx,0x6(%eax)
  802ec0:	eb 16                	jmp    802ed8 <realloc_block+0x140>
  802ec2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ec5:	8a 00                	mov    (%eax),%al
  802ec7:	0f b6 c0             	movzbl %al,%eax
  802eca:	c1 e0 04             	shl    $0x4,%eax
  802ecd:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802ed3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ed6:	89 02                	mov    %eax,(%edx)
  802ed8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802edb:	8a 00                	mov    (%eax),%al
  802edd:	0f b6 c0             	movzbl %al,%eax
  802ee0:	c1 e0 04             	shl    $0x4,%eax
  802ee3:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802ee9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802eec:	89 02                	mov    %eax,(%edx)
  802eee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ef1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ef8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802efb:	8a 00                	mov    (%eax),%al
  802efd:	0f b6 c0             	movzbl %al,%eax
  802f00:	89 c2                	mov    %eax,%edx
  802f02:	c1 e2 04             	shl    $0x4,%edx
  802f05:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802f0b:	8b 12                	mov    (%edx),%edx
  802f0d:	42                   	inc    %edx
  802f0e:	c1 e0 04             	shl    $0x4,%eax
  802f11:	05 6c 40 90 00       	add    $0x90406c,%eax
  802f16:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  802f18:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f1b:	8a 00                	mov    (%eax),%al
  802f1d:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802f20:	0f 87 08 ff ff ff    	ja     802e2e <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  802f26:	8b 45 08             	mov    0x8(%ebp),%eax
  802f29:	eb 57                	jmp    802f82 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  802f2b:	83 ec 0c             	sub    $0xc,%esp
  802f2e:	ff 75 0c             	pushl  0xc(%ebp)
  802f31:	e8 aa f8 ff ff       	call   8027e0 <alloc_block>
  802f36:	83 c4 10             	add    $0x10,%esp
  802f39:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  802f3c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f40:	75 07                	jne    802f49 <realloc_block+0x1b1>
  802f42:	b8 00 00 00 00       	mov    $0x0,%eax
  802f47:	eb 39                	jmp    802f82 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  802f49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f4c:	8a 00                	mov    (%eax),%al
  802f4e:	0f b6 c0             	movzbl %al,%eax
  802f51:	ba 01 00 00 00       	mov    $0x1,%edx
  802f56:	88 c1                	mov    %al,%cl
  802f58:	d3 e2                	shl    %cl,%edx
  802f5a:	89 d0                	mov    %edx,%eax
  802f5c:	83 e8 0a             	sub    $0xa,%eax
  802f5f:	83 ec 04             	sub    $0x4,%esp
  802f62:	50                   	push   %eax
  802f63:	ff 75 08             	pushl  0x8(%ebp)
  802f66:	ff 75 e4             	pushl  -0x1c(%ebp)
  802f69:	e8 6c e0 ff ff       	call   800fda <memcpy>
  802f6e:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  802f71:	83 ec 0c             	sub    $0xc,%esp
  802f74:	ff 75 08             	pushl  0x8(%ebp)
  802f77:	e8 ca fb ff ff       	call   802b46 <free_block>
  802f7c:	83 c4 10             	add    $0x10,%esp
	return newVA;
  802f7f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  802f82:	c9                   	leave  
  802f83:	c3                   	ret    

00802f84 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  802f84:	55                   	push   %ebp
  802f85:	89 e5                	mov    %esp,%ebp
  802f87:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802f8a:	83 ec 04             	sub    $0x4,%esp
  802f8d:	68 f4 3c 80 00       	push   $0x803cf4
  802f92:	6a 07                	push   $0x7
  802f94:	68 23 3d 80 00       	push   $0x803d23
  802f99:	e8 15 01 00 00       	call   8030b3 <_panic>

00802f9e <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802f9e:	55                   	push   %ebp
  802f9f:	89 e5                	mov    %esp,%ebp
  802fa1:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  802fa4:	83 ec 04             	sub    $0x4,%esp
  802fa7:	68 34 3d 80 00       	push   $0x803d34
  802fac:	6a 0b                	push   $0xb
  802fae:	68 23 3d 80 00       	push   $0x803d23
  802fb3:	e8 fb 00 00 00       	call   8030b3 <_panic>

00802fb8 <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  802fb8:	55                   	push   %ebp
  802fb9:	89 e5                	mov    %esp,%ebp
  802fbb:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802fbe:	83 ec 04             	sub    $0x4,%esp
  802fc1:	68 60 3d 80 00       	push   $0x803d60
  802fc6:	6a 10                	push   $0x10
  802fc8:	68 23 3d 80 00       	push   $0x803d23
  802fcd:	e8 e1 00 00 00       	call   8030b3 <_panic>

00802fd2 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802fd2:	55                   	push   %ebp
  802fd3:	89 e5                	mov    %esp,%ebp
  802fd5:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802fd8:	83 ec 04             	sub    $0x4,%esp
  802fdb:	68 90 3d 80 00       	push   $0x803d90
  802fe0:	6a 15                	push   $0x15
  802fe2:	68 23 3d 80 00       	push   $0x803d23
  802fe7:	e8 c7 00 00 00       	call   8030b3 <_panic>

00802fec <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802fec:	55                   	push   %ebp
  802fed:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802fef:	8b 45 08             	mov    0x8(%ebp),%eax
  802ff2:	8b 40 10             	mov    0x10(%eax),%eax
}
  802ff5:	5d                   	pop    %ebp
  802ff6:	c3                   	ret    

00802ff7 <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  802ff7:	55                   	push   %ebp
  802ff8:	89 e5                	mov    %esp,%ebp
  802ffa:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802ffd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  803001:	74 1c                	je     80301f <init_uspinlock+0x28>
  803003:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  803007:	74 16                	je     80301f <init_uspinlock+0x28>
  803009:	68 c0 3d 80 00       	push   $0x803dc0
  80300e:	68 df 3d 80 00       	push   $0x803ddf
  803013:	6a 15                	push   $0x15
  803015:	68 f4 3d 80 00       	push   $0x803df4
  80301a:	e8 94 00 00 00       	call   8030b3 <_panic>
	strcpy(lk->name, name);
  80301f:	8b 45 08             	mov    0x8(%ebp),%eax
  803022:	83 c0 04             	add    $0x4,%eax
  803025:	83 ec 08             	sub    $0x8,%esp
  803028:	ff 75 0c             	pushl  0xc(%ebp)
  80302b:	50                   	push   %eax
  80302c:	e8 67 dd ff ff       	call   800d98 <strcpy>
  803031:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  803034:	b8 01 00 00 00       	mov    $0x1,%eax
  803039:	2b 45 10             	sub    0x10(%ebp),%eax
  80303c:	89 c2                	mov    %eax,%edx
  80303e:	8b 45 08             	mov    0x8(%ebp),%eax
  803041:	89 10                	mov    %edx,(%eax)
}
  803043:	90                   	nop
  803044:	c9                   	leave  
  803045:	c3                   	ret    

00803046 <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  803046:	55                   	push   %ebp
  803047:	89 e5                	mov    %esp,%ebp
  803049:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  80304c:	90                   	nop
  80304d:	8b 45 08             	mov    0x8(%ebp),%eax
  803050:	89 45 fc             	mov    %eax,-0x4(%ebp)
  803053:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  80305a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80305d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803060:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803063:	f0 87 02             	lock xchg %eax,(%edx)
  803066:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  803069:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80306c:	85 c0                	test   %eax,%eax
  80306e:	75 dd                	jne    80304d <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  803070:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  803075:	90                   	nop
  803076:	c9                   	leave  
  803077:	c3                   	ret    

00803078 <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  803078:	55                   	push   %ebp
  803079:	89 e5                	mov    %esp,%ebp
  80307b:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  80307e:	8b 45 08             	mov    0x8(%ebp),%eax
  803081:	8b 00                	mov    (%eax),%eax
  803083:	85 c0                	test   %eax,%eax
  803085:	75 18                	jne    80309f <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  803087:	8b 45 08             	mov    0x8(%ebp),%eax
  80308a:	83 c0 04             	add    $0x4,%eax
  80308d:	50                   	push   %eax
  80308e:	68 04 3e 80 00       	push   $0x803e04
  803093:	6a 30                	push   $0x30
  803095:	68 f4 3d 80 00       	push   $0x803df4
  80309a:	e8 14 00 00 00       	call   8030b3 <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  80309f:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  8030a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8030a7:	8b 55 08             	mov    0x8(%ebp),%edx
  8030aa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  8030b0:	90                   	nop
  8030b1:	c9                   	leave  
  8030b2:	c3                   	ret    

008030b3 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8030b3:	55                   	push   %ebp
  8030b4:	89 e5                	mov    %esp,%ebp
  8030b6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8030b9:	8d 45 10             	lea    0x10(%ebp),%eax
  8030bc:	83 c0 04             	add    $0x4,%eax
  8030bf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8030c2:	a1 2c 41 90 00       	mov    0x90412c,%eax
  8030c7:	85 c0                	test   %eax,%eax
  8030c9:	74 16                	je     8030e1 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8030cb:	a1 2c 41 90 00       	mov    0x90412c,%eax
  8030d0:	83 ec 08             	sub    $0x8,%esp
  8030d3:	50                   	push   %eax
  8030d4:	68 24 3e 80 00       	push   $0x803e24
  8030d9:	e8 92 d5 ff ff       	call   800670 <cprintf>
  8030de:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8030e1:	a1 04 40 80 00       	mov    0x804004,%eax
  8030e6:	83 ec 0c             	sub    $0xc,%esp
  8030e9:	ff 75 0c             	pushl  0xc(%ebp)
  8030ec:	ff 75 08             	pushl  0x8(%ebp)
  8030ef:	50                   	push   %eax
  8030f0:	68 2c 3e 80 00       	push   $0x803e2c
  8030f5:	6a 74                	push   $0x74
  8030f7:	e8 a1 d5 ff ff       	call   80069d <cprintf_colored>
  8030fc:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8030ff:	8b 45 10             	mov    0x10(%ebp),%eax
  803102:	83 ec 08             	sub    $0x8,%esp
  803105:	ff 75 f4             	pushl  -0xc(%ebp)
  803108:	50                   	push   %eax
  803109:	e8 f3 d4 ff ff       	call   800601 <vcprintf>
  80310e:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  803111:	83 ec 08             	sub    $0x8,%esp
  803114:	6a 00                	push   $0x0
  803116:	68 54 3e 80 00       	push   $0x803e54
  80311b:	e8 e1 d4 ff ff       	call   800601 <vcprintf>
  803120:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  803123:	e8 5a d4 ff ff       	call   800582 <exit>

	// should not return here
	while (1) ;
  803128:	eb fe                	jmp    803128 <_panic+0x75>

0080312a <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80312a:	55                   	push   %ebp
  80312b:	89 e5                	mov    %esp,%ebp
  80312d:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  803130:	a1 20 40 80 00       	mov    0x804020,%eax
  803135:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80313b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80313e:	39 c2                	cmp    %eax,%edx
  803140:	74 14                	je     803156 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  803142:	83 ec 04             	sub    $0x4,%esp
  803145:	68 58 3e 80 00       	push   $0x803e58
  80314a:	6a 26                	push   $0x26
  80314c:	68 a4 3e 80 00       	push   $0x803ea4
  803151:	e8 5d ff ff ff       	call   8030b3 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  803156:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80315d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  803164:	e9 c5 00 00 00       	jmp    80322e <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  803169:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80316c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803173:	8b 45 08             	mov    0x8(%ebp),%eax
  803176:	01 d0                	add    %edx,%eax
  803178:	8b 00                	mov    (%eax),%eax
  80317a:	85 c0                	test   %eax,%eax
  80317c:	75 08                	jne    803186 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80317e:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  803181:	e9 a5 00 00 00       	jmp    80322b <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  803186:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80318d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803194:	eb 69                	jmp    8031ff <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  803196:	a1 20 40 80 00       	mov    0x804020,%eax
  80319b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8031a1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8031a4:	89 d0                	mov    %edx,%eax
  8031a6:	01 c0                	add    %eax,%eax
  8031a8:	01 d0                	add    %edx,%eax
  8031aa:	c1 e0 03             	shl    $0x3,%eax
  8031ad:	01 c8                	add    %ecx,%eax
  8031af:	8a 40 04             	mov    0x4(%eax),%al
  8031b2:	84 c0                	test   %al,%al
  8031b4:	75 46                	jne    8031fc <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8031b6:	a1 20 40 80 00       	mov    0x804020,%eax
  8031bb:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8031c1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8031c4:	89 d0                	mov    %edx,%eax
  8031c6:	01 c0                	add    %eax,%eax
  8031c8:	01 d0                	add    %edx,%eax
  8031ca:	c1 e0 03             	shl    $0x3,%eax
  8031cd:	01 c8                	add    %ecx,%eax
  8031cf:	8b 00                	mov    (%eax),%eax
  8031d1:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8031d4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8031d7:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8031dc:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8031de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031e1:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8031e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8031eb:	01 c8                	add    %ecx,%eax
  8031ed:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8031ef:	39 c2                	cmp    %eax,%edx
  8031f1:	75 09                	jne    8031fc <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8031f3:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8031fa:	eb 15                	jmp    803211 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8031fc:	ff 45 e8             	incl   -0x18(%ebp)
  8031ff:	a1 20 40 80 00       	mov    0x804020,%eax
  803204:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80320a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80320d:	39 c2                	cmp    %eax,%edx
  80320f:	77 85                	ja     803196 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  803211:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803215:	75 14                	jne    80322b <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  803217:	83 ec 04             	sub    $0x4,%esp
  80321a:	68 b0 3e 80 00       	push   $0x803eb0
  80321f:	6a 3a                	push   $0x3a
  803221:	68 a4 3e 80 00       	push   $0x803ea4
  803226:	e8 88 fe ff ff       	call   8030b3 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80322b:	ff 45 f0             	incl   -0x10(%ebp)
  80322e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803231:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803234:	0f 8c 2f ff ff ff    	jl     803169 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80323a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803241:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  803248:	eb 26                	jmp    803270 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80324a:	a1 20 40 80 00       	mov    0x804020,%eax
  80324f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  803255:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803258:	89 d0                	mov    %edx,%eax
  80325a:	01 c0                	add    %eax,%eax
  80325c:	01 d0                	add    %edx,%eax
  80325e:	c1 e0 03             	shl    $0x3,%eax
  803261:	01 c8                	add    %ecx,%eax
  803263:	8a 40 04             	mov    0x4(%eax),%al
  803266:	3c 01                	cmp    $0x1,%al
  803268:	75 03                	jne    80326d <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80326a:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80326d:	ff 45 e0             	incl   -0x20(%ebp)
  803270:	a1 20 40 80 00       	mov    0x804020,%eax
  803275:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80327b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80327e:	39 c2                	cmp    %eax,%edx
  803280:	77 c8                	ja     80324a <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803282:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803285:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  803288:	74 14                	je     80329e <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80328a:	83 ec 04             	sub    $0x4,%esp
  80328d:	68 04 3f 80 00       	push   $0x803f04
  803292:	6a 44                	push   $0x44
  803294:	68 a4 3e 80 00       	push   $0x803ea4
  803299:	e8 15 fe ff ff       	call   8030b3 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80329e:	90                   	nop
  80329f:	c9                   	leave  
  8032a0:	c3                   	ret    
  8032a1:	66 90                	xchg   %ax,%ax
  8032a3:	90                   	nop

008032a4 <__udivdi3>:
  8032a4:	55                   	push   %ebp
  8032a5:	57                   	push   %edi
  8032a6:	56                   	push   %esi
  8032a7:	53                   	push   %ebx
  8032a8:	83 ec 1c             	sub    $0x1c,%esp
  8032ab:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8032af:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8032b3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8032b7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8032bb:	89 ca                	mov    %ecx,%edx
  8032bd:	89 f8                	mov    %edi,%eax
  8032bf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8032c3:	85 f6                	test   %esi,%esi
  8032c5:	75 2d                	jne    8032f4 <__udivdi3+0x50>
  8032c7:	39 cf                	cmp    %ecx,%edi
  8032c9:	77 65                	ja     803330 <__udivdi3+0x8c>
  8032cb:	89 fd                	mov    %edi,%ebp
  8032cd:	85 ff                	test   %edi,%edi
  8032cf:	75 0b                	jne    8032dc <__udivdi3+0x38>
  8032d1:	b8 01 00 00 00       	mov    $0x1,%eax
  8032d6:	31 d2                	xor    %edx,%edx
  8032d8:	f7 f7                	div    %edi
  8032da:	89 c5                	mov    %eax,%ebp
  8032dc:	31 d2                	xor    %edx,%edx
  8032de:	89 c8                	mov    %ecx,%eax
  8032e0:	f7 f5                	div    %ebp
  8032e2:	89 c1                	mov    %eax,%ecx
  8032e4:	89 d8                	mov    %ebx,%eax
  8032e6:	f7 f5                	div    %ebp
  8032e8:	89 cf                	mov    %ecx,%edi
  8032ea:	89 fa                	mov    %edi,%edx
  8032ec:	83 c4 1c             	add    $0x1c,%esp
  8032ef:	5b                   	pop    %ebx
  8032f0:	5e                   	pop    %esi
  8032f1:	5f                   	pop    %edi
  8032f2:	5d                   	pop    %ebp
  8032f3:	c3                   	ret    
  8032f4:	39 ce                	cmp    %ecx,%esi
  8032f6:	77 28                	ja     803320 <__udivdi3+0x7c>
  8032f8:	0f bd fe             	bsr    %esi,%edi
  8032fb:	83 f7 1f             	xor    $0x1f,%edi
  8032fe:	75 40                	jne    803340 <__udivdi3+0x9c>
  803300:	39 ce                	cmp    %ecx,%esi
  803302:	72 0a                	jb     80330e <__udivdi3+0x6a>
  803304:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803308:	0f 87 9e 00 00 00    	ja     8033ac <__udivdi3+0x108>
  80330e:	b8 01 00 00 00       	mov    $0x1,%eax
  803313:	89 fa                	mov    %edi,%edx
  803315:	83 c4 1c             	add    $0x1c,%esp
  803318:	5b                   	pop    %ebx
  803319:	5e                   	pop    %esi
  80331a:	5f                   	pop    %edi
  80331b:	5d                   	pop    %ebp
  80331c:	c3                   	ret    
  80331d:	8d 76 00             	lea    0x0(%esi),%esi
  803320:	31 ff                	xor    %edi,%edi
  803322:	31 c0                	xor    %eax,%eax
  803324:	89 fa                	mov    %edi,%edx
  803326:	83 c4 1c             	add    $0x1c,%esp
  803329:	5b                   	pop    %ebx
  80332a:	5e                   	pop    %esi
  80332b:	5f                   	pop    %edi
  80332c:	5d                   	pop    %ebp
  80332d:	c3                   	ret    
  80332e:	66 90                	xchg   %ax,%ax
  803330:	89 d8                	mov    %ebx,%eax
  803332:	f7 f7                	div    %edi
  803334:	31 ff                	xor    %edi,%edi
  803336:	89 fa                	mov    %edi,%edx
  803338:	83 c4 1c             	add    $0x1c,%esp
  80333b:	5b                   	pop    %ebx
  80333c:	5e                   	pop    %esi
  80333d:	5f                   	pop    %edi
  80333e:	5d                   	pop    %ebp
  80333f:	c3                   	ret    
  803340:	bd 20 00 00 00       	mov    $0x20,%ebp
  803345:	89 eb                	mov    %ebp,%ebx
  803347:	29 fb                	sub    %edi,%ebx
  803349:	89 f9                	mov    %edi,%ecx
  80334b:	d3 e6                	shl    %cl,%esi
  80334d:	89 c5                	mov    %eax,%ebp
  80334f:	88 d9                	mov    %bl,%cl
  803351:	d3 ed                	shr    %cl,%ebp
  803353:	89 e9                	mov    %ebp,%ecx
  803355:	09 f1                	or     %esi,%ecx
  803357:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80335b:	89 f9                	mov    %edi,%ecx
  80335d:	d3 e0                	shl    %cl,%eax
  80335f:	89 c5                	mov    %eax,%ebp
  803361:	89 d6                	mov    %edx,%esi
  803363:	88 d9                	mov    %bl,%cl
  803365:	d3 ee                	shr    %cl,%esi
  803367:	89 f9                	mov    %edi,%ecx
  803369:	d3 e2                	shl    %cl,%edx
  80336b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80336f:	88 d9                	mov    %bl,%cl
  803371:	d3 e8                	shr    %cl,%eax
  803373:	09 c2                	or     %eax,%edx
  803375:	89 d0                	mov    %edx,%eax
  803377:	89 f2                	mov    %esi,%edx
  803379:	f7 74 24 0c          	divl   0xc(%esp)
  80337d:	89 d6                	mov    %edx,%esi
  80337f:	89 c3                	mov    %eax,%ebx
  803381:	f7 e5                	mul    %ebp
  803383:	39 d6                	cmp    %edx,%esi
  803385:	72 19                	jb     8033a0 <__udivdi3+0xfc>
  803387:	74 0b                	je     803394 <__udivdi3+0xf0>
  803389:	89 d8                	mov    %ebx,%eax
  80338b:	31 ff                	xor    %edi,%edi
  80338d:	e9 58 ff ff ff       	jmp    8032ea <__udivdi3+0x46>
  803392:	66 90                	xchg   %ax,%ax
  803394:	8b 54 24 08          	mov    0x8(%esp),%edx
  803398:	89 f9                	mov    %edi,%ecx
  80339a:	d3 e2                	shl    %cl,%edx
  80339c:	39 c2                	cmp    %eax,%edx
  80339e:	73 e9                	jae    803389 <__udivdi3+0xe5>
  8033a0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8033a3:	31 ff                	xor    %edi,%edi
  8033a5:	e9 40 ff ff ff       	jmp    8032ea <__udivdi3+0x46>
  8033aa:	66 90                	xchg   %ax,%ax
  8033ac:	31 c0                	xor    %eax,%eax
  8033ae:	e9 37 ff ff ff       	jmp    8032ea <__udivdi3+0x46>
  8033b3:	90                   	nop

008033b4 <__umoddi3>:
  8033b4:	55                   	push   %ebp
  8033b5:	57                   	push   %edi
  8033b6:	56                   	push   %esi
  8033b7:	53                   	push   %ebx
  8033b8:	83 ec 1c             	sub    $0x1c,%esp
  8033bb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8033bf:	8b 74 24 34          	mov    0x34(%esp),%esi
  8033c3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8033c7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8033cb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8033cf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8033d3:	89 f3                	mov    %esi,%ebx
  8033d5:	89 fa                	mov    %edi,%edx
  8033d7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8033db:	89 34 24             	mov    %esi,(%esp)
  8033de:	85 c0                	test   %eax,%eax
  8033e0:	75 1a                	jne    8033fc <__umoddi3+0x48>
  8033e2:	39 f7                	cmp    %esi,%edi
  8033e4:	0f 86 a2 00 00 00    	jbe    80348c <__umoddi3+0xd8>
  8033ea:	89 c8                	mov    %ecx,%eax
  8033ec:	89 f2                	mov    %esi,%edx
  8033ee:	f7 f7                	div    %edi
  8033f0:	89 d0                	mov    %edx,%eax
  8033f2:	31 d2                	xor    %edx,%edx
  8033f4:	83 c4 1c             	add    $0x1c,%esp
  8033f7:	5b                   	pop    %ebx
  8033f8:	5e                   	pop    %esi
  8033f9:	5f                   	pop    %edi
  8033fa:	5d                   	pop    %ebp
  8033fb:	c3                   	ret    
  8033fc:	39 f0                	cmp    %esi,%eax
  8033fe:	0f 87 ac 00 00 00    	ja     8034b0 <__umoddi3+0xfc>
  803404:	0f bd e8             	bsr    %eax,%ebp
  803407:	83 f5 1f             	xor    $0x1f,%ebp
  80340a:	0f 84 ac 00 00 00    	je     8034bc <__umoddi3+0x108>
  803410:	bf 20 00 00 00       	mov    $0x20,%edi
  803415:	29 ef                	sub    %ebp,%edi
  803417:	89 fe                	mov    %edi,%esi
  803419:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80341d:	89 e9                	mov    %ebp,%ecx
  80341f:	d3 e0                	shl    %cl,%eax
  803421:	89 d7                	mov    %edx,%edi
  803423:	89 f1                	mov    %esi,%ecx
  803425:	d3 ef                	shr    %cl,%edi
  803427:	09 c7                	or     %eax,%edi
  803429:	89 e9                	mov    %ebp,%ecx
  80342b:	d3 e2                	shl    %cl,%edx
  80342d:	89 14 24             	mov    %edx,(%esp)
  803430:	89 d8                	mov    %ebx,%eax
  803432:	d3 e0                	shl    %cl,%eax
  803434:	89 c2                	mov    %eax,%edx
  803436:	8b 44 24 08          	mov    0x8(%esp),%eax
  80343a:	d3 e0                	shl    %cl,%eax
  80343c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803440:	8b 44 24 08          	mov    0x8(%esp),%eax
  803444:	89 f1                	mov    %esi,%ecx
  803446:	d3 e8                	shr    %cl,%eax
  803448:	09 d0                	or     %edx,%eax
  80344a:	d3 eb                	shr    %cl,%ebx
  80344c:	89 da                	mov    %ebx,%edx
  80344e:	f7 f7                	div    %edi
  803450:	89 d3                	mov    %edx,%ebx
  803452:	f7 24 24             	mull   (%esp)
  803455:	89 c6                	mov    %eax,%esi
  803457:	89 d1                	mov    %edx,%ecx
  803459:	39 d3                	cmp    %edx,%ebx
  80345b:	0f 82 87 00 00 00    	jb     8034e8 <__umoddi3+0x134>
  803461:	0f 84 91 00 00 00    	je     8034f8 <__umoddi3+0x144>
  803467:	8b 54 24 04          	mov    0x4(%esp),%edx
  80346b:	29 f2                	sub    %esi,%edx
  80346d:	19 cb                	sbb    %ecx,%ebx
  80346f:	89 d8                	mov    %ebx,%eax
  803471:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803475:	d3 e0                	shl    %cl,%eax
  803477:	89 e9                	mov    %ebp,%ecx
  803479:	d3 ea                	shr    %cl,%edx
  80347b:	09 d0                	or     %edx,%eax
  80347d:	89 e9                	mov    %ebp,%ecx
  80347f:	d3 eb                	shr    %cl,%ebx
  803481:	89 da                	mov    %ebx,%edx
  803483:	83 c4 1c             	add    $0x1c,%esp
  803486:	5b                   	pop    %ebx
  803487:	5e                   	pop    %esi
  803488:	5f                   	pop    %edi
  803489:	5d                   	pop    %ebp
  80348a:	c3                   	ret    
  80348b:	90                   	nop
  80348c:	89 fd                	mov    %edi,%ebp
  80348e:	85 ff                	test   %edi,%edi
  803490:	75 0b                	jne    80349d <__umoddi3+0xe9>
  803492:	b8 01 00 00 00       	mov    $0x1,%eax
  803497:	31 d2                	xor    %edx,%edx
  803499:	f7 f7                	div    %edi
  80349b:	89 c5                	mov    %eax,%ebp
  80349d:	89 f0                	mov    %esi,%eax
  80349f:	31 d2                	xor    %edx,%edx
  8034a1:	f7 f5                	div    %ebp
  8034a3:	89 c8                	mov    %ecx,%eax
  8034a5:	f7 f5                	div    %ebp
  8034a7:	89 d0                	mov    %edx,%eax
  8034a9:	e9 44 ff ff ff       	jmp    8033f2 <__umoddi3+0x3e>
  8034ae:	66 90                	xchg   %ax,%ax
  8034b0:	89 c8                	mov    %ecx,%eax
  8034b2:	89 f2                	mov    %esi,%edx
  8034b4:	83 c4 1c             	add    $0x1c,%esp
  8034b7:	5b                   	pop    %ebx
  8034b8:	5e                   	pop    %esi
  8034b9:	5f                   	pop    %edi
  8034ba:	5d                   	pop    %ebp
  8034bb:	c3                   	ret    
  8034bc:	3b 04 24             	cmp    (%esp),%eax
  8034bf:	72 06                	jb     8034c7 <__umoddi3+0x113>
  8034c1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8034c5:	77 0f                	ja     8034d6 <__umoddi3+0x122>
  8034c7:	89 f2                	mov    %esi,%edx
  8034c9:	29 f9                	sub    %edi,%ecx
  8034cb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8034cf:	89 14 24             	mov    %edx,(%esp)
  8034d2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8034d6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8034da:	8b 14 24             	mov    (%esp),%edx
  8034dd:	83 c4 1c             	add    $0x1c,%esp
  8034e0:	5b                   	pop    %ebx
  8034e1:	5e                   	pop    %esi
  8034e2:	5f                   	pop    %edi
  8034e3:	5d                   	pop    %ebp
  8034e4:	c3                   	ret    
  8034e5:	8d 76 00             	lea    0x0(%esi),%esi
  8034e8:	2b 04 24             	sub    (%esp),%eax
  8034eb:	19 fa                	sbb    %edi,%edx
  8034ed:	89 d1                	mov    %edx,%ecx
  8034ef:	89 c6                	mov    %eax,%esi
  8034f1:	e9 71 ff ff ff       	jmp    803467 <__umoddi3+0xb3>
  8034f6:	66 90                	xchg   %ax,%ax
  8034f8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8034fc:	72 ea                	jb     8034e8 <__umoddi3+0x134>
  8034fe:	89 d9                	mov    %ebx,%ecx
  803500:	e9 62 ff ff ff       	jmp    803467 <__umoddi3+0xb3>
