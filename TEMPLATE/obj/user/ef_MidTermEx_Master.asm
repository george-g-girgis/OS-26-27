
obj/user/ef_MidTermEx_Master:     file format elf32-i386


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
  800031:	e8 87 02 00 00       	call   8002bd <libmain>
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
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	81 ec 9c 00 00 00    	sub    $0x9c,%esp
	/*[1] CREATE SHARED VARIABLE & INITIALIZE IT*/
	int *X = smalloc("X", sizeof(int) , 1) ;
  800044:	83 ec 04             	sub    $0x4,%esp
  800047:	6a 01                	push   $0x1
  800049:	6a 04                	push   $0x4
  80004b:	68 00 34 80 00       	push   $0x803400
  800050:	e8 09 1b 00 00       	call   801b5e <smalloc>
  800055:	83 c4 10             	add    $0x10,%esp
  800058:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	*X = 5 ;
  80005b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80005e:	c7 00 05 00 00 00    	movl   $0x5,(%eax)

	/*[2] SPECIFY WHETHER TO USE SEMAPHORE OR NOT*/
	//cprintf("Do you want to use semaphore (y/n)? ") ;
	//char select = getchar() ;
	char select = 'y';
  800064:	c6 45 e3 79          	movb   $0x79,-0x1d(%ebp)
	//cputchar(select);
	//cputchar('\n');

	/*[3] SHARE THIS SELECTION WITH OTHER PROCESSES*/
	int *useSem = smalloc("useSem", sizeof(int) , 0) ;
  800068:	83 ec 04             	sub    $0x4,%esp
  80006b:	6a 00                	push   $0x0
  80006d:	6a 04                	push   $0x4
  80006f:	68 02 34 80 00       	push   $0x803402
  800074:	e8 e5 1a 00 00       	call   801b5e <smalloc>
  800079:	83 c4 10             	add    $0x10,%esp
  80007c:	89 45 dc             	mov    %eax,-0x24(%ebp)
	*useSem = 0 ;
  80007f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800082:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	if (select == 'Y' || select == 'y')
  800088:	80 7d e3 59          	cmpb   $0x59,-0x1d(%ebp)
  80008c:	74 06                	je     800094 <_main+0x5c>
  80008e:	80 7d e3 79          	cmpb   $0x79,-0x1d(%ebp)
  800092:	75 09                	jne    80009d <_main+0x65>
		*useSem = 1 ;
  800094:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800097:	c7 00 01 00 00 00    	movl   $0x1,(%eax)

	struct semaphore T, finished, finishedCountMutex ;
	int *numOfFinished ;
	//Create the check-finishing counter
	numOfFinished = smalloc("finishedCount", sizeof(int), 1) ;
  80009d:	83 ec 04             	sub    $0x4,%esp
  8000a0:	6a 01                	push   $0x1
  8000a2:	6a 04                	push   $0x4
  8000a4:	68 09 34 80 00       	push   $0x803409
  8000a9:	e8 b0 1a 00 00       	call   801b5e <smalloc>
  8000ae:	83 c4 10             	add    $0x10,%esp
  8000b1:	89 45 d8             	mov    %eax,-0x28(%ebp)
	*numOfFinished = 0 ;
  8000b4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8000b7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	if (*useSem == 1)
  8000bd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8000c0:	8b 00                	mov    (%eax),%eax
  8000c2:	83 f8 01             	cmp    $0x1,%eax
  8000c5:	75 42                	jne    800109 <_main+0xd1>
	{
		T = create_semaphore("T", 0);
  8000c7:	8d 45 c4             	lea    -0x3c(%ebp),%eax
  8000ca:	83 ec 04             	sub    $0x4,%esp
  8000cd:	6a 00                	push   $0x0
  8000cf:	68 17 34 80 00       	push   $0x803417
  8000d4:	50                   	push   %eax
  8000d5:	e8 41 30 00 00       	call   80311b <create_semaphore>
  8000da:	83 c4 0c             	add    $0xc,%esp
		finished = create_semaphore("finished", 0);
  8000dd:	8d 45 c0             	lea    -0x40(%ebp),%eax
  8000e0:	83 ec 04             	sub    $0x4,%esp
  8000e3:	6a 00                	push   $0x0
  8000e5:	68 19 34 80 00       	push   $0x803419
  8000ea:	50                   	push   %eax
  8000eb:	e8 2b 30 00 00       	call   80311b <create_semaphore>
  8000f0:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = create_semaphore("finishedCountMutex", 1);
  8000f3:	8d 45 bc             	lea    -0x44(%ebp),%eax
  8000f6:	83 ec 04             	sub    $0x4,%esp
  8000f9:	6a 01                	push   $0x1
  8000fb:	68 22 34 80 00       	push   $0x803422
  800100:	50                   	push   %eax
  800101:	e8 15 30 00 00       	call   80311b <create_semaphore>
  800106:	83 c4 0c             	add    $0xc,%esp
	}

	/*[4] CREATE AND RUN ProcessA & ProcessB*/

	//Create the 2 processes
	int32 envIdProcessA = sys_create_env("midterm_a", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), 50);
  800109:	a1 20 40 80 00       	mov    0x804020,%eax
  80010e:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800114:	a1 20 40 80 00       	mov    0x804020,%eax
  800119:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80011f:	6a 32                	push   $0x32
  800121:	52                   	push   %edx
  800122:	50                   	push   %eax
  800123:	68 35 34 80 00       	push   $0x803435
  800128:	e8 95 24 00 00       	call   8025c2 <sys_create_env>
  80012d:	83 c4 10             	add    $0x10,%esp
  800130:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	int32 envIdProcessB = sys_create_env("midterm_b", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), 50);
  800133:	a1 20 40 80 00       	mov    0x804020,%eax
  800138:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  80013e:	a1 20 40 80 00       	mov    0x804020,%eax
  800143:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800149:	6a 32                	push   $0x32
  80014b:	52                   	push   %edx
  80014c:	50                   	push   %eax
  80014d:	68 3f 34 80 00       	push   $0x80343f
  800152:	e8 6b 24 00 00       	call   8025c2 <sys_create_env>
  800157:	83 c4 10             	add    $0x10,%esp
  80015a:	89 45 d0             	mov    %eax,-0x30(%ebp)
	if (envIdProcessA == E_ENV_CREATION_ERROR || envIdProcessB == E_ENV_CREATION_ERROR)
  80015d:	83 7d d4 ee          	cmpl   $0xffffffee,-0x2c(%ebp)
  800161:	74 06                	je     800169 <_main+0x131>
  800163:	83 7d d0 ee          	cmpl   $0xffffffee,-0x30(%ebp)
  800167:	75 14                	jne    80017d <_main+0x145>
		panic("NO AVAILABLE ENVs...");
  800169:	83 ec 04             	sub    $0x4,%esp
  80016c:	68 49 34 80 00       	push   $0x803449
  800171:	6a 2b                	push   $0x2b
  800173:	68 5e 34 80 00       	push   $0x80345e
  800178:	e8 bc 03 00 00       	call   800539 <_panic>

	//Run the 2 processes
	sys_run_env(envIdProcessA);
  80017d:	83 ec 0c             	sub    $0xc,%esp
  800180:	ff 75 d4             	pushl  -0x2c(%ebp)
  800183:	e8 58 24 00 00       	call   8025e0 <sys_run_env>
  800188:	83 c4 10             	add    $0x10,%esp
	//env_sleep(10000);
	sys_run_env(envIdProcessB);
  80018b:	83 ec 0c             	sub    $0xc,%esp
  80018e:	ff 75 d0             	pushl  -0x30(%ebp)
  800191:	e8 4a 24 00 00       	call   8025e0 <sys_run_env>
  800196:	83 c4 10             	add    $0x10,%esp

	/*[5] BUSY-WAIT TILL FINISHING BOTH PROCESSES*/
	if (*useSem == 1)
  800199:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80019c:	8b 00                	mov    (%eax),%eax
  80019e:	83 f8 01             	cmp    $0x1,%eax
  8001a1:	75 1e                	jne    8001c1 <_main+0x189>
	{
		wait_semaphore(finished);
  8001a3:	83 ec 0c             	sub    $0xc,%esp
  8001a6:	ff 75 c0             	pushl  -0x40(%ebp)
  8001a9:	e8 a1 2f 00 00       	call   80314f <wait_semaphore>
  8001ae:	83 c4 10             	add    $0x10,%esp
		wait_semaphore(finished);
  8001b1:	83 ec 0c             	sub    $0xc,%esp
  8001b4:	ff 75 c0             	pushl  -0x40(%ebp)
  8001b7:	e8 93 2f 00 00       	call   80314f <wait_semaphore>
  8001bc:	83 c4 10             	add    $0x10,%esp
  8001bf:	eb 0b                	jmp    8001cc <_main+0x194>
	}
	else
	{
		while (*numOfFinished != 2) ;
  8001c1:	90                   	nop
  8001c2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001c5:	8b 00                	mov    (%eax),%eax
  8001c7:	83 f8 02             	cmp    $0x2,%eax
  8001ca:	75 f6                	jne    8001c2 <_main+0x18a>
	}

	/*[6] PRINT X*/
	atomic_cprintf("Final value of X = %d\n", *X);
  8001cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001cf:	8b 00                	mov    (%eax),%eax
  8001d1:	83 ec 08             	sub    $0x8,%esp
  8001d4:	50                   	push   %eax
  8001d5:	68 79 34 80 00       	push   $0x803479
  8001da:	e8 9a 06 00 00       	call   800879 <atomic_cprintf>
  8001df:	83 c4 10             	add    $0x10,%esp

	//ensure that X has the expected value (=11)
	if (*X != 11)
  8001e2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001e5:	8b 00                	mov    (%eax),%eax
  8001e7:	83 f8 0b             	cmp    $0xb,%eax
  8001ea:	74 14                	je     800200 <_main+0x1c8>
		panic("Final value of X is not correct. Semaphore and/or shared variables are not working correctly\n");
  8001ec:	83 ec 04             	sub    $0x4,%esp
  8001ef:	68 90 34 80 00       	push   $0x803490
  8001f4:	6a 42                	push   $0x42
  8001f6:	68 5e 34 80 00       	push   $0x80345e
  8001fb:	e8 39 03 00 00       	call   800539 <_panic>

	int32 parentenvID = sys_getparentenvid();
  800200:	e8 44 24 00 00       	call   802649 <sys_getparentenvid>
  800205:	89 45 cc             	mov    %eax,-0x34(%ebp)
	if(parentenvID > 0)
  800208:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  80020c:	0f 8e a2 00 00 00    	jle    8002b4 <_main+0x27c>
	{
		//Get the check-finishing counter
		int *AllFinish = NULL;
  800212:	c7 45 c8 00 00 00 00 	movl   $0x0,-0x38(%ebp)
		AllFinish = sget(parentenvID, "finishedCount") ;
  800219:	83 ec 08             	sub    $0x8,%esp
  80021c:	68 09 34 80 00       	push   $0x803409
  800221:	ff 75 cc             	pushl  -0x34(%ebp)
  800224:	e8 3c 1c 00 00       	call   801e65 <sget>
  800229:	83 c4 10             	add    $0x10,%esp
  80022c:	89 45 c8             	mov    %eax,-0x38(%ebp)

		//DISABLE the interrupt to ensure the env_free is done as a whole without preemption
		//to avoid context switch (due to clock interrupt) while freeing the env to prevent:
		//	1. context switching to a wrong process specially in the part of temporarily switching the CPU process for freeing shared variables
		//	2. changing the # free frames
		char changeIntCmd[100] = "__changeInterruptStatus__";
  80022f:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  800235:	bb ee 34 80 00       	mov    $0x8034ee,%ebx
  80023a:	ba 1a 00 00 00       	mov    $0x1a,%edx
  80023f:	89 c7                	mov    %eax,%edi
  800241:	89 de                	mov    %ebx,%esi
  800243:	89 d1                	mov    %edx,%ecx
  800245:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800247:	8d 95 72 ff ff ff    	lea    -0x8e(%ebp),%edx
  80024d:	b9 4a 00 00 00       	mov    $0x4a,%ecx
  800252:	b0 00                	mov    $0x0,%al
  800254:	89 d7                	mov    %edx,%edi
  800256:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(changeIntCmd, 0);
  800258:	83 ec 08             	sub    $0x8,%esp
  80025b:	6a 00                	push   $0x0
  80025d:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  800263:	50                   	push   %eax
  800264:	e8 c7 25 00 00       	call   802830 <sys_utilities>
  800269:	83 c4 10             	add    $0x10,%esp
		{
			sys_destroy_env(envIdProcessA);
  80026c:	83 ec 0c             	sub    $0xc,%esp
  80026f:	ff 75 d4             	pushl  -0x2c(%ebp)
  800272:	e8 85 23 00 00       	call   8025fc <sys_destroy_env>
  800277:	83 c4 10             	add    $0x10,%esp
			sys_destroy_env(envIdProcessB);
  80027a:	83 ec 0c             	sub    $0xc,%esp
  80027d:	ff 75 d0             	pushl  -0x30(%ebp)
  800280:	e8 77 23 00 00       	call   8025fc <sys_destroy_env>
  800285:	83 c4 10             	add    $0x10,%esp
		}
		sys_utilities(changeIntCmd, 1);
  800288:	83 ec 08             	sub    $0x8,%esp
  80028b:	6a 01                	push   $0x1
  80028d:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  800293:	50                   	push   %eax
  800294:	e8 97 25 00 00       	call   802830 <sys_utilities>
  800299:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80029c:	e8 17 21 00 00       	call   8023b8 <sys_lock_cons>
		{
			(*AllFinish)++ ;
  8002a1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8002a4:	8b 00                	mov    (%eax),%eax
  8002a6:	8d 50 01             	lea    0x1(%eax),%edx
  8002a9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8002ac:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  8002ae:	e8 1f 21 00 00       	call   8023d2 <sys_unlock_cons>
	}

	return;
  8002b3:	90                   	nop
  8002b4:	90                   	nop
}
  8002b5:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002b8:	5b                   	pop    %ebx
  8002b9:	5e                   	pop    %esi
  8002ba:	5f                   	pop    %edi
  8002bb:	5d                   	pop    %ebp
  8002bc:	c3                   	ret    

008002bd <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002bd:	55                   	push   %ebp
  8002be:	89 e5                	mov    %esp,%ebp
  8002c0:	57                   	push   %edi
  8002c1:	56                   	push   %esi
  8002c2:	53                   	push   %ebx
  8002c3:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002c9:	e8 62 23 00 00       	call   802630 <sys_getenvindex>
  8002ce:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002d1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002d4:	89 d0                	mov    %edx,%eax
  8002d6:	c1 e0 03             	shl    $0x3,%eax
  8002d9:	01 d0                	add    %edx,%eax
  8002db:	c1 e0 05             	shl    $0x5,%eax
  8002de:	01 d0                	add    %edx,%eax
  8002e0:	c1 e0 04             	shl    $0x4,%eax
  8002e3:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002e8:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002ed:	a1 20 40 80 00       	mov    0x804020,%eax
  8002f2:	8a 40 10             	mov    0x10(%eax),%al
  8002f5:	84 c0                	test   %al,%al
  8002f7:	74 0d                	je     800306 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002f9:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fe:	83 c0 10             	add    $0x10,%eax
  800301:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800306:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80030a:	7e 0a                	jle    800316 <libmain+0x59>
		binaryname = argv[0];
  80030c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80030f:	8b 00                	mov    (%eax),%eax
  800311:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800316:	83 ec 08             	sub    $0x8,%esp
  800319:	ff 75 0c             	pushl  0xc(%ebp)
  80031c:	ff 75 08             	pushl  0x8(%ebp)
  80031f:	e8 14 fd ff ff       	call   800038 <_main>
  800324:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800327:	a1 00 40 80 00       	mov    0x804000,%eax
  80032c:	85 c0                	test   %eax,%eax
  80032e:	0f 84 d3 01 00 00    	je     800507 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800334:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80033a:	bb cf 36 80 00       	mov    $0x8036cf,%ebx
  80033f:	ba 0e 00 00 00       	mov    $0xe,%edx
  800344:	89 c7                	mov    %eax,%edi
  800346:	89 de                	mov    %ebx,%esi
  800348:	89 d1                	mov    %edx,%ecx
  80034a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80034c:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800352:	b9 56 00 00 00       	mov    $0x56,%ecx
  800357:	b0 00                	mov    $0x0,%al
  800359:	89 d7                	mov    %edx,%edi
  80035b:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80035d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800364:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800367:	83 ec 08             	sub    $0x8,%esp
  80036a:	50                   	push   %eax
  80036b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800371:	50                   	push   %eax
  800372:	e8 b9 24 00 00       	call   802830 <sys_utilities>
  800377:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80037a:	e8 39 20 00 00       	call   8023b8 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80037f:	83 ec 0c             	sub    $0xc,%esp
  800382:	68 6c 35 80 00       	push   $0x80356c
  800387:	e8 7b 04 00 00       	call   800807 <cprintf>
  80038c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80038f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800392:	85 c0                	test   %eax,%eax
  800394:	74 58                	je     8003ee <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800396:	e8 b3 24 00 00       	call   80284e <sys_get_optimal_num_faults>
  80039b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80039e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003a4:	bb 33 37 80 00       	mov    $0x803733,%ebx
  8003a9:	ba 11 00 00 00       	mov    $0x11,%edx
  8003ae:	89 c7                	mov    %eax,%edi
  8003b0:	89 de                	mov    %ebx,%esi
  8003b2:	89 d1                	mov    %edx,%ecx
  8003b4:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003b6:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8003b9:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003be:	b0 00                	mov    $0x0,%al
  8003c0:	89 d7                	mov    %edx,%edi
  8003c2:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003c4:	83 ec 08             	sub    $0x8,%esp
  8003c7:	ff 75 dc             	pushl  -0x24(%ebp)
  8003ca:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003d0:	50                   	push   %eax
  8003d1:	e8 5a 24 00 00       	call   802830 <sys_utilities>
  8003d6:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003d9:	83 ec 08             	sub    $0x8,%esp
  8003dc:	ff 75 dc             	pushl  -0x24(%ebp)
  8003df:	68 94 35 80 00       	push   $0x803594
  8003e4:	e8 1e 04 00 00       	call   800807 <cprintf>
  8003e9:	83 c4 10             	add    $0x10,%esp
  8003ec:	eb 59                	jmp    800447 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003ee:	a1 20 40 80 00       	mov    0x804020,%eax
  8003f3:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8003f9:	a1 20 40 80 00       	mov    0x804020,%eax
  8003fe:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800404:	83 ec 04             	sub    $0x4,%esp
  800407:	52                   	push   %edx
  800408:	50                   	push   %eax
  800409:	68 b8 35 80 00       	push   $0x8035b8
  80040e:	e8 f4 03 00 00       	call   800807 <cprintf>
  800413:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800416:	a1 20 40 80 00       	mov    0x804020,%eax
  80041b:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800421:	a1 20 40 80 00       	mov    0x804020,%eax
  800426:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80042c:	a1 20 40 80 00       	mov    0x804020,%eax
  800431:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800437:	51                   	push   %ecx
  800438:	52                   	push   %edx
  800439:	50                   	push   %eax
  80043a:	68 e4 35 80 00       	push   $0x8035e4
  80043f:	e8 c3 03 00 00       	call   800807 <cprintf>
  800444:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800447:	a1 20 40 80 00       	mov    0x804020,%eax
  80044c:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800452:	83 ec 08             	sub    $0x8,%esp
  800455:	50                   	push   %eax
  800456:	68 41 36 80 00       	push   $0x803641
  80045b:	e8 a7 03 00 00       	call   800807 <cprintf>
  800460:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800463:	83 ec 0c             	sub    $0xc,%esp
  800466:	68 5a 36 80 00       	push   $0x80365a
  80046b:	e8 97 03 00 00       	call   800807 <cprintf>
  800470:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800473:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80047a:	eb 28                	jmp    8004a4 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80047c:	a1 20 40 80 00       	mov    0x804020,%eax
  800481:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800484:	81 c2 74 04 00 00    	add    $0x474,%edx
  80048a:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80048d:	83 ec 04             	sub    $0x4,%esp
  800490:	50                   	push   %eax
  800491:	ff 75 e4             	pushl  -0x1c(%ebp)
  800494:	68 76 36 80 00       	push   $0x803676
  800499:	e8 69 03 00 00       	call   800807 <cprintf>
  80049e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004a1:	ff 45 e4             	incl   -0x1c(%ebp)
  8004a4:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8004a8:	7e d2                	jle    80047c <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004aa:	83 ec 0c             	sub    $0xc,%esp
  8004ad:	68 85 36 80 00       	push   $0x803685
  8004b2:	e8 50 03 00 00       	call   800807 <cprintf>
  8004b7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004ba:	a1 20 40 80 00       	mov    0x804020,%eax
  8004bf:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8004c5:	83 ec 08             	sub    $0x8,%esp
  8004c8:	50                   	push   %eax
  8004c9:	68 8c 36 80 00       	push   $0x80368c
  8004ce:	e8 34 03 00 00       	call   800807 <cprintf>
  8004d3:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004d6:	a1 20 40 80 00       	mov    0x804020,%eax
  8004db:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8004e1:	83 ec 08             	sub    $0x8,%esp
  8004e4:	50                   	push   %eax
  8004e5:	68 ac 36 80 00       	push   $0x8036ac
  8004ea:	e8 18 03 00 00       	call   800807 <cprintf>
  8004ef:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004f2:	83 ec 0c             	sub    $0xc,%esp
  8004f5:	68 6c 35 80 00       	push   $0x80356c
  8004fa:	e8 08 03 00 00       	call   800807 <cprintf>
  8004ff:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800502:	e8 cb 1e 00 00       	call   8023d2 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800507:	e8 1f 00 00 00       	call   80052b <exit>
}
  80050c:	90                   	nop
  80050d:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800510:	5b                   	pop    %ebx
  800511:	5e                   	pop    %esi
  800512:	5f                   	pop    %edi
  800513:	5d                   	pop    %ebp
  800514:	c3                   	ret    

00800515 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800515:	55                   	push   %ebp
  800516:	89 e5                	mov    %esp,%ebp
  800518:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80051b:	83 ec 0c             	sub    $0xc,%esp
  80051e:	6a 00                	push   $0x0
  800520:	e8 d7 20 00 00       	call   8025fc <sys_destroy_env>
  800525:	83 c4 10             	add    $0x10,%esp
}
  800528:	90                   	nop
  800529:	c9                   	leave  
  80052a:	c3                   	ret    

0080052b <exit>:

void
exit(void)
{
  80052b:	55                   	push   %ebp
  80052c:	89 e5                	mov    %esp,%ebp
  80052e:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800531:	e8 2c 21 00 00       	call   802662 <sys_exit_env>
}
  800536:	90                   	nop
  800537:	c9                   	leave  
  800538:	c3                   	ret    

00800539 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800539:	55                   	push   %ebp
  80053a:	89 e5                	mov    %esp,%ebp
  80053c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80053f:	8d 45 10             	lea    0x10(%ebp),%eax
  800542:	83 c0 04             	add    $0x4,%eax
  800545:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800548:	a1 28 41 90 00       	mov    0x904128,%eax
  80054d:	85 c0                	test   %eax,%eax
  80054f:	74 16                	je     800567 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800551:	a1 28 41 90 00       	mov    0x904128,%eax
  800556:	83 ec 08             	sub    $0x8,%esp
  800559:	50                   	push   %eax
  80055a:	68 98 37 80 00       	push   $0x803798
  80055f:	e8 a3 02 00 00       	call   800807 <cprintf>
  800564:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800567:	a1 04 40 80 00       	mov    0x804004,%eax
  80056c:	83 ec 0c             	sub    $0xc,%esp
  80056f:	ff 75 0c             	pushl  0xc(%ebp)
  800572:	ff 75 08             	pushl  0x8(%ebp)
  800575:	50                   	push   %eax
  800576:	68 a0 37 80 00       	push   $0x8037a0
  80057b:	6a 74                	push   $0x74
  80057d:	e8 b2 02 00 00       	call   800834 <cprintf_colored>
  800582:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800585:	8b 45 10             	mov    0x10(%ebp),%eax
  800588:	83 ec 08             	sub    $0x8,%esp
  80058b:	ff 75 f4             	pushl  -0xc(%ebp)
  80058e:	50                   	push   %eax
  80058f:	e8 04 02 00 00       	call   800798 <vcprintf>
  800594:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800597:	83 ec 08             	sub    $0x8,%esp
  80059a:	6a 00                	push   $0x0
  80059c:	68 c8 37 80 00       	push   $0x8037c8
  8005a1:	e8 f2 01 00 00       	call   800798 <vcprintf>
  8005a6:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8005a9:	e8 7d ff ff ff       	call   80052b <exit>

	// should not return here
	while (1) ;
  8005ae:	eb fe                	jmp    8005ae <_panic+0x75>

008005b0 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8005b0:	55                   	push   %ebp
  8005b1:	89 e5                	mov    %esp,%ebp
  8005b3:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8005b6:	a1 20 40 80 00       	mov    0x804020,%eax
  8005bb:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005c4:	39 c2                	cmp    %eax,%edx
  8005c6:	74 14                	je     8005dc <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005c8:	83 ec 04             	sub    $0x4,%esp
  8005cb:	68 cc 37 80 00       	push   $0x8037cc
  8005d0:	6a 26                	push   $0x26
  8005d2:	68 18 38 80 00       	push   $0x803818
  8005d7:	e8 5d ff ff ff       	call   800539 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005dc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005e3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005ea:	e9 c5 00 00 00       	jmp    8006b4 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005f2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fc:	01 d0                	add    %edx,%eax
  8005fe:	8b 00                	mov    (%eax),%eax
  800600:	85 c0                	test   %eax,%eax
  800602:	75 08                	jne    80060c <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800604:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800607:	e9 a5 00 00 00       	jmp    8006b1 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80060c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800613:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80061a:	eb 69                	jmp    800685 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80061c:	a1 20 40 80 00       	mov    0x804020,%eax
  800621:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800627:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80062a:	89 d0                	mov    %edx,%eax
  80062c:	01 c0                	add    %eax,%eax
  80062e:	01 d0                	add    %edx,%eax
  800630:	c1 e0 03             	shl    $0x3,%eax
  800633:	01 c8                	add    %ecx,%eax
  800635:	8a 40 04             	mov    0x4(%eax),%al
  800638:	84 c0                	test   %al,%al
  80063a:	75 46                	jne    800682 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80063c:	a1 20 40 80 00       	mov    0x804020,%eax
  800641:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800647:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80064a:	89 d0                	mov    %edx,%eax
  80064c:	01 c0                	add    %eax,%eax
  80064e:	01 d0                	add    %edx,%eax
  800650:	c1 e0 03             	shl    $0x3,%eax
  800653:	01 c8                	add    %ecx,%eax
  800655:	8b 00                	mov    (%eax),%eax
  800657:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80065a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80065d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800662:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800664:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800667:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80066e:	8b 45 08             	mov    0x8(%ebp),%eax
  800671:	01 c8                	add    %ecx,%eax
  800673:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800675:	39 c2                	cmp    %eax,%edx
  800677:	75 09                	jne    800682 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800679:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800680:	eb 15                	jmp    800697 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800682:	ff 45 e8             	incl   -0x18(%ebp)
  800685:	a1 20 40 80 00       	mov    0x804020,%eax
  80068a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800690:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800693:	39 c2                	cmp    %eax,%edx
  800695:	77 85                	ja     80061c <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800697:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80069b:	75 14                	jne    8006b1 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80069d:	83 ec 04             	sub    $0x4,%esp
  8006a0:	68 24 38 80 00       	push   $0x803824
  8006a5:	6a 3a                	push   $0x3a
  8006a7:	68 18 38 80 00       	push   $0x803818
  8006ac:	e8 88 fe ff ff       	call   800539 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8006b1:	ff 45 f0             	incl   -0x10(%ebp)
  8006b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006b7:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8006ba:	0f 8c 2f ff ff ff    	jl     8005ef <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006c0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006c7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006ce:	eb 26                	jmp    8006f6 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006d0:	a1 20 40 80 00       	mov    0x804020,%eax
  8006d5:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006db:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006de:	89 d0                	mov    %edx,%eax
  8006e0:	01 c0                	add    %eax,%eax
  8006e2:	01 d0                	add    %edx,%eax
  8006e4:	c1 e0 03             	shl    $0x3,%eax
  8006e7:	01 c8                	add    %ecx,%eax
  8006e9:	8a 40 04             	mov    0x4(%eax),%al
  8006ec:	3c 01                	cmp    $0x1,%al
  8006ee:	75 03                	jne    8006f3 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006f0:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006f3:	ff 45 e0             	incl   -0x20(%ebp)
  8006f6:	a1 20 40 80 00       	mov    0x804020,%eax
  8006fb:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800701:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800704:	39 c2                	cmp    %eax,%edx
  800706:	77 c8                	ja     8006d0 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800708:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80070b:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80070e:	74 14                	je     800724 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800710:	83 ec 04             	sub    $0x4,%esp
  800713:	68 78 38 80 00       	push   $0x803878
  800718:	6a 44                	push   $0x44
  80071a:	68 18 38 80 00       	push   $0x803818
  80071f:	e8 15 fe ff ff       	call   800539 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800724:	90                   	nop
  800725:	c9                   	leave  
  800726:	c3                   	ret    

00800727 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800727:	55                   	push   %ebp
  800728:	89 e5                	mov    %esp,%ebp
  80072a:	53                   	push   %ebx
  80072b:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80072e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800731:	8b 00                	mov    (%eax),%eax
  800733:	8d 48 01             	lea    0x1(%eax),%ecx
  800736:	8b 55 0c             	mov    0xc(%ebp),%edx
  800739:	89 0a                	mov    %ecx,(%edx)
  80073b:	8b 55 08             	mov    0x8(%ebp),%edx
  80073e:	88 d1                	mov    %dl,%cl
  800740:	8b 55 0c             	mov    0xc(%ebp),%edx
  800743:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800747:	8b 45 0c             	mov    0xc(%ebp),%eax
  80074a:	8b 00                	mov    (%eax),%eax
  80074c:	3d ff 00 00 00       	cmp    $0xff,%eax
  800751:	75 30                	jne    800783 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800753:	8b 15 2c 41 90 00    	mov    0x90412c,%edx
  800759:	a0 40 40 90 00       	mov    0x904040,%al
  80075e:	0f b6 c0             	movzbl %al,%eax
  800761:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800764:	8b 09                	mov    (%ecx),%ecx
  800766:	89 cb                	mov    %ecx,%ebx
  800768:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80076b:	83 c1 08             	add    $0x8,%ecx
  80076e:	52                   	push   %edx
  80076f:	50                   	push   %eax
  800770:	53                   	push   %ebx
  800771:	51                   	push   %ecx
  800772:	e8 fd 1b 00 00       	call   802374 <sys_cputs>
  800777:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80077a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80077d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800783:	8b 45 0c             	mov    0xc(%ebp),%eax
  800786:	8b 40 04             	mov    0x4(%eax),%eax
  800789:	8d 50 01             	lea    0x1(%eax),%edx
  80078c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80078f:	89 50 04             	mov    %edx,0x4(%eax)
}
  800792:	90                   	nop
  800793:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800796:	c9                   	leave  
  800797:	c3                   	ret    

00800798 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800798:	55                   	push   %ebp
  800799:	89 e5                	mov    %esp,%ebp
  80079b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8007a1:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8007a8:	00 00 00 
	b.cnt = 0;
  8007ab:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8007b2:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8007b5:	ff 75 0c             	pushl  0xc(%ebp)
  8007b8:	ff 75 08             	pushl  0x8(%ebp)
  8007bb:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007c1:	50                   	push   %eax
  8007c2:	68 27 07 80 00       	push   $0x800727
  8007c7:	e8 5a 02 00 00       	call   800a26 <vprintfmt>
  8007cc:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007cf:	8b 15 2c 41 90 00    	mov    0x90412c,%edx
  8007d5:	a0 40 40 90 00       	mov    0x904040,%al
  8007da:	0f b6 c0             	movzbl %al,%eax
  8007dd:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007e3:	52                   	push   %edx
  8007e4:	50                   	push   %eax
  8007e5:	51                   	push   %ecx
  8007e6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007ec:	83 c0 08             	add    $0x8,%eax
  8007ef:	50                   	push   %eax
  8007f0:	e8 7f 1b 00 00       	call   802374 <sys_cputs>
  8007f5:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007f8:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
	return b.cnt;
  8007ff:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800805:	c9                   	leave  
  800806:	c3                   	ret    

00800807 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800807:	55                   	push   %ebp
  800808:	89 e5                	mov    %esp,%ebp
  80080a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80080d:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	va_start(ap, fmt);
  800814:	8d 45 0c             	lea    0xc(%ebp),%eax
  800817:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80081a:	8b 45 08             	mov    0x8(%ebp),%eax
  80081d:	83 ec 08             	sub    $0x8,%esp
  800820:	ff 75 f4             	pushl  -0xc(%ebp)
  800823:	50                   	push   %eax
  800824:	e8 6f ff ff ff       	call   800798 <vcprintf>
  800829:	83 c4 10             	add    $0x10,%esp
  80082c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80082f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800832:	c9                   	leave  
  800833:	c3                   	ret    

00800834 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800834:	55                   	push   %ebp
  800835:	89 e5                	mov    %esp,%ebp
  800837:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80083a:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800841:	8b 45 08             	mov    0x8(%ebp),%eax
  800844:	c1 e0 08             	shl    $0x8,%eax
  800847:	a3 2c 41 90 00       	mov    %eax,0x90412c
	va_start(ap, fmt);
  80084c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80084f:	83 c0 04             	add    $0x4,%eax
  800852:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800855:	8b 45 0c             	mov    0xc(%ebp),%eax
  800858:	83 ec 08             	sub    $0x8,%esp
  80085b:	ff 75 f4             	pushl  -0xc(%ebp)
  80085e:	50                   	push   %eax
  80085f:	e8 34 ff ff ff       	call   800798 <vcprintf>
  800864:	83 c4 10             	add    $0x10,%esp
  800867:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80086a:	c7 05 2c 41 90 00 00 	movl   $0x700,0x90412c
  800871:	07 00 00 

	return cnt;
  800874:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800877:	c9                   	leave  
  800878:	c3                   	ret    

00800879 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800879:	55                   	push   %ebp
  80087a:	89 e5                	mov    %esp,%ebp
  80087c:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80087f:	e8 34 1b 00 00       	call   8023b8 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800884:	8d 45 0c             	lea    0xc(%ebp),%eax
  800887:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80088a:	8b 45 08             	mov    0x8(%ebp),%eax
  80088d:	83 ec 08             	sub    $0x8,%esp
  800890:	ff 75 f4             	pushl  -0xc(%ebp)
  800893:	50                   	push   %eax
  800894:	e8 ff fe ff ff       	call   800798 <vcprintf>
  800899:	83 c4 10             	add    $0x10,%esp
  80089c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80089f:	e8 2e 1b 00 00       	call   8023d2 <sys_unlock_cons>
	return cnt;
  8008a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008a7:	c9                   	leave  
  8008a8:	c3                   	ret    

008008a9 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8008a9:	55                   	push   %ebp
  8008aa:	89 e5                	mov    %esp,%ebp
  8008ac:	53                   	push   %ebx
  8008ad:	83 ec 14             	sub    $0x14,%esp
  8008b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8008b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008bc:	8b 45 18             	mov    0x18(%ebp),%eax
  8008bf:	ba 00 00 00 00       	mov    $0x0,%edx
  8008c4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008c7:	77 55                	ja     80091e <printnum+0x75>
  8008c9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008cc:	72 05                	jb     8008d3 <printnum+0x2a>
  8008ce:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008d1:	77 4b                	ja     80091e <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008d3:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008d6:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008d9:	8b 45 18             	mov    0x18(%ebp),%eax
  8008dc:	ba 00 00 00 00       	mov    $0x0,%edx
  8008e1:	52                   	push   %edx
  8008e2:	50                   	push   %eax
  8008e3:	ff 75 f4             	pushl  -0xc(%ebp)
  8008e6:	ff 75 f0             	pushl  -0x10(%ebp)
  8008e9:	e8 a2 28 00 00       	call   803190 <__udivdi3>
  8008ee:	83 c4 10             	add    $0x10,%esp
  8008f1:	83 ec 04             	sub    $0x4,%esp
  8008f4:	ff 75 20             	pushl  0x20(%ebp)
  8008f7:	53                   	push   %ebx
  8008f8:	ff 75 18             	pushl  0x18(%ebp)
  8008fb:	52                   	push   %edx
  8008fc:	50                   	push   %eax
  8008fd:	ff 75 0c             	pushl  0xc(%ebp)
  800900:	ff 75 08             	pushl  0x8(%ebp)
  800903:	e8 a1 ff ff ff       	call   8008a9 <printnum>
  800908:	83 c4 20             	add    $0x20,%esp
  80090b:	eb 1a                	jmp    800927 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80090d:	83 ec 08             	sub    $0x8,%esp
  800910:	ff 75 0c             	pushl  0xc(%ebp)
  800913:	ff 75 20             	pushl  0x20(%ebp)
  800916:	8b 45 08             	mov    0x8(%ebp),%eax
  800919:	ff d0                	call   *%eax
  80091b:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80091e:	ff 4d 1c             	decl   0x1c(%ebp)
  800921:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800925:	7f e6                	jg     80090d <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800927:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80092a:	bb 00 00 00 00       	mov    $0x0,%ebx
  80092f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800932:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800935:	53                   	push   %ebx
  800936:	51                   	push   %ecx
  800937:	52                   	push   %edx
  800938:	50                   	push   %eax
  800939:	e8 62 29 00 00       	call   8032a0 <__umoddi3>
  80093e:	83 c4 10             	add    $0x10,%esp
  800941:	05 f4 3a 80 00       	add    $0x803af4,%eax
  800946:	8a 00                	mov    (%eax),%al
  800948:	0f be c0             	movsbl %al,%eax
  80094b:	83 ec 08             	sub    $0x8,%esp
  80094e:	ff 75 0c             	pushl  0xc(%ebp)
  800951:	50                   	push   %eax
  800952:	8b 45 08             	mov    0x8(%ebp),%eax
  800955:	ff d0                	call   *%eax
  800957:	83 c4 10             	add    $0x10,%esp
}
  80095a:	90                   	nop
  80095b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80095e:	c9                   	leave  
  80095f:	c3                   	ret    

00800960 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800960:	55                   	push   %ebp
  800961:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800963:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800967:	7e 1c                	jle    800985 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800969:	8b 45 08             	mov    0x8(%ebp),%eax
  80096c:	8b 00                	mov    (%eax),%eax
  80096e:	8d 50 08             	lea    0x8(%eax),%edx
  800971:	8b 45 08             	mov    0x8(%ebp),%eax
  800974:	89 10                	mov    %edx,(%eax)
  800976:	8b 45 08             	mov    0x8(%ebp),%eax
  800979:	8b 00                	mov    (%eax),%eax
  80097b:	83 e8 08             	sub    $0x8,%eax
  80097e:	8b 50 04             	mov    0x4(%eax),%edx
  800981:	8b 00                	mov    (%eax),%eax
  800983:	eb 40                	jmp    8009c5 <getuint+0x65>
	else if (lflag)
  800985:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800989:	74 1e                	je     8009a9 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80098b:	8b 45 08             	mov    0x8(%ebp),%eax
  80098e:	8b 00                	mov    (%eax),%eax
  800990:	8d 50 04             	lea    0x4(%eax),%edx
  800993:	8b 45 08             	mov    0x8(%ebp),%eax
  800996:	89 10                	mov    %edx,(%eax)
  800998:	8b 45 08             	mov    0x8(%ebp),%eax
  80099b:	8b 00                	mov    (%eax),%eax
  80099d:	83 e8 04             	sub    $0x4,%eax
  8009a0:	8b 00                	mov    (%eax),%eax
  8009a2:	ba 00 00 00 00       	mov    $0x0,%edx
  8009a7:	eb 1c                	jmp    8009c5 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8009a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ac:	8b 00                	mov    (%eax),%eax
  8009ae:	8d 50 04             	lea    0x4(%eax),%edx
  8009b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b4:	89 10                	mov    %edx,(%eax)
  8009b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b9:	8b 00                	mov    (%eax),%eax
  8009bb:	83 e8 04             	sub    $0x4,%eax
  8009be:	8b 00                	mov    (%eax),%eax
  8009c0:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009c5:	5d                   	pop    %ebp
  8009c6:	c3                   	ret    

008009c7 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009c7:	55                   	push   %ebp
  8009c8:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009ca:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009ce:	7e 1c                	jle    8009ec <getint+0x25>
		return va_arg(*ap, long long);
  8009d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d3:	8b 00                	mov    (%eax),%eax
  8009d5:	8d 50 08             	lea    0x8(%eax),%edx
  8009d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009db:	89 10                	mov    %edx,(%eax)
  8009dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e0:	8b 00                	mov    (%eax),%eax
  8009e2:	83 e8 08             	sub    $0x8,%eax
  8009e5:	8b 50 04             	mov    0x4(%eax),%edx
  8009e8:	8b 00                	mov    (%eax),%eax
  8009ea:	eb 38                	jmp    800a24 <getint+0x5d>
	else if (lflag)
  8009ec:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009f0:	74 1a                	je     800a0c <getint+0x45>
		return va_arg(*ap, long);
  8009f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f5:	8b 00                	mov    (%eax),%eax
  8009f7:	8d 50 04             	lea    0x4(%eax),%edx
  8009fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fd:	89 10                	mov    %edx,(%eax)
  8009ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800a02:	8b 00                	mov    (%eax),%eax
  800a04:	83 e8 04             	sub    $0x4,%eax
  800a07:	8b 00                	mov    (%eax),%eax
  800a09:	99                   	cltd   
  800a0a:	eb 18                	jmp    800a24 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800a0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0f:	8b 00                	mov    (%eax),%eax
  800a11:	8d 50 04             	lea    0x4(%eax),%edx
  800a14:	8b 45 08             	mov    0x8(%ebp),%eax
  800a17:	89 10                	mov    %edx,(%eax)
  800a19:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1c:	8b 00                	mov    (%eax),%eax
  800a1e:	83 e8 04             	sub    $0x4,%eax
  800a21:	8b 00                	mov    (%eax),%eax
  800a23:	99                   	cltd   
}
  800a24:	5d                   	pop    %ebp
  800a25:	c3                   	ret    

00800a26 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a26:	55                   	push   %ebp
  800a27:	89 e5                	mov    %esp,%ebp
  800a29:	56                   	push   %esi
  800a2a:	53                   	push   %ebx
  800a2b:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a2e:	eb 17                	jmp    800a47 <vprintfmt+0x21>
			if (ch == '\0')
  800a30:	85 db                	test   %ebx,%ebx
  800a32:	0f 84 c1 03 00 00    	je     800df9 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a38:	83 ec 08             	sub    $0x8,%esp
  800a3b:	ff 75 0c             	pushl  0xc(%ebp)
  800a3e:	53                   	push   %ebx
  800a3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a42:	ff d0                	call   *%eax
  800a44:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a47:	8b 45 10             	mov    0x10(%ebp),%eax
  800a4a:	8d 50 01             	lea    0x1(%eax),%edx
  800a4d:	89 55 10             	mov    %edx,0x10(%ebp)
  800a50:	8a 00                	mov    (%eax),%al
  800a52:	0f b6 d8             	movzbl %al,%ebx
  800a55:	83 fb 25             	cmp    $0x25,%ebx
  800a58:	75 d6                	jne    800a30 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a5a:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a5e:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a65:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a6c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a73:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a7a:	8b 45 10             	mov    0x10(%ebp),%eax
  800a7d:	8d 50 01             	lea    0x1(%eax),%edx
  800a80:	89 55 10             	mov    %edx,0x10(%ebp)
  800a83:	8a 00                	mov    (%eax),%al
  800a85:	0f b6 d8             	movzbl %al,%ebx
  800a88:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a8b:	83 f8 5b             	cmp    $0x5b,%eax
  800a8e:	0f 87 3d 03 00 00    	ja     800dd1 <vprintfmt+0x3ab>
  800a94:	8b 04 85 18 3b 80 00 	mov    0x803b18(,%eax,4),%eax
  800a9b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a9d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800aa1:	eb d7                	jmp    800a7a <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800aa3:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800aa7:	eb d1                	jmp    800a7a <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800aa9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800ab0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ab3:	89 d0                	mov    %edx,%eax
  800ab5:	c1 e0 02             	shl    $0x2,%eax
  800ab8:	01 d0                	add    %edx,%eax
  800aba:	01 c0                	add    %eax,%eax
  800abc:	01 d8                	add    %ebx,%eax
  800abe:	83 e8 30             	sub    $0x30,%eax
  800ac1:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800ac4:	8b 45 10             	mov    0x10(%ebp),%eax
  800ac7:	8a 00                	mov    (%eax),%al
  800ac9:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800acc:	83 fb 2f             	cmp    $0x2f,%ebx
  800acf:	7e 3e                	jle    800b0f <vprintfmt+0xe9>
  800ad1:	83 fb 39             	cmp    $0x39,%ebx
  800ad4:	7f 39                	jg     800b0f <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ad6:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800ad9:	eb d5                	jmp    800ab0 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800adb:	8b 45 14             	mov    0x14(%ebp),%eax
  800ade:	83 c0 04             	add    $0x4,%eax
  800ae1:	89 45 14             	mov    %eax,0x14(%ebp)
  800ae4:	8b 45 14             	mov    0x14(%ebp),%eax
  800ae7:	83 e8 04             	sub    $0x4,%eax
  800aea:	8b 00                	mov    (%eax),%eax
  800aec:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800aef:	eb 1f                	jmp    800b10 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800af1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800af5:	79 83                	jns    800a7a <vprintfmt+0x54>
				width = 0;
  800af7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800afe:	e9 77 ff ff ff       	jmp    800a7a <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800b03:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800b0a:	e9 6b ff ff ff       	jmp    800a7a <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800b0f:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800b10:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b14:	0f 89 60 ff ff ff    	jns    800a7a <vprintfmt+0x54>
				width = precision, precision = -1;
  800b1a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b1d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b20:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b27:	e9 4e ff ff ff       	jmp    800a7a <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b2c:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b2f:	e9 46 ff ff ff       	jmp    800a7a <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b34:	8b 45 14             	mov    0x14(%ebp),%eax
  800b37:	83 c0 04             	add    $0x4,%eax
  800b3a:	89 45 14             	mov    %eax,0x14(%ebp)
  800b3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b40:	83 e8 04             	sub    $0x4,%eax
  800b43:	8b 00                	mov    (%eax),%eax
  800b45:	83 ec 08             	sub    $0x8,%esp
  800b48:	ff 75 0c             	pushl  0xc(%ebp)
  800b4b:	50                   	push   %eax
  800b4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4f:	ff d0                	call   *%eax
  800b51:	83 c4 10             	add    $0x10,%esp
			break;
  800b54:	e9 9b 02 00 00       	jmp    800df4 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b59:	8b 45 14             	mov    0x14(%ebp),%eax
  800b5c:	83 c0 04             	add    $0x4,%eax
  800b5f:	89 45 14             	mov    %eax,0x14(%ebp)
  800b62:	8b 45 14             	mov    0x14(%ebp),%eax
  800b65:	83 e8 04             	sub    $0x4,%eax
  800b68:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b6a:	85 db                	test   %ebx,%ebx
  800b6c:	79 02                	jns    800b70 <vprintfmt+0x14a>
				err = -err;
  800b6e:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b70:	83 fb 64             	cmp    $0x64,%ebx
  800b73:	7f 0b                	jg     800b80 <vprintfmt+0x15a>
  800b75:	8b 34 9d 60 39 80 00 	mov    0x803960(,%ebx,4),%esi
  800b7c:	85 f6                	test   %esi,%esi
  800b7e:	75 19                	jne    800b99 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b80:	53                   	push   %ebx
  800b81:	68 05 3b 80 00       	push   $0x803b05
  800b86:	ff 75 0c             	pushl  0xc(%ebp)
  800b89:	ff 75 08             	pushl  0x8(%ebp)
  800b8c:	e8 70 02 00 00       	call   800e01 <printfmt>
  800b91:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b94:	e9 5b 02 00 00       	jmp    800df4 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b99:	56                   	push   %esi
  800b9a:	68 0e 3b 80 00       	push   $0x803b0e
  800b9f:	ff 75 0c             	pushl  0xc(%ebp)
  800ba2:	ff 75 08             	pushl  0x8(%ebp)
  800ba5:	e8 57 02 00 00       	call   800e01 <printfmt>
  800baa:	83 c4 10             	add    $0x10,%esp
			break;
  800bad:	e9 42 02 00 00       	jmp    800df4 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800bb2:	8b 45 14             	mov    0x14(%ebp),%eax
  800bb5:	83 c0 04             	add    $0x4,%eax
  800bb8:	89 45 14             	mov    %eax,0x14(%ebp)
  800bbb:	8b 45 14             	mov    0x14(%ebp),%eax
  800bbe:	83 e8 04             	sub    $0x4,%eax
  800bc1:	8b 30                	mov    (%eax),%esi
  800bc3:	85 f6                	test   %esi,%esi
  800bc5:	75 05                	jne    800bcc <vprintfmt+0x1a6>
				p = "(null)";
  800bc7:	be 11 3b 80 00       	mov    $0x803b11,%esi
			if (width > 0 && padc != '-')
  800bcc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bd0:	7e 6d                	jle    800c3f <vprintfmt+0x219>
  800bd2:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800bd6:	74 67                	je     800c3f <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800bd8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bdb:	83 ec 08             	sub    $0x8,%esp
  800bde:	50                   	push   %eax
  800bdf:	56                   	push   %esi
  800be0:	e8 1e 03 00 00       	call   800f03 <strnlen>
  800be5:	83 c4 10             	add    $0x10,%esp
  800be8:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800beb:	eb 16                	jmp    800c03 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bed:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bf1:	83 ec 08             	sub    $0x8,%esp
  800bf4:	ff 75 0c             	pushl  0xc(%ebp)
  800bf7:	50                   	push   %eax
  800bf8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfb:	ff d0                	call   *%eax
  800bfd:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800c00:	ff 4d e4             	decl   -0x1c(%ebp)
  800c03:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c07:	7f e4                	jg     800bed <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c09:	eb 34                	jmp    800c3f <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800c0b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800c0f:	74 1c                	je     800c2d <vprintfmt+0x207>
  800c11:	83 fb 1f             	cmp    $0x1f,%ebx
  800c14:	7e 05                	jle    800c1b <vprintfmt+0x1f5>
  800c16:	83 fb 7e             	cmp    $0x7e,%ebx
  800c19:	7e 12                	jle    800c2d <vprintfmt+0x207>
					putch('?', putdat);
  800c1b:	83 ec 08             	sub    $0x8,%esp
  800c1e:	ff 75 0c             	pushl  0xc(%ebp)
  800c21:	6a 3f                	push   $0x3f
  800c23:	8b 45 08             	mov    0x8(%ebp),%eax
  800c26:	ff d0                	call   *%eax
  800c28:	83 c4 10             	add    $0x10,%esp
  800c2b:	eb 0f                	jmp    800c3c <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c2d:	83 ec 08             	sub    $0x8,%esp
  800c30:	ff 75 0c             	pushl  0xc(%ebp)
  800c33:	53                   	push   %ebx
  800c34:	8b 45 08             	mov    0x8(%ebp),%eax
  800c37:	ff d0                	call   *%eax
  800c39:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c3c:	ff 4d e4             	decl   -0x1c(%ebp)
  800c3f:	89 f0                	mov    %esi,%eax
  800c41:	8d 70 01             	lea    0x1(%eax),%esi
  800c44:	8a 00                	mov    (%eax),%al
  800c46:	0f be d8             	movsbl %al,%ebx
  800c49:	85 db                	test   %ebx,%ebx
  800c4b:	74 24                	je     800c71 <vprintfmt+0x24b>
  800c4d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c51:	78 b8                	js     800c0b <vprintfmt+0x1e5>
  800c53:	ff 4d e0             	decl   -0x20(%ebp)
  800c56:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c5a:	79 af                	jns    800c0b <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c5c:	eb 13                	jmp    800c71 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c5e:	83 ec 08             	sub    $0x8,%esp
  800c61:	ff 75 0c             	pushl  0xc(%ebp)
  800c64:	6a 20                	push   $0x20
  800c66:	8b 45 08             	mov    0x8(%ebp),%eax
  800c69:	ff d0                	call   *%eax
  800c6b:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c6e:	ff 4d e4             	decl   -0x1c(%ebp)
  800c71:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c75:	7f e7                	jg     800c5e <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c77:	e9 78 01 00 00       	jmp    800df4 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c7c:	83 ec 08             	sub    $0x8,%esp
  800c7f:	ff 75 e8             	pushl  -0x18(%ebp)
  800c82:	8d 45 14             	lea    0x14(%ebp),%eax
  800c85:	50                   	push   %eax
  800c86:	e8 3c fd ff ff       	call   8009c7 <getint>
  800c8b:	83 c4 10             	add    $0x10,%esp
  800c8e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c91:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c97:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c9a:	85 d2                	test   %edx,%edx
  800c9c:	79 23                	jns    800cc1 <vprintfmt+0x29b>
				putch('-', putdat);
  800c9e:	83 ec 08             	sub    $0x8,%esp
  800ca1:	ff 75 0c             	pushl  0xc(%ebp)
  800ca4:	6a 2d                	push   $0x2d
  800ca6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca9:	ff d0                	call   *%eax
  800cab:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800cae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cb1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cb4:	f7 d8                	neg    %eax
  800cb6:	83 d2 00             	adc    $0x0,%edx
  800cb9:	f7 da                	neg    %edx
  800cbb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cbe:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800cc1:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cc8:	e9 bc 00 00 00       	jmp    800d89 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ccd:	83 ec 08             	sub    $0x8,%esp
  800cd0:	ff 75 e8             	pushl  -0x18(%ebp)
  800cd3:	8d 45 14             	lea    0x14(%ebp),%eax
  800cd6:	50                   	push   %eax
  800cd7:	e8 84 fc ff ff       	call   800960 <getuint>
  800cdc:	83 c4 10             	add    $0x10,%esp
  800cdf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ce2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ce5:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cec:	e9 98 00 00 00       	jmp    800d89 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cf1:	83 ec 08             	sub    $0x8,%esp
  800cf4:	ff 75 0c             	pushl  0xc(%ebp)
  800cf7:	6a 58                	push   $0x58
  800cf9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfc:	ff d0                	call   *%eax
  800cfe:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d01:	83 ec 08             	sub    $0x8,%esp
  800d04:	ff 75 0c             	pushl  0xc(%ebp)
  800d07:	6a 58                	push   $0x58
  800d09:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0c:	ff d0                	call   *%eax
  800d0e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d11:	83 ec 08             	sub    $0x8,%esp
  800d14:	ff 75 0c             	pushl  0xc(%ebp)
  800d17:	6a 58                	push   $0x58
  800d19:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1c:	ff d0                	call   *%eax
  800d1e:	83 c4 10             	add    $0x10,%esp
			break;
  800d21:	e9 ce 00 00 00       	jmp    800df4 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d26:	83 ec 08             	sub    $0x8,%esp
  800d29:	ff 75 0c             	pushl  0xc(%ebp)
  800d2c:	6a 30                	push   $0x30
  800d2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d31:	ff d0                	call   *%eax
  800d33:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d36:	83 ec 08             	sub    $0x8,%esp
  800d39:	ff 75 0c             	pushl  0xc(%ebp)
  800d3c:	6a 78                	push   $0x78
  800d3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d41:	ff d0                	call   *%eax
  800d43:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d46:	8b 45 14             	mov    0x14(%ebp),%eax
  800d49:	83 c0 04             	add    $0x4,%eax
  800d4c:	89 45 14             	mov    %eax,0x14(%ebp)
  800d4f:	8b 45 14             	mov    0x14(%ebp),%eax
  800d52:	83 e8 04             	sub    $0x4,%eax
  800d55:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d57:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d5a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d61:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d68:	eb 1f                	jmp    800d89 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d6a:	83 ec 08             	sub    $0x8,%esp
  800d6d:	ff 75 e8             	pushl  -0x18(%ebp)
  800d70:	8d 45 14             	lea    0x14(%ebp),%eax
  800d73:	50                   	push   %eax
  800d74:	e8 e7 fb ff ff       	call   800960 <getuint>
  800d79:	83 c4 10             	add    $0x10,%esp
  800d7c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d7f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d82:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d89:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d8d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d90:	83 ec 04             	sub    $0x4,%esp
  800d93:	52                   	push   %edx
  800d94:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d97:	50                   	push   %eax
  800d98:	ff 75 f4             	pushl  -0xc(%ebp)
  800d9b:	ff 75 f0             	pushl  -0x10(%ebp)
  800d9e:	ff 75 0c             	pushl  0xc(%ebp)
  800da1:	ff 75 08             	pushl  0x8(%ebp)
  800da4:	e8 00 fb ff ff       	call   8008a9 <printnum>
  800da9:	83 c4 20             	add    $0x20,%esp
			break;
  800dac:	eb 46                	jmp    800df4 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800dae:	83 ec 08             	sub    $0x8,%esp
  800db1:	ff 75 0c             	pushl  0xc(%ebp)
  800db4:	53                   	push   %ebx
  800db5:	8b 45 08             	mov    0x8(%ebp),%eax
  800db8:	ff d0                	call   *%eax
  800dba:	83 c4 10             	add    $0x10,%esp
			break;
  800dbd:	eb 35                	jmp    800df4 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800dbf:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
			break;
  800dc6:	eb 2c                	jmp    800df4 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800dc8:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
			break;
  800dcf:	eb 23                	jmp    800df4 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800dd1:	83 ec 08             	sub    $0x8,%esp
  800dd4:	ff 75 0c             	pushl  0xc(%ebp)
  800dd7:	6a 25                	push   $0x25
  800dd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddc:	ff d0                	call   *%eax
  800dde:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800de1:	ff 4d 10             	decl   0x10(%ebp)
  800de4:	eb 03                	jmp    800de9 <vprintfmt+0x3c3>
  800de6:	ff 4d 10             	decl   0x10(%ebp)
  800de9:	8b 45 10             	mov    0x10(%ebp),%eax
  800dec:	48                   	dec    %eax
  800ded:	8a 00                	mov    (%eax),%al
  800def:	3c 25                	cmp    $0x25,%al
  800df1:	75 f3                	jne    800de6 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800df3:	90                   	nop
		}
	}
  800df4:	e9 35 fc ff ff       	jmp    800a2e <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800df9:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800dfa:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800dfd:	5b                   	pop    %ebx
  800dfe:	5e                   	pop    %esi
  800dff:	5d                   	pop    %ebp
  800e00:	c3                   	ret    

00800e01 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800e01:	55                   	push   %ebp
  800e02:	89 e5                	mov    %esp,%ebp
  800e04:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800e07:	8d 45 10             	lea    0x10(%ebp),%eax
  800e0a:	83 c0 04             	add    $0x4,%eax
  800e0d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800e10:	8b 45 10             	mov    0x10(%ebp),%eax
  800e13:	ff 75 f4             	pushl  -0xc(%ebp)
  800e16:	50                   	push   %eax
  800e17:	ff 75 0c             	pushl  0xc(%ebp)
  800e1a:	ff 75 08             	pushl  0x8(%ebp)
  800e1d:	e8 04 fc ff ff       	call   800a26 <vprintfmt>
  800e22:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e25:	90                   	nop
  800e26:	c9                   	leave  
  800e27:	c3                   	ret    

00800e28 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e28:	55                   	push   %ebp
  800e29:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e2e:	8b 40 08             	mov    0x8(%eax),%eax
  800e31:	8d 50 01             	lea    0x1(%eax),%edx
  800e34:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e37:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3d:	8b 10                	mov    (%eax),%edx
  800e3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e42:	8b 40 04             	mov    0x4(%eax),%eax
  800e45:	39 c2                	cmp    %eax,%edx
  800e47:	73 12                	jae    800e5b <sprintputch+0x33>
		*b->buf++ = ch;
  800e49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4c:	8b 00                	mov    (%eax),%eax
  800e4e:	8d 48 01             	lea    0x1(%eax),%ecx
  800e51:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e54:	89 0a                	mov    %ecx,(%edx)
  800e56:	8b 55 08             	mov    0x8(%ebp),%edx
  800e59:	88 10                	mov    %dl,(%eax)
}
  800e5b:	90                   	nop
  800e5c:	5d                   	pop    %ebp
  800e5d:	c3                   	ret    

00800e5e <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e5e:	55                   	push   %ebp
  800e5f:	89 e5                	mov    %esp,%ebp
  800e61:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e64:	8b 45 08             	mov    0x8(%ebp),%eax
  800e67:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e6d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e70:	8b 45 08             	mov    0x8(%ebp),%eax
  800e73:	01 d0                	add    %edx,%eax
  800e75:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e78:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e7f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e83:	74 06                	je     800e8b <vsnprintf+0x2d>
  800e85:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e89:	7f 07                	jg     800e92 <vsnprintf+0x34>
		return -E_INVAL;
  800e8b:	b8 03 00 00 00       	mov    $0x3,%eax
  800e90:	eb 20                	jmp    800eb2 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e92:	ff 75 14             	pushl  0x14(%ebp)
  800e95:	ff 75 10             	pushl  0x10(%ebp)
  800e98:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e9b:	50                   	push   %eax
  800e9c:	68 28 0e 80 00       	push   $0x800e28
  800ea1:	e8 80 fb ff ff       	call   800a26 <vprintfmt>
  800ea6:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ea9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800eac:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800eaf:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800eb2:	c9                   	leave  
  800eb3:	c3                   	ret    

00800eb4 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800eb4:	55                   	push   %ebp
  800eb5:	89 e5                	mov    %esp,%ebp
  800eb7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800eba:	8d 45 10             	lea    0x10(%ebp),%eax
  800ebd:	83 c0 04             	add    $0x4,%eax
  800ec0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ec3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec6:	ff 75 f4             	pushl  -0xc(%ebp)
  800ec9:	50                   	push   %eax
  800eca:	ff 75 0c             	pushl  0xc(%ebp)
  800ecd:	ff 75 08             	pushl  0x8(%ebp)
  800ed0:	e8 89 ff ff ff       	call   800e5e <vsnprintf>
  800ed5:	83 c4 10             	add    $0x10,%esp
  800ed8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800edb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ede:	c9                   	leave  
  800edf:	c3                   	ret    

00800ee0 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ee0:	55                   	push   %ebp
  800ee1:	89 e5                	mov    %esp,%ebp
  800ee3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ee6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800eed:	eb 06                	jmp    800ef5 <strlen+0x15>
		n++;
  800eef:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ef2:	ff 45 08             	incl   0x8(%ebp)
  800ef5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef8:	8a 00                	mov    (%eax),%al
  800efa:	84 c0                	test   %al,%al
  800efc:	75 f1                	jne    800eef <strlen+0xf>
		n++;
	return n;
  800efe:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f01:	c9                   	leave  
  800f02:	c3                   	ret    

00800f03 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800f03:	55                   	push   %ebp
  800f04:	89 e5                	mov    %esp,%ebp
  800f06:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f09:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f10:	eb 09                	jmp    800f1b <strnlen+0x18>
		n++;
  800f12:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f15:	ff 45 08             	incl   0x8(%ebp)
  800f18:	ff 4d 0c             	decl   0xc(%ebp)
  800f1b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f1f:	74 09                	je     800f2a <strnlen+0x27>
  800f21:	8b 45 08             	mov    0x8(%ebp),%eax
  800f24:	8a 00                	mov    (%eax),%al
  800f26:	84 c0                	test   %al,%al
  800f28:	75 e8                	jne    800f12 <strnlen+0xf>
		n++;
	return n;
  800f2a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f2d:	c9                   	leave  
  800f2e:	c3                   	ret    

00800f2f <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f2f:	55                   	push   %ebp
  800f30:	89 e5                	mov    %esp,%ebp
  800f32:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f35:	8b 45 08             	mov    0x8(%ebp),%eax
  800f38:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f3b:	90                   	nop
  800f3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3f:	8d 50 01             	lea    0x1(%eax),%edx
  800f42:	89 55 08             	mov    %edx,0x8(%ebp)
  800f45:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f48:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f4b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f4e:	8a 12                	mov    (%edx),%dl
  800f50:	88 10                	mov    %dl,(%eax)
  800f52:	8a 00                	mov    (%eax),%al
  800f54:	84 c0                	test   %al,%al
  800f56:	75 e4                	jne    800f3c <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f58:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f5b:	c9                   	leave  
  800f5c:	c3                   	ret    

00800f5d <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f5d:	55                   	push   %ebp
  800f5e:	89 e5                	mov    %esp,%ebp
  800f60:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f63:	8b 45 08             	mov    0x8(%ebp),%eax
  800f66:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f69:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f70:	eb 1f                	jmp    800f91 <strncpy+0x34>
		*dst++ = *src;
  800f72:	8b 45 08             	mov    0x8(%ebp),%eax
  800f75:	8d 50 01             	lea    0x1(%eax),%edx
  800f78:	89 55 08             	mov    %edx,0x8(%ebp)
  800f7b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f7e:	8a 12                	mov    (%edx),%dl
  800f80:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f85:	8a 00                	mov    (%eax),%al
  800f87:	84 c0                	test   %al,%al
  800f89:	74 03                	je     800f8e <strncpy+0x31>
			src++;
  800f8b:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f8e:	ff 45 fc             	incl   -0x4(%ebp)
  800f91:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f94:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f97:	72 d9                	jb     800f72 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f99:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f9c:	c9                   	leave  
  800f9d:	c3                   	ret    

00800f9e <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f9e:	55                   	push   %ebp
  800f9f:	89 e5                	mov    %esp,%ebp
  800fa1:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800fa4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800faa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fae:	74 30                	je     800fe0 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800fb0:	eb 16                	jmp    800fc8 <strlcpy+0x2a>
			*dst++ = *src++;
  800fb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb5:	8d 50 01             	lea    0x1(%eax),%edx
  800fb8:	89 55 08             	mov    %edx,0x8(%ebp)
  800fbb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fbe:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fc1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fc4:	8a 12                	mov    (%edx),%dl
  800fc6:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800fc8:	ff 4d 10             	decl   0x10(%ebp)
  800fcb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fcf:	74 09                	je     800fda <strlcpy+0x3c>
  800fd1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd4:	8a 00                	mov    (%eax),%al
  800fd6:	84 c0                	test   %al,%al
  800fd8:	75 d8                	jne    800fb2 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fda:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdd:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fe0:	8b 55 08             	mov    0x8(%ebp),%edx
  800fe3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fe6:	29 c2                	sub    %eax,%edx
  800fe8:	89 d0                	mov    %edx,%eax
}
  800fea:	c9                   	leave  
  800feb:	c3                   	ret    

00800fec <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fec:	55                   	push   %ebp
  800fed:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fef:	eb 06                	jmp    800ff7 <strcmp+0xb>
		p++, q++;
  800ff1:	ff 45 08             	incl   0x8(%ebp)
  800ff4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ff7:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffa:	8a 00                	mov    (%eax),%al
  800ffc:	84 c0                	test   %al,%al
  800ffe:	74 0e                	je     80100e <strcmp+0x22>
  801000:	8b 45 08             	mov    0x8(%ebp),%eax
  801003:	8a 10                	mov    (%eax),%dl
  801005:	8b 45 0c             	mov    0xc(%ebp),%eax
  801008:	8a 00                	mov    (%eax),%al
  80100a:	38 c2                	cmp    %al,%dl
  80100c:	74 e3                	je     800ff1 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80100e:	8b 45 08             	mov    0x8(%ebp),%eax
  801011:	8a 00                	mov    (%eax),%al
  801013:	0f b6 d0             	movzbl %al,%edx
  801016:	8b 45 0c             	mov    0xc(%ebp),%eax
  801019:	8a 00                	mov    (%eax),%al
  80101b:	0f b6 c0             	movzbl %al,%eax
  80101e:	29 c2                	sub    %eax,%edx
  801020:	89 d0                	mov    %edx,%eax
}
  801022:	5d                   	pop    %ebp
  801023:	c3                   	ret    

00801024 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801024:	55                   	push   %ebp
  801025:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801027:	eb 09                	jmp    801032 <strncmp+0xe>
		n--, p++, q++;
  801029:	ff 4d 10             	decl   0x10(%ebp)
  80102c:	ff 45 08             	incl   0x8(%ebp)
  80102f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801032:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801036:	74 17                	je     80104f <strncmp+0x2b>
  801038:	8b 45 08             	mov    0x8(%ebp),%eax
  80103b:	8a 00                	mov    (%eax),%al
  80103d:	84 c0                	test   %al,%al
  80103f:	74 0e                	je     80104f <strncmp+0x2b>
  801041:	8b 45 08             	mov    0x8(%ebp),%eax
  801044:	8a 10                	mov    (%eax),%dl
  801046:	8b 45 0c             	mov    0xc(%ebp),%eax
  801049:	8a 00                	mov    (%eax),%al
  80104b:	38 c2                	cmp    %al,%dl
  80104d:	74 da                	je     801029 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80104f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801053:	75 07                	jne    80105c <strncmp+0x38>
		return 0;
  801055:	b8 00 00 00 00       	mov    $0x0,%eax
  80105a:	eb 14                	jmp    801070 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80105c:	8b 45 08             	mov    0x8(%ebp),%eax
  80105f:	8a 00                	mov    (%eax),%al
  801061:	0f b6 d0             	movzbl %al,%edx
  801064:	8b 45 0c             	mov    0xc(%ebp),%eax
  801067:	8a 00                	mov    (%eax),%al
  801069:	0f b6 c0             	movzbl %al,%eax
  80106c:	29 c2                	sub    %eax,%edx
  80106e:	89 d0                	mov    %edx,%eax
}
  801070:	5d                   	pop    %ebp
  801071:	c3                   	ret    

00801072 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801072:	55                   	push   %ebp
  801073:	89 e5                	mov    %esp,%ebp
  801075:	83 ec 04             	sub    $0x4,%esp
  801078:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80107e:	eb 12                	jmp    801092 <strchr+0x20>
		if (*s == c)
  801080:	8b 45 08             	mov    0x8(%ebp),%eax
  801083:	8a 00                	mov    (%eax),%al
  801085:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801088:	75 05                	jne    80108f <strchr+0x1d>
			return (char *) s;
  80108a:	8b 45 08             	mov    0x8(%ebp),%eax
  80108d:	eb 11                	jmp    8010a0 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80108f:	ff 45 08             	incl   0x8(%ebp)
  801092:	8b 45 08             	mov    0x8(%ebp),%eax
  801095:	8a 00                	mov    (%eax),%al
  801097:	84 c0                	test   %al,%al
  801099:	75 e5                	jne    801080 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80109b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010a0:	c9                   	leave  
  8010a1:	c3                   	ret    

008010a2 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8010a2:	55                   	push   %ebp
  8010a3:	89 e5                	mov    %esp,%ebp
  8010a5:	83 ec 04             	sub    $0x4,%esp
  8010a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ab:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010ae:	eb 0d                	jmp    8010bd <strfind+0x1b>
		if (*s == c)
  8010b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b3:	8a 00                	mov    (%eax),%al
  8010b5:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010b8:	74 0e                	je     8010c8 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8010ba:	ff 45 08             	incl   0x8(%ebp)
  8010bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c0:	8a 00                	mov    (%eax),%al
  8010c2:	84 c0                	test   %al,%al
  8010c4:	75 ea                	jne    8010b0 <strfind+0xe>
  8010c6:	eb 01                	jmp    8010c9 <strfind+0x27>
		if (*s == c)
			break;
  8010c8:	90                   	nop
	return (char *) s;
  8010c9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010cc:	c9                   	leave  
  8010cd:	c3                   	ret    

008010ce <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010ce:	55                   	push   %ebp
  8010cf:	89 e5                	mov    %esp,%ebp
  8010d1:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010da:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010de:	76 63                	jbe    801143 <memset+0x75>
		uint64 data_block = c;
  8010e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e3:	99                   	cltd   
  8010e4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010e7:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010ed:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010f0:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010f4:	c1 e0 08             	shl    $0x8,%eax
  8010f7:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010fa:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801100:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801103:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801107:	c1 e0 10             	shl    $0x10,%eax
  80110a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80110d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801110:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801113:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801116:	89 c2                	mov    %eax,%edx
  801118:	b8 00 00 00 00       	mov    $0x0,%eax
  80111d:	09 45 f0             	or     %eax,-0x10(%ebp)
  801120:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801123:	eb 18                	jmp    80113d <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801125:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801128:	8d 41 08             	lea    0x8(%ecx),%eax
  80112b:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80112e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801131:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801134:	89 01                	mov    %eax,(%ecx)
  801136:	89 51 04             	mov    %edx,0x4(%ecx)
  801139:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80113d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801141:	77 e2                	ja     801125 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801143:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801147:	74 23                	je     80116c <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801149:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80114c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80114f:	eb 0e                	jmp    80115f <memset+0x91>
			*p8++ = (uint8)c;
  801151:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801154:	8d 50 01             	lea    0x1(%eax),%edx
  801157:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80115a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80115d:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80115f:	8b 45 10             	mov    0x10(%ebp),%eax
  801162:	8d 50 ff             	lea    -0x1(%eax),%edx
  801165:	89 55 10             	mov    %edx,0x10(%ebp)
  801168:	85 c0                	test   %eax,%eax
  80116a:	75 e5                	jne    801151 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80116c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80116f:	c9                   	leave  
  801170:	c3                   	ret    

00801171 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801171:	55                   	push   %ebp
  801172:	89 e5                	mov    %esp,%ebp
  801174:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801177:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80117d:	8b 45 08             	mov    0x8(%ebp),%eax
  801180:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801183:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801187:	76 24                	jbe    8011ad <memcpy+0x3c>
		while(n >= 8){
  801189:	eb 1c                	jmp    8011a7 <memcpy+0x36>
			*d64 = *s64;
  80118b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80118e:	8b 50 04             	mov    0x4(%eax),%edx
  801191:	8b 00                	mov    (%eax),%eax
  801193:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801196:	89 01                	mov    %eax,(%ecx)
  801198:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80119b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80119f:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8011a3:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8011a7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011ab:	77 de                	ja     80118b <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8011ad:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011b1:	74 31                	je     8011e4 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8011b3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8011b9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011bf:	eb 16                	jmp    8011d7 <memcpy+0x66>
			*d8++ = *s8++;
  8011c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011c4:	8d 50 01             	lea    0x1(%eax),%edx
  8011c7:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011ca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011cd:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011d0:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011d3:	8a 12                	mov    (%edx),%dl
  8011d5:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8011da:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011dd:	89 55 10             	mov    %edx,0x10(%ebp)
  8011e0:	85 c0                	test   %eax,%eax
  8011e2:	75 dd                	jne    8011c1 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011e4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011e7:	c9                   	leave  
  8011e8:	c3                   	ret    

008011e9 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011e9:	55                   	push   %ebp
  8011ea:	89 e5                	mov    %esp,%ebp
  8011ec:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011f2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011fe:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801201:	73 50                	jae    801253 <memmove+0x6a>
  801203:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801206:	8b 45 10             	mov    0x10(%ebp),%eax
  801209:	01 d0                	add    %edx,%eax
  80120b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80120e:	76 43                	jbe    801253 <memmove+0x6a>
		s += n;
  801210:	8b 45 10             	mov    0x10(%ebp),%eax
  801213:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801216:	8b 45 10             	mov    0x10(%ebp),%eax
  801219:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80121c:	eb 10                	jmp    80122e <memmove+0x45>
			*--d = *--s;
  80121e:	ff 4d f8             	decl   -0x8(%ebp)
  801221:	ff 4d fc             	decl   -0x4(%ebp)
  801224:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801227:	8a 10                	mov    (%eax),%dl
  801229:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80122c:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80122e:	8b 45 10             	mov    0x10(%ebp),%eax
  801231:	8d 50 ff             	lea    -0x1(%eax),%edx
  801234:	89 55 10             	mov    %edx,0x10(%ebp)
  801237:	85 c0                	test   %eax,%eax
  801239:	75 e3                	jne    80121e <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80123b:	eb 23                	jmp    801260 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80123d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801240:	8d 50 01             	lea    0x1(%eax),%edx
  801243:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801246:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801249:	8d 4a 01             	lea    0x1(%edx),%ecx
  80124c:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80124f:	8a 12                	mov    (%edx),%dl
  801251:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801253:	8b 45 10             	mov    0x10(%ebp),%eax
  801256:	8d 50 ff             	lea    -0x1(%eax),%edx
  801259:	89 55 10             	mov    %edx,0x10(%ebp)
  80125c:	85 c0                	test   %eax,%eax
  80125e:	75 dd                	jne    80123d <memmove+0x54>
			*d++ = *s++;

	return dst;
  801260:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801263:	c9                   	leave  
  801264:	c3                   	ret    

00801265 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801265:	55                   	push   %ebp
  801266:	89 e5                	mov    %esp,%ebp
  801268:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80126b:	8b 45 08             	mov    0x8(%ebp),%eax
  80126e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801271:	8b 45 0c             	mov    0xc(%ebp),%eax
  801274:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801277:	eb 2a                	jmp    8012a3 <memcmp+0x3e>
		if (*s1 != *s2)
  801279:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80127c:	8a 10                	mov    (%eax),%dl
  80127e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801281:	8a 00                	mov    (%eax),%al
  801283:	38 c2                	cmp    %al,%dl
  801285:	74 16                	je     80129d <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801287:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80128a:	8a 00                	mov    (%eax),%al
  80128c:	0f b6 d0             	movzbl %al,%edx
  80128f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801292:	8a 00                	mov    (%eax),%al
  801294:	0f b6 c0             	movzbl %al,%eax
  801297:	29 c2                	sub    %eax,%edx
  801299:	89 d0                	mov    %edx,%eax
  80129b:	eb 18                	jmp    8012b5 <memcmp+0x50>
		s1++, s2++;
  80129d:	ff 45 fc             	incl   -0x4(%ebp)
  8012a0:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8012a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8012a6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012a9:	89 55 10             	mov    %edx,0x10(%ebp)
  8012ac:	85 c0                	test   %eax,%eax
  8012ae:	75 c9                	jne    801279 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8012b0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8012b5:	c9                   	leave  
  8012b6:	c3                   	ret    

008012b7 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8012b7:	55                   	push   %ebp
  8012b8:	89 e5                	mov    %esp,%ebp
  8012ba:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012bd:	8b 55 08             	mov    0x8(%ebp),%edx
  8012c0:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c3:	01 d0                	add    %edx,%eax
  8012c5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012c8:	eb 15                	jmp    8012df <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cd:	8a 00                	mov    (%eax),%al
  8012cf:	0f b6 d0             	movzbl %al,%edx
  8012d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d5:	0f b6 c0             	movzbl %al,%eax
  8012d8:	39 c2                	cmp    %eax,%edx
  8012da:	74 0d                	je     8012e9 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012dc:	ff 45 08             	incl   0x8(%ebp)
  8012df:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012e5:	72 e3                	jb     8012ca <memfind+0x13>
  8012e7:	eb 01                	jmp    8012ea <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012e9:	90                   	nop
	return (void *) s;
  8012ea:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012ed:	c9                   	leave  
  8012ee:	c3                   	ret    

008012ef <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012ef:	55                   	push   %ebp
  8012f0:	89 e5                	mov    %esp,%ebp
  8012f2:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012f5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012fc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801303:	eb 03                	jmp    801308 <strtol+0x19>
		s++;
  801305:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801308:	8b 45 08             	mov    0x8(%ebp),%eax
  80130b:	8a 00                	mov    (%eax),%al
  80130d:	3c 20                	cmp    $0x20,%al
  80130f:	74 f4                	je     801305 <strtol+0x16>
  801311:	8b 45 08             	mov    0x8(%ebp),%eax
  801314:	8a 00                	mov    (%eax),%al
  801316:	3c 09                	cmp    $0x9,%al
  801318:	74 eb                	je     801305 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80131a:	8b 45 08             	mov    0x8(%ebp),%eax
  80131d:	8a 00                	mov    (%eax),%al
  80131f:	3c 2b                	cmp    $0x2b,%al
  801321:	75 05                	jne    801328 <strtol+0x39>
		s++;
  801323:	ff 45 08             	incl   0x8(%ebp)
  801326:	eb 13                	jmp    80133b <strtol+0x4c>
	else if (*s == '-')
  801328:	8b 45 08             	mov    0x8(%ebp),%eax
  80132b:	8a 00                	mov    (%eax),%al
  80132d:	3c 2d                	cmp    $0x2d,%al
  80132f:	75 0a                	jne    80133b <strtol+0x4c>
		s++, neg = 1;
  801331:	ff 45 08             	incl   0x8(%ebp)
  801334:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80133b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80133f:	74 06                	je     801347 <strtol+0x58>
  801341:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801345:	75 20                	jne    801367 <strtol+0x78>
  801347:	8b 45 08             	mov    0x8(%ebp),%eax
  80134a:	8a 00                	mov    (%eax),%al
  80134c:	3c 30                	cmp    $0x30,%al
  80134e:	75 17                	jne    801367 <strtol+0x78>
  801350:	8b 45 08             	mov    0x8(%ebp),%eax
  801353:	40                   	inc    %eax
  801354:	8a 00                	mov    (%eax),%al
  801356:	3c 78                	cmp    $0x78,%al
  801358:	75 0d                	jne    801367 <strtol+0x78>
		s += 2, base = 16;
  80135a:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80135e:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801365:	eb 28                	jmp    80138f <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801367:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80136b:	75 15                	jne    801382 <strtol+0x93>
  80136d:	8b 45 08             	mov    0x8(%ebp),%eax
  801370:	8a 00                	mov    (%eax),%al
  801372:	3c 30                	cmp    $0x30,%al
  801374:	75 0c                	jne    801382 <strtol+0x93>
		s++, base = 8;
  801376:	ff 45 08             	incl   0x8(%ebp)
  801379:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801380:	eb 0d                	jmp    80138f <strtol+0xa0>
	else if (base == 0)
  801382:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801386:	75 07                	jne    80138f <strtol+0xa0>
		base = 10;
  801388:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80138f:	8b 45 08             	mov    0x8(%ebp),%eax
  801392:	8a 00                	mov    (%eax),%al
  801394:	3c 2f                	cmp    $0x2f,%al
  801396:	7e 19                	jle    8013b1 <strtol+0xc2>
  801398:	8b 45 08             	mov    0x8(%ebp),%eax
  80139b:	8a 00                	mov    (%eax),%al
  80139d:	3c 39                	cmp    $0x39,%al
  80139f:	7f 10                	jg     8013b1 <strtol+0xc2>
			dig = *s - '0';
  8013a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a4:	8a 00                	mov    (%eax),%al
  8013a6:	0f be c0             	movsbl %al,%eax
  8013a9:	83 e8 30             	sub    $0x30,%eax
  8013ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013af:	eb 42                	jmp    8013f3 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8013b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b4:	8a 00                	mov    (%eax),%al
  8013b6:	3c 60                	cmp    $0x60,%al
  8013b8:	7e 19                	jle    8013d3 <strtol+0xe4>
  8013ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bd:	8a 00                	mov    (%eax),%al
  8013bf:	3c 7a                	cmp    $0x7a,%al
  8013c1:	7f 10                	jg     8013d3 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c6:	8a 00                	mov    (%eax),%al
  8013c8:	0f be c0             	movsbl %al,%eax
  8013cb:	83 e8 57             	sub    $0x57,%eax
  8013ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013d1:	eb 20                	jmp    8013f3 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d6:	8a 00                	mov    (%eax),%al
  8013d8:	3c 40                	cmp    $0x40,%al
  8013da:	7e 39                	jle    801415 <strtol+0x126>
  8013dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013df:	8a 00                	mov    (%eax),%al
  8013e1:	3c 5a                	cmp    $0x5a,%al
  8013e3:	7f 30                	jg     801415 <strtol+0x126>
			dig = *s - 'A' + 10;
  8013e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e8:	8a 00                	mov    (%eax),%al
  8013ea:	0f be c0             	movsbl %al,%eax
  8013ed:	83 e8 37             	sub    $0x37,%eax
  8013f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013f6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013f9:	7d 19                	jge    801414 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013fb:	ff 45 08             	incl   0x8(%ebp)
  8013fe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801401:	0f af 45 10          	imul   0x10(%ebp),%eax
  801405:	89 c2                	mov    %eax,%edx
  801407:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80140a:	01 d0                	add    %edx,%eax
  80140c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80140f:	e9 7b ff ff ff       	jmp    80138f <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801414:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801415:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801419:	74 08                	je     801423 <strtol+0x134>
		*endptr = (char *) s;
  80141b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80141e:	8b 55 08             	mov    0x8(%ebp),%edx
  801421:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801423:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801427:	74 07                	je     801430 <strtol+0x141>
  801429:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80142c:	f7 d8                	neg    %eax
  80142e:	eb 03                	jmp    801433 <strtol+0x144>
  801430:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801433:	c9                   	leave  
  801434:	c3                   	ret    

00801435 <ltostr>:

void
ltostr(long value, char *str)
{
  801435:	55                   	push   %ebp
  801436:	89 e5                	mov    %esp,%ebp
  801438:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80143b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801442:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801449:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80144d:	79 13                	jns    801462 <ltostr+0x2d>
	{
		neg = 1;
  80144f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801456:	8b 45 0c             	mov    0xc(%ebp),%eax
  801459:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80145c:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80145f:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801462:	8b 45 08             	mov    0x8(%ebp),%eax
  801465:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80146a:	99                   	cltd   
  80146b:	f7 f9                	idiv   %ecx
  80146d:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801470:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801473:	8d 50 01             	lea    0x1(%eax),%edx
  801476:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801479:	89 c2                	mov    %eax,%edx
  80147b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147e:	01 d0                	add    %edx,%eax
  801480:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801483:	83 c2 30             	add    $0x30,%edx
  801486:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801488:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80148b:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801490:	f7 e9                	imul   %ecx
  801492:	c1 fa 02             	sar    $0x2,%edx
  801495:	89 c8                	mov    %ecx,%eax
  801497:	c1 f8 1f             	sar    $0x1f,%eax
  80149a:	29 c2                	sub    %eax,%edx
  80149c:	89 d0                	mov    %edx,%eax
  80149e:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8014a1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014a5:	75 bb                	jne    801462 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8014a7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8014ae:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014b1:	48                   	dec    %eax
  8014b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8014b5:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014b9:	74 3d                	je     8014f8 <ltostr+0xc3>
		start = 1 ;
  8014bb:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014c2:	eb 34                	jmp    8014f8 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014c4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ca:	01 d0                	add    %edx,%eax
  8014cc:	8a 00                	mov    (%eax),%al
  8014ce:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014d1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d7:	01 c2                	add    %eax,%edx
  8014d9:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014df:	01 c8                	add    %ecx,%eax
  8014e1:	8a 00                	mov    (%eax),%al
  8014e3:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014e5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014eb:	01 c2                	add    %eax,%edx
  8014ed:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014f0:	88 02                	mov    %al,(%edx)
		start++ ;
  8014f2:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014f5:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014fb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014fe:	7c c4                	jl     8014c4 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801500:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801503:	8b 45 0c             	mov    0xc(%ebp),%eax
  801506:	01 d0                	add    %edx,%eax
  801508:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80150b:	90                   	nop
  80150c:	c9                   	leave  
  80150d:	c3                   	ret    

0080150e <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80150e:	55                   	push   %ebp
  80150f:	89 e5                	mov    %esp,%ebp
  801511:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801514:	ff 75 08             	pushl  0x8(%ebp)
  801517:	e8 c4 f9 ff ff       	call   800ee0 <strlen>
  80151c:	83 c4 04             	add    $0x4,%esp
  80151f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801522:	ff 75 0c             	pushl  0xc(%ebp)
  801525:	e8 b6 f9 ff ff       	call   800ee0 <strlen>
  80152a:	83 c4 04             	add    $0x4,%esp
  80152d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801530:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801537:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80153e:	eb 17                	jmp    801557 <strcconcat+0x49>
		final[s] = str1[s] ;
  801540:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801543:	8b 45 10             	mov    0x10(%ebp),%eax
  801546:	01 c2                	add    %eax,%edx
  801548:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80154b:	8b 45 08             	mov    0x8(%ebp),%eax
  80154e:	01 c8                	add    %ecx,%eax
  801550:	8a 00                	mov    (%eax),%al
  801552:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801554:	ff 45 fc             	incl   -0x4(%ebp)
  801557:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80155a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80155d:	7c e1                	jl     801540 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80155f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801566:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80156d:	eb 1f                	jmp    80158e <strcconcat+0x80>
		final[s++] = str2[i] ;
  80156f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801572:	8d 50 01             	lea    0x1(%eax),%edx
  801575:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801578:	89 c2                	mov    %eax,%edx
  80157a:	8b 45 10             	mov    0x10(%ebp),%eax
  80157d:	01 c2                	add    %eax,%edx
  80157f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801582:	8b 45 0c             	mov    0xc(%ebp),%eax
  801585:	01 c8                	add    %ecx,%eax
  801587:	8a 00                	mov    (%eax),%al
  801589:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80158b:	ff 45 f8             	incl   -0x8(%ebp)
  80158e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801591:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801594:	7c d9                	jl     80156f <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801596:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801599:	8b 45 10             	mov    0x10(%ebp),%eax
  80159c:	01 d0                	add    %edx,%eax
  80159e:	c6 00 00             	movb   $0x0,(%eax)
}
  8015a1:	90                   	nop
  8015a2:	c9                   	leave  
  8015a3:	c3                   	ret    

008015a4 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8015a4:	55                   	push   %ebp
  8015a5:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8015a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8015aa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8015b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8015b3:	8b 00                	mov    (%eax),%eax
  8015b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8015bf:	01 d0                	add    %edx,%eax
  8015c1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015c7:	eb 0c                	jmp    8015d5 <strsplit+0x31>
			*string++ = 0;
  8015c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015cc:	8d 50 01             	lea    0x1(%eax),%edx
  8015cf:	89 55 08             	mov    %edx,0x8(%ebp)
  8015d2:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d8:	8a 00                	mov    (%eax),%al
  8015da:	84 c0                	test   %al,%al
  8015dc:	74 18                	je     8015f6 <strsplit+0x52>
  8015de:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e1:	8a 00                	mov    (%eax),%al
  8015e3:	0f be c0             	movsbl %al,%eax
  8015e6:	50                   	push   %eax
  8015e7:	ff 75 0c             	pushl  0xc(%ebp)
  8015ea:	e8 83 fa ff ff       	call   801072 <strchr>
  8015ef:	83 c4 08             	add    $0x8,%esp
  8015f2:	85 c0                	test   %eax,%eax
  8015f4:	75 d3                	jne    8015c9 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f9:	8a 00                	mov    (%eax),%al
  8015fb:	84 c0                	test   %al,%al
  8015fd:	74 5a                	je     801659 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015ff:	8b 45 14             	mov    0x14(%ebp),%eax
  801602:	8b 00                	mov    (%eax),%eax
  801604:	83 f8 0f             	cmp    $0xf,%eax
  801607:	75 07                	jne    801610 <strsplit+0x6c>
		{
			return 0;
  801609:	b8 00 00 00 00       	mov    $0x0,%eax
  80160e:	eb 66                	jmp    801676 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801610:	8b 45 14             	mov    0x14(%ebp),%eax
  801613:	8b 00                	mov    (%eax),%eax
  801615:	8d 48 01             	lea    0x1(%eax),%ecx
  801618:	8b 55 14             	mov    0x14(%ebp),%edx
  80161b:	89 0a                	mov    %ecx,(%edx)
  80161d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801624:	8b 45 10             	mov    0x10(%ebp),%eax
  801627:	01 c2                	add    %eax,%edx
  801629:	8b 45 08             	mov    0x8(%ebp),%eax
  80162c:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80162e:	eb 03                	jmp    801633 <strsplit+0x8f>
			string++;
  801630:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801633:	8b 45 08             	mov    0x8(%ebp),%eax
  801636:	8a 00                	mov    (%eax),%al
  801638:	84 c0                	test   %al,%al
  80163a:	74 8b                	je     8015c7 <strsplit+0x23>
  80163c:	8b 45 08             	mov    0x8(%ebp),%eax
  80163f:	8a 00                	mov    (%eax),%al
  801641:	0f be c0             	movsbl %al,%eax
  801644:	50                   	push   %eax
  801645:	ff 75 0c             	pushl  0xc(%ebp)
  801648:	e8 25 fa ff ff       	call   801072 <strchr>
  80164d:	83 c4 08             	add    $0x8,%esp
  801650:	85 c0                	test   %eax,%eax
  801652:	74 dc                	je     801630 <strsplit+0x8c>
			string++;
	}
  801654:	e9 6e ff ff ff       	jmp    8015c7 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801659:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80165a:	8b 45 14             	mov    0x14(%ebp),%eax
  80165d:	8b 00                	mov    (%eax),%eax
  80165f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801666:	8b 45 10             	mov    0x10(%ebp),%eax
  801669:	01 d0                	add    %edx,%eax
  80166b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801671:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801676:	c9                   	leave  
  801677:	c3                   	ret    

00801678 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801678:	55                   	push   %ebp
  801679:	89 e5                	mov    %esp,%ebp
  80167b:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80167e:	8b 45 08             	mov    0x8(%ebp),%eax
  801681:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801684:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80168b:	eb 4a                	jmp    8016d7 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80168d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801690:	8b 45 08             	mov    0x8(%ebp),%eax
  801693:	01 c2                	add    %eax,%edx
  801695:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801698:	8b 45 0c             	mov    0xc(%ebp),%eax
  80169b:	01 c8                	add    %ecx,%eax
  80169d:	8a 00                	mov    (%eax),%al
  80169f:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8016a1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a7:	01 d0                	add    %edx,%eax
  8016a9:	8a 00                	mov    (%eax),%al
  8016ab:	3c 40                	cmp    $0x40,%al
  8016ad:	7e 25                	jle    8016d4 <str2lower+0x5c>
  8016af:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b5:	01 d0                	add    %edx,%eax
  8016b7:	8a 00                	mov    (%eax),%al
  8016b9:	3c 5a                	cmp    $0x5a,%al
  8016bb:	7f 17                	jg     8016d4 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016bd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c3:	01 d0                	add    %edx,%eax
  8016c5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016c8:	8b 55 08             	mov    0x8(%ebp),%edx
  8016cb:	01 ca                	add    %ecx,%edx
  8016cd:	8a 12                	mov    (%edx),%dl
  8016cf:	83 c2 20             	add    $0x20,%edx
  8016d2:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016d4:	ff 45 fc             	incl   -0x4(%ebp)
  8016d7:	ff 75 0c             	pushl  0xc(%ebp)
  8016da:	e8 01 f8 ff ff       	call   800ee0 <strlen>
  8016df:	83 c4 04             	add    $0x4,%esp
  8016e2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016e5:	7f a6                	jg     80168d <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016ea:	c9                   	leave  
  8016eb:	c3                   	ret    

008016ec <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8016ec:	55                   	push   %ebp
  8016ed:	89 e5                	mov    %esp,%ebp
  8016ef:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8016f2:	a1 08 40 80 00       	mov    0x804008,%eax
  8016f7:	85 c0                	test   %eax,%eax
  8016f9:	74 2d                	je     801728 <uheap_init+0x3c>
	{
		buddy_init();
  8016fb:	e8 bc 11 00 00       	call   8028bc <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801700:	e8 66 10 00 00       	call   80276b <sys_get_uheap_strategy>
  801705:	a3 48 40 90 00       	mov    %eax,0x904048
		uheapPageAllocStart = USER_HEAP_START;
  80170a:	c7 05 20 41 90 00 00 	movl   $0x80000000,0x904120
  801711:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801714:	c7 05 4c 40 90 00 00 	movl   $0x80000000,0x90404c
  80171b:	00 00 80 
		__firstTimeFlag = 0;
  80171e:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801725:	00 00 00 
	}
}
  801728:	90                   	nop
  801729:	c9                   	leave  
  80172a:	c3                   	ret    

0080172b <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  80172b:	55                   	push   %ebp
  80172c:	89 e5                	mov    %esp,%ebp
  80172e:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801731:	83 ec 0c             	sub    $0xc,%esp
  801734:	68 00 10 00 00       	push   $0x1000
  801739:	e8 67 00 00 00       	call   8017a5 <malloc>
  80173e:	83 c4 10             	add    $0x10,%esp
  801741:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801744:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801748:	75 07                	jne    801751 <create_buddy_space+0x26>
  80174a:	b8 00 00 00 00       	mov    $0x0,%eax
  80174f:	eb 1f                	jmp    801770 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801751:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801754:	05 00 00 00 80       	add    $0x80000000,%eax
  801759:	c1 e8 0c             	shr    $0xc,%eax
  80175c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  80175f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801762:	c7 04 85 40 40 88 00 	movl   $0x3,0x884040(,%eax,4)
  801769:	03 00 00 00 
	return va;
  80176d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801770:	c9                   	leave  
  801771:	c3                   	ret    

00801772 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801772:	55                   	push   %ebp
  801773:	89 e5                	mov    %esp,%ebp
  801775:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801778:	8b 45 08             	mov    0x8(%ebp),%eax
  80177b:	05 00 00 00 80       	add    $0x80000000,%eax
  801780:	c1 e8 0c             	shr    $0xc,%eax
  801783:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801786:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801789:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801790:	01 00 00 00 
	free(va);
  801794:	83 ec 0c             	sub    $0xc,%esp
  801797:	ff 75 08             	pushl  0x8(%ebp)
  80179a:	e8 c2 01 00 00       	call   801961 <free>
  80179f:	83 c4 10             	add    $0x10,%esp

}
  8017a2:	90                   	nop
  8017a3:	c9                   	leave  
  8017a4:	c3                   	ret    

008017a5 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  8017a5:	55                   	push   %ebp
  8017a6:	89 e5                	mov    %esp,%ebp
  8017a8:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017ab:	e8 3c ff ff ff       	call   8016ec <uheap_init>
	if (size == 0) return NULL ;
  8017b0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017b4:	75 0a                	jne    8017c0 <malloc+0x1b>
  8017b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8017bb:	e9 9f 01 00 00       	jmp    80195f <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017c0:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8017c7:	77 13                	ja     8017dc <malloc+0x37>
  8017c9:	83 ec 0c             	sub    $0xc,%esp
  8017cc:	ff 75 08             	pushl  0x8(%ebp)
  8017cf:	e8 a3 11 00 00       	call   802977 <alloc_block>
  8017d4:	83 c4 10             	add    $0x10,%esp
  8017d7:	e9 83 01 00 00       	jmp    80195f <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  8017dc:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  8017e3:	8b 55 08             	mov    0x8(%ebp),%edx
  8017e6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8017e9:	01 d0                	add    %edx,%eax
  8017eb:	48                   	dec    %eax
  8017ec:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8017ef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8017f2:	ba 00 00 00 00       	mov    $0x0,%edx
  8017f7:	f7 75 e4             	divl   -0x1c(%ebp)
  8017fa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8017fd:	29 d0                	sub    %edx,%eax
  8017ff:	c1 e8 0c             	shr    $0xc,%eax
  801802:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801805:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80180a:	05 00 00 00 80       	add    $0x80000000,%eax
  80180f:	c1 e8 0c             	shr    $0xc,%eax
  801812:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801815:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  80181c:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801823:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  80182a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801831:	eb 64                	jmp    801897 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801833:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801836:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80183d:	83 f8 02             	cmp    $0x2,%eax
  801840:	75 48                	jne    80188a <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801842:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801845:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80184c:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80184f:	75 08                	jne    801859 <malloc+0xb4>
				start=i;
  801851:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801854:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801857:	eb 46                	jmp    80189f <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801859:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80185c:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801863:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801866:	76 22                	jbe    80188a <malloc+0xe5>
  801868:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80186b:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801872:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801875:	76 13                	jbe    80188a <malloc+0xe5>
				worstIndex = i;
  801877:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80187a:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  80187d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801880:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801887:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  80188a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80188d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801894:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801897:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80189a:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80189d:	72 94                	jb     801833 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  80189f:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8018a3:	75 36                	jne    8018db <malloc+0x136>
  8018a5:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8018a9:	74 30                	je     8018db <malloc+0x136>
		start = worstIndex;
  8018ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ae:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  8018b1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018b4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018b7:	01 c2                	add    %eax,%edx
  8018b9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018bc:	2b 45 dc             	sub    -0x24(%ebp),%eax
  8018bf:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  8018c6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018c9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018cc:	01 d0                	add    %edx,%eax
  8018ce:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8018d5:	02 00 00 00 
  8018d9:	eb 43                	jmp    80191e <malloc+0x179>

	else if (start ==NO_AREA){
  8018db:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8018df:	75 3d                	jne    80191e <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  8018e1:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8018e6:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8018eb:	29 c2                	sub    %eax,%edx
  8018ed:	89 d0                	mov    %edx,%eax
  8018ef:	c1 e8 0c             	shr    $0xc,%eax
  8018f2:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  8018f5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018f8:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  8018fb:	76 07                	jbe    801904 <malloc+0x15f>
  8018fd:	b8 00 00 00 00       	mov    $0x0,%eax
  801902:	eb 5b                	jmp    80195f <malloc+0x1ba>

		start=usedPages;
  801904:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801907:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  80190a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80190d:	c1 e0 0c             	shl    $0xc,%eax
  801910:	89 c2                	mov    %eax,%edx
  801912:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801917:	01 d0                	add    %edx,%eax
  801919:	a3 4c 40 90 00       	mov    %eax,0x90404c

	areaSize[start]= needed;
  80191e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801921:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801924:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[start]= AREA_USED;
  80192b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80192e:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801935:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801939:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80193c:	05 00 00 08 00       	add    $0x80000,%eax
  801941:	c1 e0 0c             	shl    $0xc,%eax
  801944:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  801947:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80194a:	c1 e0 0c             	shl    $0xc,%eax
  80194d:	83 ec 08             	sub    $0x8,%esp
  801950:	50                   	push   %eax
  801951:	ff 75 d0             	pushl  -0x30(%ebp)
  801954:	e8 47 0f 00 00       	call   8028a0 <sys_allocate_user_mem>
  801959:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  80195c:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  80195f:	c9                   	leave  
  801960:	c3                   	ret    

00801961 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801961:	55                   	push   %ebp
  801962:	89 e5                	mov    %esp,%ebp
  801964:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801967:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80196b:	0f 84 ea 01 00 00    	je     801b5b <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801971:	8b 45 08             	mov    0x8(%ebp),%eax
  801974:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801977:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80197a:	85 c0                	test   %eax,%eax
  80197c:	79 0a                	jns    801988 <free+0x27>
  80197e:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801983:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801986:	72 17                	jb     80199f <free+0x3e>
  801988:	83 ec 04             	sub    $0x4,%esp
  80198b:	68 88 3c 80 00       	push   $0x803c88
  801990:	68 86 00 00 00       	push   $0x86
  801995:	68 9f 3c 80 00       	push   $0x803c9f
  80199a:	e8 9a eb ff ff       	call   800539 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  80199f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8019a2:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8019a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019a8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8019ad:	05 00 00 00 80       	add    $0x80000000,%eax
  8019b2:	c1 e8 0c             	shr    $0xc,%eax
  8019b5:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  8019b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019bb:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8019c2:	83 f8 03             	cmp    $0x3,%eax
  8019c5:	75 13                	jne    8019da <free+0x79>
		free_block(virtual_address);
  8019c7:	83 ec 0c             	sub    $0xc,%esp
  8019ca:	ff 75 08             	pushl  0x8(%ebp)
  8019cd:	e8 0b 13 00 00       	call   802cdd <free_block>
  8019d2:	83 c4 10             	add    $0x10,%esp
		return;}
  8019d5:	e9 82 01 00 00       	jmp    801b5c <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  8019da:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8019dd:	25 ff 0f 00 00       	and    $0xfff,%eax
  8019e2:	85 c0                	test   %eax,%eax
  8019e4:	75 0f                	jne    8019f5 <free+0x94>
  8019e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019e9:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8019f0:	83 f8 01             	cmp    $0x1,%eax
  8019f3:	74 17                	je     801a0c <free+0xab>
  8019f5:	83 ec 04             	sub    $0x4,%esp
  8019f8:	68 88 3c 80 00       	push   $0x803c88
  8019fd:	68 8e 00 00 00       	push   $0x8e
  801a02:	68 9f 3c 80 00       	push   $0x803c9f
  801a07:	e8 2d eb ff ff       	call   800539 <_panic>

	uint32 n =areaSize[index];
  801a0c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a0f:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a16:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801a19:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a1c:	c1 e0 0c             	shl    $0xc,%eax
  801a1f:	83 ec 08             	sub    $0x8,%esp
  801a22:	50                   	push   %eax
  801a23:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a26:	e8 59 0e 00 00       	call   802884 <sys_free_user_mem>
  801a2b:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801a2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a31:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801a38:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  801a3c:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801a41:	05 00 00 00 80       	add    $0x80000000,%eax
  801a46:	c1 e8 0c             	shr    $0xc,%eax
  801a49:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  801a4c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a52:	01 d0                	add    %edx,%eax
  801a54:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801a57:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a5a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a5d:	73 45                	jae    801aa4 <free+0x143>
  801a5f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a62:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801a69:	83 f8 02             	cmp    $0x2,%eax
  801a6c:	75 36                	jne    801aa4 <free+0x143>
		n +=areaSize[next];
  801a6e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a71:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a78:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  801a7b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a7e:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801a85:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801a89:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a8c:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801a93:	00 00 00 00 
		areaSize[index] =n;}
  801a97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a9a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a9d:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)

	uint32 prev =NO_AREA;
  801aa4:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  801aab:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  801ab2:	eb 13                	jmp    801ac7 <free+0x166>
		prev =i;
  801ab4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ab7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  801aba:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801abd:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ac4:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  801ac7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801aca:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801acd:	72 e5                	jb     801ab4 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  801acf:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  801ad3:	74 4b                	je     801b20 <free+0x1bf>
  801ad5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ad8:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801adf:	83 f8 02             	cmp    $0x2,%eax
  801ae2:	75 3c                	jne    801b20 <free+0x1bf>
		n +=areaSize[prev];
  801ae4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ae7:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801aee:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  801af1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801af4:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801afb:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801aff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b02:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801b09:	00 00 00 00 
		areaSize[prev] =n;
  801b0d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b10:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801b13:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		index = prev;}
  801b1a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b1d:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  801b20:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b23:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b26:	01 d0                	add    %edx,%eax
  801b28:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b2b:	75 2f                	jne    801b5c <free+0x1fb>
		areaSize[index] =0;
  801b2d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b30:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801b37:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801b3b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b3e:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801b45:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  801b49:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b4c:	05 00 00 08 00       	add    $0x80000,%eax
  801b51:	c1 e0 0c             	shl    $0xc,%eax
  801b54:	a3 4c 40 90 00       	mov    %eax,0x90404c
  801b59:	eb 01                	jmp    801b5c <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801b5b:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  801b5c:	c9                   	leave  
  801b5d:	c3                   	ret    

00801b5e <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  801b5e:	55                   	push   %ebp
  801b5f:	89 e5                	mov    %esp,%ebp
  801b61:	83 ec 58             	sub    $0x58,%esp
  801b64:	8b 45 10             	mov    0x10(%ebp),%eax
  801b67:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801b6a:	e8 7d fb ff ff       	call   8016ec <uheap_init>
	if (size == 0) return NULL ;
  801b6f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b73:	75 0a                	jne    801b7f <smalloc+0x21>
  801b75:	b8 00 00 00 00       	mov    $0x0,%eax
  801b7a:	e9 e4 02 00 00       	jmp    801e63 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801b7f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b83:	75 0a                	jne    801b8f <smalloc+0x31>
  801b85:	b8 00 00 00 00       	mov    $0x0,%eax
  801b8a:	e9 d4 02 00 00       	jmp    801e63 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801b8f:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  801b96:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b99:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b9c:	01 d0                	add    %edx,%eax
  801b9e:	48                   	dec    %eax
  801b9f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  801ba2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ba5:	ba 00 00 00 00       	mov    $0x0,%edx
  801baa:	f7 75 d8             	divl   -0x28(%ebp)
  801bad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bb0:	29 d0                	sub    %edx,%eax
  801bb2:	c1 e8 0c             	shr    $0xc,%eax
  801bb5:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801bb8:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801bbd:	05 00 00 00 80       	add    $0x80000000,%eax
  801bc2:	c1 e8 0c             	shr    $0xc,%eax
  801bc5:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  801bc8:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801bcf:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  801bd6:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801bdd:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  801be4:	eb 64                	jmp    801c4a <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  801be6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801be9:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801bf0:	83 f8 02             	cmp    $0x2,%eax
  801bf3:	75 48                	jne    801c3d <smalloc+0xdf>
		if (areaSize[i] == need){
  801bf5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bf8:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801bff:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801c02:	75 08                	jne    801c0c <smalloc+0xae>
		 bgin = i;
  801c04:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c07:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  801c0a:	eb 46                	jmp    801c52 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  801c0c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c0f:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c16:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801c19:	76 22                	jbe    801c3d <smalloc+0xdf>
  801c1b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c1e:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c25:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801c28:	76 13                	jbe    801c3d <smalloc+0xdf>
				gindex=i;
  801c2a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  801c30:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c33:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c3a:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  801c3d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c40:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c47:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  801c4a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c4d:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801c50:	72 94                	jb     801be6 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  801c52:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801c56:	75 36                	jne    801c8e <smalloc+0x130>
  801c58:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801c5c:	74 30                	je     801c8e <smalloc+0x130>
		bgin = gindex;
  801c5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c61:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  801c64:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c67:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c6a:	01 c2                	add    %eax,%edx
  801c6c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c6f:	2b 45 d0             	sub    -0x30(%ebp),%eax
  801c72:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  801c79:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c7c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c7f:	01 d0                	add    %edx,%eax
  801c81:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801c88:	02 00 00 00 
  801c8c:	eb 46                	jmp    801cd4 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  801c8e:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801c92:	75 40                	jne    801cd4 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801c94:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801c99:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801c9e:	29 c2                	sub    %eax,%edx
  801ca0:	89 d0                	mov    %edx,%eax
  801ca2:	c1 e8 0c             	shr    $0xc,%eax
  801ca5:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  801ca8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801cab:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801cae:	76 0a                	jbe    801cba <smalloc+0x15c>
  801cb0:	b8 00 00 00 00       	mov    $0x0,%eax
  801cb5:	e9 a9 01 00 00       	jmp    801e63 <smalloc+0x305>
	bgin = uPag;
  801cba:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801cbd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  801cc0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801cc3:	c1 e0 0c             	shl    $0xc,%eax
  801cc6:	89 c2                	mov    %eax,%edx
  801cc8:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ccd:	01 d0                	add    %edx,%eax
  801ccf:	a3 4c 40 90 00       	mov    %eax,0x90404c
}
	areaSize[bgin]=need;
  801cd4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd7:	8b 55 d0             	mov    -0x30(%ebp),%edx
  801cda:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin]=AREA_USED;
  801ce1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ce4:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801ceb:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  801cef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cf2:	05 00 00 08 00       	add    $0x80000,%eax
  801cf7:	c1 e0 0c             	shl    $0xc,%eax
  801cfa:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  801cfd:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801d00:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  801d04:	52                   	push   %edx
  801d05:	50                   	push   %eax
  801d06:	ff 75 0c             	pushl  0xc(%ebp)
  801d09:	ff 75 08             	pushl  0x8(%ebp)
  801d0c:	e8 2f 08 00 00       	call   802540 <sys_create_shared_object>
  801d11:	83 c4 10             	add    $0x10,%esp
  801d14:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  801d17:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  801d1b:	0f 89 3f 01 00 00    	jns    801e60 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  801d21:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d24:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d2b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  801d2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d31:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801d38:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801d3c:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801d41:	05 00 00 00 80       	add    $0x80000000,%eax
  801d46:	c1 e8 0c             	shr    $0xc,%eax
  801d49:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  801d4c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d4f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d52:	01 d0                	add    %edx,%eax
  801d54:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  801d57:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801d5a:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801d5d:	73 45                	jae    801da4 <smalloc+0x246>
  801d5f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801d62:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801d69:	83 f8 02             	cmp    $0x2,%eax
  801d6c:	75 36                	jne    801da4 <smalloc+0x246>
				n +=areaSize[next];
  801d6e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801d71:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d78:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  801d7b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801d7e:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801d85:	00 00 00 00 
				areaState[next] = AREA_NONE;
  801d89:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801d8c:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801d93:	00 00 00 00 
                areaSize[bgin] = n; }
  801d97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d9a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d9d:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			    uint32 pre = NO_AREA;
  801da4:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  801dab:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  801db2:	eb 13                	jmp    801dc7 <smalloc+0x269>
				pre = scann;
  801db4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801db7:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  801dba:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801dbd:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801dc4:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  801dc7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801dca:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801dcd:	72 e5                	jb     801db4 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  801dcf:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801dd3:	74 4b                	je     801e20 <smalloc+0x2c2>
  801dd5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801dd8:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801ddf:	83 f8 02             	cmp    $0x2,%eax
  801de2:	75 3c                	jne    801e20 <smalloc+0x2c2>
				n+=areaSize[pre];
  801de4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801de7:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801dee:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  801df1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801df4:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801dfb:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801dff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e02:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801e09:	00 00 00 00 
				areaSize[pre] = n;
  801e0d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e10:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801e13:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
				bgin = pre;
  801e1a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e1d:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  801e20:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e23:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e26:	01 d0                	add    %edx,%eax
  801e28:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801e2b:	75 2c                	jne    801e59 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  801e2d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e30:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801e37:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801e3b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e3e:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801e45:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801e49:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e4c:	05 00 00 08 00       	add    $0x80000,%eax
  801e51:	c1 e0 0c             	shl    $0xc,%eax
  801e54:	a3 4c 40 90 00       	mov    %eax,0x90404c
			return NULL; }
  801e59:	b8 00 00 00 00       	mov    $0x0,%eax
  801e5e:	eb 03                	jmp    801e63 <smalloc+0x305>
	return (void*)address;
  801e60:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  801e63:	c9                   	leave  
  801e64:	c3                   	ret    

00801e65 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  801e65:	55                   	push   %ebp
  801e66:	89 e5                	mov    %esp,%ebp
  801e68:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e6b:	e8 7c f8 ff ff       	call   8016ec <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801e70:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801e74:	75 0a                	jne    801e80 <sget+0x1b>
  801e76:	b8 00 00 00 00       	mov    $0x0,%eax
  801e7b:	e9 08 03 00 00       	jmp    802188 <sget+0x323>
	int size = 0;
  801e80:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801e87:	8b 45 08             	mov    0x8(%ebp),%eax
  801e8a:	83 ec 04             	sub    $0x4,%esp
  801e8d:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  801e90:	52                   	push   %edx
  801e91:	ff 75 0c             	pushl  0xc(%ebp)
  801e94:	50                   	push   %eax
  801e95:	e8 d0 06 00 00       	call   80256a <sys_get_share_info>
  801e9a:	83 c4 10             	add    $0x10,%esp
  801e9d:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  801ea0:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  801ea4:	78 07                	js     801ead <sget+0x48>
  801ea6:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801ea9:	85 c0                	test   %eax,%eax
  801eab:	7f 0a                	jg     801eb7 <sget+0x52>
  801ead:	b8 00 00 00 00       	mov    $0x0,%eax
  801eb2:	e9 d1 02 00 00       	jmp    802188 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  801eb7:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801ebe:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801ec1:	89 c2                	mov    %eax,%edx
  801ec3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ec6:	01 d0                	add    %edx,%eax
  801ec8:	48                   	dec    %eax
  801ec9:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801ecc:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801ecf:	ba 00 00 00 00       	mov    $0x0,%edx
  801ed4:	f7 75 d4             	divl   -0x2c(%ebp)
  801ed7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801eda:	29 d0                	sub    %edx,%eax
  801edc:	c1 e8 0c             	shr    $0xc,%eax
  801edf:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801ee2:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ee7:	05 00 00 00 80       	add    $0x80000000,%eax
  801eec:	c1 e8 0c             	shr    $0xc,%eax
  801eef:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  801ef2:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801ef9:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  801f00:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801f07:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  801f0e:	eb 64                	jmp    801f74 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  801f10:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f13:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801f1a:	83 f8 02             	cmp    $0x2,%eax
  801f1d:	75 48                	jne    801f67 <sget+0x102>
		if (areaSize[i]==need) {
  801f1f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f22:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f29:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801f2c:	75 08                	jne    801f36 <sget+0xd1>
			bgin =i;
  801f2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f31:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  801f34:	eb 46                	jmp    801f7c <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  801f36:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f39:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f40:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801f43:	76 22                	jbe    801f67 <sget+0x102>
  801f45:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f48:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f4f:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801f52:	76 13                	jbe    801f67 <sget+0x102>
			gindex = i;
  801f54:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f57:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  801f5a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f5d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f64:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  801f67:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f6a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f71:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  801f74:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f77:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801f7a:	72 94                	jb     801f10 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  801f7c:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801f80:	75 36                	jne    801fb8 <sget+0x153>
  801f82:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801f86:	74 30                	je     801fb8 <sget+0x153>
	 bgin = gindex;
  801f88:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f8b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  801f8e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f91:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f94:	01 c2                	add    %eax,%edx
  801f96:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f99:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801f9c:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  801fa3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fa6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fa9:	01 d0                	add    %edx,%eax
  801fab:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801fb2:	02 00 00 00 
  801fb6:	eb 46                	jmp    801ffe <sget+0x199>
  801fb8:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801fbc:	75 40                	jne    801ffe <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801fbe:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801fc3:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801fc8:	29 c2                	sub    %eax,%edx
  801fca:	89 d0                	mov    %edx,%eax
  801fcc:	c1 e8 0c             	shr    $0xc,%eax
  801fcf:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  801fd2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fd5:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801fd8:	76 0a                	jbe    801fe4 <sget+0x17f>
  801fda:	b8 00 00 00 00       	mov    $0x0,%eax
  801fdf:	e9 a4 01 00 00       	jmp    802188 <sget+0x323>
		bgin = usPag;
  801fe4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801fe7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  801fea:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fed:	c1 e0 0c             	shl    $0xc,%eax
  801ff0:	89 c2                	mov    %eax,%edx
  801ff2:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ff7:	01 d0                	add    %edx,%eax
  801ff9:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
	areaSize[bgin] = need;
  801ffe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802001:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802004:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin] = AREA_USED;
  80200b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80200e:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  802015:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  802019:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80201c:	05 00 00 08 00       	add    $0x80000,%eax
  802021:	c1 e0 0c             	shl    $0xc,%eax
  802024:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  802027:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80202a:	83 ec 08             	sub    $0x8,%esp
  80202d:	50                   	push   %eax
  80202e:	ff 75 d8             	pushl  -0x28(%ebp)
  802031:	e8 52 05 00 00       	call   802588 <sys_get_shared_object>
  802036:	83 c4 10             	add    $0x10,%esp
  802039:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  80203c:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802040:	0f 89 3f 01 00 00    	jns    802185 <sget+0x320>
		uint32 n = areaSize[bgin];
  802046:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802049:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802050:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  802053:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802056:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  80205d:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802061:	a1 4c 40 90 00       	mov    0x90404c,%eax
  802066:	05 00 00 00 80       	add    $0x80000000,%eax
  80206b:	c1 e8 0c             	shr    $0xc,%eax
  80206e:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  802071:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802074:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802077:	01 d0                	add    %edx,%eax
  802079:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  80207c:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80207f:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802082:	73 45                	jae    8020c9 <sget+0x264>
  802084:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802087:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80208e:	83 f8 02             	cmp    $0x2,%eax
  802091:	75 36                	jne    8020c9 <sget+0x264>
		n += areaSize[next];
  802093:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802096:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80209d:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  8020a0:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8020a3:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8020aa:	00 00 00 00 
			areaState[next] = AREA_NONE;
  8020ae:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8020b1:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8020b8:	00 00 00 00 
			areaSize[bgin] = n;}
  8020bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020bf:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8020c2:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		uint32 pre = NO_AREA;
  8020c9:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  8020d0:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  8020d7:	eb 13                	jmp    8020ec <sget+0x287>
			 pre=scann;
  8020d9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020dc:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  8020df:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020e2:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8020e9:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  8020ec:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020ef:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8020f2:	72 e5                	jb     8020d9 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  8020f4:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  8020f8:	74 4b                	je     802145 <sget+0x2e0>
  8020fa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020fd:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  802104:	83 f8 02             	cmp    $0x2,%eax
  802107:	75 3c                	jne    802145 <sget+0x2e0>
			n += areaSize[pre];
  802109:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80210c:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802113:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  802116:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802119:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802120:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  802124:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802127:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80212e:	00 00 00 00 
			areaSize[pre]=n;
  802132:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802135:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802138:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			bgin = pre;}
  80213f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802142:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  802145:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802148:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80214b:	01 d0                	add    %edx,%eax
  80214d:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802150:	75 2c                	jne    80217e <sget+0x319>
			areaSize[bgin] = 0;
  802152:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802155:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  80215c:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  802160:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802163:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80216a:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  80216e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802171:	05 00 00 08 00       	add    $0x80000,%eax
  802176:	c1 e0 0c             	shl    $0xc,%eax
  802179:	a3 4c 40 90 00       	mov    %eax,0x90404c
		return NULL;
  80217e:	b8 00 00 00 00       	mov    $0x0,%eax
  802183:	eb 03                	jmp    802188 <sget+0x323>
	}
	    return (void*)address;
  802185:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  802188:	c9                   	leave  
  802189:	c3                   	ret    

0080218a <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80218a:	55                   	push   %ebp
  80218b:	89 e5                	mov    %esp,%ebp
  80218d:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802190:	8b 45 08             	mov    0x8(%ebp),%eax
  802193:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  802196:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802199:	85 c0                	test   %eax,%eax
  80219b:	79 16                	jns    8021b3 <sfree+0x29>
  80219d:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8021a2:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  8021a5:	73 0c                	jae    8021b3 <sfree+0x29>
  8021a7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021aa:	25 ff 0f 00 00       	and    $0xfff,%eax
  8021af:	85 c0                	test   %eax,%eax
  8021b1:	74 17                	je     8021ca <sfree+0x40>
  8021b3:	83 ec 04             	sub    $0x4,%esp
  8021b6:	68 ab 3c 80 00       	push   $0x803cab
  8021bb:	68 4e 01 00 00       	push   $0x14e
  8021c0:	68 9f 3c 80 00       	push   $0x803c9f
  8021c5:	e8 6f e3 ff ff       	call   800539 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  8021ca:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021cd:	05 00 00 00 80       	add    $0x80000000,%eax
  8021d2:	c1 e8 0c             	shr    $0xc,%eax
  8021d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  8021d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021db:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8021e2:	83 f8 01             	cmp    $0x1,%eax
  8021e5:	74 17                	je     8021fe <sfree+0x74>
  8021e7:	83 ec 04             	sub    $0x4,%esp
  8021ea:	68 ab 3c 80 00       	push   $0x803cab
  8021ef:	68 50 01 00 00       	push   $0x150
  8021f4:	68 9f 3c 80 00       	push   $0x803c9f
  8021f9:	e8 3b e3 ff ff       	call   800539 <_panic>
	sys_delete_shared_object(0, virtual_address);
  8021fe:	83 ec 08             	sub    $0x8,%esp
  802201:	ff 75 08             	pushl  0x8(%ebp)
  802204:	6a 00                	push   $0x0
  802206:	e8 9a 03 00 00       	call   8025a5 <sys_delete_shared_object>
  80220b:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  80220e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802211:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802218:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  80221b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80221e:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  802225:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802229:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80222e:	05 00 00 00 80       	add    $0x80000000,%eax
  802233:	c1 e8 0c             	shr    $0xc,%eax
  802236:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  802239:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80223c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80223f:	01 d0                	add    %edx,%eax
  802241:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  802244:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802247:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80224a:	73 45                	jae    802291 <sfree+0x107>
  80224c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80224f:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  802256:	83 f8 02             	cmp    $0x2,%eax
  802259:	75 36                	jne    802291 <sfree+0x107>
			n += areaSize[next];
  80225b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80225e:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802265:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  802268:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80226b:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802272:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802276:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802279:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802280:	00 00 00 00 
			areaSize[start] = n;
  802284:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802287:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80228a:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  802291:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  802298:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  80229f:	eb 13                	jmp    8022b4 <sfree+0x12a>
		prev = k;
  8022a1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022a4:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  8022a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022aa:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8022b1:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  8022b4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022b7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8022ba:	72 e5                	jb     8022a1 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  8022bc:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  8022c0:	74 4b                	je     80230d <sfree+0x183>
  8022c2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022c5:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8022cc:	83 f8 02             	cmp    $0x2,%eax
  8022cf:	75 3c                	jne    80230d <sfree+0x183>
		n += areaSize[prev];
  8022d1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022d4:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8022db:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  8022de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022e1:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8022e8:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8022ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022ef:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8022f6:	00 00 00 00 
		areaSize[prev] = n;
  8022fa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022fd:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802300:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		start = prev;
  802307:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80230a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  80230d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802310:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802313:	01 d0                	add    %edx,%eax
  802315:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802318:	75 2c                	jne    802346 <sfree+0x1bc>
		areaSize[start] = 0;
  80231a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80231d:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802324:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802328:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80232b:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802332:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  802336:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802339:	05 00 00 08 00       	add    $0x80000,%eax
  80233e:	c1 e0 0c             	shl    $0xc,%eax
  802341:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
}
  802346:	90                   	nop
  802347:	c9                   	leave  
  802348:	c3                   	ret    

00802349 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802349:	55                   	push   %ebp
  80234a:	89 e5                	mov    %esp,%ebp
  80234c:	57                   	push   %edi
  80234d:	56                   	push   %esi
  80234e:	53                   	push   %ebx
  80234f:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802352:	8b 45 08             	mov    0x8(%ebp),%eax
  802355:	8b 55 0c             	mov    0xc(%ebp),%edx
  802358:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80235b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80235e:	8b 7d 18             	mov    0x18(%ebp),%edi
  802361:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802364:	cd 30                	int    $0x30
  802366:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802369:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80236c:	83 c4 10             	add    $0x10,%esp
  80236f:	5b                   	pop    %ebx
  802370:	5e                   	pop    %esi
  802371:	5f                   	pop    %edi
  802372:	5d                   	pop    %ebp
  802373:	c3                   	ret    

00802374 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802374:	55                   	push   %ebp
  802375:	89 e5                	mov    %esp,%ebp
  802377:	83 ec 04             	sub    $0x4,%esp
  80237a:	8b 45 10             	mov    0x10(%ebp),%eax
  80237d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802380:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802383:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802387:	8b 45 08             	mov    0x8(%ebp),%eax
  80238a:	6a 00                	push   $0x0
  80238c:	51                   	push   %ecx
  80238d:	52                   	push   %edx
  80238e:	ff 75 0c             	pushl  0xc(%ebp)
  802391:	50                   	push   %eax
  802392:	6a 00                	push   $0x0
  802394:	e8 b0 ff ff ff       	call   802349 <syscall>
  802399:	83 c4 18             	add    $0x18,%esp
}
  80239c:	90                   	nop
  80239d:	c9                   	leave  
  80239e:	c3                   	ret    

0080239f <sys_cgetc>:

int
sys_cgetc(void)
{
  80239f:	55                   	push   %ebp
  8023a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8023a2:	6a 00                	push   $0x0
  8023a4:	6a 00                	push   $0x0
  8023a6:	6a 00                	push   $0x0
  8023a8:	6a 00                	push   $0x0
  8023aa:	6a 00                	push   $0x0
  8023ac:	6a 02                	push   $0x2
  8023ae:	e8 96 ff ff ff       	call   802349 <syscall>
  8023b3:	83 c4 18             	add    $0x18,%esp
}
  8023b6:	c9                   	leave  
  8023b7:	c3                   	ret    

008023b8 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8023b8:	55                   	push   %ebp
  8023b9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8023bb:	6a 00                	push   $0x0
  8023bd:	6a 00                	push   $0x0
  8023bf:	6a 00                	push   $0x0
  8023c1:	6a 00                	push   $0x0
  8023c3:	6a 00                	push   $0x0
  8023c5:	6a 03                	push   $0x3
  8023c7:	e8 7d ff ff ff       	call   802349 <syscall>
  8023cc:	83 c4 18             	add    $0x18,%esp
}
  8023cf:	90                   	nop
  8023d0:	c9                   	leave  
  8023d1:	c3                   	ret    

008023d2 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8023d2:	55                   	push   %ebp
  8023d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8023d5:	6a 00                	push   $0x0
  8023d7:	6a 00                	push   $0x0
  8023d9:	6a 00                	push   $0x0
  8023db:	6a 00                	push   $0x0
  8023dd:	6a 00                	push   $0x0
  8023df:	6a 04                	push   $0x4
  8023e1:	e8 63 ff ff ff       	call   802349 <syscall>
  8023e6:	83 c4 18             	add    $0x18,%esp
}
  8023e9:	90                   	nop
  8023ea:	c9                   	leave  
  8023eb:	c3                   	ret    

008023ec <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8023ec:	55                   	push   %ebp
  8023ed:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8023ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f5:	6a 00                	push   $0x0
  8023f7:	6a 00                	push   $0x0
  8023f9:	6a 00                	push   $0x0
  8023fb:	52                   	push   %edx
  8023fc:	50                   	push   %eax
  8023fd:	6a 08                	push   $0x8
  8023ff:	e8 45 ff ff ff       	call   802349 <syscall>
  802404:	83 c4 18             	add    $0x18,%esp
}
  802407:	c9                   	leave  
  802408:	c3                   	ret    

00802409 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802409:	55                   	push   %ebp
  80240a:	89 e5                	mov    %esp,%ebp
  80240c:	56                   	push   %esi
  80240d:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80240e:	8b 75 18             	mov    0x18(%ebp),%esi
  802411:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802414:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802417:	8b 55 0c             	mov    0xc(%ebp),%edx
  80241a:	8b 45 08             	mov    0x8(%ebp),%eax
  80241d:	56                   	push   %esi
  80241e:	53                   	push   %ebx
  80241f:	51                   	push   %ecx
  802420:	52                   	push   %edx
  802421:	50                   	push   %eax
  802422:	6a 09                	push   $0x9
  802424:	e8 20 ff ff ff       	call   802349 <syscall>
  802429:	83 c4 18             	add    $0x18,%esp
}
  80242c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80242f:	5b                   	pop    %ebx
  802430:	5e                   	pop    %esi
  802431:	5d                   	pop    %ebp
  802432:	c3                   	ret    

00802433 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802433:	55                   	push   %ebp
  802434:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802436:	6a 00                	push   $0x0
  802438:	6a 00                	push   $0x0
  80243a:	6a 00                	push   $0x0
  80243c:	6a 00                	push   $0x0
  80243e:	ff 75 08             	pushl  0x8(%ebp)
  802441:	6a 0a                	push   $0xa
  802443:	e8 01 ff ff ff       	call   802349 <syscall>
  802448:	83 c4 18             	add    $0x18,%esp
}
  80244b:	c9                   	leave  
  80244c:	c3                   	ret    

0080244d <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80244d:	55                   	push   %ebp
  80244e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802450:	6a 00                	push   $0x0
  802452:	6a 00                	push   $0x0
  802454:	6a 00                	push   $0x0
  802456:	ff 75 0c             	pushl  0xc(%ebp)
  802459:	ff 75 08             	pushl  0x8(%ebp)
  80245c:	6a 0b                	push   $0xb
  80245e:	e8 e6 fe ff ff       	call   802349 <syscall>
  802463:	83 c4 18             	add    $0x18,%esp
}
  802466:	c9                   	leave  
  802467:	c3                   	ret    

00802468 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802468:	55                   	push   %ebp
  802469:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80246b:	6a 00                	push   $0x0
  80246d:	6a 00                	push   $0x0
  80246f:	6a 00                	push   $0x0
  802471:	6a 00                	push   $0x0
  802473:	6a 00                	push   $0x0
  802475:	6a 0c                	push   $0xc
  802477:	e8 cd fe ff ff       	call   802349 <syscall>
  80247c:	83 c4 18             	add    $0x18,%esp
}
  80247f:	c9                   	leave  
  802480:	c3                   	ret    

00802481 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802481:	55                   	push   %ebp
  802482:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802484:	6a 00                	push   $0x0
  802486:	6a 00                	push   $0x0
  802488:	6a 00                	push   $0x0
  80248a:	6a 00                	push   $0x0
  80248c:	6a 00                	push   $0x0
  80248e:	6a 0d                	push   $0xd
  802490:	e8 b4 fe ff ff       	call   802349 <syscall>
  802495:	83 c4 18             	add    $0x18,%esp
}
  802498:	c9                   	leave  
  802499:	c3                   	ret    

0080249a <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80249a:	55                   	push   %ebp
  80249b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80249d:	6a 00                	push   $0x0
  80249f:	6a 00                	push   $0x0
  8024a1:	6a 00                	push   $0x0
  8024a3:	6a 00                	push   $0x0
  8024a5:	6a 00                	push   $0x0
  8024a7:	6a 0e                	push   $0xe
  8024a9:	e8 9b fe ff ff       	call   802349 <syscall>
  8024ae:	83 c4 18             	add    $0x18,%esp
}
  8024b1:	c9                   	leave  
  8024b2:	c3                   	ret    

008024b3 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8024b3:	55                   	push   %ebp
  8024b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8024b6:	6a 00                	push   $0x0
  8024b8:	6a 00                	push   $0x0
  8024ba:	6a 00                	push   $0x0
  8024bc:	6a 00                	push   $0x0
  8024be:	6a 00                	push   $0x0
  8024c0:	6a 0f                	push   $0xf
  8024c2:	e8 82 fe ff ff       	call   802349 <syscall>
  8024c7:	83 c4 18             	add    $0x18,%esp
}
  8024ca:	c9                   	leave  
  8024cb:	c3                   	ret    

008024cc <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8024cc:	55                   	push   %ebp
  8024cd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8024cf:	6a 00                	push   $0x0
  8024d1:	6a 00                	push   $0x0
  8024d3:	6a 00                	push   $0x0
  8024d5:	6a 00                	push   $0x0
  8024d7:	ff 75 08             	pushl  0x8(%ebp)
  8024da:	6a 10                	push   $0x10
  8024dc:	e8 68 fe ff ff       	call   802349 <syscall>
  8024e1:	83 c4 18             	add    $0x18,%esp
}
  8024e4:	c9                   	leave  
  8024e5:	c3                   	ret    

008024e6 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8024e6:	55                   	push   %ebp
  8024e7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8024e9:	6a 00                	push   $0x0
  8024eb:	6a 00                	push   $0x0
  8024ed:	6a 00                	push   $0x0
  8024ef:	6a 00                	push   $0x0
  8024f1:	6a 00                	push   $0x0
  8024f3:	6a 11                	push   $0x11
  8024f5:	e8 4f fe ff ff       	call   802349 <syscall>
  8024fa:	83 c4 18             	add    $0x18,%esp
}
  8024fd:	90                   	nop
  8024fe:	c9                   	leave  
  8024ff:	c3                   	ret    

00802500 <sys_cputc>:

void
sys_cputc(const char c)
{
  802500:	55                   	push   %ebp
  802501:	89 e5                	mov    %esp,%ebp
  802503:	83 ec 04             	sub    $0x4,%esp
  802506:	8b 45 08             	mov    0x8(%ebp),%eax
  802509:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80250c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802510:	6a 00                	push   $0x0
  802512:	6a 00                	push   $0x0
  802514:	6a 00                	push   $0x0
  802516:	6a 00                	push   $0x0
  802518:	50                   	push   %eax
  802519:	6a 01                	push   $0x1
  80251b:	e8 29 fe ff ff       	call   802349 <syscall>
  802520:	83 c4 18             	add    $0x18,%esp
}
  802523:	90                   	nop
  802524:	c9                   	leave  
  802525:	c3                   	ret    

00802526 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802526:	55                   	push   %ebp
  802527:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802529:	6a 00                	push   $0x0
  80252b:	6a 00                	push   $0x0
  80252d:	6a 00                	push   $0x0
  80252f:	6a 00                	push   $0x0
  802531:	6a 00                	push   $0x0
  802533:	6a 14                	push   $0x14
  802535:	e8 0f fe ff ff       	call   802349 <syscall>
  80253a:	83 c4 18             	add    $0x18,%esp
}
  80253d:	90                   	nop
  80253e:	c9                   	leave  
  80253f:	c3                   	ret    

00802540 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802540:	55                   	push   %ebp
  802541:	89 e5                	mov    %esp,%ebp
  802543:	83 ec 04             	sub    $0x4,%esp
  802546:	8b 45 10             	mov    0x10(%ebp),%eax
  802549:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80254c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80254f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802553:	8b 45 08             	mov    0x8(%ebp),%eax
  802556:	6a 00                	push   $0x0
  802558:	51                   	push   %ecx
  802559:	52                   	push   %edx
  80255a:	ff 75 0c             	pushl  0xc(%ebp)
  80255d:	50                   	push   %eax
  80255e:	6a 15                	push   $0x15
  802560:	e8 e4 fd ff ff       	call   802349 <syscall>
  802565:	83 c4 18             	add    $0x18,%esp
}
  802568:	c9                   	leave  
  802569:	c3                   	ret    

0080256a <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80256a:	55                   	push   %ebp
  80256b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80256d:	8b 55 10             	mov    0x10(%ebp),%edx
  802570:	8b 45 0c             	mov    0xc(%ebp),%eax
  802573:	6a 00                	push   $0x0
  802575:	6a 00                	push   $0x0
  802577:	52                   	push   %edx
  802578:	50                   	push   %eax
  802579:	ff 75 08             	pushl  0x8(%ebp)
  80257c:	6a 16                	push   $0x16
  80257e:	e8 c6 fd ff ff       	call   802349 <syscall>
  802583:	83 c4 18             	add    $0x18,%esp
}
  802586:	c9                   	leave  
  802587:	c3                   	ret    

00802588 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802588:	55                   	push   %ebp
  802589:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80258b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80258e:	8b 45 08             	mov    0x8(%ebp),%eax
  802591:	6a 00                	push   $0x0
  802593:	6a 00                	push   $0x0
  802595:	6a 00                	push   $0x0
  802597:	52                   	push   %edx
  802598:	50                   	push   %eax
  802599:	6a 17                	push   $0x17
  80259b:	e8 a9 fd ff ff       	call   802349 <syscall>
  8025a0:	83 c4 18             	add    $0x18,%esp
}
  8025a3:	c9                   	leave  
  8025a4:	c3                   	ret    

008025a5 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8025a5:	55                   	push   %ebp
  8025a6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8025a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ae:	6a 00                	push   $0x0
  8025b0:	6a 00                	push   $0x0
  8025b2:	6a 00                	push   $0x0
  8025b4:	52                   	push   %edx
  8025b5:	50                   	push   %eax
  8025b6:	6a 18                	push   $0x18
  8025b8:	e8 8c fd ff ff       	call   802349 <syscall>
  8025bd:	83 c4 18             	add    $0x18,%esp
}
  8025c0:	c9                   	leave  
  8025c1:	c3                   	ret    

008025c2 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8025c2:	55                   	push   %ebp
  8025c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8025c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c8:	6a 00                	push   $0x0
  8025ca:	ff 75 14             	pushl  0x14(%ebp)
  8025cd:	ff 75 10             	pushl  0x10(%ebp)
  8025d0:	ff 75 0c             	pushl  0xc(%ebp)
  8025d3:	50                   	push   %eax
  8025d4:	6a 19                	push   $0x19
  8025d6:	e8 6e fd ff ff       	call   802349 <syscall>
  8025db:	83 c4 18             	add    $0x18,%esp
}
  8025de:	c9                   	leave  
  8025df:	c3                   	ret    

008025e0 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8025e0:	55                   	push   %ebp
  8025e1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8025e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e6:	6a 00                	push   $0x0
  8025e8:	6a 00                	push   $0x0
  8025ea:	6a 00                	push   $0x0
  8025ec:	6a 00                	push   $0x0
  8025ee:	50                   	push   %eax
  8025ef:	6a 1a                	push   $0x1a
  8025f1:	e8 53 fd ff ff       	call   802349 <syscall>
  8025f6:	83 c4 18             	add    $0x18,%esp
}
  8025f9:	90                   	nop
  8025fa:	c9                   	leave  
  8025fb:	c3                   	ret    

008025fc <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8025fc:	55                   	push   %ebp
  8025fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8025ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802602:	6a 00                	push   $0x0
  802604:	6a 00                	push   $0x0
  802606:	6a 00                	push   $0x0
  802608:	6a 00                	push   $0x0
  80260a:	50                   	push   %eax
  80260b:	6a 1b                	push   $0x1b
  80260d:	e8 37 fd ff ff       	call   802349 <syscall>
  802612:	83 c4 18             	add    $0x18,%esp
}
  802615:	c9                   	leave  
  802616:	c3                   	ret    

00802617 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802617:	55                   	push   %ebp
  802618:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80261a:	6a 00                	push   $0x0
  80261c:	6a 00                	push   $0x0
  80261e:	6a 00                	push   $0x0
  802620:	6a 00                	push   $0x0
  802622:	6a 00                	push   $0x0
  802624:	6a 05                	push   $0x5
  802626:	e8 1e fd ff ff       	call   802349 <syscall>
  80262b:	83 c4 18             	add    $0x18,%esp
}
  80262e:	c9                   	leave  
  80262f:	c3                   	ret    

00802630 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802630:	55                   	push   %ebp
  802631:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802633:	6a 00                	push   $0x0
  802635:	6a 00                	push   $0x0
  802637:	6a 00                	push   $0x0
  802639:	6a 00                	push   $0x0
  80263b:	6a 00                	push   $0x0
  80263d:	6a 06                	push   $0x6
  80263f:	e8 05 fd ff ff       	call   802349 <syscall>
  802644:	83 c4 18             	add    $0x18,%esp
}
  802647:	c9                   	leave  
  802648:	c3                   	ret    

00802649 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802649:	55                   	push   %ebp
  80264a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80264c:	6a 00                	push   $0x0
  80264e:	6a 00                	push   $0x0
  802650:	6a 00                	push   $0x0
  802652:	6a 00                	push   $0x0
  802654:	6a 00                	push   $0x0
  802656:	6a 07                	push   $0x7
  802658:	e8 ec fc ff ff       	call   802349 <syscall>
  80265d:	83 c4 18             	add    $0x18,%esp
}
  802660:	c9                   	leave  
  802661:	c3                   	ret    

00802662 <sys_exit_env>:


void sys_exit_env(void)
{
  802662:	55                   	push   %ebp
  802663:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802665:	6a 00                	push   $0x0
  802667:	6a 00                	push   $0x0
  802669:	6a 00                	push   $0x0
  80266b:	6a 00                	push   $0x0
  80266d:	6a 00                	push   $0x0
  80266f:	6a 1c                	push   $0x1c
  802671:	e8 d3 fc ff ff       	call   802349 <syscall>
  802676:	83 c4 18             	add    $0x18,%esp
}
  802679:	90                   	nop
  80267a:	c9                   	leave  
  80267b:	c3                   	ret    

0080267c <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80267c:	55                   	push   %ebp
  80267d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80267f:	6a 00                	push   $0x0
  802681:	6a 00                	push   $0x0
  802683:	ff 75 10             	pushl  0x10(%ebp)
  802686:	ff 75 0c             	pushl  0xc(%ebp)
  802689:	ff 75 08             	pushl  0x8(%ebp)
  80268c:	6a 13                	push   $0x13
  80268e:	e8 b6 fc ff ff       	call   802349 <syscall>
  802693:	83 c4 18             	add    $0x18,%esp
	return ;
  802696:	90                   	nop
}
  802697:	c9                   	leave  
  802698:	c3                   	ret    

00802699 <sys_rcr2>:
uint32 sys_rcr2()
{
  802699:	55                   	push   %ebp
  80269a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80269c:	6a 00                	push   $0x0
  80269e:	6a 00                	push   $0x0
  8026a0:	6a 00                	push   $0x0
  8026a2:	6a 00                	push   $0x0
  8026a4:	6a 00                	push   $0x0
  8026a6:	6a 1e                	push   $0x1e
  8026a8:	e8 9c fc ff ff       	call   802349 <syscall>
  8026ad:	83 c4 18             	add    $0x18,%esp
}
  8026b0:	c9                   	leave  
  8026b1:	c3                   	ret    

008026b2 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8026b2:	55                   	push   %ebp
  8026b3:	89 e5                	mov    %esp,%ebp
  8026b5:	83 ec 04             	sub    $0x4,%esp
  8026b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8026bb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8026be:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8026c2:	6a 00                	push   $0x0
  8026c4:	6a 00                	push   $0x0
  8026c6:	6a 00                	push   $0x0
  8026c8:	6a 00                	push   $0x0
  8026ca:	50                   	push   %eax
  8026cb:	6a 1f                	push   $0x1f
  8026cd:	e8 77 fc ff ff       	call   802349 <syscall>
  8026d2:	83 c4 18             	add    $0x18,%esp
	return ;
  8026d5:	90                   	nop
}
  8026d6:	c9                   	leave  
  8026d7:	c3                   	ret    

008026d8 <rsttst>:
void rsttst()
{
  8026d8:	55                   	push   %ebp
  8026d9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8026db:	6a 00                	push   $0x0
  8026dd:	6a 00                	push   $0x0
  8026df:	6a 00                	push   $0x0
  8026e1:	6a 00                	push   $0x0
  8026e3:	6a 00                	push   $0x0
  8026e5:	6a 21                	push   $0x21
  8026e7:	e8 5d fc ff ff       	call   802349 <syscall>
  8026ec:	83 c4 18             	add    $0x18,%esp
	return ;
  8026ef:	90                   	nop
}
  8026f0:	c9                   	leave  
  8026f1:	c3                   	ret    

008026f2 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8026f2:	55                   	push   %ebp
  8026f3:	89 e5                	mov    %esp,%ebp
  8026f5:	83 ec 04             	sub    $0x4,%esp
  8026f8:	8b 45 14             	mov    0x14(%ebp),%eax
  8026fb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8026fe:	8b 55 18             	mov    0x18(%ebp),%edx
  802701:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802705:	52                   	push   %edx
  802706:	50                   	push   %eax
  802707:	ff 75 10             	pushl  0x10(%ebp)
  80270a:	ff 75 0c             	pushl  0xc(%ebp)
  80270d:	ff 75 08             	pushl  0x8(%ebp)
  802710:	6a 20                	push   $0x20
  802712:	e8 32 fc ff ff       	call   802349 <syscall>
  802717:	83 c4 18             	add    $0x18,%esp
	return ;
  80271a:	90                   	nop
}
  80271b:	c9                   	leave  
  80271c:	c3                   	ret    

0080271d <chktst>:
void chktst(uint32 n)
{
  80271d:	55                   	push   %ebp
  80271e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802720:	6a 00                	push   $0x0
  802722:	6a 00                	push   $0x0
  802724:	6a 00                	push   $0x0
  802726:	6a 00                	push   $0x0
  802728:	ff 75 08             	pushl  0x8(%ebp)
  80272b:	6a 22                	push   $0x22
  80272d:	e8 17 fc ff ff       	call   802349 <syscall>
  802732:	83 c4 18             	add    $0x18,%esp
	return ;
  802735:	90                   	nop
}
  802736:	c9                   	leave  
  802737:	c3                   	ret    

00802738 <inctst>:

void inctst()
{
  802738:	55                   	push   %ebp
  802739:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80273b:	6a 00                	push   $0x0
  80273d:	6a 00                	push   $0x0
  80273f:	6a 00                	push   $0x0
  802741:	6a 00                	push   $0x0
  802743:	6a 00                	push   $0x0
  802745:	6a 23                	push   $0x23
  802747:	e8 fd fb ff ff       	call   802349 <syscall>
  80274c:	83 c4 18             	add    $0x18,%esp
	return ;
  80274f:	90                   	nop
}
  802750:	c9                   	leave  
  802751:	c3                   	ret    

00802752 <gettst>:
uint32 gettst()
{
  802752:	55                   	push   %ebp
  802753:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802755:	6a 00                	push   $0x0
  802757:	6a 00                	push   $0x0
  802759:	6a 00                	push   $0x0
  80275b:	6a 00                	push   $0x0
  80275d:	6a 00                	push   $0x0
  80275f:	6a 24                	push   $0x24
  802761:	e8 e3 fb ff ff       	call   802349 <syscall>
  802766:	83 c4 18             	add    $0x18,%esp
}
  802769:	c9                   	leave  
  80276a:	c3                   	ret    

0080276b <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80276b:	55                   	push   %ebp
  80276c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80276e:	6a 00                	push   $0x0
  802770:	6a 00                	push   $0x0
  802772:	6a 00                	push   $0x0
  802774:	6a 00                	push   $0x0
  802776:	6a 00                	push   $0x0
  802778:	6a 25                	push   $0x25
  80277a:	e8 ca fb ff ff       	call   802349 <syscall>
  80277f:	83 c4 18             	add    $0x18,%esp
  802782:	a3 48 40 90 00       	mov    %eax,0x904048
	return uheapPlaceStrategy ;
  802787:	a1 48 40 90 00       	mov    0x904048,%eax
}
  80278c:	c9                   	leave  
  80278d:	c3                   	ret    

0080278e <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80278e:	55                   	push   %ebp
  80278f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802791:	8b 45 08             	mov    0x8(%ebp),%eax
  802794:	a3 48 40 90 00       	mov    %eax,0x904048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802799:	6a 00                	push   $0x0
  80279b:	6a 00                	push   $0x0
  80279d:	6a 00                	push   $0x0
  80279f:	6a 00                	push   $0x0
  8027a1:	ff 75 08             	pushl  0x8(%ebp)
  8027a4:	6a 26                	push   $0x26
  8027a6:	e8 9e fb ff ff       	call   802349 <syscall>
  8027ab:	83 c4 18             	add    $0x18,%esp
	return ;
  8027ae:	90                   	nop
}
  8027af:	c9                   	leave  
  8027b0:	c3                   	ret    

008027b1 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8027b1:	55                   	push   %ebp
  8027b2:	89 e5                	mov    %esp,%ebp
  8027b4:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8027b5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8027b8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8027bb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027be:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c1:	6a 00                	push   $0x0
  8027c3:	53                   	push   %ebx
  8027c4:	51                   	push   %ecx
  8027c5:	52                   	push   %edx
  8027c6:	50                   	push   %eax
  8027c7:	6a 27                	push   $0x27
  8027c9:	e8 7b fb ff ff       	call   802349 <syscall>
  8027ce:	83 c4 18             	add    $0x18,%esp
}
  8027d1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8027d4:	c9                   	leave  
  8027d5:	c3                   	ret    

008027d6 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8027d6:	55                   	push   %ebp
  8027d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8027d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8027df:	6a 00                	push   $0x0
  8027e1:	6a 00                	push   $0x0
  8027e3:	6a 00                	push   $0x0
  8027e5:	52                   	push   %edx
  8027e6:	50                   	push   %eax
  8027e7:	6a 28                	push   $0x28
  8027e9:	e8 5b fb ff ff       	call   802349 <syscall>
  8027ee:	83 c4 18             	add    $0x18,%esp
}
  8027f1:	c9                   	leave  
  8027f2:	c3                   	ret    

008027f3 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8027f3:	55                   	push   %ebp
  8027f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8027f6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027f9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ff:	6a 00                	push   $0x0
  802801:	51                   	push   %ecx
  802802:	ff 75 10             	pushl  0x10(%ebp)
  802805:	52                   	push   %edx
  802806:	50                   	push   %eax
  802807:	6a 29                	push   $0x29
  802809:	e8 3b fb ff ff       	call   802349 <syscall>
  80280e:	83 c4 18             	add    $0x18,%esp
}
  802811:	c9                   	leave  
  802812:	c3                   	ret    

00802813 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802813:	55                   	push   %ebp
  802814:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802816:	6a 00                	push   $0x0
  802818:	6a 00                	push   $0x0
  80281a:	ff 75 10             	pushl  0x10(%ebp)
  80281d:	ff 75 0c             	pushl  0xc(%ebp)
  802820:	ff 75 08             	pushl  0x8(%ebp)
  802823:	6a 12                	push   $0x12
  802825:	e8 1f fb ff ff       	call   802349 <syscall>
  80282a:	83 c4 18             	add    $0x18,%esp
	return ;
  80282d:	90                   	nop
}
  80282e:	c9                   	leave  
  80282f:	c3                   	ret    

00802830 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802830:	55                   	push   %ebp
  802831:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802833:	8b 55 0c             	mov    0xc(%ebp),%edx
  802836:	8b 45 08             	mov    0x8(%ebp),%eax
  802839:	6a 00                	push   $0x0
  80283b:	6a 00                	push   $0x0
  80283d:	6a 00                	push   $0x0
  80283f:	52                   	push   %edx
  802840:	50                   	push   %eax
  802841:	6a 2a                	push   $0x2a
  802843:	e8 01 fb ff ff       	call   802349 <syscall>
  802848:	83 c4 18             	add    $0x18,%esp
	return;
  80284b:	90                   	nop
}
  80284c:	c9                   	leave  
  80284d:	c3                   	ret    

0080284e <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80284e:	55                   	push   %ebp
  80284f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802851:	6a 00                	push   $0x0
  802853:	6a 00                	push   $0x0
  802855:	6a 00                	push   $0x0
  802857:	6a 00                	push   $0x0
  802859:	6a 00                	push   $0x0
  80285b:	6a 2b                	push   $0x2b
  80285d:	e8 e7 fa ff ff       	call   802349 <syscall>
  802862:	83 c4 18             	add    $0x18,%esp
}
  802865:	c9                   	leave  
  802866:	c3                   	ret    

00802867 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802867:	55                   	push   %ebp
  802868:	89 e5                	mov    %esp,%ebp
  80286a:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80286d:	83 ec 04             	sub    $0x4,%esp
  802870:	68 c3 3c 80 00       	push   $0x803cc3
  802875:	68 0a 01 00 00       	push   $0x10a
  80287a:	68 d3 3c 80 00       	push   $0x803cd3
  80287f:	e8 b5 dc ff ff       	call   800539 <_panic>

00802884 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802884:	55                   	push   %ebp
  802885:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802887:	6a 00                	push   $0x0
  802889:	6a 00                	push   $0x0
  80288b:	6a 00                	push   $0x0
  80288d:	ff 75 0c             	pushl  0xc(%ebp)
  802890:	ff 75 08             	pushl  0x8(%ebp)
  802893:	6a 33                	push   $0x33
  802895:	e8 af fa ff ff       	call   802349 <syscall>
  80289a:	83 c4 18             	add    $0x18,%esp
	return;
  80289d:	90                   	nop
}
  80289e:	c9                   	leave  
  80289f:	c3                   	ret    

008028a0 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8028a0:	55                   	push   %ebp
  8028a1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8028a3:	6a 00                	push   $0x0
  8028a5:	6a 00                	push   $0x0
  8028a7:	6a 00                	push   $0x0
  8028a9:	ff 75 0c             	pushl  0xc(%ebp)
  8028ac:	ff 75 08             	pushl  0x8(%ebp)
  8028af:	6a 34                	push   $0x34
  8028b1:	e8 93 fa ff ff       	call   802349 <syscall>
  8028b6:	83 c4 18             	add    $0x18,%esp
	return ;
  8028b9:	90                   	nop
}
  8028ba:	c9                   	leave  
  8028bb:	c3                   	ret    

008028bc <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8028bc:	55                   	push   %ebp
  8028bd:	89 e5                	mov    %esp,%ebp
  8028bf:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028c2:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8028c9:	eb 36                	jmp    802901 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8028cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028ce:	c1 e0 04             	shl    $0x4,%eax
  8028d1:	05 60 40 90 00       	add    $0x904060,%eax
  8028d6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028dc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028df:	c1 e0 04             	shl    $0x4,%eax
  8028e2:	05 64 40 90 00       	add    $0x904064,%eax
  8028e7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028f0:	c1 e0 04             	shl    $0x4,%eax
  8028f3:	05 6c 40 90 00       	add    $0x90406c,%eax
  8028f8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028fe:	ff 45 fc             	incl   -0x4(%ebp)
  802901:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802905:	7e c4                	jle    8028cb <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802907:	90                   	nop
  802908:	c9                   	leave  
  802909:	c3                   	ret    

0080290a <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80290a:	55                   	push   %ebp
  80290b:	89 e5                	mov    %esp,%ebp
  80290d:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802910:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802917:	eb 24                	jmp    80293d <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802919:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80291c:	c1 e0 04             	shl    $0x4,%eax
  80291f:	05 6c 40 90 00       	add    $0x90406c,%eax
  802924:	8b 00                	mov    (%eax),%eax
  802926:	83 ec 04             	sub    $0x4,%esp
  802929:	50                   	push   %eax
  80292a:	ff 75 f4             	pushl  -0xc(%ebp)
  80292d:	68 e4 3c 80 00       	push   $0x803ce4
  802932:	e8 d0 de ff ff       	call   800807 <cprintf>
  802937:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80293a:	ff 45 f4             	incl   -0xc(%ebp)
  80293d:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802941:	7e d6                	jle    802919 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802943:	90                   	nop
  802944:	c9                   	leave  
  802945:	c3                   	ret    

00802946 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  802946:	55                   	push   %ebp
  802947:	89 e5                	mov    %esp,%ebp
  802949:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  80294c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802950:	75 07                	jne    802959 <get_block_size+0x13>
  802952:	b8 00 00 00 00       	mov    $0x0,%eax
  802957:	eb 1c                	jmp    802975 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802959:	8b 45 08             	mov    0x8(%ebp),%eax
  80295c:	83 e8 0a             	sub    $0xa,%eax
  80295f:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802962:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802965:	8a 00                	mov    (%eax),%al
  802967:	0f b6 c0             	movzbl %al,%eax
  80296a:	ba 01 00 00 00       	mov    $0x1,%edx
  80296f:	88 c1                	mov    %al,%cl
  802971:	d3 e2                	shl    %cl,%edx
  802973:	89 d0                	mov    %edx,%eax
}
  802975:	c9                   	leave  
  802976:	c3                   	ret    

00802977 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802977:	55                   	push   %ebp
  802978:	89 e5                	mov    %esp,%ebp
  80297a:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  80297d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802981:	74 09                	je     80298c <alloc_block+0x15>
  802983:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  80298a:	76 0a                	jbe    802996 <alloc_block+0x1f>
  80298c:	b8 00 00 00 00       	mov    $0x0,%eax
  802991:	e9 45 03 00 00       	jmp    802cdb <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802996:	8b 45 08             	mov    0x8(%ebp),%eax
  802999:	83 c0 0a             	add    $0xa,%eax
  80299c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  80299f:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  8029a3:	eb 1b                	jmp    8029c0 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  8029a5:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  8029a9:	ba 01 00 00 00       	mov    $0x1,%edx
  8029ae:	88 c1                	mov    %al,%cl
  8029b0:	d3 e2                	shl    %cl,%edx
  8029b2:	89 d0                	mov    %edx,%eax
  8029b4:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8029b7:	73 0f                	jae    8029c8 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  8029b9:	8a 45 f7             	mov    -0x9(%ebp),%al
  8029bc:	40                   	inc    %eax
  8029bd:	88 45 f7             	mov    %al,-0x9(%ebp)
  8029c0:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8029c4:	76 df                	jbe    8029a5 <alloc_block+0x2e>
  8029c6:	eb 01                	jmp    8029c9 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  8029c8:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  8029c9:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8029cd:	76 0a                	jbe    8029d9 <alloc_block+0x62>
  8029cf:	b8 00 00 00 00       	mov    $0x0,%eax
  8029d4:	e9 02 03 00 00       	jmp    802cdb <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8029d9:	8a 45 f7             	mov    -0x9(%ebp),%al
  8029dc:	88 45 f6             	mov    %al,-0xa(%ebp)
  8029df:	eb 19                	jmp    8029fa <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8029e1:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8029e5:	c1 e0 04             	shl    $0x4,%eax
  8029e8:	05 60 40 90 00       	add    $0x904060,%eax
  8029ed:	8b 00                	mov    (%eax),%eax
  8029ef:	85 c0                	test   %eax,%eax
  8029f1:	75 0f                	jne    802a02 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8029f3:	8a 45 f6             	mov    -0xa(%ebp),%al
  8029f6:	40                   	inc    %eax
  8029f7:	88 45 f6             	mov    %al,-0xa(%ebp)
  8029fa:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8029fe:	76 e1                	jbe    8029e1 <alloc_block+0x6a>
  802a00:	eb 01                	jmp    802a03 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802a02:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  802a03:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802a07:	0f 86 0b 01 00 00    	jbe    802b18 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  802a0d:	e8 19 ed ff ff       	call   80172b <create_buddy_space>
  802a12:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  802a15:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802a19:	75 0a                	jne    802a25 <alloc_block+0xae>
  802a1b:	b8 00 00 00 00       	mov    $0x0,%eax
  802a20:	e9 b6 02 00 00       	jmp    802cdb <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  802a25:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a28:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802a2b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a2e:	05 00 08 00 00       	add    $0x800,%eax
  802a33:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  802a36:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a39:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  802a3c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a3f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  802a43:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a46:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  802a49:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a4c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802a50:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802a54:	75 14                	jne    802a6a <alloc_block+0xf3>
  802a56:	83 ec 04             	sub    $0x4,%esp
  802a59:	68 f4 3c 80 00       	push   $0x803cf4
  802a5e:	6a 55                	push   $0x55
  802a60:	68 17 3d 80 00       	push   $0x803d17
  802a65:	e8 cf da ff ff       	call   800539 <_panic>
  802a6a:	8b 15 10 41 90 00    	mov    0x904110,%edx
  802a70:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a73:	89 50 02             	mov    %edx,0x2(%eax)
  802a76:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a79:	8b 40 02             	mov    0x2(%eax),%eax
  802a7c:	85 c0                	test   %eax,%eax
  802a7e:	74 0d                	je     802a8d <alloc_block+0x116>
  802a80:	a1 10 41 90 00       	mov    0x904110,%eax
  802a85:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a88:	89 50 06             	mov    %edx,0x6(%eax)
  802a8b:	eb 08                	jmp    802a95 <alloc_block+0x11e>
  802a8d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a90:	a3 14 41 90 00       	mov    %eax,0x904114
  802a95:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a98:	a3 10 41 90 00       	mov    %eax,0x904110
  802a9d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aa0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802aa7:	a1 1c 41 90 00       	mov    0x90411c,%eax
  802aac:	40                   	inc    %eax
  802aad:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  802ab2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802ab6:	75 14                	jne    802acc <alloc_block+0x155>
  802ab8:	83 ec 04             	sub    $0x4,%esp
  802abb:	68 f4 3c 80 00       	push   $0x803cf4
  802ac0:	6a 56                	push   $0x56
  802ac2:	68 17 3d 80 00       	push   $0x803d17
  802ac7:	e8 6d da ff ff       	call   800539 <_panic>
  802acc:	8b 15 10 41 90 00    	mov    0x904110,%edx
  802ad2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ad5:	89 50 02             	mov    %edx,0x2(%eax)
  802ad8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802adb:	8b 40 02             	mov    0x2(%eax),%eax
  802ade:	85 c0                	test   %eax,%eax
  802ae0:	74 0d                	je     802aef <alloc_block+0x178>
  802ae2:	a1 10 41 90 00       	mov    0x904110,%eax
  802ae7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802aea:	89 50 06             	mov    %edx,0x6(%eax)
  802aed:	eb 08                	jmp    802af7 <alloc_block+0x180>
  802aef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802af2:	a3 14 41 90 00       	mov    %eax,0x904114
  802af7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802afa:	a3 10 41 90 00       	mov    %eax,0x904110
  802aff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b02:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b09:	a1 1c 41 90 00       	mov    0x90411c,%eax
  802b0e:	40                   	inc    %eax
  802b0f:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  802b14:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  802b18:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b1c:	c1 e0 04             	shl    $0x4,%eax
  802b1f:	05 60 40 90 00       	add    $0x904060,%eax
  802b24:	8b 00                	mov    (%eax),%eax
  802b26:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  802b29:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802b2d:	75 14                	jne    802b43 <alloc_block+0x1cc>
  802b2f:	83 ec 04             	sub    $0x4,%esp
  802b32:	68 2f 3d 80 00       	push   $0x803d2f
  802b37:	6a 5a                	push   $0x5a
  802b39:	68 17 3d 80 00       	push   $0x803d17
  802b3e:	e8 f6 d9 ff ff       	call   800539 <_panic>
  802b43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b46:	8b 40 02             	mov    0x2(%eax),%eax
  802b49:	85 c0                	test   %eax,%eax
  802b4b:	74 11                	je     802b5e <alloc_block+0x1e7>
  802b4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b50:	8b 40 02             	mov    0x2(%eax),%eax
  802b53:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802b56:	8b 52 06             	mov    0x6(%edx),%edx
  802b59:	89 50 06             	mov    %edx,0x6(%eax)
  802b5c:	eb 15                	jmp    802b73 <alloc_block+0x1fc>
  802b5e:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802b62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b65:	8b 40 06             	mov    0x6(%eax),%eax
  802b68:	c1 e2 04             	shl    $0x4,%edx
  802b6b:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802b71:	89 02                	mov    %eax,(%edx)
  802b73:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b76:	8b 40 06             	mov    0x6(%eax),%eax
  802b79:	85 c0                	test   %eax,%eax
  802b7b:	74 11                	je     802b8e <alloc_block+0x217>
  802b7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b80:	8b 40 06             	mov    0x6(%eax),%eax
  802b83:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802b86:	8b 52 02             	mov    0x2(%edx),%edx
  802b89:	89 50 02             	mov    %edx,0x2(%eax)
  802b8c:	eb 15                	jmp    802ba3 <alloc_block+0x22c>
  802b8e:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802b92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b95:	8b 40 02             	mov    0x2(%eax),%eax
  802b98:	c1 e2 04             	shl    $0x4,%edx
  802b9b:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802ba1:	89 02                	mov    %eax,(%edx)
  802ba3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ba6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802bad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bb0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bb7:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802bbb:	89 c2                	mov    %eax,%edx
  802bbd:	c1 e2 04             	shl    $0x4,%edx
  802bc0:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802bc6:	8b 12                	mov    (%edx),%edx
  802bc8:	4a                   	dec    %edx
  802bc9:	c1 e0 04             	shl    $0x4,%eax
  802bcc:	05 6c 40 90 00       	add    $0x90406c,%eax
  802bd1:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  802bd3:	e9 e2 00 00 00       	jmp    802cba <alloc_block+0x343>
		foundLevel--;
  802bd8:	8a 45 f6             	mov    -0xa(%ebp),%al
  802bdb:	48                   	dec    %eax
  802bdc:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  802bdf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802be2:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  802be5:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802be9:	ba 01 00 00 00       	mov    $0x1,%edx
  802bee:	88 c1                	mov    %al,%cl
  802bf0:	d3 e2                	shl    %cl,%edx
  802bf2:	89 d0                	mov    %edx,%eax
  802bf4:	89 c2                	mov    %eax,%edx
  802bf6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bf9:	01 d0                	add    %edx,%eax
  802bfb:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  802bfe:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c01:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802c04:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  802c06:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c09:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  802c0d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c10:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802c13:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  802c15:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c18:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  802c1c:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802c20:	75 14                	jne    802c36 <alloc_block+0x2bf>
  802c22:	83 ec 04             	sub    $0x4,%esp
  802c25:	68 f4 3c 80 00       	push   $0x803cf4
  802c2a:	6a 63                	push   $0x63
  802c2c:	68 17 3d 80 00       	push   $0x803d17
  802c31:	e8 03 d9 ff ff       	call   800539 <_panic>
  802c36:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802c3a:	c1 e0 04             	shl    $0x4,%eax
  802c3d:	05 60 40 90 00       	add    $0x904060,%eax
  802c42:	8b 10                	mov    (%eax),%edx
  802c44:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c47:	89 50 02             	mov    %edx,0x2(%eax)
  802c4a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c4d:	8b 40 02             	mov    0x2(%eax),%eax
  802c50:	85 c0                	test   %eax,%eax
  802c52:	74 16                	je     802c6a <alloc_block+0x2f3>
  802c54:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802c58:	c1 e0 04             	shl    $0x4,%eax
  802c5b:	05 60 40 90 00       	add    $0x904060,%eax
  802c60:	8b 00                	mov    (%eax),%eax
  802c62:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802c65:	89 50 06             	mov    %edx,0x6(%eax)
  802c68:	eb 12                	jmp    802c7c <alloc_block+0x305>
  802c6a:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802c6e:	c1 e0 04             	shl    $0x4,%eax
  802c71:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802c77:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c7a:	89 02                	mov    %eax,(%edx)
  802c7c:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802c80:	c1 e0 04             	shl    $0x4,%eax
  802c83:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802c89:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c8c:	89 02                	mov    %eax,(%edx)
  802c8e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c91:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c98:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802c9c:	89 c2                	mov    %eax,%edx
  802c9e:	c1 e2 04             	shl    $0x4,%edx
  802ca1:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802ca7:	8b 12                	mov    (%edx),%edx
  802ca9:	42                   	inc    %edx
  802caa:	c1 e0 04             	shl    $0x4,%eax
  802cad:	05 6c 40 90 00       	add    $0x90406c,%eax
  802cb2:	89 10                	mov    %edx,(%eax)
	    block =left;
  802cb4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802cb7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  802cba:	8a 45 f6             	mov    -0xa(%ebp),%al
  802cbd:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802cc0:	0f 87 12 ff ff ff    	ja     802bd8 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  802cc6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cc9:	8a 55 f7             	mov    -0x9(%ebp),%dl
  802ccc:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  802cce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cd1:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  802cd5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cd8:	83 c0 0a             	add    $0xa,%eax
}
  802cdb:	c9                   	leave  
  802cdc:	c3                   	ret    

00802cdd <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  802cdd:	55                   	push   %ebp
  802cde:	89 e5                	mov    %esp,%ebp
  802ce0:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802ce3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ce7:	0f 84 3c 02 00 00    	je     802f29 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  802ced:	8b 45 08             	mov    0x8(%ebp),%eax
  802cf0:	83 e8 0a             	sub    $0xa,%eax
  802cf3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  802cf6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cf9:	8a 40 01             	mov    0x1(%eax),%al
  802cfc:	3c 01                	cmp    $0x1,%al
  802cfe:	0f 84 28 02 00 00    	je     802f2c <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  802d04:	e9 5b 01 00 00       	jmp    802e64 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  802d09:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d0c:	8a 00                	mov    (%eax),%al
  802d0e:	0f b6 c0             	movzbl %al,%eax
  802d11:	ba 01 00 00 00       	mov    $0x1,%edx
  802d16:	88 c1                	mov    %al,%cl
  802d18:	d3 e2                	shl    %cl,%edx
  802d1a:	89 d0                	mov    %edx,%eax
  802d1c:	89 c2                	mov    %eax,%edx
  802d1e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d21:	31 d0                	xor    %edx,%eax
  802d23:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  802d26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d29:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  802d2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d2f:	8a 40 01             	mov    0x1(%eax),%al
  802d32:	84 c0                	test   %al,%al
  802d34:	0f 84 37 01 00 00    	je     802e71 <free_block+0x194>
  802d3a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d3d:	8a 10                	mov    (%eax),%dl
  802d3f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d42:	8a 00                	mov    (%eax),%al
  802d44:	38 c2                	cmp    %al,%dl
  802d46:	0f 85 25 01 00 00    	jne    802e71 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  802d4c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802d50:	75 14                	jne    802d66 <free_block+0x89>
  802d52:	83 ec 04             	sub    $0x4,%esp
  802d55:	68 2f 3d 80 00       	push   $0x803d2f
  802d5a:	6a 7a                	push   $0x7a
  802d5c:	68 17 3d 80 00       	push   $0x803d17
  802d61:	e8 d3 d7 ff ff       	call   800539 <_panic>
  802d66:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d69:	8b 40 02             	mov    0x2(%eax),%eax
  802d6c:	85 c0                	test   %eax,%eax
  802d6e:	74 11                	je     802d81 <free_block+0xa4>
  802d70:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d73:	8b 40 02             	mov    0x2(%eax),%eax
  802d76:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d79:	8b 52 06             	mov    0x6(%edx),%edx
  802d7c:	89 50 06             	mov    %edx,0x6(%eax)
  802d7f:	eb 19                	jmp    802d9a <free_block+0xbd>
  802d81:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d84:	8a 00                	mov    (%eax),%al
  802d86:	0f b6 d0             	movzbl %al,%edx
  802d89:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d8c:	8b 40 06             	mov    0x6(%eax),%eax
  802d8f:	c1 e2 04             	shl    $0x4,%edx
  802d92:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802d98:	89 02                	mov    %eax,(%edx)
  802d9a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d9d:	8b 40 06             	mov    0x6(%eax),%eax
  802da0:	85 c0                	test   %eax,%eax
  802da2:	74 11                	je     802db5 <free_block+0xd8>
  802da4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da7:	8b 40 06             	mov    0x6(%eax),%eax
  802daa:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802dad:	8b 52 02             	mov    0x2(%edx),%edx
  802db0:	89 50 02             	mov    %edx,0x2(%eax)
  802db3:	eb 19                	jmp    802dce <free_block+0xf1>
  802db5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802db8:	8a 00                	mov    (%eax),%al
  802dba:	0f b6 d0             	movzbl %al,%edx
  802dbd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc0:	8b 40 02             	mov    0x2(%eax),%eax
  802dc3:	c1 e2 04             	shl    $0x4,%edx
  802dc6:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802dcc:	89 02                	mov    %eax,(%edx)
  802dce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd1:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802dd8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ddb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802de2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802de5:	8a 00                	mov    (%eax),%al
  802de7:	0f b6 c0             	movzbl %al,%eax
  802dea:	89 c2                	mov    %eax,%edx
  802dec:	c1 e2 04             	shl    $0x4,%edx
  802def:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802df5:	8b 12                	mov    (%edx),%edx
  802df7:	4a                   	dec    %edx
  802df8:	c1 e0 04             	shl    $0x4,%eax
  802dfb:	05 6c 40 90 00       	add    $0x90406c,%eax
  802e00:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  802e02:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e05:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e08:	39 c2                	cmp    %eax,%edx
  802e0a:	73 15                	jae    802e21 <free_block+0x144>
			block->level =0;
  802e0c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e0f:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802e12:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e15:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  802e19:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e1c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e1f:	eb 0d                	jmp    802e2e <free_block+0x151>
		} else {
			buddy->level =0;
  802e21:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e24:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  802e27:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e2a:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  802e2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e31:	8a 00                	mov    (%eax),%al
  802e33:	3c 0b                	cmp    $0xb,%al
  802e35:	75 20                	jne    802e57 <free_block+0x17a>
			block->level =0;
  802e37:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e3a:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802e3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e40:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  802e44:	83 ec 0c             	sub    $0xc,%esp
  802e47:	ff 75 f4             	pushl  -0xc(%ebp)
  802e4a:	e8 23 e9 ff ff       	call   801772 <delete_buddy_space>
  802e4f:	83 c4 10             	add    $0x10,%esp
			return;
  802e52:	e9 d6 00 00 00       	jmp    802f2d <free_block+0x250>
		}
		block->level++;
  802e57:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e5a:	8a 00                	mov    (%eax),%al
  802e5c:	8d 50 01             	lea    0x1(%eax),%edx
  802e5f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e62:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  802e64:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e67:	8a 00                	mov    (%eax),%al
  802e69:	3c 0b                	cmp    $0xb,%al
  802e6b:	0f 86 98 fe ff ff    	jbe    802d09 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  802e71:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e74:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  802e78:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e7c:	75 17                	jne    802e95 <free_block+0x1b8>
  802e7e:	83 ec 04             	sub    $0x4,%esp
  802e81:	68 50 3d 80 00       	push   $0x803d50
  802e86:	68 8c 00 00 00       	push   $0x8c
  802e8b:	68 17 3d 80 00       	push   $0x803d17
  802e90:	e8 a4 d6 ff ff       	call   800539 <_panic>
  802e95:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e98:	8a 00                	mov    (%eax),%al
  802e9a:	0f b6 c0             	movzbl %al,%eax
  802e9d:	c1 e0 04             	shl    $0x4,%eax
  802ea0:	05 64 40 90 00       	add    $0x904064,%eax
  802ea5:	8b 10                	mov    (%eax),%edx
  802ea7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eaa:	89 50 06             	mov    %edx,0x6(%eax)
  802ead:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eb0:	8b 40 06             	mov    0x6(%eax),%eax
  802eb3:	85 c0                	test   %eax,%eax
  802eb5:	74 1a                	je     802ed1 <free_block+0x1f4>
  802eb7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eba:	8a 00                	mov    (%eax),%al
  802ebc:	0f b6 c0             	movzbl %al,%eax
  802ebf:	c1 e0 04             	shl    $0x4,%eax
  802ec2:	05 64 40 90 00       	add    $0x904064,%eax
  802ec7:	8b 00                	mov    (%eax),%eax
  802ec9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ecc:	89 50 02             	mov    %edx,0x2(%eax)
  802ecf:	eb 16                	jmp    802ee7 <free_block+0x20a>
  802ed1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ed4:	8a 00                	mov    (%eax),%al
  802ed6:	0f b6 c0             	movzbl %al,%eax
  802ed9:	c1 e0 04             	shl    $0x4,%eax
  802edc:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802ee2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ee5:	89 02                	mov    %eax,(%edx)
  802ee7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eea:	8a 00                	mov    (%eax),%al
  802eec:	0f b6 c0             	movzbl %al,%eax
  802eef:	c1 e0 04             	shl    $0x4,%eax
  802ef2:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802ef8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802efb:	89 02                	mov    %eax,(%edx)
  802efd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f00:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f07:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f0a:	8a 00                	mov    (%eax),%al
  802f0c:	0f b6 c0             	movzbl %al,%eax
  802f0f:	89 c2                	mov    %eax,%edx
  802f11:	c1 e2 04             	shl    $0x4,%edx
  802f14:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802f1a:	8b 12                	mov    (%edx),%edx
  802f1c:	42                   	inc    %edx
  802f1d:	c1 e0 04             	shl    $0x4,%eax
  802f20:	05 6c 40 90 00       	add    $0x90406c,%eax
  802f25:	89 10                	mov    %edx,(%eax)
  802f27:	eb 04                	jmp    802f2d <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802f29:	90                   	nop
  802f2a:	eb 01                	jmp    802f2d <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  802f2c:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  802f2d:	c9                   	leave  
  802f2e:	c3                   	ret    

00802f2f <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  802f2f:	55                   	push   %ebp
  802f30:	89 e5                	mov    %esp,%ebp
  802f32:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  802f35:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f39:	75 13                	jne    802f4e <realloc_block+0x1f>
  802f3b:	83 ec 0c             	sub    $0xc,%esp
  802f3e:	ff 75 0c             	pushl  0xc(%ebp)
  802f41:	e8 31 fa ff ff       	call   802977 <alloc_block>
  802f46:	83 c4 10             	add    $0x10,%esp
  802f49:	e9 cb 01 00 00       	jmp    803119 <realloc_block+0x1ea>
	if (newSize == 0) {
  802f4e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802f52:	75 18                	jne    802f6c <realloc_block+0x3d>
		free_block(va);
  802f54:	83 ec 0c             	sub    $0xc,%esp
  802f57:	ff 75 08             	pushl  0x8(%ebp)
  802f5a:	e8 7e fd ff ff       	call   802cdd <free_block>
  802f5f:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802f62:	b8 00 00 00 00       	mov    $0x0,%eax
  802f67:	e9 ad 01 00 00       	jmp    803119 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  802f6c:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  802f73:	76 0a                	jbe    802f7f <realloc_block+0x50>
  802f75:	b8 00 00 00 00       	mov    $0x0,%eax
  802f7a:	e9 9a 01 00 00       	jmp    803119 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802f7f:	8b 45 08             	mov    0x8(%ebp),%eax
  802f82:	83 e8 0a             	sub    $0xa,%eax
  802f85:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  802f88:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f8b:	83 c0 0a             	add    $0xa,%eax
  802f8e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  802f91:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  802f95:	eb 07                	jmp    802f9e <realloc_block+0x6f>
  802f97:	8a 45 f7             	mov    -0x9(%ebp),%al
  802f9a:	40                   	inc    %eax
  802f9b:	88 45 f7             	mov    %al,-0x9(%ebp)
  802f9e:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802fa2:	ba 01 00 00 00       	mov    $0x1,%edx
  802fa7:	88 c1                	mov    %al,%cl
  802fa9:	d3 e2                	shl    %cl,%edx
  802fab:	89 d0                	mov    %edx,%eax
  802fad:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802fb0:	72 e5                	jb     802f97 <realloc_block+0x68>
	if (newLevel <= block->level) {
  802fb2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fb5:	8a 00                	mov    (%eax),%al
  802fb7:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802fba:	0f 82 02 01 00 00    	jb     8030c2 <realloc_block+0x193>
		while (block->level > newLevel) {
  802fc0:	e9 ea 00 00 00       	jmp    8030af <realloc_block+0x180>
			block->level--;
  802fc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc8:	8a 00                	mov    (%eax),%al
  802fca:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fcd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fd0:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  802fd2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fd5:	8a 00                	mov    (%eax),%al
  802fd7:	0f b6 c0             	movzbl %al,%eax
  802fda:	ba 01 00 00 00       	mov    $0x1,%edx
  802fdf:	88 c1                	mov    %al,%cl
  802fe1:	d3 e2                	shl    %cl,%edx
  802fe3:	89 d0                	mov    %edx,%eax
  802fe5:	89 c2                	mov    %eax,%edx
  802fe7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fea:	01 d0                	add    %edx,%eax
  802fec:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  802fef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff2:	8a 10                	mov    (%eax),%dl
  802ff4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ff7:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  802ff9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ffc:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  803000:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803004:	75 17                	jne    80301d <realloc_block+0xee>
  803006:	83 ec 04             	sub    $0x4,%esp
  803009:	68 f4 3c 80 00       	push   $0x803cf4
  80300e:	68 ab 00 00 00       	push   $0xab
  803013:	68 17 3d 80 00       	push   $0x803d17
  803018:	e8 1c d5 ff ff       	call   800539 <_panic>
  80301d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803020:	8a 00                	mov    (%eax),%al
  803022:	0f b6 c0             	movzbl %al,%eax
  803025:	c1 e0 04             	shl    $0x4,%eax
  803028:	05 60 40 90 00       	add    $0x904060,%eax
  80302d:	8b 10                	mov    (%eax),%edx
  80302f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803032:	89 50 02             	mov    %edx,0x2(%eax)
  803035:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803038:	8b 40 02             	mov    0x2(%eax),%eax
  80303b:	85 c0                	test   %eax,%eax
  80303d:	74 1a                	je     803059 <realloc_block+0x12a>
  80303f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803042:	8a 00                	mov    (%eax),%al
  803044:	0f b6 c0             	movzbl %al,%eax
  803047:	c1 e0 04             	shl    $0x4,%eax
  80304a:	05 60 40 90 00       	add    $0x904060,%eax
  80304f:	8b 00                	mov    (%eax),%eax
  803051:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803054:	89 50 06             	mov    %edx,0x6(%eax)
  803057:	eb 16                	jmp    80306f <realloc_block+0x140>
  803059:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80305c:	8a 00                	mov    (%eax),%al
  80305e:	0f b6 c0             	movzbl %al,%eax
  803061:	c1 e0 04             	shl    $0x4,%eax
  803064:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  80306a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80306d:	89 02                	mov    %eax,(%edx)
  80306f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803072:	8a 00                	mov    (%eax),%al
  803074:	0f b6 c0             	movzbl %al,%eax
  803077:	c1 e0 04             	shl    $0x4,%eax
  80307a:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  803080:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803083:	89 02                	mov    %eax,(%edx)
  803085:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803088:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80308f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803092:	8a 00                	mov    (%eax),%al
  803094:	0f b6 c0             	movzbl %al,%eax
  803097:	89 c2                	mov    %eax,%edx
  803099:	c1 e2 04             	shl    $0x4,%edx
  80309c:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  8030a2:	8b 12                	mov    (%edx),%edx
  8030a4:	42                   	inc    %edx
  8030a5:	c1 e0 04             	shl    $0x4,%eax
  8030a8:	05 6c 40 90 00       	add    $0x90406c,%eax
  8030ad:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  8030af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b2:	8a 00                	mov    (%eax),%al
  8030b4:	3a 45 f7             	cmp    -0x9(%ebp),%al
  8030b7:	0f 87 08 ff ff ff    	ja     802fc5 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  8030bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8030c0:	eb 57                	jmp    803119 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  8030c2:	83 ec 0c             	sub    $0xc,%esp
  8030c5:	ff 75 0c             	pushl  0xc(%ebp)
  8030c8:	e8 aa f8 ff ff       	call   802977 <alloc_block>
  8030cd:	83 c4 10             	add    $0x10,%esp
  8030d0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  8030d3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8030d7:	75 07                	jne    8030e0 <realloc_block+0x1b1>
  8030d9:	b8 00 00 00 00       	mov    $0x0,%eax
  8030de:	eb 39                	jmp    803119 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  8030e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e3:	8a 00                	mov    (%eax),%al
  8030e5:	0f b6 c0             	movzbl %al,%eax
  8030e8:	ba 01 00 00 00       	mov    $0x1,%edx
  8030ed:	88 c1                	mov    %al,%cl
  8030ef:	d3 e2                	shl    %cl,%edx
  8030f1:	89 d0                	mov    %edx,%eax
  8030f3:	83 e8 0a             	sub    $0xa,%eax
  8030f6:	83 ec 04             	sub    $0x4,%esp
  8030f9:	50                   	push   %eax
  8030fa:	ff 75 08             	pushl  0x8(%ebp)
  8030fd:	ff 75 e4             	pushl  -0x1c(%ebp)
  803100:	e8 6c e0 ff ff       	call   801171 <memcpy>
  803105:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  803108:	83 ec 0c             	sub    $0xc,%esp
  80310b:	ff 75 08             	pushl  0x8(%ebp)
  80310e:	e8 ca fb ff ff       	call   802cdd <free_block>
  803113:	83 c4 10             	add    $0x10,%esp
	return newVA;
  803116:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  803119:	c9                   	leave  
  80311a:	c3                   	ret    

0080311b <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  80311b:	55                   	push   %ebp
  80311c:	89 e5                	mov    %esp,%ebp
  80311e:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  803121:	83 ec 04             	sub    $0x4,%esp
  803124:	68 74 3d 80 00       	push   $0x803d74
  803129:	6a 07                	push   $0x7
  80312b:	68 a3 3d 80 00       	push   $0x803da3
  803130:	e8 04 d4 ff ff       	call   800539 <_panic>

00803135 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  803135:	55                   	push   %ebp
  803136:	89 e5                	mov    %esp,%ebp
  803138:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  80313b:	83 ec 04             	sub    $0x4,%esp
  80313e:	68 b4 3d 80 00       	push   $0x803db4
  803143:	6a 0b                	push   $0xb
  803145:	68 a3 3d 80 00       	push   $0x803da3
  80314a:	e8 ea d3 ff ff       	call   800539 <_panic>

0080314f <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  80314f:	55                   	push   %ebp
  803150:	89 e5                	mov    %esp,%ebp
  803152:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  803155:	83 ec 04             	sub    $0x4,%esp
  803158:	68 e0 3d 80 00       	push   $0x803de0
  80315d:	6a 10                	push   $0x10
  80315f:	68 a3 3d 80 00       	push   $0x803da3
  803164:	e8 d0 d3 ff ff       	call   800539 <_panic>

00803169 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  803169:	55                   	push   %ebp
  80316a:	89 e5                	mov    %esp,%ebp
  80316c:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  80316f:	83 ec 04             	sub    $0x4,%esp
  803172:	68 10 3e 80 00       	push   $0x803e10
  803177:	6a 15                	push   $0x15
  803179:	68 a3 3d 80 00       	push   $0x803da3
  80317e:	e8 b6 d3 ff ff       	call   800539 <_panic>

00803183 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  803183:	55                   	push   %ebp
  803184:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  803186:	8b 45 08             	mov    0x8(%ebp),%eax
  803189:	8b 40 10             	mov    0x10(%eax),%eax
}
  80318c:	5d                   	pop    %ebp
  80318d:	c3                   	ret    
  80318e:	66 90                	xchg   %ax,%ax

00803190 <__udivdi3>:
  803190:	55                   	push   %ebp
  803191:	57                   	push   %edi
  803192:	56                   	push   %esi
  803193:	53                   	push   %ebx
  803194:	83 ec 1c             	sub    $0x1c,%esp
  803197:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80319b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80319f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8031a3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8031a7:	89 ca                	mov    %ecx,%edx
  8031a9:	89 f8                	mov    %edi,%eax
  8031ab:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8031af:	85 f6                	test   %esi,%esi
  8031b1:	75 2d                	jne    8031e0 <__udivdi3+0x50>
  8031b3:	39 cf                	cmp    %ecx,%edi
  8031b5:	77 65                	ja     80321c <__udivdi3+0x8c>
  8031b7:	89 fd                	mov    %edi,%ebp
  8031b9:	85 ff                	test   %edi,%edi
  8031bb:	75 0b                	jne    8031c8 <__udivdi3+0x38>
  8031bd:	b8 01 00 00 00       	mov    $0x1,%eax
  8031c2:	31 d2                	xor    %edx,%edx
  8031c4:	f7 f7                	div    %edi
  8031c6:	89 c5                	mov    %eax,%ebp
  8031c8:	31 d2                	xor    %edx,%edx
  8031ca:	89 c8                	mov    %ecx,%eax
  8031cc:	f7 f5                	div    %ebp
  8031ce:	89 c1                	mov    %eax,%ecx
  8031d0:	89 d8                	mov    %ebx,%eax
  8031d2:	f7 f5                	div    %ebp
  8031d4:	89 cf                	mov    %ecx,%edi
  8031d6:	89 fa                	mov    %edi,%edx
  8031d8:	83 c4 1c             	add    $0x1c,%esp
  8031db:	5b                   	pop    %ebx
  8031dc:	5e                   	pop    %esi
  8031dd:	5f                   	pop    %edi
  8031de:	5d                   	pop    %ebp
  8031df:	c3                   	ret    
  8031e0:	39 ce                	cmp    %ecx,%esi
  8031e2:	77 28                	ja     80320c <__udivdi3+0x7c>
  8031e4:	0f bd fe             	bsr    %esi,%edi
  8031e7:	83 f7 1f             	xor    $0x1f,%edi
  8031ea:	75 40                	jne    80322c <__udivdi3+0x9c>
  8031ec:	39 ce                	cmp    %ecx,%esi
  8031ee:	72 0a                	jb     8031fa <__udivdi3+0x6a>
  8031f0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8031f4:	0f 87 9e 00 00 00    	ja     803298 <__udivdi3+0x108>
  8031fa:	b8 01 00 00 00       	mov    $0x1,%eax
  8031ff:	89 fa                	mov    %edi,%edx
  803201:	83 c4 1c             	add    $0x1c,%esp
  803204:	5b                   	pop    %ebx
  803205:	5e                   	pop    %esi
  803206:	5f                   	pop    %edi
  803207:	5d                   	pop    %ebp
  803208:	c3                   	ret    
  803209:	8d 76 00             	lea    0x0(%esi),%esi
  80320c:	31 ff                	xor    %edi,%edi
  80320e:	31 c0                	xor    %eax,%eax
  803210:	89 fa                	mov    %edi,%edx
  803212:	83 c4 1c             	add    $0x1c,%esp
  803215:	5b                   	pop    %ebx
  803216:	5e                   	pop    %esi
  803217:	5f                   	pop    %edi
  803218:	5d                   	pop    %ebp
  803219:	c3                   	ret    
  80321a:	66 90                	xchg   %ax,%ax
  80321c:	89 d8                	mov    %ebx,%eax
  80321e:	f7 f7                	div    %edi
  803220:	31 ff                	xor    %edi,%edi
  803222:	89 fa                	mov    %edi,%edx
  803224:	83 c4 1c             	add    $0x1c,%esp
  803227:	5b                   	pop    %ebx
  803228:	5e                   	pop    %esi
  803229:	5f                   	pop    %edi
  80322a:	5d                   	pop    %ebp
  80322b:	c3                   	ret    
  80322c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803231:	89 eb                	mov    %ebp,%ebx
  803233:	29 fb                	sub    %edi,%ebx
  803235:	89 f9                	mov    %edi,%ecx
  803237:	d3 e6                	shl    %cl,%esi
  803239:	89 c5                	mov    %eax,%ebp
  80323b:	88 d9                	mov    %bl,%cl
  80323d:	d3 ed                	shr    %cl,%ebp
  80323f:	89 e9                	mov    %ebp,%ecx
  803241:	09 f1                	or     %esi,%ecx
  803243:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803247:	89 f9                	mov    %edi,%ecx
  803249:	d3 e0                	shl    %cl,%eax
  80324b:	89 c5                	mov    %eax,%ebp
  80324d:	89 d6                	mov    %edx,%esi
  80324f:	88 d9                	mov    %bl,%cl
  803251:	d3 ee                	shr    %cl,%esi
  803253:	89 f9                	mov    %edi,%ecx
  803255:	d3 e2                	shl    %cl,%edx
  803257:	8b 44 24 08          	mov    0x8(%esp),%eax
  80325b:	88 d9                	mov    %bl,%cl
  80325d:	d3 e8                	shr    %cl,%eax
  80325f:	09 c2                	or     %eax,%edx
  803261:	89 d0                	mov    %edx,%eax
  803263:	89 f2                	mov    %esi,%edx
  803265:	f7 74 24 0c          	divl   0xc(%esp)
  803269:	89 d6                	mov    %edx,%esi
  80326b:	89 c3                	mov    %eax,%ebx
  80326d:	f7 e5                	mul    %ebp
  80326f:	39 d6                	cmp    %edx,%esi
  803271:	72 19                	jb     80328c <__udivdi3+0xfc>
  803273:	74 0b                	je     803280 <__udivdi3+0xf0>
  803275:	89 d8                	mov    %ebx,%eax
  803277:	31 ff                	xor    %edi,%edi
  803279:	e9 58 ff ff ff       	jmp    8031d6 <__udivdi3+0x46>
  80327e:	66 90                	xchg   %ax,%ax
  803280:	8b 54 24 08          	mov    0x8(%esp),%edx
  803284:	89 f9                	mov    %edi,%ecx
  803286:	d3 e2                	shl    %cl,%edx
  803288:	39 c2                	cmp    %eax,%edx
  80328a:	73 e9                	jae    803275 <__udivdi3+0xe5>
  80328c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80328f:	31 ff                	xor    %edi,%edi
  803291:	e9 40 ff ff ff       	jmp    8031d6 <__udivdi3+0x46>
  803296:	66 90                	xchg   %ax,%ax
  803298:	31 c0                	xor    %eax,%eax
  80329a:	e9 37 ff ff ff       	jmp    8031d6 <__udivdi3+0x46>
  80329f:	90                   	nop

008032a0 <__umoddi3>:
  8032a0:	55                   	push   %ebp
  8032a1:	57                   	push   %edi
  8032a2:	56                   	push   %esi
  8032a3:	53                   	push   %ebx
  8032a4:	83 ec 1c             	sub    $0x1c,%esp
  8032a7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8032ab:	8b 74 24 34          	mov    0x34(%esp),%esi
  8032af:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8032b3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8032b7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8032bb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8032bf:	89 f3                	mov    %esi,%ebx
  8032c1:	89 fa                	mov    %edi,%edx
  8032c3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8032c7:	89 34 24             	mov    %esi,(%esp)
  8032ca:	85 c0                	test   %eax,%eax
  8032cc:	75 1a                	jne    8032e8 <__umoddi3+0x48>
  8032ce:	39 f7                	cmp    %esi,%edi
  8032d0:	0f 86 a2 00 00 00    	jbe    803378 <__umoddi3+0xd8>
  8032d6:	89 c8                	mov    %ecx,%eax
  8032d8:	89 f2                	mov    %esi,%edx
  8032da:	f7 f7                	div    %edi
  8032dc:	89 d0                	mov    %edx,%eax
  8032de:	31 d2                	xor    %edx,%edx
  8032e0:	83 c4 1c             	add    $0x1c,%esp
  8032e3:	5b                   	pop    %ebx
  8032e4:	5e                   	pop    %esi
  8032e5:	5f                   	pop    %edi
  8032e6:	5d                   	pop    %ebp
  8032e7:	c3                   	ret    
  8032e8:	39 f0                	cmp    %esi,%eax
  8032ea:	0f 87 ac 00 00 00    	ja     80339c <__umoddi3+0xfc>
  8032f0:	0f bd e8             	bsr    %eax,%ebp
  8032f3:	83 f5 1f             	xor    $0x1f,%ebp
  8032f6:	0f 84 ac 00 00 00    	je     8033a8 <__umoddi3+0x108>
  8032fc:	bf 20 00 00 00       	mov    $0x20,%edi
  803301:	29 ef                	sub    %ebp,%edi
  803303:	89 fe                	mov    %edi,%esi
  803305:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803309:	89 e9                	mov    %ebp,%ecx
  80330b:	d3 e0                	shl    %cl,%eax
  80330d:	89 d7                	mov    %edx,%edi
  80330f:	89 f1                	mov    %esi,%ecx
  803311:	d3 ef                	shr    %cl,%edi
  803313:	09 c7                	or     %eax,%edi
  803315:	89 e9                	mov    %ebp,%ecx
  803317:	d3 e2                	shl    %cl,%edx
  803319:	89 14 24             	mov    %edx,(%esp)
  80331c:	89 d8                	mov    %ebx,%eax
  80331e:	d3 e0                	shl    %cl,%eax
  803320:	89 c2                	mov    %eax,%edx
  803322:	8b 44 24 08          	mov    0x8(%esp),%eax
  803326:	d3 e0                	shl    %cl,%eax
  803328:	89 44 24 04          	mov    %eax,0x4(%esp)
  80332c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803330:	89 f1                	mov    %esi,%ecx
  803332:	d3 e8                	shr    %cl,%eax
  803334:	09 d0                	or     %edx,%eax
  803336:	d3 eb                	shr    %cl,%ebx
  803338:	89 da                	mov    %ebx,%edx
  80333a:	f7 f7                	div    %edi
  80333c:	89 d3                	mov    %edx,%ebx
  80333e:	f7 24 24             	mull   (%esp)
  803341:	89 c6                	mov    %eax,%esi
  803343:	89 d1                	mov    %edx,%ecx
  803345:	39 d3                	cmp    %edx,%ebx
  803347:	0f 82 87 00 00 00    	jb     8033d4 <__umoddi3+0x134>
  80334d:	0f 84 91 00 00 00    	je     8033e4 <__umoddi3+0x144>
  803353:	8b 54 24 04          	mov    0x4(%esp),%edx
  803357:	29 f2                	sub    %esi,%edx
  803359:	19 cb                	sbb    %ecx,%ebx
  80335b:	89 d8                	mov    %ebx,%eax
  80335d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803361:	d3 e0                	shl    %cl,%eax
  803363:	89 e9                	mov    %ebp,%ecx
  803365:	d3 ea                	shr    %cl,%edx
  803367:	09 d0                	or     %edx,%eax
  803369:	89 e9                	mov    %ebp,%ecx
  80336b:	d3 eb                	shr    %cl,%ebx
  80336d:	89 da                	mov    %ebx,%edx
  80336f:	83 c4 1c             	add    $0x1c,%esp
  803372:	5b                   	pop    %ebx
  803373:	5e                   	pop    %esi
  803374:	5f                   	pop    %edi
  803375:	5d                   	pop    %ebp
  803376:	c3                   	ret    
  803377:	90                   	nop
  803378:	89 fd                	mov    %edi,%ebp
  80337a:	85 ff                	test   %edi,%edi
  80337c:	75 0b                	jne    803389 <__umoddi3+0xe9>
  80337e:	b8 01 00 00 00       	mov    $0x1,%eax
  803383:	31 d2                	xor    %edx,%edx
  803385:	f7 f7                	div    %edi
  803387:	89 c5                	mov    %eax,%ebp
  803389:	89 f0                	mov    %esi,%eax
  80338b:	31 d2                	xor    %edx,%edx
  80338d:	f7 f5                	div    %ebp
  80338f:	89 c8                	mov    %ecx,%eax
  803391:	f7 f5                	div    %ebp
  803393:	89 d0                	mov    %edx,%eax
  803395:	e9 44 ff ff ff       	jmp    8032de <__umoddi3+0x3e>
  80339a:	66 90                	xchg   %ax,%ax
  80339c:	89 c8                	mov    %ecx,%eax
  80339e:	89 f2                	mov    %esi,%edx
  8033a0:	83 c4 1c             	add    $0x1c,%esp
  8033a3:	5b                   	pop    %ebx
  8033a4:	5e                   	pop    %esi
  8033a5:	5f                   	pop    %edi
  8033a6:	5d                   	pop    %ebp
  8033a7:	c3                   	ret    
  8033a8:	3b 04 24             	cmp    (%esp),%eax
  8033ab:	72 06                	jb     8033b3 <__umoddi3+0x113>
  8033ad:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8033b1:	77 0f                	ja     8033c2 <__umoddi3+0x122>
  8033b3:	89 f2                	mov    %esi,%edx
  8033b5:	29 f9                	sub    %edi,%ecx
  8033b7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8033bb:	89 14 24             	mov    %edx,(%esp)
  8033be:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8033c2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8033c6:	8b 14 24             	mov    (%esp),%edx
  8033c9:	83 c4 1c             	add    $0x1c,%esp
  8033cc:	5b                   	pop    %ebx
  8033cd:	5e                   	pop    %esi
  8033ce:	5f                   	pop    %edi
  8033cf:	5d                   	pop    %ebp
  8033d0:	c3                   	ret    
  8033d1:	8d 76 00             	lea    0x0(%esi),%esi
  8033d4:	2b 04 24             	sub    (%esp),%eax
  8033d7:	19 fa                	sbb    %edi,%edx
  8033d9:	89 d1                	mov    %edx,%ecx
  8033db:	89 c6                	mov    %eax,%esi
  8033dd:	e9 71 ff ff ff       	jmp    803353 <__umoddi3+0xb3>
  8033e2:	66 90                	xchg   %ax,%ax
  8033e4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8033e8:	72 ea                	jb     8033d4 <__umoddi3+0x134>
  8033ea:	89 d9                	mov    %ebx,%ecx
  8033ec:	e9 62 ff ff ff       	jmp    803353 <__umoddi3+0xb3>
