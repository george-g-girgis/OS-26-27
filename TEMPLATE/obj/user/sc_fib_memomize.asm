
obj/user/sc_fib_memomize:     file format elf32-i386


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
  800031:	e8 76 01 00 00       	call   8001ac <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

int64 fibonacci(int n, int64 *memo);

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 28 01 00 00    	sub    $0x128,%esp
	int index=0;
  800041:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	char buff1[256];
//	atomic_readline("Please enter Fibonacci index:", buff1);
//	index = strtol(buff1, NULL, 10);

	index = 200;
  800048:	c7 45 f0 c8 00 00 00 	movl   $0xc8,-0x10(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  80004f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800052:	40                   	inc    %eax
  800053:	c1 e0 03             	shl    $0x3,%eax
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	50                   	push   %eax
  80005a:	e8 35 16 00 00       	call   801694 <malloc>
  80005f:	83 c4 10             	add    $0x10,%esp
  800062:	89 45 ec             	mov    %eax,-0x14(%ebp)
	for (int i = 0; i <= index; ++i)
  800065:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80006c:	eb 1f                	jmp    80008d <_main+0x55>
	{
		memo[i] = 0;
  80006e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800071:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800078:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80007b:	01 d0                	add    %edx,%eax
  80007d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  800083:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
//	index = strtol(buff1, NULL, 10);

	index = 200;

	int64 *memo = malloc((index+1) * sizeof(int64));
	for (int i = 0; i <= index; ++i)
  80008a:	ff 45 f4             	incl   -0xc(%ebp)
  80008d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800090:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800093:	7e d9                	jle    80006e <_main+0x36>
	{
		memo[i] = 0;
	}
	int64 res = fibonacci(index, memo) ;
  800095:	83 ec 08             	sub    $0x8,%esp
  800098:	ff 75 ec             	pushl  -0x14(%ebp)
  80009b:	ff 75 f0             	pushl  -0x10(%ebp)
  80009e:	e8 55 00 00 00       	call   8000f8 <fibonacci>
  8000a3:	83 c4 10             	add    $0x10,%esp
  8000a6:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8000a9:	89 55 e4             	mov    %edx,-0x1c(%ebp)

	if (uheapPageAllocBreak > USER_HEAP_START + DYN_ALLOC_MAX_SIZE + PAGE_SIZE)
  8000ac:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8000b1:	3d 00 10 00 80       	cmp    $0x80001000,%eax
  8000b6:	76 14                	jbe    8000cc <_main+0x94>
		panic("page alloc is invoked!!");
  8000b8:	83 ec 04             	sub    $0x4,%esp
  8000bb:	68 80 32 80 00       	push   $0x803280
  8000c0:	6a 19                	push   $0x19
  8000c2:	68 98 32 80 00       	push   $0x803298
  8000c7:	e8 5c 03 00 00       	call   800428 <_panic>

	free(memo);
  8000cc:	83 ec 0c             	sub    $0xc,%esp
  8000cf:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d2:	e8 79 17 00 00       	call   801850 <free>
  8000d7:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000da:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000dd:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000e3:	68 af 32 80 00       	push   $0x8032af
  8000e8:	e8 7b 06 00 00       	call   800768 <atomic_cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  8000f0:	e8 32 25 00 00       	call   802627 <inctst>
	return;
  8000f5:	90                   	nop
}
  8000f6:	c9                   	leave  
  8000f7:	c3                   	ret    

008000f8 <fibonacci>:


int64 fibonacci(int n, int64 *memo)
{
  8000f8:	55                   	push   %ebp
  8000f9:	89 e5                	mov    %esp,%ebp
  8000fb:	57                   	push   %edi
  8000fc:	56                   	push   %esi
  8000fd:	53                   	push   %ebx
  8000fe:	83 ec 0c             	sub    $0xc,%esp
	if (memo[n]!=0)	return memo[n];
  800101:	8b 45 08             	mov    0x8(%ebp),%eax
  800104:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80010b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80010e:	01 d0                	add    %edx,%eax
  800110:	8b 50 04             	mov    0x4(%eax),%edx
  800113:	8b 00                	mov    (%eax),%eax
  800115:	09 d0                	or     %edx,%eax
  800117:	85 c0                	test   %eax,%eax
  800119:	74 16                	je     800131 <fibonacci+0x39>
  80011b:	8b 45 08             	mov    0x8(%ebp),%eax
  80011e:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800125:	8b 45 0c             	mov    0xc(%ebp),%eax
  800128:	01 d0                	add    %edx,%eax
  80012a:	8b 50 04             	mov    0x4(%eax),%edx
  80012d:	8b 00                	mov    (%eax),%eax
  80012f:	eb 73                	jmp    8001a4 <fibonacci+0xac>
	if (n <= 1)
  800131:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  800135:	7f 23                	jg     80015a <fibonacci+0x62>
		return memo[n] = 1 ;
  800137:	8b 45 08             	mov    0x8(%ebp),%eax
  80013a:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800141:	8b 45 0c             	mov    0xc(%ebp),%eax
  800144:	01 d0                	add    %edx,%eax
  800146:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  80014c:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
  800153:	8b 50 04             	mov    0x4(%eax),%edx
  800156:	8b 00                	mov    (%eax),%eax
  800158:	eb 4a                	jmp    8001a4 <fibonacci+0xac>
	return (memo[n] = fibonacci(n-1, memo) + fibonacci(n-2, memo)) ;
  80015a:	8b 45 08             	mov    0x8(%ebp),%eax
  80015d:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800164:	8b 45 0c             	mov    0xc(%ebp),%eax
  800167:	8d 3c 02             	lea    (%edx,%eax,1),%edi
  80016a:	8b 45 08             	mov    0x8(%ebp),%eax
  80016d:	48                   	dec    %eax
  80016e:	83 ec 08             	sub    $0x8,%esp
  800171:	ff 75 0c             	pushl  0xc(%ebp)
  800174:	50                   	push   %eax
  800175:	e8 7e ff ff ff       	call   8000f8 <fibonacci>
  80017a:	83 c4 10             	add    $0x10,%esp
  80017d:	89 c3                	mov    %eax,%ebx
  80017f:	89 d6                	mov    %edx,%esi
  800181:	8b 45 08             	mov    0x8(%ebp),%eax
  800184:	83 e8 02             	sub    $0x2,%eax
  800187:	83 ec 08             	sub    $0x8,%esp
  80018a:	ff 75 0c             	pushl  0xc(%ebp)
  80018d:	50                   	push   %eax
  80018e:	e8 65 ff ff ff       	call   8000f8 <fibonacci>
  800193:	83 c4 10             	add    $0x10,%esp
  800196:	01 d8                	add    %ebx,%eax
  800198:	11 f2                	adc    %esi,%edx
  80019a:	89 07                	mov    %eax,(%edi)
  80019c:	89 57 04             	mov    %edx,0x4(%edi)
  80019f:	8b 07                	mov    (%edi),%eax
  8001a1:	8b 57 04             	mov    0x4(%edi),%edx
}
  8001a4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8001a7:	5b                   	pop    %ebx
  8001a8:	5e                   	pop    %esi
  8001a9:	5f                   	pop    %edi
  8001aa:	5d                   	pop    %ebp
  8001ab:	c3                   	ret    

008001ac <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8001ac:	55                   	push   %ebp
  8001ad:	89 e5                	mov    %esp,%ebp
  8001af:	57                   	push   %edi
  8001b0:	56                   	push   %esi
  8001b1:	53                   	push   %ebx
  8001b2:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8001b8:	e8 62 23 00 00       	call   80251f <sys_getenvindex>
  8001bd:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8001c0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8001c3:	89 d0                	mov    %edx,%eax
  8001c5:	c1 e0 03             	shl    $0x3,%eax
  8001c8:	01 d0                	add    %edx,%eax
  8001ca:	c1 e0 05             	shl    $0x5,%eax
  8001cd:	01 d0                	add    %edx,%eax
  8001cf:	c1 e0 04             	shl    $0x4,%eax
  8001d2:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001d7:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001dc:	a1 20 40 80 00       	mov    0x804020,%eax
  8001e1:	8a 40 10             	mov    0x10(%eax),%al
  8001e4:	84 c0                	test   %al,%al
  8001e6:	74 0d                	je     8001f5 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001e8:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ed:	83 c0 10             	add    $0x10,%eax
  8001f0:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001f5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001f9:	7e 0a                	jle    800205 <libmain+0x59>
		binaryname = argv[0];
  8001fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001fe:	8b 00                	mov    (%eax),%eax
  800200:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800205:	83 ec 08             	sub    $0x8,%esp
  800208:	ff 75 0c             	pushl  0xc(%ebp)
  80020b:	ff 75 08             	pushl  0x8(%ebp)
  80020e:	e8 25 fe ff ff       	call   800038 <_main>
  800213:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800216:	a1 00 40 80 00       	mov    0x804000,%eax
  80021b:	85 c0                	test   %eax,%eax
  80021d:	0f 84 d3 01 00 00    	je     8003f6 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800223:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800229:	bb 43 34 80 00       	mov    $0x803443,%ebx
  80022e:	ba 0e 00 00 00       	mov    $0xe,%edx
  800233:	89 c7                	mov    %eax,%edi
  800235:	89 de                	mov    %ebx,%esi
  800237:	89 d1                	mov    %edx,%ecx
  800239:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80023b:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800241:	b9 56 00 00 00       	mov    $0x56,%ecx
  800246:	b0 00                	mov    $0x0,%al
  800248:	89 d7                	mov    %edx,%edi
  80024a:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80024c:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800253:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800256:	83 ec 08             	sub    $0x8,%esp
  800259:	50                   	push   %eax
  80025a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800260:	50                   	push   %eax
  800261:	e8 b9 24 00 00       	call   80271f <sys_utilities>
  800266:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800269:	e8 39 20 00 00       	call   8022a7 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80026e:	83 ec 0c             	sub    $0xc,%esp
  800271:	68 e0 32 80 00       	push   $0x8032e0
  800276:	e8 7b 04 00 00       	call   8006f6 <cprintf>
  80027b:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80027e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800281:	85 c0                	test   %eax,%eax
  800283:	74 58                	je     8002dd <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800285:	e8 b3 24 00 00       	call   80273d <sys_get_optimal_num_faults>
  80028a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80028d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800293:	bb a7 34 80 00       	mov    $0x8034a7,%ebx
  800298:	ba 11 00 00 00       	mov    $0x11,%edx
  80029d:	89 c7                	mov    %eax,%edi
  80029f:	89 de                	mov    %ebx,%esi
  8002a1:	89 d1                	mov    %edx,%ecx
  8002a3:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8002a5:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8002a8:	b9 53 00 00 00       	mov    $0x53,%ecx
  8002ad:	b0 00                	mov    $0x0,%al
  8002af:	89 d7                	mov    %edx,%edi
  8002b1:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8002b3:	83 ec 08             	sub    $0x8,%esp
  8002b6:	ff 75 dc             	pushl  -0x24(%ebp)
  8002b9:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8002bf:	50                   	push   %eax
  8002c0:	e8 5a 24 00 00       	call   80271f <sys_utilities>
  8002c5:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002c8:	83 ec 08             	sub    $0x8,%esp
  8002cb:	ff 75 dc             	pushl  -0x24(%ebp)
  8002ce:	68 08 33 80 00       	push   $0x803308
  8002d3:	e8 1e 04 00 00       	call   8006f6 <cprintf>
  8002d8:	83 c4 10             	add    $0x10,%esp
  8002db:	eb 59                	jmp    800336 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002dd:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e2:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8002e8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ed:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002f3:	83 ec 04             	sub    $0x4,%esp
  8002f6:	52                   	push   %edx
  8002f7:	50                   	push   %eax
  8002f8:	68 2c 33 80 00       	push   $0x80332c
  8002fd:	e8 f4 03 00 00       	call   8006f6 <cprintf>
  800302:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800305:	a1 20 40 80 00       	mov    0x804020,%eax
  80030a:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800310:	a1 20 40 80 00       	mov    0x804020,%eax
  800315:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80031b:	a1 20 40 80 00       	mov    0x804020,%eax
  800320:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800326:	51                   	push   %ecx
  800327:	52                   	push   %edx
  800328:	50                   	push   %eax
  800329:	68 58 33 80 00       	push   $0x803358
  80032e:	e8 c3 03 00 00       	call   8006f6 <cprintf>
  800333:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800336:	a1 20 40 80 00       	mov    0x804020,%eax
  80033b:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800341:	83 ec 08             	sub    $0x8,%esp
  800344:	50                   	push   %eax
  800345:	68 b5 33 80 00       	push   $0x8033b5
  80034a:	e8 a7 03 00 00       	call   8006f6 <cprintf>
  80034f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800352:	83 ec 0c             	sub    $0xc,%esp
  800355:	68 ce 33 80 00       	push   $0x8033ce
  80035a:	e8 97 03 00 00       	call   8006f6 <cprintf>
  80035f:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800362:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800369:	eb 28                	jmp    800393 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80036b:	a1 20 40 80 00       	mov    0x804020,%eax
  800370:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800373:	81 c2 74 04 00 00    	add    $0x474,%edx
  800379:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80037c:	83 ec 04             	sub    $0x4,%esp
  80037f:	50                   	push   %eax
  800380:	ff 75 e4             	pushl  -0x1c(%ebp)
  800383:	68 ea 33 80 00       	push   $0x8033ea
  800388:	e8 69 03 00 00       	call   8006f6 <cprintf>
  80038d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800390:	ff 45 e4             	incl   -0x1c(%ebp)
  800393:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800397:	7e d2                	jle    80036b <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800399:	83 ec 0c             	sub    $0xc,%esp
  80039c:	68 f9 33 80 00       	push   $0x8033f9
  8003a1:	e8 50 03 00 00       	call   8006f6 <cprintf>
  8003a6:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8003a9:	a1 20 40 80 00       	mov    0x804020,%eax
  8003ae:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003b4:	83 ec 08             	sub    $0x8,%esp
  8003b7:	50                   	push   %eax
  8003b8:	68 00 34 80 00       	push   $0x803400
  8003bd:	e8 34 03 00 00       	call   8006f6 <cprintf>
  8003c2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8003c5:	a1 20 40 80 00       	mov    0x804020,%eax
  8003ca:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8003d0:	83 ec 08             	sub    $0x8,%esp
  8003d3:	50                   	push   %eax
  8003d4:	68 20 34 80 00       	push   $0x803420
  8003d9:	e8 18 03 00 00       	call   8006f6 <cprintf>
  8003de:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003e1:	83 ec 0c             	sub    $0xc,%esp
  8003e4:	68 e0 32 80 00       	push   $0x8032e0
  8003e9:	e8 08 03 00 00       	call   8006f6 <cprintf>
  8003ee:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003f1:	e8 cb 1e 00 00       	call   8022c1 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003f6:	e8 1f 00 00 00       	call   80041a <exit>
}
  8003fb:	90                   	nop
  8003fc:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003ff:	5b                   	pop    %ebx
  800400:	5e                   	pop    %esi
  800401:	5f                   	pop    %edi
  800402:	5d                   	pop    %ebp
  800403:	c3                   	ret    

00800404 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800404:	55                   	push   %ebp
  800405:	89 e5                	mov    %esp,%ebp
  800407:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80040a:	83 ec 0c             	sub    $0xc,%esp
  80040d:	6a 00                	push   $0x0
  80040f:	e8 d7 20 00 00       	call   8024eb <sys_destroy_env>
  800414:	83 c4 10             	add    $0x10,%esp
}
  800417:	90                   	nop
  800418:	c9                   	leave  
  800419:	c3                   	ret    

0080041a <exit>:

void
exit(void)
{
  80041a:	55                   	push   %ebp
  80041b:	89 e5                	mov    %esp,%ebp
  80041d:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800420:	e8 2c 21 00 00       	call   802551 <sys_exit_env>
}
  800425:	90                   	nop
  800426:	c9                   	leave  
  800427:	c3                   	ret    

00800428 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800428:	55                   	push   %ebp
  800429:	89 e5                	mov    %esp,%ebp
  80042b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80042e:	8d 45 10             	lea    0x10(%ebp),%eax
  800431:	83 c0 04             	add    $0x4,%eax
  800434:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800437:	a1 28 41 90 00       	mov    0x904128,%eax
  80043c:	85 c0                	test   %eax,%eax
  80043e:	74 16                	je     800456 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800440:	a1 28 41 90 00       	mov    0x904128,%eax
  800445:	83 ec 08             	sub    $0x8,%esp
  800448:	50                   	push   %eax
  800449:	68 0c 35 80 00       	push   $0x80350c
  80044e:	e8 a3 02 00 00       	call   8006f6 <cprintf>
  800453:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800456:	a1 04 40 80 00       	mov    0x804004,%eax
  80045b:	83 ec 0c             	sub    $0xc,%esp
  80045e:	ff 75 0c             	pushl  0xc(%ebp)
  800461:	ff 75 08             	pushl  0x8(%ebp)
  800464:	50                   	push   %eax
  800465:	68 14 35 80 00       	push   $0x803514
  80046a:	6a 74                	push   $0x74
  80046c:	e8 b2 02 00 00       	call   800723 <cprintf_colored>
  800471:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800474:	8b 45 10             	mov    0x10(%ebp),%eax
  800477:	83 ec 08             	sub    $0x8,%esp
  80047a:	ff 75 f4             	pushl  -0xc(%ebp)
  80047d:	50                   	push   %eax
  80047e:	e8 04 02 00 00       	call   800687 <vcprintf>
  800483:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800486:	83 ec 08             	sub    $0x8,%esp
  800489:	6a 00                	push   $0x0
  80048b:	68 3c 35 80 00       	push   $0x80353c
  800490:	e8 f2 01 00 00       	call   800687 <vcprintf>
  800495:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800498:	e8 7d ff ff ff       	call   80041a <exit>

	// should not return here
	while (1) ;
  80049d:	eb fe                	jmp    80049d <_panic+0x75>

0080049f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80049f:	55                   	push   %ebp
  8004a0:	89 e5                	mov    %esp,%ebp
  8004a2:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8004a5:	a1 20 40 80 00       	mov    0x804020,%eax
  8004aa:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8004b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004b3:	39 c2                	cmp    %eax,%edx
  8004b5:	74 14                	je     8004cb <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8004b7:	83 ec 04             	sub    $0x4,%esp
  8004ba:	68 40 35 80 00       	push   $0x803540
  8004bf:	6a 26                	push   $0x26
  8004c1:	68 8c 35 80 00       	push   $0x80358c
  8004c6:	e8 5d ff ff ff       	call   800428 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8004cb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8004d2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8004d9:	e9 c5 00 00 00       	jmp    8005a3 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8004de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004e1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8004eb:	01 d0                	add    %edx,%eax
  8004ed:	8b 00                	mov    (%eax),%eax
  8004ef:	85 c0                	test   %eax,%eax
  8004f1:	75 08                	jne    8004fb <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004f3:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004f6:	e9 a5 00 00 00       	jmp    8005a0 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004fb:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800502:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800509:	eb 69                	jmp    800574 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80050b:	a1 20 40 80 00       	mov    0x804020,%eax
  800510:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800516:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800519:	89 d0                	mov    %edx,%eax
  80051b:	01 c0                	add    %eax,%eax
  80051d:	01 d0                	add    %edx,%eax
  80051f:	c1 e0 03             	shl    $0x3,%eax
  800522:	01 c8                	add    %ecx,%eax
  800524:	8a 40 04             	mov    0x4(%eax),%al
  800527:	84 c0                	test   %al,%al
  800529:	75 46                	jne    800571 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80052b:	a1 20 40 80 00       	mov    0x804020,%eax
  800530:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800536:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800539:	89 d0                	mov    %edx,%eax
  80053b:	01 c0                	add    %eax,%eax
  80053d:	01 d0                	add    %edx,%eax
  80053f:	c1 e0 03             	shl    $0x3,%eax
  800542:	01 c8                	add    %ecx,%eax
  800544:	8b 00                	mov    (%eax),%eax
  800546:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800549:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80054c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800551:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800553:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800556:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80055d:	8b 45 08             	mov    0x8(%ebp),%eax
  800560:	01 c8                	add    %ecx,%eax
  800562:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800564:	39 c2                	cmp    %eax,%edx
  800566:	75 09                	jne    800571 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800568:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80056f:	eb 15                	jmp    800586 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800571:	ff 45 e8             	incl   -0x18(%ebp)
  800574:	a1 20 40 80 00       	mov    0x804020,%eax
  800579:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80057f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800582:	39 c2                	cmp    %eax,%edx
  800584:	77 85                	ja     80050b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800586:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80058a:	75 14                	jne    8005a0 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80058c:	83 ec 04             	sub    $0x4,%esp
  80058f:	68 98 35 80 00       	push   $0x803598
  800594:	6a 3a                	push   $0x3a
  800596:	68 8c 35 80 00       	push   $0x80358c
  80059b:	e8 88 fe ff ff       	call   800428 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8005a0:	ff 45 f0             	incl   -0x10(%ebp)
  8005a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005a6:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8005a9:	0f 8c 2f ff ff ff    	jl     8004de <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8005af:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005b6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8005bd:	eb 26                	jmp    8005e5 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8005bf:	a1 20 40 80 00       	mov    0x804020,%eax
  8005c4:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005ca:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005cd:	89 d0                	mov    %edx,%eax
  8005cf:	01 c0                	add    %eax,%eax
  8005d1:	01 d0                	add    %edx,%eax
  8005d3:	c1 e0 03             	shl    $0x3,%eax
  8005d6:	01 c8                	add    %ecx,%eax
  8005d8:	8a 40 04             	mov    0x4(%eax),%al
  8005db:	3c 01                	cmp    $0x1,%al
  8005dd:	75 03                	jne    8005e2 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8005df:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005e2:	ff 45 e0             	incl   -0x20(%ebp)
  8005e5:	a1 20 40 80 00       	mov    0x804020,%eax
  8005ea:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005f0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005f3:	39 c2                	cmp    %eax,%edx
  8005f5:	77 c8                	ja     8005bf <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005fa:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005fd:	74 14                	je     800613 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005ff:	83 ec 04             	sub    $0x4,%esp
  800602:	68 ec 35 80 00       	push   $0x8035ec
  800607:	6a 44                	push   $0x44
  800609:	68 8c 35 80 00       	push   $0x80358c
  80060e:	e8 15 fe ff ff       	call   800428 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800613:	90                   	nop
  800614:	c9                   	leave  
  800615:	c3                   	ret    

00800616 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800616:	55                   	push   %ebp
  800617:	89 e5                	mov    %esp,%ebp
  800619:	53                   	push   %ebx
  80061a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80061d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800620:	8b 00                	mov    (%eax),%eax
  800622:	8d 48 01             	lea    0x1(%eax),%ecx
  800625:	8b 55 0c             	mov    0xc(%ebp),%edx
  800628:	89 0a                	mov    %ecx,(%edx)
  80062a:	8b 55 08             	mov    0x8(%ebp),%edx
  80062d:	88 d1                	mov    %dl,%cl
  80062f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800632:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800636:	8b 45 0c             	mov    0xc(%ebp),%eax
  800639:	8b 00                	mov    (%eax),%eax
  80063b:	3d ff 00 00 00       	cmp    $0xff,%eax
  800640:	75 30                	jne    800672 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800642:	8b 15 2c 41 90 00    	mov    0x90412c,%edx
  800648:	a0 40 40 90 00       	mov    0x904040,%al
  80064d:	0f b6 c0             	movzbl %al,%eax
  800650:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800653:	8b 09                	mov    (%ecx),%ecx
  800655:	89 cb                	mov    %ecx,%ebx
  800657:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80065a:	83 c1 08             	add    $0x8,%ecx
  80065d:	52                   	push   %edx
  80065e:	50                   	push   %eax
  80065f:	53                   	push   %ebx
  800660:	51                   	push   %ecx
  800661:	e8 fd 1b 00 00       	call   802263 <sys_cputs>
  800666:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800669:	8b 45 0c             	mov    0xc(%ebp),%eax
  80066c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800672:	8b 45 0c             	mov    0xc(%ebp),%eax
  800675:	8b 40 04             	mov    0x4(%eax),%eax
  800678:	8d 50 01             	lea    0x1(%eax),%edx
  80067b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80067e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800681:	90                   	nop
  800682:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800685:	c9                   	leave  
  800686:	c3                   	ret    

00800687 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800687:	55                   	push   %ebp
  800688:	89 e5                	mov    %esp,%ebp
  80068a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800690:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800697:	00 00 00 
	b.cnt = 0;
  80069a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8006a1:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8006a4:	ff 75 0c             	pushl  0xc(%ebp)
  8006a7:	ff 75 08             	pushl  0x8(%ebp)
  8006aa:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006b0:	50                   	push   %eax
  8006b1:	68 16 06 80 00       	push   $0x800616
  8006b6:	e8 5a 02 00 00       	call   800915 <vprintfmt>
  8006bb:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8006be:	8b 15 2c 41 90 00    	mov    0x90412c,%edx
  8006c4:	a0 40 40 90 00       	mov    0x904040,%al
  8006c9:	0f b6 c0             	movzbl %al,%eax
  8006cc:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8006d2:	52                   	push   %edx
  8006d3:	50                   	push   %eax
  8006d4:	51                   	push   %ecx
  8006d5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006db:	83 c0 08             	add    $0x8,%eax
  8006de:	50                   	push   %eax
  8006df:	e8 7f 1b 00 00       	call   802263 <sys_cputs>
  8006e4:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006e7:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
	return b.cnt;
  8006ee:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006f4:	c9                   	leave  
  8006f5:	c3                   	ret    

008006f6 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006f6:	55                   	push   %ebp
  8006f7:	89 e5                	mov    %esp,%ebp
  8006f9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006fc:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	va_start(ap, fmt);
  800703:	8d 45 0c             	lea    0xc(%ebp),%eax
  800706:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800709:	8b 45 08             	mov    0x8(%ebp),%eax
  80070c:	83 ec 08             	sub    $0x8,%esp
  80070f:	ff 75 f4             	pushl  -0xc(%ebp)
  800712:	50                   	push   %eax
  800713:	e8 6f ff ff ff       	call   800687 <vcprintf>
  800718:	83 c4 10             	add    $0x10,%esp
  80071b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80071e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800721:	c9                   	leave  
  800722:	c3                   	ret    

00800723 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800723:	55                   	push   %ebp
  800724:	89 e5                	mov    %esp,%ebp
  800726:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800729:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800730:	8b 45 08             	mov    0x8(%ebp),%eax
  800733:	c1 e0 08             	shl    $0x8,%eax
  800736:	a3 2c 41 90 00       	mov    %eax,0x90412c
	va_start(ap, fmt);
  80073b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80073e:	83 c0 04             	add    $0x4,%eax
  800741:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800744:	8b 45 0c             	mov    0xc(%ebp),%eax
  800747:	83 ec 08             	sub    $0x8,%esp
  80074a:	ff 75 f4             	pushl  -0xc(%ebp)
  80074d:	50                   	push   %eax
  80074e:	e8 34 ff ff ff       	call   800687 <vcprintf>
  800753:	83 c4 10             	add    $0x10,%esp
  800756:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800759:	c7 05 2c 41 90 00 00 	movl   $0x700,0x90412c
  800760:	07 00 00 

	return cnt;
  800763:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800766:	c9                   	leave  
  800767:	c3                   	ret    

00800768 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800768:	55                   	push   %ebp
  800769:	89 e5                	mov    %esp,%ebp
  80076b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80076e:	e8 34 1b 00 00       	call   8022a7 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800773:	8d 45 0c             	lea    0xc(%ebp),%eax
  800776:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800779:	8b 45 08             	mov    0x8(%ebp),%eax
  80077c:	83 ec 08             	sub    $0x8,%esp
  80077f:	ff 75 f4             	pushl  -0xc(%ebp)
  800782:	50                   	push   %eax
  800783:	e8 ff fe ff ff       	call   800687 <vcprintf>
  800788:	83 c4 10             	add    $0x10,%esp
  80078b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80078e:	e8 2e 1b 00 00       	call   8022c1 <sys_unlock_cons>
	return cnt;
  800793:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800796:	c9                   	leave  
  800797:	c3                   	ret    

00800798 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800798:	55                   	push   %ebp
  800799:	89 e5                	mov    %esp,%ebp
  80079b:	53                   	push   %ebx
  80079c:	83 ec 14             	sub    $0x14,%esp
  80079f:	8b 45 10             	mov    0x10(%ebp),%eax
  8007a2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8007a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8007a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8007ab:	8b 45 18             	mov    0x18(%ebp),%eax
  8007ae:	ba 00 00 00 00       	mov    $0x0,%edx
  8007b3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007b6:	77 55                	ja     80080d <printnum+0x75>
  8007b8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007bb:	72 05                	jb     8007c2 <printnum+0x2a>
  8007bd:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8007c0:	77 4b                	ja     80080d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8007c2:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8007c5:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8007c8:	8b 45 18             	mov    0x18(%ebp),%eax
  8007cb:	ba 00 00 00 00       	mov    $0x0,%edx
  8007d0:	52                   	push   %edx
  8007d1:	50                   	push   %eax
  8007d2:	ff 75 f4             	pushl  -0xc(%ebp)
  8007d5:	ff 75 f0             	pushl  -0x10(%ebp)
  8007d8:	e8 2f 28 00 00       	call   80300c <__udivdi3>
  8007dd:	83 c4 10             	add    $0x10,%esp
  8007e0:	83 ec 04             	sub    $0x4,%esp
  8007e3:	ff 75 20             	pushl  0x20(%ebp)
  8007e6:	53                   	push   %ebx
  8007e7:	ff 75 18             	pushl  0x18(%ebp)
  8007ea:	52                   	push   %edx
  8007eb:	50                   	push   %eax
  8007ec:	ff 75 0c             	pushl  0xc(%ebp)
  8007ef:	ff 75 08             	pushl  0x8(%ebp)
  8007f2:	e8 a1 ff ff ff       	call   800798 <printnum>
  8007f7:	83 c4 20             	add    $0x20,%esp
  8007fa:	eb 1a                	jmp    800816 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007fc:	83 ec 08             	sub    $0x8,%esp
  8007ff:	ff 75 0c             	pushl  0xc(%ebp)
  800802:	ff 75 20             	pushl  0x20(%ebp)
  800805:	8b 45 08             	mov    0x8(%ebp),%eax
  800808:	ff d0                	call   *%eax
  80080a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80080d:	ff 4d 1c             	decl   0x1c(%ebp)
  800810:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800814:	7f e6                	jg     8007fc <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800816:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800819:	bb 00 00 00 00       	mov    $0x0,%ebx
  80081e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800821:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800824:	53                   	push   %ebx
  800825:	51                   	push   %ecx
  800826:	52                   	push   %edx
  800827:	50                   	push   %eax
  800828:	e8 ef 28 00 00       	call   80311c <__umoddi3>
  80082d:	83 c4 10             	add    $0x10,%esp
  800830:	05 54 38 80 00       	add    $0x803854,%eax
  800835:	8a 00                	mov    (%eax),%al
  800837:	0f be c0             	movsbl %al,%eax
  80083a:	83 ec 08             	sub    $0x8,%esp
  80083d:	ff 75 0c             	pushl  0xc(%ebp)
  800840:	50                   	push   %eax
  800841:	8b 45 08             	mov    0x8(%ebp),%eax
  800844:	ff d0                	call   *%eax
  800846:	83 c4 10             	add    $0x10,%esp
}
  800849:	90                   	nop
  80084a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80084d:	c9                   	leave  
  80084e:	c3                   	ret    

0080084f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80084f:	55                   	push   %ebp
  800850:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800852:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800856:	7e 1c                	jle    800874 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800858:	8b 45 08             	mov    0x8(%ebp),%eax
  80085b:	8b 00                	mov    (%eax),%eax
  80085d:	8d 50 08             	lea    0x8(%eax),%edx
  800860:	8b 45 08             	mov    0x8(%ebp),%eax
  800863:	89 10                	mov    %edx,(%eax)
  800865:	8b 45 08             	mov    0x8(%ebp),%eax
  800868:	8b 00                	mov    (%eax),%eax
  80086a:	83 e8 08             	sub    $0x8,%eax
  80086d:	8b 50 04             	mov    0x4(%eax),%edx
  800870:	8b 00                	mov    (%eax),%eax
  800872:	eb 40                	jmp    8008b4 <getuint+0x65>
	else if (lflag)
  800874:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800878:	74 1e                	je     800898 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80087a:	8b 45 08             	mov    0x8(%ebp),%eax
  80087d:	8b 00                	mov    (%eax),%eax
  80087f:	8d 50 04             	lea    0x4(%eax),%edx
  800882:	8b 45 08             	mov    0x8(%ebp),%eax
  800885:	89 10                	mov    %edx,(%eax)
  800887:	8b 45 08             	mov    0x8(%ebp),%eax
  80088a:	8b 00                	mov    (%eax),%eax
  80088c:	83 e8 04             	sub    $0x4,%eax
  80088f:	8b 00                	mov    (%eax),%eax
  800891:	ba 00 00 00 00       	mov    $0x0,%edx
  800896:	eb 1c                	jmp    8008b4 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800898:	8b 45 08             	mov    0x8(%ebp),%eax
  80089b:	8b 00                	mov    (%eax),%eax
  80089d:	8d 50 04             	lea    0x4(%eax),%edx
  8008a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a3:	89 10                	mov    %edx,(%eax)
  8008a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a8:	8b 00                	mov    (%eax),%eax
  8008aa:	83 e8 04             	sub    $0x4,%eax
  8008ad:	8b 00                	mov    (%eax),%eax
  8008af:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8008b4:	5d                   	pop    %ebp
  8008b5:	c3                   	ret    

008008b6 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8008b6:	55                   	push   %ebp
  8008b7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008b9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008bd:	7e 1c                	jle    8008db <getint+0x25>
		return va_arg(*ap, long long);
  8008bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c2:	8b 00                	mov    (%eax),%eax
  8008c4:	8d 50 08             	lea    0x8(%eax),%edx
  8008c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ca:	89 10                	mov    %edx,(%eax)
  8008cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cf:	8b 00                	mov    (%eax),%eax
  8008d1:	83 e8 08             	sub    $0x8,%eax
  8008d4:	8b 50 04             	mov    0x4(%eax),%edx
  8008d7:	8b 00                	mov    (%eax),%eax
  8008d9:	eb 38                	jmp    800913 <getint+0x5d>
	else if (lflag)
  8008db:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008df:	74 1a                	je     8008fb <getint+0x45>
		return va_arg(*ap, long);
  8008e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e4:	8b 00                	mov    (%eax),%eax
  8008e6:	8d 50 04             	lea    0x4(%eax),%edx
  8008e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ec:	89 10                	mov    %edx,(%eax)
  8008ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f1:	8b 00                	mov    (%eax),%eax
  8008f3:	83 e8 04             	sub    $0x4,%eax
  8008f6:	8b 00                	mov    (%eax),%eax
  8008f8:	99                   	cltd   
  8008f9:	eb 18                	jmp    800913 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8008fe:	8b 00                	mov    (%eax),%eax
  800900:	8d 50 04             	lea    0x4(%eax),%edx
  800903:	8b 45 08             	mov    0x8(%ebp),%eax
  800906:	89 10                	mov    %edx,(%eax)
  800908:	8b 45 08             	mov    0x8(%ebp),%eax
  80090b:	8b 00                	mov    (%eax),%eax
  80090d:	83 e8 04             	sub    $0x4,%eax
  800910:	8b 00                	mov    (%eax),%eax
  800912:	99                   	cltd   
}
  800913:	5d                   	pop    %ebp
  800914:	c3                   	ret    

00800915 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800915:	55                   	push   %ebp
  800916:	89 e5                	mov    %esp,%ebp
  800918:	56                   	push   %esi
  800919:	53                   	push   %ebx
  80091a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80091d:	eb 17                	jmp    800936 <vprintfmt+0x21>
			if (ch == '\0')
  80091f:	85 db                	test   %ebx,%ebx
  800921:	0f 84 c1 03 00 00    	je     800ce8 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800927:	83 ec 08             	sub    $0x8,%esp
  80092a:	ff 75 0c             	pushl  0xc(%ebp)
  80092d:	53                   	push   %ebx
  80092e:	8b 45 08             	mov    0x8(%ebp),%eax
  800931:	ff d0                	call   *%eax
  800933:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800936:	8b 45 10             	mov    0x10(%ebp),%eax
  800939:	8d 50 01             	lea    0x1(%eax),%edx
  80093c:	89 55 10             	mov    %edx,0x10(%ebp)
  80093f:	8a 00                	mov    (%eax),%al
  800941:	0f b6 d8             	movzbl %al,%ebx
  800944:	83 fb 25             	cmp    $0x25,%ebx
  800947:	75 d6                	jne    80091f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800949:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80094d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800954:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80095b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800962:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800969:	8b 45 10             	mov    0x10(%ebp),%eax
  80096c:	8d 50 01             	lea    0x1(%eax),%edx
  80096f:	89 55 10             	mov    %edx,0x10(%ebp)
  800972:	8a 00                	mov    (%eax),%al
  800974:	0f b6 d8             	movzbl %al,%ebx
  800977:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80097a:	83 f8 5b             	cmp    $0x5b,%eax
  80097d:	0f 87 3d 03 00 00    	ja     800cc0 <vprintfmt+0x3ab>
  800983:	8b 04 85 78 38 80 00 	mov    0x803878(,%eax,4),%eax
  80098a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80098c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800990:	eb d7                	jmp    800969 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800992:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800996:	eb d1                	jmp    800969 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800998:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80099f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009a2:	89 d0                	mov    %edx,%eax
  8009a4:	c1 e0 02             	shl    $0x2,%eax
  8009a7:	01 d0                	add    %edx,%eax
  8009a9:	01 c0                	add    %eax,%eax
  8009ab:	01 d8                	add    %ebx,%eax
  8009ad:	83 e8 30             	sub    $0x30,%eax
  8009b0:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8009b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8009b6:	8a 00                	mov    (%eax),%al
  8009b8:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8009bb:	83 fb 2f             	cmp    $0x2f,%ebx
  8009be:	7e 3e                	jle    8009fe <vprintfmt+0xe9>
  8009c0:	83 fb 39             	cmp    $0x39,%ebx
  8009c3:	7f 39                	jg     8009fe <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8009c5:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8009c8:	eb d5                	jmp    80099f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8009ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8009cd:	83 c0 04             	add    $0x4,%eax
  8009d0:	89 45 14             	mov    %eax,0x14(%ebp)
  8009d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d6:	83 e8 04             	sub    $0x4,%eax
  8009d9:	8b 00                	mov    (%eax),%eax
  8009db:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8009de:	eb 1f                	jmp    8009ff <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8009e0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009e4:	79 83                	jns    800969 <vprintfmt+0x54>
				width = 0;
  8009e6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8009ed:	e9 77 ff ff ff       	jmp    800969 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009f2:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009f9:	e9 6b ff ff ff       	jmp    800969 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009fe:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009ff:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a03:	0f 89 60 ff ff ff    	jns    800969 <vprintfmt+0x54>
				width = precision, precision = -1;
  800a09:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a0c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800a0f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800a16:	e9 4e ff ff ff       	jmp    800969 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800a1b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800a1e:	e9 46 ff ff ff       	jmp    800969 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800a23:	8b 45 14             	mov    0x14(%ebp),%eax
  800a26:	83 c0 04             	add    $0x4,%eax
  800a29:	89 45 14             	mov    %eax,0x14(%ebp)
  800a2c:	8b 45 14             	mov    0x14(%ebp),%eax
  800a2f:	83 e8 04             	sub    $0x4,%eax
  800a32:	8b 00                	mov    (%eax),%eax
  800a34:	83 ec 08             	sub    $0x8,%esp
  800a37:	ff 75 0c             	pushl  0xc(%ebp)
  800a3a:	50                   	push   %eax
  800a3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3e:	ff d0                	call   *%eax
  800a40:	83 c4 10             	add    $0x10,%esp
			break;
  800a43:	e9 9b 02 00 00       	jmp    800ce3 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a48:	8b 45 14             	mov    0x14(%ebp),%eax
  800a4b:	83 c0 04             	add    $0x4,%eax
  800a4e:	89 45 14             	mov    %eax,0x14(%ebp)
  800a51:	8b 45 14             	mov    0x14(%ebp),%eax
  800a54:	83 e8 04             	sub    $0x4,%eax
  800a57:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a59:	85 db                	test   %ebx,%ebx
  800a5b:	79 02                	jns    800a5f <vprintfmt+0x14a>
				err = -err;
  800a5d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a5f:	83 fb 64             	cmp    $0x64,%ebx
  800a62:	7f 0b                	jg     800a6f <vprintfmt+0x15a>
  800a64:	8b 34 9d c0 36 80 00 	mov    0x8036c0(,%ebx,4),%esi
  800a6b:	85 f6                	test   %esi,%esi
  800a6d:	75 19                	jne    800a88 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a6f:	53                   	push   %ebx
  800a70:	68 65 38 80 00       	push   $0x803865
  800a75:	ff 75 0c             	pushl  0xc(%ebp)
  800a78:	ff 75 08             	pushl  0x8(%ebp)
  800a7b:	e8 70 02 00 00       	call   800cf0 <printfmt>
  800a80:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a83:	e9 5b 02 00 00       	jmp    800ce3 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a88:	56                   	push   %esi
  800a89:	68 6e 38 80 00       	push   $0x80386e
  800a8e:	ff 75 0c             	pushl  0xc(%ebp)
  800a91:	ff 75 08             	pushl  0x8(%ebp)
  800a94:	e8 57 02 00 00       	call   800cf0 <printfmt>
  800a99:	83 c4 10             	add    $0x10,%esp
			break;
  800a9c:	e9 42 02 00 00       	jmp    800ce3 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800aa1:	8b 45 14             	mov    0x14(%ebp),%eax
  800aa4:	83 c0 04             	add    $0x4,%eax
  800aa7:	89 45 14             	mov    %eax,0x14(%ebp)
  800aaa:	8b 45 14             	mov    0x14(%ebp),%eax
  800aad:	83 e8 04             	sub    $0x4,%eax
  800ab0:	8b 30                	mov    (%eax),%esi
  800ab2:	85 f6                	test   %esi,%esi
  800ab4:	75 05                	jne    800abb <vprintfmt+0x1a6>
				p = "(null)";
  800ab6:	be 71 38 80 00       	mov    $0x803871,%esi
			if (width > 0 && padc != '-')
  800abb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800abf:	7e 6d                	jle    800b2e <vprintfmt+0x219>
  800ac1:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ac5:	74 67                	je     800b2e <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ac7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800aca:	83 ec 08             	sub    $0x8,%esp
  800acd:	50                   	push   %eax
  800ace:	56                   	push   %esi
  800acf:	e8 1e 03 00 00       	call   800df2 <strnlen>
  800ad4:	83 c4 10             	add    $0x10,%esp
  800ad7:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800ada:	eb 16                	jmp    800af2 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800adc:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800ae0:	83 ec 08             	sub    $0x8,%esp
  800ae3:	ff 75 0c             	pushl  0xc(%ebp)
  800ae6:	50                   	push   %eax
  800ae7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aea:	ff d0                	call   *%eax
  800aec:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800aef:	ff 4d e4             	decl   -0x1c(%ebp)
  800af2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800af6:	7f e4                	jg     800adc <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800af8:	eb 34                	jmp    800b2e <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800afa:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800afe:	74 1c                	je     800b1c <vprintfmt+0x207>
  800b00:	83 fb 1f             	cmp    $0x1f,%ebx
  800b03:	7e 05                	jle    800b0a <vprintfmt+0x1f5>
  800b05:	83 fb 7e             	cmp    $0x7e,%ebx
  800b08:	7e 12                	jle    800b1c <vprintfmt+0x207>
					putch('?', putdat);
  800b0a:	83 ec 08             	sub    $0x8,%esp
  800b0d:	ff 75 0c             	pushl  0xc(%ebp)
  800b10:	6a 3f                	push   $0x3f
  800b12:	8b 45 08             	mov    0x8(%ebp),%eax
  800b15:	ff d0                	call   *%eax
  800b17:	83 c4 10             	add    $0x10,%esp
  800b1a:	eb 0f                	jmp    800b2b <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800b1c:	83 ec 08             	sub    $0x8,%esp
  800b1f:	ff 75 0c             	pushl  0xc(%ebp)
  800b22:	53                   	push   %ebx
  800b23:	8b 45 08             	mov    0x8(%ebp),%eax
  800b26:	ff d0                	call   *%eax
  800b28:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b2b:	ff 4d e4             	decl   -0x1c(%ebp)
  800b2e:	89 f0                	mov    %esi,%eax
  800b30:	8d 70 01             	lea    0x1(%eax),%esi
  800b33:	8a 00                	mov    (%eax),%al
  800b35:	0f be d8             	movsbl %al,%ebx
  800b38:	85 db                	test   %ebx,%ebx
  800b3a:	74 24                	je     800b60 <vprintfmt+0x24b>
  800b3c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b40:	78 b8                	js     800afa <vprintfmt+0x1e5>
  800b42:	ff 4d e0             	decl   -0x20(%ebp)
  800b45:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b49:	79 af                	jns    800afa <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b4b:	eb 13                	jmp    800b60 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b4d:	83 ec 08             	sub    $0x8,%esp
  800b50:	ff 75 0c             	pushl  0xc(%ebp)
  800b53:	6a 20                	push   $0x20
  800b55:	8b 45 08             	mov    0x8(%ebp),%eax
  800b58:	ff d0                	call   *%eax
  800b5a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b5d:	ff 4d e4             	decl   -0x1c(%ebp)
  800b60:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b64:	7f e7                	jg     800b4d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b66:	e9 78 01 00 00       	jmp    800ce3 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b6b:	83 ec 08             	sub    $0x8,%esp
  800b6e:	ff 75 e8             	pushl  -0x18(%ebp)
  800b71:	8d 45 14             	lea    0x14(%ebp),%eax
  800b74:	50                   	push   %eax
  800b75:	e8 3c fd ff ff       	call   8008b6 <getint>
  800b7a:	83 c4 10             	add    $0x10,%esp
  800b7d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b80:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b86:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b89:	85 d2                	test   %edx,%edx
  800b8b:	79 23                	jns    800bb0 <vprintfmt+0x29b>
				putch('-', putdat);
  800b8d:	83 ec 08             	sub    $0x8,%esp
  800b90:	ff 75 0c             	pushl  0xc(%ebp)
  800b93:	6a 2d                	push   $0x2d
  800b95:	8b 45 08             	mov    0x8(%ebp),%eax
  800b98:	ff d0                	call   *%eax
  800b9a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ba0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ba3:	f7 d8                	neg    %eax
  800ba5:	83 d2 00             	adc    $0x0,%edx
  800ba8:	f7 da                	neg    %edx
  800baa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bad:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800bb0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800bb7:	e9 bc 00 00 00       	jmp    800c78 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800bbc:	83 ec 08             	sub    $0x8,%esp
  800bbf:	ff 75 e8             	pushl  -0x18(%ebp)
  800bc2:	8d 45 14             	lea    0x14(%ebp),%eax
  800bc5:	50                   	push   %eax
  800bc6:	e8 84 fc ff ff       	call   80084f <getuint>
  800bcb:	83 c4 10             	add    $0x10,%esp
  800bce:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bd1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800bd4:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800bdb:	e9 98 00 00 00       	jmp    800c78 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800be0:	83 ec 08             	sub    $0x8,%esp
  800be3:	ff 75 0c             	pushl  0xc(%ebp)
  800be6:	6a 58                	push   $0x58
  800be8:	8b 45 08             	mov    0x8(%ebp),%eax
  800beb:	ff d0                	call   *%eax
  800bed:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bf0:	83 ec 08             	sub    $0x8,%esp
  800bf3:	ff 75 0c             	pushl  0xc(%ebp)
  800bf6:	6a 58                	push   $0x58
  800bf8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfb:	ff d0                	call   *%eax
  800bfd:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c00:	83 ec 08             	sub    $0x8,%esp
  800c03:	ff 75 0c             	pushl  0xc(%ebp)
  800c06:	6a 58                	push   $0x58
  800c08:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0b:	ff d0                	call   *%eax
  800c0d:	83 c4 10             	add    $0x10,%esp
			break;
  800c10:	e9 ce 00 00 00       	jmp    800ce3 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800c15:	83 ec 08             	sub    $0x8,%esp
  800c18:	ff 75 0c             	pushl  0xc(%ebp)
  800c1b:	6a 30                	push   $0x30
  800c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c20:	ff d0                	call   *%eax
  800c22:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800c25:	83 ec 08             	sub    $0x8,%esp
  800c28:	ff 75 0c             	pushl  0xc(%ebp)
  800c2b:	6a 78                	push   $0x78
  800c2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c30:	ff d0                	call   *%eax
  800c32:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800c35:	8b 45 14             	mov    0x14(%ebp),%eax
  800c38:	83 c0 04             	add    $0x4,%eax
  800c3b:	89 45 14             	mov    %eax,0x14(%ebp)
  800c3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800c41:	83 e8 04             	sub    $0x4,%eax
  800c44:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c46:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c49:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c50:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c57:	eb 1f                	jmp    800c78 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c59:	83 ec 08             	sub    $0x8,%esp
  800c5c:	ff 75 e8             	pushl  -0x18(%ebp)
  800c5f:	8d 45 14             	lea    0x14(%ebp),%eax
  800c62:	50                   	push   %eax
  800c63:	e8 e7 fb ff ff       	call   80084f <getuint>
  800c68:	83 c4 10             	add    $0x10,%esp
  800c6b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c6e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c71:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c78:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c7c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c7f:	83 ec 04             	sub    $0x4,%esp
  800c82:	52                   	push   %edx
  800c83:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c86:	50                   	push   %eax
  800c87:	ff 75 f4             	pushl  -0xc(%ebp)
  800c8a:	ff 75 f0             	pushl  -0x10(%ebp)
  800c8d:	ff 75 0c             	pushl  0xc(%ebp)
  800c90:	ff 75 08             	pushl  0x8(%ebp)
  800c93:	e8 00 fb ff ff       	call   800798 <printnum>
  800c98:	83 c4 20             	add    $0x20,%esp
			break;
  800c9b:	eb 46                	jmp    800ce3 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c9d:	83 ec 08             	sub    $0x8,%esp
  800ca0:	ff 75 0c             	pushl  0xc(%ebp)
  800ca3:	53                   	push   %ebx
  800ca4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca7:	ff d0                	call   *%eax
  800ca9:	83 c4 10             	add    $0x10,%esp
			break;
  800cac:	eb 35                	jmp    800ce3 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800cae:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
			break;
  800cb5:	eb 2c                	jmp    800ce3 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800cb7:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
			break;
  800cbe:	eb 23                	jmp    800ce3 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800cc0:	83 ec 08             	sub    $0x8,%esp
  800cc3:	ff 75 0c             	pushl  0xc(%ebp)
  800cc6:	6a 25                	push   $0x25
  800cc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccb:	ff d0                	call   *%eax
  800ccd:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800cd0:	ff 4d 10             	decl   0x10(%ebp)
  800cd3:	eb 03                	jmp    800cd8 <vprintfmt+0x3c3>
  800cd5:	ff 4d 10             	decl   0x10(%ebp)
  800cd8:	8b 45 10             	mov    0x10(%ebp),%eax
  800cdb:	48                   	dec    %eax
  800cdc:	8a 00                	mov    (%eax),%al
  800cde:	3c 25                	cmp    $0x25,%al
  800ce0:	75 f3                	jne    800cd5 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ce2:	90                   	nop
		}
	}
  800ce3:	e9 35 fc ff ff       	jmp    80091d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ce8:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ce9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800cec:	5b                   	pop    %ebx
  800ced:	5e                   	pop    %esi
  800cee:	5d                   	pop    %ebp
  800cef:	c3                   	ret    

00800cf0 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800cf0:	55                   	push   %ebp
  800cf1:	89 e5                	mov    %esp,%ebp
  800cf3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800cf6:	8d 45 10             	lea    0x10(%ebp),%eax
  800cf9:	83 c0 04             	add    $0x4,%eax
  800cfc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800cff:	8b 45 10             	mov    0x10(%ebp),%eax
  800d02:	ff 75 f4             	pushl  -0xc(%ebp)
  800d05:	50                   	push   %eax
  800d06:	ff 75 0c             	pushl  0xc(%ebp)
  800d09:	ff 75 08             	pushl  0x8(%ebp)
  800d0c:	e8 04 fc ff ff       	call   800915 <vprintfmt>
  800d11:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800d14:	90                   	nop
  800d15:	c9                   	leave  
  800d16:	c3                   	ret    

00800d17 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800d17:	55                   	push   %ebp
  800d18:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800d1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1d:	8b 40 08             	mov    0x8(%eax),%eax
  800d20:	8d 50 01             	lea    0x1(%eax),%edx
  800d23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d26:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800d29:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d2c:	8b 10                	mov    (%eax),%edx
  800d2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d31:	8b 40 04             	mov    0x4(%eax),%eax
  800d34:	39 c2                	cmp    %eax,%edx
  800d36:	73 12                	jae    800d4a <sprintputch+0x33>
		*b->buf++ = ch;
  800d38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d3b:	8b 00                	mov    (%eax),%eax
  800d3d:	8d 48 01             	lea    0x1(%eax),%ecx
  800d40:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d43:	89 0a                	mov    %ecx,(%edx)
  800d45:	8b 55 08             	mov    0x8(%ebp),%edx
  800d48:	88 10                	mov    %dl,(%eax)
}
  800d4a:	90                   	nop
  800d4b:	5d                   	pop    %ebp
  800d4c:	c3                   	ret    

00800d4d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d4d:	55                   	push   %ebp
  800d4e:	89 e5                	mov    %esp,%ebp
  800d50:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d53:	8b 45 08             	mov    0x8(%ebp),%eax
  800d56:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d59:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d5c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d62:	01 d0                	add    %edx,%eax
  800d64:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d67:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d6e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d72:	74 06                	je     800d7a <vsnprintf+0x2d>
  800d74:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d78:	7f 07                	jg     800d81 <vsnprintf+0x34>
		return -E_INVAL;
  800d7a:	b8 03 00 00 00       	mov    $0x3,%eax
  800d7f:	eb 20                	jmp    800da1 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d81:	ff 75 14             	pushl  0x14(%ebp)
  800d84:	ff 75 10             	pushl  0x10(%ebp)
  800d87:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d8a:	50                   	push   %eax
  800d8b:	68 17 0d 80 00       	push   $0x800d17
  800d90:	e8 80 fb ff ff       	call   800915 <vprintfmt>
  800d95:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d98:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d9b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800da1:	c9                   	leave  
  800da2:	c3                   	ret    

00800da3 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800da3:	55                   	push   %ebp
  800da4:	89 e5                	mov    %esp,%ebp
  800da6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800da9:	8d 45 10             	lea    0x10(%ebp),%eax
  800dac:	83 c0 04             	add    $0x4,%eax
  800daf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800db2:	8b 45 10             	mov    0x10(%ebp),%eax
  800db5:	ff 75 f4             	pushl  -0xc(%ebp)
  800db8:	50                   	push   %eax
  800db9:	ff 75 0c             	pushl  0xc(%ebp)
  800dbc:	ff 75 08             	pushl  0x8(%ebp)
  800dbf:	e8 89 ff ff ff       	call   800d4d <vsnprintf>
  800dc4:	83 c4 10             	add    $0x10,%esp
  800dc7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800dca:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800dcd:	c9                   	leave  
  800dce:	c3                   	ret    

00800dcf <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800dcf:	55                   	push   %ebp
  800dd0:	89 e5                	mov    %esp,%ebp
  800dd2:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800dd5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ddc:	eb 06                	jmp    800de4 <strlen+0x15>
		n++;
  800dde:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800de1:	ff 45 08             	incl   0x8(%ebp)
  800de4:	8b 45 08             	mov    0x8(%ebp),%eax
  800de7:	8a 00                	mov    (%eax),%al
  800de9:	84 c0                	test   %al,%al
  800deb:	75 f1                	jne    800dde <strlen+0xf>
		n++;
	return n;
  800ded:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800df0:	c9                   	leave  
  800df1:	c3                   	ret    

00800df2 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800df2:	55                   	push   %ebp
  800df3:	89 e5                	mov    %esp,%ebp
  800df5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800df8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dff:	eb 09                	jmp    800e0a <strnlen+0x18>
		n++;
  800e01:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e04:	ff 45 08             	incl   0x8(%ebp)
  800e07:	ff 4d 0c             	decl   0xc(%ebp)
  800e0a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e0e:	74 09                	je     800e19 <strnlen+0x27>
  800e10:	8b 45 08             	mov    0x8(%ebp),%eax
  800e13:	8a 00                	mov    (%eax),%al
  800e15:	84 c0                	test   %al,%al
  800e17:	75 e8                	jne    800e01 <strnlen+0xf>
		n++;
	return n;
  800e19:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e1c:	c9                   	leave  
  800e1d:	c3                   	ret    

00800e1e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e1e:	55                   	push   %ebp
  800e1f:	89 e5                	mov    %esp,%ebp
  800e21:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e24:	8b 45 08             	mov    0x8(%ebp),%eax
  800e27:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e2a:	90                   	nop
  800e2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2e:	8d 50 01             	lea    0x1(%eax),%edx
  800e31:	89 55 08             	mov    %edx,0x8(%ebp)
  800e34:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e37:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e3a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e3d:	8a 12                	mov    (%edx),%dl
  800e3f:	88 10                	mov    %dl,(%eax)
  800e41:	8a 00                	mov    (%eax),%al
  800e43:	84 c0                	test   %al,%al
  800e45:	75 e4                	jne    800e2b <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e47:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e4a:	c9                   	leave  
  800e4b:	c3                   	ret    

00800e4c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e4c:	55                   	push   %ebp
  800e4d:	89 e5                	mov    %esp,%ebp
  800e4f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e52:	8b 45 08             	mov    0x8(%ebp),%eax
  800e55:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e58:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e5f:	eb 1f                	jmp    800e80 <strncpy+0x34>
		*dst++ = *src;
  800e61:	8b 45 08             	mov    0x8(%ebp),%eax
  800e64:	8d 50 01             	lea    0x1(%eax),%edx
  800e67:	89 55 08             	mov    %edx,0x8(%ebp)
  800e6a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e6d:	8a 12                	mov    (%edx),%dl
  800e6f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e71:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e74:	8a 00                	mov    (%eax),%al
  800e76:	84 c0                	test   %al,%al
  800e78:	74 03                	je     800e7d <strncpy+0x31>
			src++;
  800e7a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e7d:	ff 45 fc             	incl   -0x4(%ebp)
  800e80:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e83:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e86:	72 d9                	jb     800e61 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e88:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e8b:	c9                   	leave  
  800e8c:	c3                   	ret    

00800e8d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e8d:	55                   	push   %ebp
  800e8e:	89 e5                	mov    %esp,%ebp
  800e90:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e93:	8b 45 08             	mov    0x8(%ebp),%eax
  800e96:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e99:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e9d:	74 30                	je     800ecf <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e9f:	eb 16                	jmp    800eb7 <strlcpy+0x2a>
			*dst++ = *src++;
  800ea1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea4:	8d 50 01             	lea    0x1(%eax),%edx
  800ea7:	89 55 08             	mov    %edx,0x8(%ebp)
  800eaa:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ead:	8d 4a 01             	lea    0x1(%edx),%ecx
  800eb0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800eb3:	8a 12                	mov    (%edx),%dl
  800eb5:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800eb7:	ff 4d 10             	decl   0x10(%ebp)
  800eba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ebe:	74 09                	je     800ec9 <strlcpy+0x3c>
  800ec0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec3:	8a 00                	mov    (%eax),%al
  800ec5:	84 c0                	test   %al,%al
  800ec7:	75 d8                	jne    800ea1 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800ec9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecc:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ecf:	8b 55 08             	mov    0x8(%ebp),%edx
  800ed2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ed5:	29 c2                	sub    %eax,%edx
  800ed7:	89 d0                	mov    %edx,%eax
}
  800ed9:	c9                   	leave  
  800eda:	c3                   	ret    

00800edb <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800edb:	55                   	push   %ebp
  800edc:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ede:	eb 06                	jmp    800ee6 <strcmp+0xb>
		p++, q++;
  800ee0:	ff 45 08             	incl   0x8(%ebp)
  800ee3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ee6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee9:	8a 00                	mov    (%eax),%al
  800eeb:	84 c0                	test   %al,%al
  800eed:	74 0e                	je     800efd <strcmp+0x22>
  800eef:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef2:	8a 10                	mov    (%eax),%dl
  800ef4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef7:	8a 00                	mov    (%eax),%al
  800ef9:	38 c2                	cmp    %al,%dl
  800efb:	74 e3                	je     800ee0 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	8a 00                	mov    (%eax),%al
  800f02:	0f b6 d0             	movzbl %al,%edx
  800f05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f08:	8a 00                	mov    (%eax),%al
  800f0a:	0f b6 c0             	movzbl %al,%eax
  800f0d:	29 c2                	sub    %eax,%edx
  800f0f:	89 d0                	mov    %edx,%eax
}
  800f11:	5d                   	pop    %ebp
  800f12:	c3                   	ret    

00800f13 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f13:	55                   	push   %ebp
  800f14:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f16:	eb 09                	jmp    800f21 <strncmp+0xe>
		n--, p++, q++;
  800f18:	ff 4d 10             	decl   0x10(%ebp)
  800f1b:	ff 45 08             	incl   0x8(%ebp)
  800f1e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f21:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f25:	74 17                	je     800f3e <strncmp+0x2b>
  800f27:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2a:	8a 00                	mov    (%eax),%al
  800f2c:	84 c0                	test   %al,%al
  800f2e:	74 0e                	je     800f3e <strncmp+0x2b>
  800f30:	8b 45 08             	mov    0x8(%ebp),%eax
  800f33:	8a 10                	mov    (%eax),%dl
  800f35:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f38:	8a 00                	mov    (%eax),%al
  800f3a:	38 c2                	cmp    %al,%dl
  800f3c:	74 da                	je     800f18 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f3e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f42:	75 07                	jne    800f4b <strncmp+0x38>
		return 0;
  800f44:	b8 00 00 00 00       	mov    $0x0,%eax
  800f49:	eb 14                	jmp    800f5f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4e:	8a 00                	mov    (%eax),%al
  800f50:	0f b6 d0             	movzbl %al,%edx
  800f53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f56:	8a 00                	mov    (%eax),%al
  800f58:	0f b6 c0             	movzbl %al,%eax
  800f5b:	29 c2                	sub    %eax,%edx
  800f5d:	89 d0                	mov    %edx,%eax
}
  800f5f:	5d                   	pop    %ebp
  800f60:	c3                   	ret    

00800f61 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f61:	55                   	push   %ebp
  800f62:	89 e5                	mov    %esp,%ebp
  800f64:	83 ec 04             	sub    $0x4,%esp
  800f67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f6a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f6d:	eb 12                	jmp    800f81 <strchr+0x20>
		if (*s == c)
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	8a 00                	mov    (%eax),%al
  800f74:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f77:	75 05                	jne    800f7e <strchr+0x1d>
			return (char *) s;
  800f79:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7c:	eb 11                	jmp    800f8f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f7e:	ff 45 08             	incl   0x8(%ebp)
  800f81:	8b 45 08             	mov    0x8(%ebp),%eax
  800f84:	8a 00                	mov    (%eax),%al
  800f86:	84 c0                	test   %al,%al
  800f88:	75 e5                	jne    800f6f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f8a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f8f:	c9                   	leave  
  800f90:	c3                   	ret    

00800f91 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f91:	55                   	push   %ebp
  800f92:	89 e5                	mov    %esp,%ebp
  800f94:	83 ec 04             	sub    $0x4,%esp
  800f97:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f9a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f9d:	eb 0d                	jmp    800fac <strfind+0x1b>
		if (*s == c)
  800f9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa2:	8a 00                	mov    (%eax),%al
  800fa4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fa7:	74 0e                	je     800fb7 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800fa9:	ff 45 08             	incl   0x8(%ebp)
  800fac:	8b 45 08             	mov    0x8(%ebp),%eax
  800faf:	8a 00                	mov    (%eax),%al
  800fb1:	84 c0                	test   %al,%al
  800fb3:	75 ea                	jne    800f9f <strfind+0xe>
  800fb5:	eb 01                	jmp    800fb8 <strfind+0x27>
		if (*s == c)
			break;
  800fb7:	90                   	nop
	return (char *) s;
  800fb8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fbb:	c9                   	leave  
  800fbc:	c3                   	ret    

00800fbd <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fbd:	55                   	push   %ebp
  800fbe:	89 e5                	mov    %esp,%ebp
  800fc0:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800fc9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fcd:	76 63                	jbe    801032 <memset+0x75>
		uint64 data_block = c;
  800fcf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd2:	99                   	cltd   
  800fd3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fd6:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800fd9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fdc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fdf:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fe3:	c1 e0 08             	shl    $0x8,%eax
  800fe6:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fe9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fef:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ff2:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800ff6:	c1 e0 10             	shl    $0x10,%eax
  800ff9:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ffc:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801002:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801005:	89 c2                	mov    %eax,%edx
  801007:	b8 00 00 00 00       	mov    $0x0,%eax
  80100c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80100f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801012:	eb 18                	jmp    80102c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801014:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801017:	8d 41 08             	lea    0x8(%ecx),%eax
  80101a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80101d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801020:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801023:	89 01                	mov    %eax,(%ecx)
  801025:	89 51 04             	mov    %edx,0x4(%ecx)
  801028:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80102c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801030:	77 e2                	ja     801014 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801032:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801036:	74 23                	je     80105b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801038:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80103b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80103e:	eb 0e                	jmp    80104e <memset+0x91>
			*p8++ = (uint8)c;
  801040:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801043:	8d 50 01             	lea    0x1(%eax),%edx
  801046:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801049:	8b 55 0c             	mov    0xc(%ebp),%edx
  80104c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80104e:	8b 45 10             	mov    0x10(%ebp),%eax
  801051:	8d 50 ff             	lea    -0x1(%eax),%edx
  801054:	89 55 10             	mov    %edx,0x10(%ebp)
  801057:	85 c0                	test   %eax,%eax
  801059:	75 e5                	jne    801040 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80105b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80105e:	c9                   	leave  
  80105f:	c3                   	ret    

00801060 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801060:	55                   	push   %ebp
  801061:	89 e5                	mov    %esp,%ebp
  801063:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801066:	8b 45 0c             	mov    0xc(%ebp),%eax
  801069:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80106c:	8b 45 08             	mov    0x8(%ebp),%eax
  80106f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801072:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801076:	76 24                	jbe    80109c <memcpy+0x3c>
		while(n >= 8){
  801078:	eb 1c                	jmp    801096 <memcpy+0x36>
			*d64 = *s64;
  80107a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80107d:	8b 50 04             	mov    0x4(%eax),%edx
  801080:	8b 00                	mov    (%eax),%eax
  801082:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801085:	89 01                	mov    %eax,(%ecx)
  801087:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80108a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80108e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801092:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801096:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80109a:	77 de                	ja     80107a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80109c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010a0:	74 31                	je     8010d3 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8010a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8010a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8010ae:	eb 16                	jmp    8010c6 <memcpy+0x66>
			*d8++ = *s8++;
  8010b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010b3:	8d 50 01             	lea    0x1(%eax),%edx
  8010b6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8010b9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010bc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010bf:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010c2:	8a 12                	mov    (%edx),%dl
  8010c4:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010c6:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010cc:	89 55 10             	mov    %edx,0x10(%ebp)
  8010cf:	85 c0                	test   %eax,%eax
  8010d1:	75 dd                	jne    8010b0 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010d3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010d6:	c9                   	leave  
  8010d7:	c3                   	ret    

008010d8 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010d8:	55                   	push   %ebp
  8010d9:	89 e5                	mov    %esp,%ebp
  8010db:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ed:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010f0:	73 50                	jae    801142 <memmove+0x6a>
  8010f2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f8:	01 d0                	add    %edx,%eax
  8010fa:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010fd:	76 43                	jbe    801142 <memmove+0x6a>
		s += n;
  8010ff:	8b 45 10             	mov    0x10(%ebp),%eax
  801102:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801105:	8b 45 10             	mov    0x10(%ebp),%eax
  801108:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80110b:	eb 10                	jmp    80111d <memmove+0x45>
			*--d = *--s;
  80110d:	ff 4d f8             	decl   -0x8(%ebp)
  801110:	ff 4d fc             	decl   -0x4(%ebp)
  801113:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801116:	8a 10                	mov    (%eax),%dl
  801118:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80111b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80111d:	8b 45 10             	mov    0x10(%ebp),%eax
  801120:	8d 50 ff             	lea    -0x1(%eax),%edx
  801123:	89 55 10             	mov    %edx,0x10(%ebp)
  801126:	85 c0                	test   %eax,%eax
  801128:	75 e3                	jne    80110d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80112a:	eb 23                	jmp    80114f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80112c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80112f:	8d 50 01             	lea    0x1(%eax),%edx
  801132:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801135:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801138:	8d 4a 01             	lea    0x1(%edx),%ecx
  80113b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80113e:	8a 12                	mov    (%edx),%dl
  801140:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801142:	8b 45 10             	mov    0x10(%ebp),%eax
  801145:	8d 50 ff             	lea    -0x1(%eax),%edx
  801148:	89 55 10             	mov    %edx,0x10(%ebp)
  80114b:	85 c0                	test   %eax,%eax
  80114d:	75 dd                	jne    80112c <memmove+0x54>
			*d++ = *s++;

	return dst;
  80114f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801152:	c9                   	leave  
  801153:	c3                   	ret    

00801154 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801154:	55                   	push   %ebp
  801155:	89 e5                	mov    %esp,%ebp
  801157:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80115a:	8b 45 08             	mov    0x8(%ebp),%eax
  80115d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801160:	8b 45 0c             	mov    0xc(%ebp),%eax
  801163:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801166:	eb 2a                	jmp    801192 <memcmp+0x3e>
		if (*s1 != *s2)
  801168:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80116b:	8a 10                	mov    (%eax),%dl
  80116d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801170:	8a 00                	mov    (%eax),%al
  801172:	38 c2                	cmp    %al,%dl
  801174:	74 16                	je     80118c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801176:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801179:	8a 00                	mov    (%eax),%al
  80117b:	0f b6 d0             	movzbl %al,%edx
  80117e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801181:	8a 00                	mov    (%eax),%al
  801183:	0f b6 c0             	movzbl %al,%eax
  801186:	29 c2                	sub    %eax,%edx
  801188:	89 d0                	mov    %edx,%eax
  80118a:	eb 18                	jmp    8011a4 <memcmp+0x50>
		s1++, s2++;
  80118c:	ff 45 fc             	incl   -0x4(%ebp)
  80118f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801192:	8b 45 10             	mov    0x10(%ebp),%eax
  801195:	8d 50 ff             	lea    -0x1(%eax),%edx
  801198:	89 55 10             	mov    %edx,0x10(%ebp)
  80119b:	85 c0                	test   %eax,%eax
  80119d:	75 c9                	jne    801168 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80119f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8011a4:	c9                   	leave  
  8011a5:	c3                   	ret    

008011a6 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8011a6:	55                   	push   %ebp
  8011a7:	89 e5                	mov    %esp,%ebp
  8011a9:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8011ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8011af:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b2:	01 d0                	add    %edx,%eax
  8011b4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8011b7:	eb 15                	jmp    8011ce <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	8a 00                	mov    (%eax),%al
  8011be:	0f b6 d0             	movzbl %al,%edx
  8011c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011c4:	0f b6 c0             	movzbl %al,%eax
  8011c7:	39 c2                	cmp    %eax,%edx
  8011c9:	74 0d                	je     8011d8 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011cb:	ff 45 08             	incl   0x8(%ebp)
  8011ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011d4:	72 e3                	jb     8011b9 <memfind+0x13>
  8011d6:	eb 01                	jmp    8011d9 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011d8:	90                   	nop
	return (void *) s;
  8011d9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011dc:	c9                   	leave  
  8011dd:	c3                   	ret    

008011de <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011de:	55                   	push   %ebp
  8011df:	89 e5                	mov    %esp,%ebp
  8011e1:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011e4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011eb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011f2:	eb 03                	jmp    8011f7 <strtol+0x19>
		s++;
  8011f4:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fa:	8a 00                	mov    (%eax),%al
  8011fc:	3c 20                	cmp    $0x20,%al
  8011fe:	74 f4                	je     8011f4 <strtol+0x16>
  801200:	8b 45 08             	mov    0x8(%ebp),%eax
  801203:	8a 00                	mov    (%eax),%al
  801205:	3c 09                	cmp    $0x9,%al
  801207:	74 eb                	je     8011f4 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801209:	8b 45 08             	mov    0x8(%ebp),%eax
  80120c:	8a 00                	mov    (%eax),%al
  80120e:	3c 2b                	cmp    $0x2b,%al
  801210:	75 05                	jne    801217 <strtol+0x39>
		s++;
  801212:	ff 45 08             	incl   0x8(%ebp)
  801215:	eb 13                	jmp    80122a <strtol+0x4c>
	else if (*s == '-')
  801217:	8b 45 08             	mov    0x8(%ebp),%eax
  80121a:	8a 00                	mov    (%eax),%al
  80121c:	3c 2d                	cmp    $0x2d,%al
  80121e:	75 0a                	jne    80122a <strtol+0x4c>
		s++, neg = 1;
  801220:	ff 45 08             	incl   0x8(%ebp)
  801223:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80122a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80122e:	74 06                	je     801236 <strtol+0x58>
  801230:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801234:	75 20                	jne    801256 <strtol+0x78>
  801236:	8b 45 08             	mov    0x8(%ebp),%eax
  801239:	8a 00                	mov    (%eax),%al
  80123b:	3c 30                	cmp    $0x30,%al
  80123d:	75 17                	jne    801256 <strtol+0x78>
  80123f:	8b 45 08             	mov    0x8(%ebp),%eax
  801242:	40                   	inc    %eax
  801243:	8a 00                	mov    (%eax),%al
  801245:	3c 78                	cmp    $0x78,%al
  801247:	75 0d                	jne    801256 <strtol+0x78>
		s += 2, base = 16;
  801249:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80124d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801254:	eb 28                	jmp    80127e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801256:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80125a:	75 15                	jne    801271 <strtol+0x93>
  80125c:	8b 45 08             	mov    0x8(%ebp),%eax
  80125f:	8a 00                	mov    (%eax),%al
  801261:	3c 30                	cmp    $0x30,%al
  801263:	75 0c                	jne    801271 <strtol+0x93>
		s++, base = 8;
  801265:	ff 45 08             	incl   0x8(%ebp)
  801268:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80126f:	eb 0d                	jmp    80127e <strtol+0xa0>
	else if (base == 0)
  801271:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801275:	75 07                	jne    80127e <strtol+0xa0>
		base = 10;
  801277:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80127e:	8b 45 08             	mov    0x8(%ebp),%eax
  801281:	8a 00                	mov    (%eax),%al
  801283:	3c 2f                	cmp    $0x2f,%al
  801285:	7e 19                	jle    8012a0 <strtol+0xc2>
  801287:	8b 45 08             	mov    0x8(%ebp),%eax
  80128a:	8a 00                	mov    (%eax),%al
  80128c:	3c 39                	cmp    $0x39,%al
  80128e:	7f 10                	jg     8012a0 <strtol+0xc2>
			dig = *s - '0';
  801290:	8b 45 08             	mov    0x8(%ebp),%eax
  801293:	8a 00                	mov    (%eax),%al
  801295:	0f be c0             	movsbl %al,%eax
  801298:	83 e8 30             	sub    $0x30,%eax
  80129b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80129e:	eb 42                	jmp    8012e2 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8012a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a3:	8a 00                	mov    (%eax),%al
  8012a5:	3c 60                	cmp    $0x60,%al
  8012a7:	7e 19                	jle    8012c2 <strtol+0xe4>
  8012a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ac:	8a 00                	mov    (%eax),%al
  8012ae:	3c 7a                	cmp    $0x7a,%al
  8012b0:	7f 10                	jg     8012c2 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8012b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b5:	8a 00                	mov    (%eax),%al
  8012b7:	0f be c0             	movsbl %al,%eax
  8012ba:	83 e8 57             	sub    $0x57,%eax
  8012bd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012c0:	eb 20                	jmp    8012e2 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c5:	8a 00                	mov    (%eax),%al
  8012c7:	3c 40                	cmp    $0x40,%al
  8012c9:	7e 39                	jle    801304 <strtol+0x126>
  8012cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ce:	8a 00                	mov    (%eax),%al
  8012d0:	3c 5a                	cmp    $0x5a,%al
  8012d2:	7f 30                	jg     801304 <strtol+0x126>
			dig = *s - 'A' + 10;
  8012d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d7:	8a 00                	mov    (%eax),%al
  8012d9:	0f be c0             	movsbl %al,%eax
  8012dc:	83 e8 37             	sub    $0x37,%eax
  8012df:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012e5:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012e8:	7d 19                	jge    801303 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012ea:	ff 45 08             	incl   0x8(%ebp)
  8012ed:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012f0:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012f4:	89 c2                	mov    %eax,%edx
  8012f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012f9:	01 d0                	add    %edx,%eax
  8012fb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012fe:	e9 7b ff ff ff       	jmp    80127e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801303:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801304:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801308:	74 08                	je     801312 <strtol+0x134>
		*endptr = (char *) s;
  80130a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130d:	8b 55 08             	mov    0x8(%ebp),%edx
  801310:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801312:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801316:	74 07                	je     80131f <strtol+0x141>
  801318:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80131b:	f7 d8                	neg    %eax
  80131d:	eb 03                	jmp    801322 <strtol+0x144>
  80131f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801322:	c9                   	leave  
  801323:	c3                   	ret    

00801324 <ltostr>:

void
ltostr(long value, char *str)
{
  801324:	55                   	push   %ebp
  801325:	89 e5                	mov    %esp,%ebp
  801327:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80132a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801331:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801338:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80133c:	79 13                	jns    801351 <ltostr+0x2d>
	{
		neg = 1;
  80133e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801345:	8b 45 0c             	mov    0xc(%ebp),%eax
  801348:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80134b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80134e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801351:	8b 45 08             	mov    0x8(%ebp),%eax
  801354:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801359:	99                   	cltd   
  80135a:	f7 f9                	idiv   %ecx
  80135c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80135f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801362:	8d 50 01             	lea    0x1(%eax),%edx
  801365:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801368:	89 c2                	mov    %eax,%edx
  80136a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136d:	01 d0                	add    %edx,%eax
  80136f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801372:	83 c2 30             	add    $0x30,%edx
  801375:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801377:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80137a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80137f:	f7 e9                	imul   %ecx
  801381:	c1 fa 02             	sar    $0x2,%edx
  801384:	89 c8                	mov    %ecx,%eax
  801386:	c1 f8 1f             	sar    $0x1f,%eax
  801389:	29 c2                	sub    %eax,%edx
  80138b:	89 d0                	mov    %edx,%eax
  80138d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801390:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801394:	75 bb                	jne    801351 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801396:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80139d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013a0:	48                   	dec    %eax
  8013a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8013a4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013a8:	74 3d                	je     8013e7 <ltostr+0xc3>
		start = 1 ;
  8013aa:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8013b1:	eb 34                	jmp    8013e7 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8013b3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b9:	01 d0                	add    %edx,%eax
  8013bb:	8a 00                	mov    (%eax),%al
  8013bd:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013c0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c6:	01 c2                	add    %eax,%edx
  8013c8:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ce:	01 c8                	add    %ecx,%eax
  8013d0:	8a 00                	mov    (%eax),%al
  8013d2:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013d4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013da:	01 c2                	add    %eax,%edx
  8013dc:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013df:	88 02                	mov    %al,(%edx)
		start++ ;
  8013e1:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013e4:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ea:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013ed:	7c c4                	jl     8013b3 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013ef:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f5:	01 d0                	add    %edx,%eax
  8013f7:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013fa:	90                   	nop
  8013fb:	c9                   	leave  
  8013fc:	c3                   	ret    

008013fd <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013fd:	55                   	push   %ebp
  8013fe:	89 e5                	mov    %esp,%ebp
  801400:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801403:	ff 75 08             	pushl  0x8(%ebp)
  801406:	e8 c4 f9 ff ff       	call   800dcf <strlen>
  80140b:	83 c4 04             	add    $0x4,%esp
  80140e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801411:	ff 75 0c             	pushl  0xc(%ebp)
  801414:	e8 b6 f9 ff ff       	call   800dcf <strlen>
  801419:	83 c4 04             	add    $0x4,%esp
  80141c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80141f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801426:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80142d:	eb 17                	jmp    801446 <strcconcat+0x49>
		final[s] = str1[s] ;
  80142f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801432:	8b 45 10             	mov    0x10(%ebp),%eax
  801435:	01 c2                	add    %eax,%edx
  801437:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80143a:	8b 45 08             	mov    0x8(%ebp),%eax
  80143d:	01 c8                	add    %ecx,%eax
  80143f:	8a 00                	mov    (%eax),%al
  801441:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801443:	ff 45 fc             	incl   -0x4(%ebp)
  801446:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801449:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80144c:	7c e1                	jl     80142f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80144e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801455:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80145c:	eb 1f                	jmp    80147d <strcconcat+0x80>
		final[s++] = str2[i] ;
  80145e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801461:	8d 50 01             	lea    0x1(%eax),%edx
  801464:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801467:	89 c2                	mov    %eax,%edx
  801469:	8b 45 10             	mov    0x10(%ebp),%eax
  80146c:	01 c2                	add    %eax,%edx
  80146e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801471:	8b 45 0c             	mov    0xc(%ebp),%eax
  801474:	01 c8                	add    %ecx,%eax
  801476:	8a 00                	mov    (%eax),%al
  801478:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80147a:	ff 45 f8             	incl   -0x8(%ebp)
  80147d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801480:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801483:	7c d9                	jl     80145e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801485:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801488:	8b 45 10             	mov    0x10(%ebp),%eax
  80148b:	01 d0                	add    %edx,%eax
  80148d:	c6 00 00             	movb   $0x0,(%eax)
}
  801490:	90                   	nop
  801491:	c9                   	leave  
  801492:	c3                   	ret    

00801493 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801493:	55                   	push   %ebp
  801494:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801496:	8b 45 14             	mov    0x14(%ebp),%eax
  801499:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80149f:	8b 45 14             	mov    0x14(%ebp),%eax
  8014a2:	8b 00                	mov    (%eax),%eax
  8014a4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ae:	01 d0                	add    %edx,%eax
  8014b0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014b6:	eb 0c                	jmp    8014c4 <strsplit+0x31>
			*string++ = 0;
  8014b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bb:	8d 50 01             	lea    0x1(%eax),%edx
  8014be:	89 55 08             	mov    %edx,0x8(%ebp)
  8014c1:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c7:	8a 00                	mov    (%eax),%al
  8014c9:	84 c0                	test   %al,%al
  8014cb:	74 18                	je     8014e5 <strsplit+0x52>
  8014cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d0:	8a 00                	mov    (%eax),%al
  8014d2:	0f be c0             	movsbl %al,%eax
  8014d5:	50                   	push   %eax
  8014d6:	ff 75 0c             	pushl  0xc(%ebp)
  8014d9:	e8 83 fa ff ff       	call   800f61 <strchr>
  8014de:	83 c4 08             	add    $0x8,%esp
  8014e1:	85 c0                	test   %eax,%eax
  8014e3:	75 d3                	jne    8014b8 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e8:	8a 00                	mov    (%eax),%al
  8014ea:	84 c0                	test   %al,%al
  8014ec:	74 5a                	je     801548 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8014f1:	8b 00                	mov    (%eax),%eax
  8014f3:	83 f8 0f             	cmp    $0xf,%eax
  8014f6:	75 07                	jne    8014ff <strsplit+0x6c>
		{
			return 0;
  8014f8:	b8 00 00 00 00       	mov    $0x0,%eax
  8014fd:	eb 66                	jmp    801565 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014ff:	8b 45 14             	mov    0x14(%ebp),%eax
  801502:	8b 00                	mov    (%eax),%eax
  801504:	8d 48 01             	lea    0x1(%eax),%ecx
  801507:	8b 55 14             	mov    0x14(%ebp),%edx
  80150a:	89 0a                	mov    %ecx,(%edx)
  80150c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801513:	8b 45 10             	mov    0x10(%ebp),%eax
  801516:	01 c2                	add    %eax,%edx
  801518:	8b 45 08             	mov    0x8(%ebp),%eax
  80151b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80151d:	eb 03                	jmp    801522 <strsplit+0x8f>
			string++;
  80151f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801522:	8b 45 08             	mov    0x8(%ebp),%eax
  801525:	8a 00                	mov    (%eax),%al
  801527:	84 c0                	test   %al,%al
  801529:	74 8b                	je     8014b6 <strsplit+0x23>
  80152b:	8b 45 08             	mov    0x8(%ebp),%eax
  80152e:	8a 00                	mov    (%eax),%al
  801530:	0f be c0             	movsbl %al,%eax
  801533:	50                   	push   %eax
  801534:	ff 75 0c             	pushl  0xc(%ebp)
  801537:	e8 25 fa ff ff       	call   800f61 <strchr>
  80153c:	83 c4 08             	add    $0x8,%esp
  80153f:	85 c0                	test   %eax,%eax
  801541:	74 dc                	je     80151f <strsplit+0x8c>
			string++;
	}
  801543:	e9 6e ff ff ff       	jmp    8014b6 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801548:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801549:	8b 45 14             	mov    0x14(%ebp),%eax
  80154c:	8b 00                	mov    (%eax),%eax
  80154e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801555:	8b 45 10             	mov    0x10(%ebp),%eax
  801558:	01 d0                	add    %edx,%eax
  80155a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801560:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801565:	c9                   	leave  
  801566:	c3                   	ret    

00801567 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801567:	55                   	push   %ebp
  801568:	89 e5                	mov    %esp,%ebp
  80156a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80156d:	8b 45 08             	mov    0x8(%ebp),%eax
  801570:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801573:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80157a:	eb 4a                	jmp    8015c6 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80157c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80157f:	8b 45 08             	mov    0x8(%ebp),%eax
  801582:	01 c2                	add    %eax,%edx
  801584:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801587:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158a:	01 c8                	add    %ecx,%eax
  80158c:	8a 00                	mov    (%eax),%al
  80158e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801590:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801593:	8b 45 0c             	mov    0xc(%ebp),%eax
  801596:	01 d0                	add    %edx,%eax
  801598:	8a 00                	mov    (%eax),%al
  80159a:	3c 40                	cmp    $0x40,%al
  80159c:	7e 25                	jle    8015c3 <str2lower+0x5c>
  80159e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a4:	01 d0                	add    %edx,%eax
  8015a6:	8a 00                	mov    (%eax),%al
  8015a8:	3c 5a                	cmp    $0x5a,%al
  8015aa:	7f 17                	jg     8015c3 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8015ac:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015af:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b2:	01 d0                	add    %edx,%eax
  8015b4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015b7:	8b 55 08             	mov    0x8(%ebp),%edx
  8015ba:	01 ca                	add    %ecx,%edx
  8015bc:	8a 12                	mov    (%edx),%dl
  8015be:	83 c2 20             	add    $0x20,%edx
  8015c1:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015c3:	ff 45 fc             	incl   -0x4(%ebp)
  8015c6:	ff 75 0c             	pushl  0xc(%ebp)
  8015c9:	e8 01 f8 ff ff       	call   800dcf <strlen>
  8015ce:	83 c4 04             	add    $0x4,%esp
  8015d1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015d4:	7f a6                	jg     80157c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015d9:	c9                   	leave  
  8015da:	c3                   	ret    

008015db <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015db:	55                   	push   %ebp
  8015dc:	89 e5                	mov    %esp,%ebp
  8015de:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015e1:	a1 08 40 80 00       	mov    0x804008,%eax
  8015e6:	85 c0                	test   %eax,%eax
  8015e8:	74 2d                	je     801617 <uheap_init+0x3c>
	{
		buddy_init();
  8015ea:	e8 bc 11 00 00       	call   8027ab <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015ef:	e8 66 10 00 00       	call   80265a <sys_get_uheap_strategy>
  8015f4:	a3 48 40 90 00       	mov    %eax,0x904048
		uheapPageAllocStart = USER_HEAP_START;
  8015f9:	c7 05 20 41 90 00 00 	movl   $0x80000000,0x904120
  801600:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801603:	c7 05 4c 40 90 00 00 	movl   $0x80000000,0x90404c
  80160a:	00 00 80 
		__firstTimeFlag = 0;
  80160d:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801614:	00 00 00 
	}
}
  801617:	90                   	nop
  801618:	c9                   	leave  
  801619:	c3                   	ret    

0080161a <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  80161a:	55                   	push   %ebp
  80161b:	89 e5                	mov    %esp,%ebp
  80161d:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801620:	83 ec 0c             	sub    $0xc,%esp
  801623:	68 00 10 00 00       	push   $0x1000
  801628:	e8 67 00 00 00       	call   801694 <malloc>
  80162d:	83 c4 10             	add    $0x10,%esp
  801630:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801633:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801637:	75 07                	jne    801640 <create_buddy_space+0x26>
  801639:	b8 00 00 00 00       	mov    $0x0,%eax
  80163e:	eb 1f                	jmp    80165f <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801640:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801643:	05 00 00 00 80       	add    $0x80000000,%eax
  801648:	c1 e8 0c             	shr    $0xc,%eax
  80164b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  80164e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801651:	c7 04 85 40 40 88 00 	movl   $0x3,0x884040(,%eax,4)
  801658:	03 00 00 00 
	return va;
  80165c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80165f:	c9                   	leave  
  801660:	c3                   	ret    

00801661 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801661:	55                   	push   %ebp
  801662:	89 e5                	mov    %esp,%ebp
  801664:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801667:	8b 45 08             	mov    0x8(%ebp),%eax
  80166a:	05 00 00 00 80       	add    $0x80000000,%eax
  80166f:	c1 e8 0c             	shr    $0xc,%eax
  801672:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801675:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801678:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  80167f:	01 00 00 00 
	free(va);
  801683:	83 ec 0c             	sub    $0xc,%esp
  801686:	ff 75 08             	pushl  0x8(%ebp)
  801689:	e8 c2 01 00 00       	call   801850 <free>
  80168e:	83 c4 10             	add    $0x10,%esp

}
  801691:	90                   	nop
  801692:	c9                   	leave  
  801693:	c3                   	ret    

00801694 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801694:	55                   	push   %ebp
  801695:	89 e5                	mov    %esp,%ebp
  801697:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80169a:	e8 3c ff ff ff       	call   8015db <uheap_init>
	if (size == 0) return NULL ;
  80169f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8016a3:	75 0a                	jne    8016af <malloc+0x1b>
  8016a5:	b8 00 00 00 00       	mov    $0x0,%eax
  8016aa:	e9 9f 01 00 00       	jmp    80184e <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8016af:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8016b6:	77 13                	ja     8016cb <malloc+0x37>
  8016b8:	83 ec 0c             	sub    $0xc,%esp
  8016bb:	ff 75 08             	pushl  0x8(%ebp)
  8016be:	e8 a3 11 00 00       	call   802866 <alloc_block>
  8016c3:	83 c4 10             	add    $0x10,%esp
  8016c6:	e9 83 01 00 00       	jmp    80184e <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  8016cb:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  8016d2:	8b 55 08             	mov    0x8(%ebp),%edx
  8016d5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8016d8:	01 d0                	add    %edx,%eax
  8016da:	48                   	dec    %eax
  8016db:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8016de:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8016e1:	ba 00 00 00 00       	mov    $0x0,%edx
  8016e6:	f7 75 e4             	divl   -0x1c(%ebp)
  8016e9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8016ec:	29 d0                	sub    %edx,%eax
  8016ee:	c1 e8 0c             	shr    $0xc,%eax
  8016f1:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  8016f4:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8016f9:	05 00 00 00 80       	add    $0x80000000,%eax
  8016fe:	c1 e8 0c             	shr    $0xc,%eax
  801701:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801704:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  80170b:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801712:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  801719:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801720:	eb 64                	jmp    801786 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801722:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801725:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80172c:	83 f8 02             	cmp    $0x2,%eax
  80172f:	75 48                	jne    801779 <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801731:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801734:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80173b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80173e:	75 08                	jne    801748 <malloc+0xb4>
				start=i;
  801740:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801743:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801746:	eb 46                	jmp    80178e <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  801748:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80174b:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801752:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801755:	76 22                	jbe    801779 <malloc+0xe5>
  801757:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80175a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801761:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801764:	76 13                	jbe    801779 <malloc+0xe5>
				worstIndex = i;
  801766:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801769:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  80176c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80176f:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801776:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  801779:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80177c:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801783:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801786:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801789:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80178c:	72 94                	jb     801722 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  80178e:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801792:	75 36                	jne    8017ca <malloc+0x136>
  801794:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801798:	74 30                	je     8017ca <malloc+0x136>
		start = worstIndex;
  80179a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80179d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  8017a0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017a3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017a6:	01 c2                	add    %eax,%edx
  8017a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017ab:	2b 45 dc             	sub    -0x24(%ebp),%eax
  8017ae:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  8017b5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017b8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017bb:	01 d0                	add    %edx,%eax
  8017bd:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8017c4:	02 00 00 00 
  8017c8:	eb 43                	jmp    80180d <malloc+0x179>

	else if (start ==NO_AREA){
  8017ca:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8017ce:	75 3d                	jne    80180d <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  8017d0:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8017d5:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8017da:	29 c2                	sub    %eax,%edx
  8017dc:	89 d0                	mov    %edx,%eax
  8017de:	c1 e8 0c             	shr    $0xc,%eax
  8017e1:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  8017e4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017e7:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  8017ea:	76 07                	jbe    8017f3 <malloc+0x15f>
  8017ec:	b8 00 00 00 00       	mov    $0x0,%eax
  8017f1:	eb 5b                	jmp    80184e <malloc+0x1ba>

		start=usedPages;
  8017f3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  8017f9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017fc:	c1 e0 0c             	shl    $0xc,%eax
  8017ff:	89 c2                	mov    %eax,%edx
  801801:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801806:	01 d0                	add    %edx,%eax
  801808:	a3 4c 40 90 00       	mov    %eax,0x90404c

	areaSize[start]= needed;
  80180d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801810:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801813:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[start]= AREA_USED;
  80181a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80181d:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801824:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  801828:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80182b:	05 00 00 08 00       	add    $0x80000,%eax
  801830:	c1 e0 0c             	shl    $0xc,%eax
  801833:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  801836:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801839:	c1 e0 0c             	shl    $0xc,%eax
  80183c:	83 ec 08             	sub    $0x8,%esp
  80183f:	50                   	push   %eax
  801840:	ff 75 d0             	pushl  -0x30(%ebp)
  801843:	e8 47 0f 00 00       	call   80278f <sys_allocate_user_mem>
  801848:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  80184b:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  80184e:	c9                   	leave  
  80184f:	c3                   	ret    

00801850 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801850:	55                   	push   %ebp
  801851:	89 e5                	mov    %esp,%ebp
  801853:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801856:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80185a:	0f 84 ea 01 00 00    	je     801a4a <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801860:	8b 45 08             	mov    0x8(%ebp),%eax
  801863:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801866:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801869:	85 c0                	test   %eax,%eax
  80186b:	79 0a                	jns    801877 <free+0x27>
  80186d:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801872:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801875:	72 17                	jb     80188e <free+0x3e>
  801877:	83 ec 04             	sub    $0x4,%esp
  80187a:	68 e8 39 80 00       	push   $0x8039e8
  80187f:	68 86 00 00 00       	push   $0x86
  801884:	68 ff 39 80 00       	push   $0x8039ff
  801889:	e8 9a eb ff ff       	call   800428 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  80188e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801891:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801894:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801897:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80189c:	05 00 00 00 80       	add    $0x80000000,%eax
  8018a1:	c1 e8 0c             	shr    $0xc,%eax
  8018a4:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  8018a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018aa:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8018b1:	83 f8 03             	cmp    $0x3,%eax
  8018b4:	75 13                	jne    8018c9 <free+0x79>
		free_block(virtual_address);
  8018b6:	83 ec 0c             	sub    $0xc,%esp
  8018b9:	ff 75 08             	pushl  0x8(%ebp)
  8018bc:	e8 0b 13 00 00       	call   802bcc <free_block>
  8018c1:	83 c4 10             	add    $0x10,%esp
		return;}
  8018c4:	e9 82 01 00 00       	jmp    801a4b <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  8018c9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018cc:	25 ff 0f 00 00       	and    $0xfff,%eax
  8018d1:	85 c0                	test   %eax,%eax
  8018d3:	75 0f                	jne    8018e4 <free+0x94>
  8018d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018d8:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8018df:	83 f8 01             	cmp    $0x1,%eax
  8018e2:	74 17                	je     8018fb <free+0xab>
  8018e4:	83 ec 04             	sub    $0x4,%esp
  8018e7:	68 e8 39 80 00       	push   $0x8039e8
  8018ec:	68 8e 00 00 00       	push   $0x8e
  8018f1:	68 ff 39 80 00       	push   $0x8039ff
  8018f6:	e8 2d eb ff ff       	call   800428 <_panic>

	uint32 n =areaSize[index];
  8018fb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018fe:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801905:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  801908:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80190b:	c1 e0 0c             	shl    $0xc,%eax
  80190e:	83 ec 08             	sub    $0x8,%esp
  801911:	50                   	push   %eax
  801912:	ff 75 e4             	pushl  -0x1c(%ebp)
  801915:	e8 59 0e 00 00       	call   802773 <sys_free_user_mem>
  80191a:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  80191d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801920:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801927:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  80192b:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801930:	05 00 00 00 80       	add    $0x80000000,%eax
  801935:	c1 e8 0c             	shr    $0xc,%eax
  801938:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  80193b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80193e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801941:	01 d0                	add    %edx,%eax
  801943:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801946:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801949:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80194c:	73 45                	jae    801993 <free+0x143>
  80194e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801951:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801958:	83 f8 02             	cmp    $0x2,%eax
  80195b:	75 36                	jne    801993 <free+0x143>
		n +=areaSize[next];
  80195d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801960:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801967:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  80196a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80196d:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801974:	00 00 00 00 
		areaState[next] =AREA_NONE;
  801978:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80197b:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801982:	00 00 00 00 
		areaSize[index] =n;}
  801986:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801989:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80198c:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)

	uint32 prev =NO_AREA;
  801993:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  80199a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  8019a1:	eb 13                	jmp    8019b6 <free+0x166>
		prev =i;
  8019a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019a6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  8019a9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019ac:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8019b3:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  8019b6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019b9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019bc:	72 e5                	jb     8019a3 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  8019be:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  8019c2:	74 4b                	je     801a0f <free+0x1bf>
  8019c4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019c7:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8019ce:	83 f8 02             	cmp    $0x2,%eax
  8019d1:	75 3c                	jne    801a0f <free+0x1bf>
		n +=areaSize[prev];
  8019d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019d6:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8019dd:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  8019e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019e3:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8019ea:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8019ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019f1:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8019f8:	00 00 00 00 
		areaSize[prev] =n;
  8019fc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019ff:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a02:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		index = prev;}
  801a09:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a0c:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  801a0f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a15:	01 d0                	add    %edx,%eax
  801a17:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a1a:	75 2f                	jne    801a4b <free+0x1fb>
		areaSize[index] =0;
  801a1c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a1f:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801a26:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801a2a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a2d:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801a34:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  801a38:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a3b:	05 00 00 08 00       	add    $0x80000,%eax
  801a40:	c1 e0 0c             	shl    $0xc,%eax
  801a43:	a3 4c 40 90 00       	mov    %eax,0x90404c
  801a48:	eb 01                	jmp    801a4b <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801a4a:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  801a4b:	c9                   	leave  
  801a4c:	c3                   	ret    

00801a4d <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  801a4d:	55                   	push   %ebp
  801a4e:	89 e5                	mov    %esp,%ebp
  801a50:	83 ec 58             	sub    $0x58,%esp
  801a53:	8b 45 10             	mov    0x10(%ebp),%eax
  801a56:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801a59:	e8 7d fb ff ff       	call   8015db <uheap_init>
	if (size == 0) return NULL ;
  801a5e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801a62:	75 0a                	jne    801a6e <smalloc+0x21>
  801a64:	b8 00 00 00 00       	mov    $0x0,%eax
  801a69:	e9 e4 02 00 00       	jmp    801d52 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801a6e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a72:	75 0a                	jne    801a7e <smalloc+0x31>
  801a74:	b8 00 00 00 00       	mov    $0x0,%eax
  801a79:	e9 d4 02 00 00       	jmp    801d52 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801a7e:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  801a85:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a88:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a8b:	01 d0                	add    %edx,%eax
  801a8d:	48                   	dec    %eax
  801a8e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  801a91:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a94:	ba 00 00 00 00       	mov    $0x0,%edx
  801a99:	f7 75 d8             	divl   -0x28(%ebp)
  801a9c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a9f:	29 d0                	sub    %edx,%eax
  801aa1:	c1 e8 0c             	shr    $0xc,%eax
  801aa4:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801aa7:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801aac:	05 00 00 00 80       	add    $0x80000000,%eax
  801ab1:	c1 e8 0c             	shr    $0xc,%eax
  801ab4:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  801ab7:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801abe:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  801ac5:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801acc:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  801ad3:	eb 64                	jmp    801b39 <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  801ad5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ad8:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801adf:	83 f8 02             	cmp    $0x2,%eax
  801ae2:	75 48                	jne    801b2c <smalloc+0xdf>
		if (areaSize[i] == need){
  801ae4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ae7:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801aee:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801af1:	75 08                	jne    801afb <smalloc+0xae>
		 bgin = i;
  801af3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801af6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  801af9:	eb 46                	jmp    801b41 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  801afb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801afe:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b05:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801b08:	76 22                	jbe    801b2c <smalloc+0xdf>
  801b0a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b0d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b14:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801b17:	76 13                	jbe    801b2c <smalloc+0xdf>
				gindex=i;
  801b19:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b1c:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  801b1f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b22:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b29:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  801b2c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b2f:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b36:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  801b39:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b3c:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801b3f:	72 94                	jb     801ad5 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  801b41:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801b45:	75 36                	jne    801b7d <smalloc+0x130>
  801b47:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801b4b:	74 30                	je     801b7d <smalloc+0x130>
		bgin = gindex;
  801b4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b50:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  801b53:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b56:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b59:	01 c2                	add    %eax,%edx
  801b5b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b5e:	2b 45 d0             	sub    -0x30(%ebp),%eax
  801b61:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  801b68:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b6b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b6e:	01 d0                	add    %edx,%eax
  801b70:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801b77:	02 00 00 00 
  801b7b:	eb 46                	jmp    801bc3 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  801b7d:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801b81:	75 40                	jne    801bc3 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801b83:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801b88:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801b8d:	29 c2                	sub    %eax,%edx
  801b8f:	89 d0                	mov    %edx,%eax
  801b91:	c1 e8 0c             	shr    $0xc,%eax
  801b94:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  801b97:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b9a:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801b9d:	76 0a                	jbe    801ba9 <smalloc+0x15c>
  801b9f:	b8 00 00 00 00       	mov    $0x0,%eax
  801ba4:	e9 a9 01 00 00       	jmp    801d52 <smalloc+0x305>
	bgin = uPag;
  801ba9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801bac:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  801baf:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801bb2:	c1 e0 0c             	shl    $0xc,%eax
  801bb5:	89 c2                	mov    %eax,%edx
  801bb7:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801bbc:	01 d0                	add    %edx,%eax
  801bbe:	a3 4c 40 90 00       	mov    %eax,0x90404c
}
	areaSize[bgin]=need;
  801bc3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bc6:	8b 55 d0             	mov    -0x30(%ebp),%edx
  801bc9:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin]=AREA_USED;
  801bd0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bd3:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801bda:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  801bde:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801be1:	05 00 00 08 00       	add    $0x80000,%eax
  801be6:	c1 e0 0c             	shl    $0xc,%eax
  801be9:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  801bec:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801bef:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  801bf3:	52                   	push   %edx
  801bf4:	50                   	push   %eax
  801bf5:	ff 75 0c             	pushl  0xc(%ebp)
  801bf8:	ff 75 08             	pushl  0x8(%ebp)
  801bfb:	e8 2f 08 00 00       	call   80242f <sys_create_shared_object>
  801c00:	83 c4 10             	add    $0x10,%esp
  801c03:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  801c06:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  801c0a:	0f 89 3f 01 00 00    	jns    801d4f <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  801c10:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c13:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c1a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  801c1d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c20:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801c27:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801c2b:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801c30:	05 00 00 00 80       	add    $0x80000000,%eax
  801c35:	c1 e8 0c             	shr    $0xc,%eax
  801c38:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  801c3b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c3e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c41:	01 d0                	add    %edx,%eax
  801c43:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  801c46:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c49:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801c4c:	73 45                	jae    801c93 <smalloc+0x246>
  801c4e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c51:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801c58:	83 f8 02             	cmp    $0x2,%eax
  801c5b:	75 36                	jne    801c93 <smalloc+0x246>
				n +=areaSize[next];
  801c5d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c60:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c67:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  801c6a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c6d:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801c74:	00 00 00 00 
				areaState[next] = AREA_NONE;
  801c78:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c7b:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801c82:	00 00 00 00 
                areaSize[bgin] = n; }
  801c86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c89:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c8c:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			    uint32 pre = NO_AREA;
  801c93:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  801c9a:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  801ca1:	eb 13                	jmp    801cb6 <smalloc+0x269>
				pre = scann;
  801ca3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ca6:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  801ca9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801cac:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801cb3:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  801cb6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801cb9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801cbc:	72 e5                	jb     801ca3 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  801cbe:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801cc2:	74 4b                	je     801d0f <smalloc+0x2c2>
  801cc4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cc7:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801cce:	83 f8 02             	cmp    $0x2,%eax
  801cd1:	75 3c                	jne    801d0f <smalloc+0x2c2>
				n+=areaSize[pre];
  801cd3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cd6:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801cdd:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  801ce0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ce3:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801cea:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801cee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cf1:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801cf8:	00 00 00 00 
				areaSize[pre] = n;
  801cfc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cff:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d02:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
				bgin = pre;
  801d09:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d0c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  801d0f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d12:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d15:	01 d0                	add    %edx,%eax
  801d17:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801d1a:	75 2c                	jne    801d48 <smalloc+0x2fb>
				areaSize[bgin]= 0;
  801d1c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d1f:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801d26:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801d2a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d2d:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801d34:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801d38:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d3b:	05 00 00 08 00       	add    $0x80000,%eax
  801d40:	c1 e0 0c             	shl    $0xc,%eax
  801d43:	a3 4c 40 90 00       	mov    %eax,0x90404c
			return NULL; }
  801d48:	b8 00 00 00 00       	mov    $0x0,%eax
  801d4d:	eb 03                	jmp    801d52 <smalloc+0x305>
	return (void*)address;
  801d4f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  801d52:	c9                   	leave  
  801d53:	c3                   	ret    

00801d54 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  801d54:	55                   	push   %ebp
  801d55:	89 e5                	mov    %esp,%ebp
  801d57:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d5a:	e8 7c f8 ff ff       	call   8015db <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801d5f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d63:	75 0a                	jne    801d6f <sget+0x1b>
  801d65:	b8 00 00 00 00       	mov    $0x0,%eax
  801d6a:	e9 08 03 00 00       	jmp    802077 <sget+0x323>
	int size = 0;
  801d6f:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d76:	8b 45 08             	mov    0x8(%ebp),%eax
  801d79:	83 ec 04             	sub    $0x4,%esp
  801d7c:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  801d7f:	52                   	push   %edx
  801d80:	ff 75 0c             	pushl  0xc(%ebp)
  801d83:	50                   	push   %eax
  801d84:	e8 d0 06 00 00       	call   802459 <sys_get_share_info>
  801d89:	83 c4 10             	add    $0x10,%esp
  801d8c:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  801d8f:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  801d93:	78 07                	js     801d9c <sget+0x48>
  801d95:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801d98:	85 c0                	test   %eax,%eax
  801d9a:	7f 0a                	jg     801da6 <sget+0x52>
  801d9c:	b8 00 00 00 00       	mov    $0x0,%eax
  801da1:	e9 d1 02 00 00       	jmp    802077 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  801da6:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801dad:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801db0:	89 c2                	mov    %eax,%edx
  801db2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801db5:	01 d0                	add    %edx,%eax
  801db7:	48                   	dec    %eax
  801db8:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801dbb:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801dbe:	ba 00 00 00 00       	mov    $0x0,%edx
  801dc3:	f7 75 d4             	divl   -0x2c(%ebp)
  801dc6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801dc9:	29 d0                	sub    %edx,%eax
  801dcb:	c1 e8 0c             	shr    $0xc,%eax
  801dce:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801dd1:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801dd6:	05 00 00 00 80       	add    $0x80000000,%eax
  801ddb:	c1 e8 0c             	shr    $0xc,%eax
  801dde:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  801de1:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801de8:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  801def:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801df6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  801dfd:	eb 64                	jmp    801e63 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  801dff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e02:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801e09:	83 f8 02             	cmp    $0x2,%eax
  801e0c:	75 48                	jne    801e56 <sget+0x102>
		if (areaSize[i]==need) {
  801e0e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e11:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e18:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801e1b:	75 08                	jne    801e25 <sget+0xd1>
			bgin =i;
  801e1d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e20:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  801e23:	eb 46                	jmp    801e6b <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  801e25:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e28:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e2f:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801e32:	76 22                	jbe    801e56 <sget+0x102>
  801e34:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e37:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e3e:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801e41:	76 13                	jbe    801e56 <sget+0x102>
			gindex = i;
  801e43:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e46:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  801e49:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e4c:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e53:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  801e56:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e59:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e60:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  801e63:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e66:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801e69:	72 94                	jb     801dff <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  801e6b:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801e6f:	75 36                	jne    801ea7 <sget+0x153>
  801e71:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801e75:	74 30                	je     801ea7 <sget+0x153>
	 bgin = gindex;
  801e77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e7a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  801e7d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e80:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e83:	01 c2                	add    %eax,%edx
  801e85:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e88:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801e8b:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  801e92:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e95:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e98:	01 d0                	add    %edx,%eax
  801e9a:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801ea1:	02 00 00 00 
  801ea5:	eb 46                	jmp    801eed <sget+0x199>
  801ea7:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801eab:	75 40                	jne    801eed <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801ead:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801eb2:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801eb7:	29 c2                	sub    %eax,%edx
  801eb9:	89 d0                	mov    %edx,%eax
  801ebb:	c1 e8 0c             	shr    $0xc,%eax
  801ebe:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  801ec1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ec4:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801ec7:	76 0a                	jbe    801ed3 <sget+0x17f>
  801ec9:	b8 00 00 00 00       	mov    $0x0,%eax
  801ece:	e9 a4 01 00 00       	jmp    802077 <sget+0x323>
		bgin = usPag;
  801ed3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801ed6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  801ed9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801edc:	c1 e0 0c             	shl    $0xc,%eax
  801edf:	89 c2                	mov    %eax,%edx
  801ee1:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ee6:	01 d0                	add    %edx,%eax
  801ee8:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
	areaSize[bgin] = need;
  801eed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef0:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801ef3:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin] = AREA_USED;
  801efa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801efd:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801f04:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  801f08:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f0b:	05 00 00 08 00       	add    $0x80000,%eax
  801f10:	c1 e0 0c             	shl    $0xc,%eax
  801f13:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  801f16:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801f19:	83 ec 08             	sub    $0x8,%esp
  801f1c:	50                   	push   %eax
  801f1d:	ff 75 d8             	pushl  -0x28(%ebp)
  801f20:	e8 52 05 00 00       	call   802477 <sys_get_shared_object>
  801f25:	83 c4 10             	add    $0x10,%esp
  801f28:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  801f2b:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  801f2f:	0f 89 3f 01 00 00    	jns    802074 <sget+0x320>
		uint32 n = areaSize[bgin];
  801f35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f38:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f3f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  801f42:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f45:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801f4c:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801f50:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801f55:	05 00 00 00 80       	add    $0x80000000,%eax
  801f5a:	c1 e8 0c             	shr    $0xc,%eax
  801f5d:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  801f60:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f63:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f66:	01 d0                	add    %edx,%eax
  801f68:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  801f6b:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f6e:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801f71:	73 45                	jae    801fb8 <sget+0x264>
  801f73:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f76:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801f7d:	83 f8 02             	cmp    $0x2,%eax
  801f80:	75 36                	jne    801fb8 <sget+0x264>
		n += areaSize[next];
  801f82:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f85:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f8c:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  801f8f:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f92:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801f99:	00 00 00 00 
			areaState[next] = AREA_NONE;
  801f9d:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801fa0:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801fa7:	00 00 00 00 
			areaSize[bgin] = n;}
  801fab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fae:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801fb1:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		uint32 pre = NO_AREA;
  801fb8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  801fbf:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  801fc6:	eb 13                	jmp    801fdb <sget+0x287>
			 pre=scann;
  801fc8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fcb:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  801fce:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fd1:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801fd8:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  801fdb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fde:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801fe1:	72 e5                	jb     801fc8 <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  801fe3:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801fe7:	74 4b                	je     802034 <sget+0x2e0>
  801fe9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fec:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801ff3:	83 f8 02             	cmp    $0x2,%eax
  801ff6:	75 3c                	jne    802034 <sget+0x2e0>
			n += areaSize[pre];
  801ff8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ffb:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802002:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  802005:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802008:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  80200f:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  802013:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802016:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80201d:	00 00 00 00 
			areaSize[pre]=n;
  802021:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802024:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802027:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			bgin = pre;}
  80202e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802031:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  802034:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802037:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80203a:	01 d0                	add    %edx,%eax
  80203c:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80203f:	75 2c                	jne    80206d <sget+0x319>
			areaSize[bgin] = 0;
  802041:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802044:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  80204b:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  80204f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802052:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802059:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  80205d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802060:	05 00 00 08 00       	add    $0x80000,%eax
  802065:	c1 e0 0c             	shl    $0xc,%eax
  802068:	a3 4c 40 90 00       	mov    %eax,0x90404c
		return NULL;
  80206d:	b8 00 00 00 00       	mov    $0x0,%eax
  802072:	eb 03                	jmp    802077 <sget+0x323>
	}
	    return (void*)address;
  802074:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  802077:	c9                   	leave  
  802078:	c3                   	ret    

00802079 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802079:	55                   	push   %ebp
  80207a:	89 e5                	mov    %esp,%ebp
  80207c:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80207f:	8b 45 08             	mov    0x8(%ebp),%eax
  802082:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  802085:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802088:	85 c0                	test   %eax,%eax
  80208a:	79 16                	jns    8020a2 <sfree+0x29>
  80208c:	a1 4c 40 90 00       	mov    0x90404c,%eax
  802091:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  802094:	73 0c                	jae    8020a2 <sfree+0x29>
  802096:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802099:	25 ff 0f 00 00       	and    $0xfff,%eax
  80209e:	85 c0                	test   %eax,%eax
  8020a0:	74 17                	je     8020b9 <sfree+0x40>
  8020a2:	83 ec 04             	sub    $0x4,%esp
  8020a5:	68 0b 3a 80 00       	push   $0x803a0b
  8020aa:	68 4e 01 00 00       	push   $0x14e
  8020af:	68 ff 39 80 00       	push   $0x8039ff
  8020b4:	e8 6f e3 ff ff       	call   800428 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  8020b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8020bc:	05 00 00 00 80       	add    $0x80000000,%eax
  8020c1:	c1 e8 0c             	shr    $0xc,%eax
  8020c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  8020c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020ca:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8020d1:	83 f8 01             	cmp    $0x1,%eax
  8020d4:	74 17                	je     8020ed <sfree+0x74>
  8020d6:	83 ec 04             	sub    $0x4,%esp
  8020d9:	68 0b 3a 80 00       	push   $0x803a0b
  8020de:	68 50 01 00 00       	push   $0x150
  8020e3:	68 ff 39 80 00       	push   $0x8039ff
  8020e8:	e8 3b e3 ff ff       	call   800428 <_panic>
	sys_delete_shared_object(0, virtual_address);
  8020ed:	83 ec 08             	sub    $0x8,%esp
  8020f0:	ff 75 08             	pushl  0x8(%ebp)
  8020f3:	6a 00                	push   $0x0
  8020f5:	e8 9a 03 00 00       	call   802494 <sys_delete_shared_object>
  8020fa:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  8020fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802100:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802107:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  80210a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80210d:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  802114:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  802118:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80211d:	05 00 00 00 80       	add    $0x80000000,%eax
  802122:	c1 e8 0c             	shr    $0xc,%eax
  802125:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  802128:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80212b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80212e:	01 d0                	add    %edx,%eax
  802130:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  802133:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802136:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802139:	73 45                	jae    802180 <sfree+0x107>
  80213b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80213e:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  802145:	83 f8 02             	cmp    $0x2,%eax
  802148:	75 36                	jne    802180 <sfree+0x107>
			n += areaSize[next];
  80214a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80214d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802154:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  802157:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80215a:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802161:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802165:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802168:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80216f:	00 00 00 00 
			areaSize[start] = n;
  802173:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802176:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802179:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  802180:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  802187:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  80218e:	eb 13                	jmp    8021a3 <sfree+0x12a>
		prev = k;
  802190:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802193:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  802196:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802199:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8021a0:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  8021a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021a6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8021a9:	72 e5                	jb     802190 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  8021ab:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  8021af:	74 4b                	je     8021fc <sfree+0x183>
  8021b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021b4:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8021bb:	83 f8 02             	cmp    $0x2,%eax
  8021be:	75 3c                	jne    8021fc <sfree+0x183>
		n += areaSize[prev];
  8021c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021c3:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8021ca:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  8021cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021d0:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8021d7:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8021db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021de:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8021e5:	00 00 00 00 
		areaSize[prev] = n;
  8021e9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021ec:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8021ef:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		start = prev;
  8021f6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  8021fc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802202:	01 d0                	add    %edx,%eax
  802204:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802207:	75 2c                	jne    802235 <sfree+0x1bc>
		areaSize[start] = 0;
  802209:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80220c:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802213:	00 00 00 00 
		areaState[start] = AREA_NONE;
  802217:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80221a:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802221:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  802225:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802228:	05 00 00 08 00       	add    $0x80000,%eax
  80222d:	c1 e0 0c             	shl    $0xc,%eax
  802230:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
}
  802235:	90                   	nop
  802236:	c9                   	leave  
  802237:	c3                   	ret    

00802238 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802238:	55                   	push   %ebp
  802239:	89 e5                	mov    %esp,%ebp
  80223b:	57                   	push   %edi
  80223c:	56                   	push   %esi
  80223d:	53                   	push   %ebx
  80223e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802241:	8b 45 08             	mov    0x8(%ebp),%eax
  802244:	8b 55 0c             	mov    0xc(%ebp),%edx
  802247:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80224a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80224d:	8b 7d 18             	mov    0x18(%ebp),%edi
  802250:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802253:	cd 30                	int    $0x30
  802255:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802258:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80225b:	83 c4 10             	add    $0x10,%esp
  80225e:	5b                   	pop    %ebx
  80225f:	5e                   	pop    %esi
  802260:	5f                   	pop    %edi
  802261:	5d                   	pop    %ebp
  802262:	c3                   	ret    

00802263 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802263:	55                   	push   %ebp
  802264:	89 e5                	mov    %esp,%ebp
  802266:	83 ec 04             	sub    $0x4,%esp
  802269:	8b 45 10             	mov    0x10(%ebp),%eax
  80226c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80226f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802272:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802276:	8b 45 08             	mov    0x8(%ebp),%eax
  802279:	6a 00                	push   $0x0
  80227b:	51                   	push   %ecx
  80227c:	52                   	push   %edx
  80227d:	ff 75 0c             	pushl  0xc(%ebp)
  802280:	50                   	push   %eax
  802281:	6a 00                	push   $0x0
  802283:	e8 b0 ff ff ff       	call   802238 <syscall>
  802288:	83 c4 18             	add    $0x18,%esp
}
  80228b:	90                   	nop
  80228c:	c9                   	leave  
  80228d:	c3                   	ret    

0080228e <sys_cgetc>:

int
sys_cgetc(void)
{
  80228e:	55                   	push   %ebp
  80228f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802291:	6a 00                	push   $0x0
  802293:	6a 00                	push   $0x0
  802295:	6a 00                	push   $0x0
  802297:	6a 00                	push   $0x0
  802299:	6a 00                	push   $0x0
  80229b:	6a 02                	push   $0x2
  80229d:	e8 96 ff ff ff       	call   802238 <syscall>
  8022a2:	83 c4 18             	add    $0x18,%esp
}
  8022a5:	c9                   	leave  
  8022a6:	c3                   	ret    

008022a7 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8022a7:	55                   	push   %ebp
  8022a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8022aa:	6a 00                	push   $0x0
  8022ac:	6a 00                	push   $0x0
  8022ae:	6a 00                	push   $0x0
  8022b0:	6a 00                	push   $0x0
  8022b2:	6a 00                	push   $0x0
  8022b4:	6a 03                	push   $0x3
  8022b6:	e8 7d ff ff ff       	call   802238 <syscall>
  8022bb:	83 c4 18             	add    $0x18,%esp
}
  8022be:	90                   	nop
  8022bf:	c9                   	leave  
  8022c0:	c3                   	ret    

008022c1 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8022c1:	55                   	push   %ebp
  8022c2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8022c4:	6a 00                	push   $0x0
  8022c6:	6a 00                	push   $0x0
  8022c8:	6a 00                	push   $0x0
  8022ca:	6a 00                	push   $0x0
  8022cc:	6a 00                	push   $0x0
  8022ce:	6a 04                	push   $0x4
  8022d0:	e8 63 ff ff ff       	call   802238 <syscall>
  8022d5:	83 c4 18             	add    $0x18,%esp
}
  8022d8:	90                   	nop
  8022d9:	c9                   	leave  
  8022da:	c3                   	ret    

008022db <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8022db:	55                   	push   %ebp
  8022dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8022de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e4:	6a 00                	push   $0x0
  8022e6:	6a 00                	push   $0x0
  8022e8:	6a 00                	push   $0x0
  8022ea:	52                   	push   %edx
  8022eb:	50                   	push   %eax
  8022ec:	6a 08                	push   $0x8
  8022ee:	e8 45 ff ff ff       	call   802238 <syscall>
  8022f3:	83 c4 18             	add    $0x18,%esp
}
  8022f6:	c9                   	leave  
  8022f7:	c3                   	ret    

008022f8 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8022f8:	55                   	push   %ebp
  8022f9:	89 e5                	mov    %esp,%ebp
  8022fb:	56                   	push   %esi
  8022fc:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8022fd:	8b 75 18             	mov    0x18(%ebp),%esi
  802300:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802303:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802306:	8b 55 0c             	mov    0xc(%ebp),%edx
  802309:	8b 45 08             	mov    0x8(%ebp),%eax
  80230c:	56                   	push   %esi
  80230d:	53                   	push   %ebx
  80230e:	51                   	push   %ecx
  80230f:	52                   	push   %edx
  802310:	50                   	push   %eax
  802311:	6a 09                	push   $0x9
  802313:	e8 20 ff ff ff       	call   802238 <syscall>
  802318:	83 c4 18             	add    $0x18,%esp
}
  80231b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80231e:	5b                   	pop    %ebx
  80231f:	5e                   	pop    %esi
  802320:	5d                   	pop    %ebp
  802321:	c3                   	ret    

00802322 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802322:	55                   	push   %ebp
  802323:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802325:	6a 00                	push   $0x0
  802327:	6a 00                	push   $0x0
  802329:	6a 00                	push   $0x0
  80232b:	6a 00                	push   $0x0
  80232d:	ff 75 08             	pushl  0x8(%ebp)
  802330:	6a 0a                	push   $0xa
  802332:	e8 01 ff ff ff       	call   802238 <syscall>
  802337:	83 c4 18             	add    $0x18,%esp
}
  80233a:	c9                   	leave  
  80233b:	c3                   	ret    

0080233c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80233c:	55                   	push   %ebp
  80233d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80233f:	6a 00                	push   $0x0
  802341:	6a 00                	push   $0x0
  802343:	6a 00                	push   $0x0
  802345:	ff 75 0c             	pushl  0xc(%ebp)
  802348:	ff 75 08             	pushl  0x8(%ebp)
  80234b:	6a 0b                	push   $0xb
  80234d:	e8 e6 fe ff ff       	call   802238 <syscall>
  802352:	83 c4 18             	add    $0x18,%esp
}
  802355:	c9                   	leave  
  802356:	c3                   	ret    

00802357 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802357:	55                   	push   %ebp
  802358:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80235a:	6a 00                	push   $0x0
  80235c:	6a 00                	push   $0x0
  80235e:	6a 00                	push   $0x0
  802360:	6a 00                	push   $0x0
  802362:	6a 00                	push   $0x0
  802364:	6a 0c                	push   $0xc
  802366:	e8 cd fe ff ff       	call   802238 <syscall>
  80236b:	83 c4 18             	add    $0x18,%esp
}
  80236e:	c9                   	leave  
  80236f:	c3                   	ret    

00802370 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802370:	55                   	push   %ebp
  802371:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802373:	6a 00                	push   $0x0
  802375:	6a 00                	push   $0x0
  802377:	6a 00                	push   $0x0
  802379:	6a 00                	push   $0x0
  80237b:	6a 00                	push   $0x0
  80237d:	6a 0d                	push   $0xd
  80237f:	e8 b4 fe ff ff       	call   802238 <syscall>
  802384:	83 c4 18             	add    $0x18,%esp
}
  802387:	c9                   	leave  
  802388:	c3                   	ret    

00802389 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802389:	55                   	push   %ebp
  80238a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80238c:	6a 00                	push   $0x0
  80238e:	6a 00                	push   $0x0
  802390:	6a 00                	push   $0x0
  802392:	6a 00                	push   $0x0
  802394:	6a 00                	push   $0x0
  802396:	6a 0e                	push   $0xe
  802398:	e8 9b fe ff ff       	call   802238 <syscall>
  80239d:	83 c4 18             	add    $0x18,%esp
}
  8023a0:	c9                   	leave  
  8023a1:	c3                   	ret    

008023a2 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8023a2:	55                   	push   %ebp
  8023a3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8023a5:	6a 00                	push   $0x0
  8023a7:	6a 00                	push   $0x0
  8023a9:	6a 00                	push   $0x0
  8023ab:	6a 00                	push   $0x0
  8023ad:	6a 00                	push   $0x0
  8023af:	6a 0f                	push   $0xf
  8023b1:	e8 82 fe ff ff       	call   802238 <syscall>
  8023b6:	83 c4 18             	add    $0x18,%esp
}
  8023b9:	c9                   	leave  
  8023ba:	c3                   	ret    

008023bb <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8023bb:	55                   	push   %ebp
  8023bc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8023be:	6a 00                	push   $0x0
  8023c0:	6a 00                	push   $0x0
  8023c2:	6a 00                	push   $0x0
  8023c4:	6a 00                	push   $0x0
  8023c6:	ff 75 08             	pushl  0x8(%ebp)
  8023c9:	6a 10                	push   $0x10
  8023cb:	e8 68 fe ff ff       	call   802238 <syscall>
  8023d0:	83 c4 18             	add    $0x18,%esp
}
  8023d3:	c9                   	leave  
  8023d4:	c3                   	ret    

008023d5 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8023d5:	55                   	push   %ebp
  8023d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8023d8:	6a 00                	push   $0x0
  8023da:	6a 00                	push   $0x0
  8023dc:	6a 00                	push   $0x0
  8023de:	6a 00                	push   $0x0
  8023e0:	6a 00                	push   $0x0
  8023e2:	6a 11                	push   $0x11
  8023e4:	e8 4f fe ff ff       	call   802238 <syscall>
  8023e9:	83 c4 18             	add    $0x18,%esp
}
  8023ec:	90                   	nop
  8023ed:	c9                   	leave  
  8023ee:	c3                   	ret    

008023ef <sys_cputc>:

void
sys_cputc(const char c)
{
  8023ef:	55                   	push   %ebp
  8023f0:	89 e5                	mov    %esp,%ebp
  8023f2:	83 ec 04             	sub    $0x4,%esp
  8023f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8023fb:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8023ff:	6a 00                	push   $0x0
  802401:	6a 00                	push   $0x0
  802403:	6a 00                	push   $0x0
  802405:	6a 00                	push   $0x0
  802407:	50                   	push   %eax
  802408:	6a 01                	push   $0x1
  80240a:	e8 29 fe ff ff       	call   802238 <syscall>
  80240f:	83 c4 18             	add    $0x18,%esp
}
  802412:	90                   	nop
  802413:	c9                   	leave  
  802414:	c3                   	ret    

00802415 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802415:	55                   	push   %ebp
  802416:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802418:	6a 00                	push   $0x0
  80241a:	6a 00                	push   $0x0
  80241c:	6a 00                	push   $0x0
  80241e:	6a 00                	push   $0x0
  802420:	6a 00                	push   $0x0
  802422:	6a 14                	push   $0x14
  802424:	e8 0f fe ff ff       	call   802238 <syscall>
  802429:	83 c4 18             	add    $0x18,%esp
}
  80242c:	90                   	nop
  80242d:	c9                   	leave  
  80242e:	c3                   	ret    

0080242f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80242f:	55                   	push   %ebp
  802430:	89 e5                	mov    %esp,%ebp
  802432:	83 ec 04             	sub    $0x4,%esp
  802435:	8b 45 10             	mov    0x10(%ebp),%eax
  802438:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80243b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80243e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802442:	8b 45 08             	mov    0x8(%ebp),%eax
  802445:	6a 00                	push   $0x0
  802447:	51                   	push   %ecx
  802448:	52                   	push   %edx
  802449:	ff 75 0c             	pushl  0xc(%ebp)
  80244c:	50                   	push   %eax
  80244d:	6a 15                	push   $0x15
  80244f:	e8 e4 fd ff ff       	call   802238 <syscall>
  802454:	83 c4 18             	add    $0x18,%esp
}
  802457:	c9                   	leave  
  802458:	c3                   	ret    

00802459 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802459:	55                   	push   %ebp
  80245a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80245c:	8b 55 10             	mov    0x10(%ebp),%edx
  80245f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802462:	6a 00                	push   $0x0
  802464:	6a 00                	push   $0x0
  802466:	52                   	push   %edx
  802467:	50                   	push   %eax
  802468:	ff 75 08             	pushl  0x8(%ebp)
  80246b:	6a 16                	push   $0x16
  80246d:	e8 c6 fd ff ff       	call   802238 <syscall>
  802472:	83 c4 18             	add    $0x18,%esp
}
  802475:	c9                   	leave  
  802476:	c3                   	ret    

00802477 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802477:	55                   	push   %ebp
  802478:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80247a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80247d:	8b 45 08             	mov    0x8(%ebp),%eax
  802480:	6a 00                	push   $0x0
  802482:	6a 00                	push   $0x0
  802484:	6a 00                	push   $0x0
  802486:	52                   	push   %edx
  802487:	50                   	push   %eax
  802488:	6a 17                	push   $0x17
  80248a:	e8 a9 fd ff ff       	call   802238 <syscall>
  80248f:	83 c4 18             	add    $0x18,%esp
}
  802492:	c9                   	leave  
  802493:	c3                   	ret    

00802494 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802494:	55                   	push   %ebp
  802495:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802497:	8b 55 0c             	mov    0xc(%ebp),%edx
  80249a:	8b 45 08             	mov    0x8(%ebp),%eax
  80249d:	6a 00                	push   $0x0
  80249f:	6a 00                	push   $0x0
  8024a1:	6a 00                	push   $0x0
  8024a3:	52                   	push   %edx
  8024a4:	50                   	push   %eax
  8024a5:	6a 18                	push   $0x18
  8024a7:	e8 8c fd ff ff       	call   802238 <syscall>
  8024ac:	83 c4 18             	add    $0x18,%esp
}
  8024af:	c9                   	leave  
  8024b0:	c3                   	ret    

008024b1 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8024b1:	55                   	push   %ebp
  8024b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8024b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b7:	6a 00                	push   $0x0
  8024b9:	ff 75 14             	pushl  0x14(%ebp)
  8024bc:	ff 75 10             	pushl  0x10(%ebp)
  8024bf:	ff 75 0c             	pushl  0xc(%ebp)
  8024c2:	50                   	push   %eax
  8024c3:	6a 19                	push   $0x19
  8024c5:	e8 6e fd ff ff       	call   802238 <syscall>
  8024ca:	83 c4 18             	add    $0x18,%esp
}
  8024cd:	c9                   	leave  
  8024ce:	c3                   	ret    

008024cf <sys_run_env>:

void sys_run_env(int32 envId)
{
  8024cf:	55                   	push   %ebp
  8024d0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8024d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8024d5:	6a 00                	push   $0x0
  8024d7:	6a 00                	push   $0x0
  8024d9:	6a 00                	push   $0x0
  8024db:	6a 00                	push   $0x0
  8024dd:	50                   	push   %eax
  8024de:	6a 1a                	push   $0x1a
  8024e0:	e8 53 fd ff ff       	call   802238 <syscall>
  8024e5:	83 c4 18             	add    $0x18,%esp
}
  8024e8:	90                   	nop
  8024e9:	c9                   	leave  
  8024ea:	c3                   	ret    

008024eb <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8024eb:	55                   	push   %ebp
  8024ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8024ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8024f1:	6a 00                	push   $0x0
  8024f3:	6a 00                	push   $0x0
  8024f5:	6a 00                	push   $0x0
  8024f7:	6a 00                	push   $0x0
  8024f9:	50                   	push   %eax
  8024fa:	6a 1b                	push   $0x1b
  8024fc:	e8 37 fd ff ff       	call   802238 <syscall>
  802501:	83 c4 18             	add    $0x18,%esp
}
  802504:	c9                   	leave  
  802505:	c3                   	ret    

00802506 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802506:	55                   	push   %ebp
  802507:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802509:	6a 00                	push   $0x0
  80250b:	6a 00                	push   $0x0
  80250d:	6a 00                	push   $0x0
  80250f:	6a 00                	push   $0x0
  802511:	6a 00                	push   $0x0
  802513:	6a 05                	push   $0x5
  802515:	e8 1e fd ff ff       	call   802238 <syscall>
  80251a:	83 c4 18             	add    $0x18,%esp
}
  80251d:	c9                   	leave  
  80251e:	c3                   	ret    

0080251f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80251f:	55                   	push   %ebp
  802520:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802522:	6a 00                	push   $0x0
  802524:	6a 00                	push   $0x0
  802526:	6a 00                	push   $0x0
  802528:	6a 00                	push   $0x0
  80252a:	6a 00                	push   $0x0
  80252c:	6a 06                	push   $0x6
  80252e:	e8 05 fd ff ff       	call   802238 <syscall>
  802533:	83 c4 18             	add    $0x18,%esp
}
  802536:	c9                   	leave  
  802537:	c3                   	ret    

00802538 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802538:	55                   	push   %ebp
  802539:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80253b:	6a 00                	push   $0x0
  80253d:	6a 00                	push   $0x0
  80253f:	6a 00                	push   $0x0
  802541:	6a 00                	push   $0x0
  802543:	6a 00                	push   $0x0
  802545:	6a 07                	push   $0x7
  802547:	e8 ec fc ff ff       	call   802238 <syscall>
  80254c:	83 c4 18             	add    $0x18,%esp
}
  80254f:	c9                   	leave  
  802550:	c3                   	ret    

00802551 <sys_exit_env>:


void sys_exit_env(void)
{
  802551:	55                   	push   %ebp
  802552:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802554:	6a 00                	push   $0x0
  802556:	6a 00                	push   $0x0
  802558:	6a 00                	push   $0x0
  80255a:	6a 00                	push   $0x0
  80255c:	6a 00                	push   $0x0
  80255e:	6a 1c                	push   $0x1c
  802560:	e8 d3 fc ff ff       	call   802238 <syscall>
  802565:	83 c4 18             	add    $0x18,%esp
}
  802568:	90                   	nop
  802569:	c9                   	leave  
  80256a:	c3                   	ret    

0080256b <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80256b:	55                   	push   %ebp
  80256c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80256e:	6a 00                	push   $0x0
  802570:	6a 00                	push   $0x0
  802572:	ff 75 10             	pushl  0x10(%ebp)
  802575:	ff 75 0c             	pushl  0xc(%ebp)
  802578:	ff 75 08             	pushl  0x8(%ebp)
  80257b:	6a 13                	push   $0x13
  80257d:	e8 b6 fc ff ff       	call   802238 <syscall>
  802582:	83 c4 18             	add    $0x18,%esp
	return ;
  802585:	90                   	nop
}
  802586:	c9                   	leave  
  802587:	c3                   	ret    

00802588 <sys_rcr2>:
uint32 sys_rcr2()
{
  802588:	55                   	push   %ebp
  802589:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80258b:	6a 00                	push   $0x0
  80258d:	6a 00                	push   $0x0
  80258f:	6a 00                	push   $0x0
  802591:	6a 00                	push   $0x0
  802593:	6a 00                	push   $0x0
  802595:	6a 1e                	push   $0x1e
  802597:	e8 9c fc ff ff       	call   802238 <syscall>
  80259c:	83 c4 18             	add    $0x18,%esp
}
  80259f:	c9                   	leave  
  8025a0:	c3                   	ret    

008025a1 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8025a1:	55                   	push   %ebp
  8025a2:	89 e5                	mov    %esp,%ebp
  8025a4:	83 ec 04             	sub    $0x4,%esp
  8025a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8025aa:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8025ad:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8025b1:	6a 00                	push   $0x0
  8025b3:	6a 00                	push   $0x0
  8025b5:	6a 00                	push   $0x0
  8025b7:	6a 00                	push   $0x0
  8025b9:	50                   	push   %eax
  8025ba:	6a 1f                	push   $0x1f
  8025bc:	e8 77 fc ff ff       	call   802238 <syscall>
  8025c1:	83 c4 18             	add    $0x18,%esp
	return ;
  8025c4:	90                   	nop
}
  8025c5:	c9                   	leave  
  8025c6:	c3                   	ret    

008025c7 <rsttst>:
void rsttst()
{
  8025c7:	55                   	push   %ebp
  8025c8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8025ca:	6a 00                	push   $0x0
  8025cc:	6a 00                	push   $0x0
  8025ce:	6a 00                	push   $0x0
  8025d0:	6a 00                	push   $0x0
  8025d2:	6a 00                	push   $0x0
  8025d4:	6a 21                	push   $0x21
  8025d6:	e8 5d fc ff ff       	call   802238 <syscall>
  8025db:	83 c4 18             	add    $0x18,%esp
	return ;
  8025de:	90                   	nop
}
  8025df:	c9                   	leave  
  8025e0:	c3                   	ret    

008025e1 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8025e1:	55                   	push   %ebp
  8025e2:	89 e5                	mov    %esp,%ebp
  8025e4:	83 ec 04             	sub    $0x4,%esp
  8025e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8025ea:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8025ed:	8b 55 18             	mov    0x18(%ebp),%edx
  8025f0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025f4:	52                   	push   %edx
  8025f5:	50                   	push   %eax
  8025f6:	ff 75 10             	pushl  0x10(%ebp)
  8025f9:	ff 75 0c             	pushl  0xc(%ebp)
  8025fc:	ff 75 08             	pushl  0x8(%ebp)
  8025ff:	6a 20                	push   $0x20
  802601:	e8 32 fc ff ff       	call   802238 <syscall>
  802606:	83 c4 18             	add    $0x18,%esp
	return ;
  802609:	90                   	nop
}
  80260a:	c9                   	leave  
  80260b:	c3                   	ret    

0080260c <chktst>:
void chktst(uint32 n)
{
  80260c:	55                   	push   %ebp
  80260d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80260f:	6a 00                	push   $0x0
  802611:	6a 00                	push   $0x0
  802613:	6a 00                	push   $0x0
  802615:	6a 00                	push   $0x0
  802617:	ff 75 08             	pushl  0x8(%ebp)
  80261a:	6a 22                	push   $0x22
  80261c:	e8 17 fc ff ff       	call   802238 <syscall>
  802621:	83 c4 18             	add    $0x18,%esp
	return ;
  802624:	90                   	nop
}
  802625:	c9                   	leave  
  802626:	c3                   	ret    

00802627 <inctst>:

void inctst()
{
  802627:	55                   	push   %ebp
  802628:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80262a:	6a 00                	push   $0x0
  80262c:	6a 00                	push   $0x0
  80262e:	6a 00                	push   $0x0
  802630:	6a 00                	push   $0x0
  802632:	6a 00                	push   $0x0
  802634:	6a 23                	push   $0x23
  802636:	e8 fd fb ff ff       	call   802238 <syscall>
  80263b:	83 c4 18             	add    $0x18,%esp
	return ;
  80263e:	90                   	nop
}
  80263f:	c9                   	leave  
  802640:	c3                   	ret    

00802641 <gettst>:
uint32 gettst()
{
  802641:	55                   	push   %ebp
  802642:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802644:	6a 00                	push   $0x0
  802646:	6a 00                	push   $0x0
  802648:	6a 00                	push   $0x0
  80264a:	6a 00                	push   $0x0
  80264c:	6a 00                	push   $0x0
  80264e:	6a 24                	push   $0x24
  802650:	e8 e3 fb ff ff       	call   802238 <syscall>
  802655:	83 c4 18             	add    $0x18,%esp
}
  802658:	c9                   	leave  
  802659:	c3                   	ret    

0080265a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80265a:	55                   	push   %ebp
  80265b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80265d:	6a 00                	push   $0x0
  80265f:	6a 00                	push   $0x0
  802661:	6a 00                	push   $0x0
  802663:	6a 00                	push   $0x0
  802665:	6a 00                	push   $0x0
  802667:	6a 25                	push   $0x25
  802669:	e8 ca fb ff ff       	call   802238 <syscall>
  80266e:	83 c4 18             	add    $0x18,%esp
  802671:	a3 48 40 90 00       	mov    %eax,0x904048
	return uheapPlaceStrategy ;
  802676:	a1 48 40 90 00       	mov    0x904048,%eax
}
  80267b:	c9                   	leave  
  80267c:	c3                   	ret    

0080267d <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80267d:	55                   	push   %ebp
  80267e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802680:	8b 45 08             	mov    0x8(%ebp),%eax
  802683:	a3 48 40 90 00       	mov    %eax,0x904048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802688:	6a 00                	push   $0x0
  80268a:	6a 00                	push   $0x0
  80268c:	6a 00                	push   $0x0
  80268e:	6a 00                	push   $0x0
  802690:	ff 75 08             	pushl  0x8(%ebp)
  802693:	6a 26                	push   $0x26
  802695:	e8 9e fb ff ff       	call   802238 <syscall>
  80269a:	83 c4 18             	add    $0x18,%esp
	return ;
  80269d:	90                   	nop
}
  80269e:	c9                   	leave  
  80269f:	c3                   	ret    

008026a0 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8026a0:	55                   	push   %ebp
  8026a1:	89 e5                	mov    %esp,%ebp
  8026a3:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8026a4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8026a7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8026aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b0:	6a 00                	push   $0x0
  8026b2:	53                   	push   %ebx
  8026b3:	51                   	push   %ecx
  8026b4:	52                   	push   %edx
  8026b5:	50                   	push   %eax
  8026b6:	6a 27                	push   $0x27
  8026b8:	e8 7b fb ff ff       	call   802238 <syscall>
  8026bd:	83 c4 18             	add    $0x18,%esp
}
  8026c0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8026c3:	c9                   	leave  
  8026c4:	c3                   	ret    

008026c5 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8026c5:	55                   	push   %ebp
  8026c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8026c8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 00                	push   $0x0
  8026d2:	6a 00                	push   $0x0
  8026d4:	52                   	push   %edx
  8026d5:	50                   	push   %eax
  8026d6:	6a 28                	push   $0x28
  8026d8:	e8 5b fb ff ff       	call   802238 <syscall>
  8026dd:	83 c4 18             	add    $0x18,%esp
}
  8026e0:	c9                   	leave  
  8026e1:	c3                   	ret    

008026e2 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8026e2:	55                   	push   %ebp
  8026e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8026e5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8026e8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ee:	6a 00                	push   $0x0
  8026f0:	51                   	push   %ecx
  8026f1:	ff 75 10             	pushl  0x10(%ebp)
  8026f4:	52                   	push   %edx
  8026f5:	50                   	push   %eax
  8026f6:	6a 29                	push   $0x29
  8026f8:	e8 3b fb ff ff       	call   802238 <syscall>
  8026fd:	83 c4 18             	add    $0x18,%esp
}
  802700:	c9                   	leave  
  802701:	c3                   	ret    

00802702 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802702:	55                   	push   %ebp
  802703:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802705:	6a 00                	push   $0x0
  802707:	6a 00                	push   $0x0
  802709:	ff 75 10             	pushl  0x10(%ebp)
  80270c:	ff 75 0c             	pushl  0xc(%ebp)
  80270f:	ff 75 08             	pushl  0x8(%ebp)
  802712:	6a 12                	push   $0x12
  802714:	e8 1f fb ff ff       	call   802238 <syscall>
  802719:	83 c4 18             	add    $0x18,%esp
	return ;
  80271c:	90                   	nop
}
  80271d:	c9                   	leave  
  80271e:	c3                   	ret    

0080271f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80271f:	55                   	push   %ebp
  802720:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802722:	8b 55 0c             	mov    0xc(%ebp),%edx
  802725:	8b 45 08             	mov    0x8(%ebp),%eax
  802728:	6a 00                	push   $0x0
  80272a:	6a 00                	push   $0x0
  80272c:	6a 00                	push   $0x0
  80272e:	52                   	push   %edx
  80272f:	50                   	push   %eax
  802730:	6a 2a                	push   $0x2a
  802732:	e8 01 fb ff ff       	call   802238 <syscall>
  802737:	83 c4 18             	add    $0x18,%esp
	return;
  80273a:	90                   	nop
}
  80273b:	c9                   	leave  
  80273c:	c3                   	ret    

0080273d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80273d:	55                   	push   %ebp
  80273e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802740:	6a 00                	push   $0x0
  802742:	6a 00                	push   $0x0
  802744:	6a 00                	push   $0x0
  802746:	6a 00                	push   $0x0
  802748:	6a 00                	push   $0x0
  80274a:	6a 2b                	push   $0x2b
  80274c:	e8 e7 fa ff ff       	call   802238 <syscall>
  802751:	83 c4 18             	add    $0x18,%esp
}
  802754:	c9                   	leave  
  802755:	c3                   	ret    

00802756 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802756:	55                   	push   %ebp
  802757:	89 e5                	mov    %esp,%ebp
  802759:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80275c:	83 ec 04             	sub    $0x4,%esp
  80275f:	68 23 3a 80 00       	push   $0x803a23
  802764:	68 0a 01 00 00       	push   $0x10a
  802769:	68 33 3a 80 00       	push   $0x803a33
  80276e:	e8 b5 dc ff ff       	call   800428 <_panic>

00802773 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802773:	55                   	push   %ebp
  802774:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802776:	6a 00                	push   $0x0
  802778:	6a 00                	push   $0x0
  80277a:	6a 00                	push   $0x0
  80277c:	ff 75 0c             	pushl  0xc(%ebp)
  80277f:	ff 75 08             	pushl  0x8(%ebp)
  802782:	6a 33                	push   $0x33
  802784:	e8 af fa ff ff       	call   802238 <syscall>
  802789:	83 c4 18             	add    $0x18,%esp
	return;
  80278c:	90                   	nop
}
  80278d:	c9                   	leave  
  80278e:	c3                   	ret    

0080278f <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80278f:	55                   	push   %ebp
  802790:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802792:	6a 00                	push   $0x0
  802794:	6a 00                	push   $0x0
  802796:	6a 00                	push   $0x0
  802798:	ff 75 0c             	pushl  0xc(%ebp)
  80279b:	ff 75 08             	pushl  0x8(%ebp)
  80279e:	6a 34                	push   $0x34
  8027a0:	e8 93 fa ff ff       	call   802238 <syscall>
  8027a5:	83 c4 18             	add    $0x18,%esp
	return ;
  8027a8:	90                   	nop
}
  8027a9:	c9                   	leave  
  8027aa:	c3                   	ret    

008027ab <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8027ab:	55                   	push   %ebp
  8027ac:	89 e5                	mov    %esp,%ebp
  8027ae:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8027b1:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8027b8:	eb 36                	jmp    8027f0 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8027ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027bd:	c1 e0 04             	shl    $0x4,%eax
  8027c0:	05 60 40 90 00       	add    $0x904060,%eax
  8027c5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8027cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027ce:	c1 e0 04             	shl    $0x4,%eax
  8027d1:	05 64 40 90 00       	add    $0x904064,%eax
  8027d6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8027dc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027df:	c1 e0 04             	shl    $0x4,%eax
  8027e2:	05 6c 40 90 00       	add    $0x90406c,%eax
  8027e7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8027ed:	ff 45 fc             	incl   -0x4(%ebp)
  8027f0:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8027f4:	7e c4                	jle    8027ba <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8027f6:	90                   	nop
  8027f7:	c9                   	leave  
  8027f8:	c3                   	ret    

008027f9 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8027f9:	55                   	push   %ebp
  8027fa:	89 e5                	mov    %esp,%ebp
  8027fc:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027ff:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802806:	eb 24                	jmp    80282c <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802808:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80280b:	c1 e0 04             	shl    $0x4,%eax
  80280e:	05 6c 40 90 00       	add    $0x90406c,%eax
  802813:	8b 00                	mov    (%eax),%eax
  802815:	83 ec 04             	sub    $0x4,%esp
  802818:	50                   	push   %eax
  802819:	ff 75 f4             	pushl  -0xc(%ebp)
  80281c:	68 44 3a 80 00       	push   $0x803a44
  802821:	e8 d0 de ff ff       	call   8006f6 <cprintf>
  802826:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802829:	ff 45 f4             	incl   -0xc(%ebp)
  80282c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802830:	7e d6                	jle    802808 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802832:	90                   	nop
  802833:	c9                   	leave  
  802834:	c3                   	ret    

00802835 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  802835:	55                   	push   %ebp
  802836:	89 e5                	mov    %esp,%ebp
  802838:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  80283b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80283f:	75 07                	jne    802848 <get_block_size+0x13>
  802841:	b8 00 00 00 00       	mov    $0x0,%eax
  802846:	eb 1c                	jmp    802864 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802848:	8b 45 08             	mov    0x8(%ebp),%eax
  80284b:	83 e8 0a             	sub    $0xa,%eax
  80284e:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802851:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802854:	8a 00                	mov    (%eax),%al
  802856:	0f b6 c0             	movzbl %al,%eax
  802859:	ba 01 00 00 00       	mov    $0x1,%edx
  80285e:	88 c1                	mov    %al,%cl
  802860:	d3 e2                	shl    %cl,%edx
  802862:	89 d0                	mov    %edx,%eax
}
  802864:	c9                   	leave  
  802865:	c3                   	ret    

00802866 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802866:	55                   	push   %ebp
  802867:	89 e5                	mov    %esp,%ebp
  802869:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  80286c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802870:	74 09                	je     80287b <alloc_block+0x15>
  802872:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802879:	76 0a                	jbe    802885 <alloc_block+0x1f>
  80287b:	b8 00 00 00 00       	mov    $0x0,%eax
  802880:	e9 45 03 00 00       	jmp    802bca <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802885:	8b 45 08             	mov    0x8(%ebp),%eax
  802888:	83 c0 0a             	add    $0xa,%eax
  80288b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  80288e:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802892:	eb 1b                	jmp    8028af <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802894:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802898:	ba 01 00 00 00       	mov    $0x1,%edx
  80289d:	88 c1                	mov    %al,%cl
  80289f:	d3 e2                	shl    %cl,%edx
  8028a1:	89 d0                	mov    %edx,%eax
  8028a3:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8028a6:	73 0f                	jae    8028b7 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  8028a8:	8a 45 f7             	mov    -0x9(%ebp),%al
  8028ab:	40                   	inc    %eax
  8028ac:	88 45 f7             	mov    %al,-0x9(%ebp)
  8028af:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8028b3:	76 df                	jbe    802894 <alloc_block+0x2e>
  8028b5:	eb 01                	jmp    8028b8 <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  8028b7:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  8028b8:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8028bc:	76 0a                	jbe    8028c8 <alloc_block+0x62>
  8028be:	b8 00 00 00 00       	mov    $0x0,%eax
  8028c3:	e9 02 03 00 00       	jmp    802bca <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8028c8:	8a 45 f7             	mov    -0x9(%ebp),%al
  8028cb:	88 45 f6             	mov    %al,-0xa(%ebp)
  8028ce:	eb 19                	jmp    8028e9 <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8028d0:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8028d4:	c1 e0 04             	shl    $0x4,%eax
  8028d7:	05 60 40 90 00       	add    $0x904060,%eax
  8028dc:	8b 00                	mov    (%eax),%eax
  8028de:	85 c0                	test   %eax,%eax
  8028e0:	75 0f                	jne    8028f1 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8028e2:	8a 45 f6             	mov    -0xa(%ebp),%al
  8028e5:	40                   	inc    %eax
  8028e6:	88 45 f6             	mov    %al,-0xa(%ebp)
  8028e9:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8028ed:	76 e1                	jbe    8028d0 <alloc_block+0x6a>
  8028ef:	eb 01                	jmp    8028f2 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8028f1:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  8028f2:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8028f6:	0f 86 0b 01 00 00    	jbe    802a07 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  8028fc:	e8 19 ed ff ff       	call   80161a <create_buddy_space>
  802901:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  802904:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802908:	75 0a                	jne    802914 <alloc_block+0xae>
  80290a:	b8 00 00 00 00       	mov    $0x0,%eax
  80290f:	e9 b6 02 00 00       	jmp    802bca <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  802914:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802917:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  80291a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80291d:	05 00 08 00 00       	add    $0x800,%eax
  802922:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  802925:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802928:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  80292b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80292e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  802932:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802935:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  802938:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80293b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  80293f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802943:	75 14                	jne    802959 <alloc_block+0xf3>
  802945:	83 ec 04             	sub    $0x4,%esp
  802948:	68 54 3a 80 00       	push   $0x803a54
  80294d:	6a 55                	push   $0x55
  80294f:	68 77 3a 80 00       	push   $0x803a77
  802954:	e8 cf da ff ff       	call   800428 <_panic>
  802959:	8b 15 10 41 90 00    	mov    0x904110,%edx
  80295f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802962:	89 50 02             	mov    %edx,0x2(%eax)
  802965:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802968:	8b 40 02             	mov    0x2(%eax),%eax
  80296b:	85 c0                	test   %eax,%eax
  80296d:	74 0d                	je     80297c <alloc_block+0x116>
  80296f:	a1 10 41 90 00       	mov    0x904110,%eax
  802974:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802977:	89 50 06             	mov    %edx,0x6(%eax)
  80297a:	eb 08                	jmp    802984 <alloc_block+0x11e>
  80297c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80297f:	a3 14 41 90 00       	mov    %eax,0x904114
  802984:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802987:	a3 10 41 90 00       	mov    %eax,0x904110
  80298c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80298f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802996:	a1 1c 41 90 00       	mov    0x90411c,%eax
  80299b:	40                   	inc    %eax
  80299c:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  8029a1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8029a5:	75 14                	jne    8029bb <alloc_block+0x155>
  8029a7:	83 ec 04             	sub    $0x4,%esp
  8029aa:	68 54 3a 80 00       	push   $0x803a54
  8029af:	6a 56                	push   $0x56
  8029b1:	68 77 3a 80 00       	push   $0x803a77
  8029b6:	e8 6d da ff ff       	call   800428 <_panic>
  8029bb:	8b 15 10 41 90 00    	mov    0x904110,%edx
  8029c1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029c4:	89 50 02             	mov    %edx,0x2(%eax)
  8029c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029ca:	8b 40 02             	mov    0x2(%eax),%eax
  8029cd:	85 c0                	test   %eax,%eax
  8029cf:	74 0d                	je     8029de <alloc_block+0x178>
  8029d1:	a1 10 41 90 00       	mov    0x904110,%eax
  8029d6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8029d9:	89 50 06             	mov    %edx,0x6(%eax)
  8029dc:	eb 08                	jmp    8029e6 <alloc_block+0x180>
  8029de:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029e1:	a3 14 41 90 00       	mov    %eax,0x904114
  8029e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029e9:	a3 10 41 90 00       	mov    %eax,0x904110
  8029ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029f1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029f8:	a1 1c 41 90 00       	mov    0x90411c,%eax
  8029fd:	40                   	inc    %eax
  8029fe:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  802a03:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  802a07:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a0b:	c1 e0 04             	shl    $0x4,%eax
  802a0e:	05 60 40 90 00       	add    $0x904060,%eax
  802a13:	8b 00                	mov    (%eax),%eax
  802a15:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  802a18:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a1c:	75 14                	jne    802a32 <alloc_block+0x1cc>
  802a1e:	83 ec 04             	sub    $0x4,%esp
  802a21:	68 8f 3a 80 00       	push   $0x803a8f
  802a26:	6a 5a                	push   $0x5a
  802a28:	68 77 3a 80 00       	push   $0x803a77
  802a2d:	e8 f6 d9 ff ff       	call   800428 <_panic>
  802a32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a35:	8b 40 02             	mov    0x2(%eax),%eax
  802a38:	85 c0                	test   %eax,%eax
  802a3a:	74 11                	je     802a4d <alloc_block+0x1e7>
  802a3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3f:	8b 40 02             	mov    0x2(%eax),%eax
  802a42:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a45:	8b 52 06             	mov    0x6(%edx),%edx
  802a48:	89 50 06             	mov    %edx,0x6(%eax)
  802a4b:	eb 15                	jmp    802a62 <alloc_block+0x1fc>
  802a4d:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802a51:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a54:	8b 40 06             	mov    0x6(%eax),%eax
  802a57:	c1 e2 04             	shl    $0x4,%edx
  802a5a:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802a60:	89 02                	mov    %eax,(%edx)
  802a62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a65:	8b 40 06             	mov    0x6(%eax),%eax
  802a68:	85 c0                	test   %eax,%eax
  802a6a:	74 11                	je     802a7d <alloc_block+0x217>
  802a6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a6f:	8b 40 06             	mov    0x6(%eax),%eax
  802a72:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a75:	8b 52 02             	mov    0x2(%edx),%edx
  802a78:	89 50 02             	mov    %edx,0x2(%eax)
  802a7b:	eb 15                	jmp    802a92 <alloc_block+0x22c>
  802a7d:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802a81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a84:	8b 40 02             	mov    0x2(%eax),%eax
  802a87:	c1 e2 04             	shl    $0x4,%edx
  802a8a:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802a90:	89 02                	mov    %eax,(%edx)
  802a92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a95:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a9f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802aa6:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802aaa:	89 c2                	mov    %eax,%edx
  802aac:	c1 e2 04             	shl    $0x4,%edx
  802aaf:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802ab5:	8b 12                	mov    (%edx),%edx
  802ab7:	4a                   	dec    %edx
  802ab8:	c1 e0 04             	shl    $0x4,%eax
  802abb:	05 6c 40 90 00       	add    $0x90406c,%eax
  802ac0:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  802ac2:	e9 e2 00 00 00       	jmp    802ba9 <alloc_block+0x343>
		foundLevel--;
  802ac7:	8a 45 f6             	mov    -0xa(%ebp),%al
  802aca:	48                   	dec    %eax
  802acb:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  802ace:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad1:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  802ad4:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802ad8:	ba 01 00 00 00       	mov    $0x1,%edx
  802add:	88 c1                	mov    %al,%cl
  802adf:	d3 e2                	shl    %cl,%edx
  802ae1:	89 d0                	mov    %edx,%eax
  802ae3:	89 c2                	mov    %eax,%edx
  802ae5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae8:	01 d0                	add    %edx,%eax
  802aea:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  802aed:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802af0:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802af3:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  802af5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802af8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  802afc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802aff:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802b02:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  802b04:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b07:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  802b0b:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802b0f:	75 14                	jne    802b25 <alloc_block+0x2bf>
  802b11:	83 ec 04             	sub    $0x4,%esp
  802b14:	68 54 3a 80 00       	push   $0x803a54
  802b19:	6a 63                	push   $0x63
  802b1b:	68 77 3a 80 00       	push   $0x803a77
  802b20:	e8 03 d9 ff ff       	call   800428 <_panic>
  802b25:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b29:	c1 e0 04             	shl    $0x4,%eax
  802b2c:	05 60 40 90 00       	add    $0x904060,%eax
  802b31:	8b 10                	mov    (%eax),%edx
  802b33:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b36:	89 50 02             	mov    %edx,0x2(%eax)
  802b39:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b3c:	8b 40 02             	mov    0x2(%eax),%eax
  802b3f:	85 c0                	test   %eax,%eax
  802b41:	74 16                	je     802b59 <alloc_block+0x2f3>
  802b43:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b47:	c1 e0 04             	shl    $0x4,%eax
  802b4a:	05 60 40 90 00       	add    $0x904060,%eax
  802b4f:	8b 00                	mov    (%eax),%eax
  802b51:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802b54:	89 50 06             	mov    %edx,0x6(%eax)
  802b57:	eb 12                	jmp    802b6b <alloc_block+0x305>
  802b59:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b5d:	c1 e0 04             	shl    $0x4,%eax
  802b60:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802b66:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b69:	89 02                	mov    %eax,(%edx)
  802b6b:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b6f:	c1 e0 04             	shl    $0x4,%eax
  802b72:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802b78:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b7b:	89 02                	mov    %eax,(%edx)
  802b7d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b80:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b87:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b8b:	89 c2                	mov    %eax,%edx
  802b8d:	c1 e2 04             	shl    $0x4,%edx
  802b90:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802b96:	8b 12                	mov    (%edx),%edx
  802b98:	42                   	inc    %edx
  802b99:	c1 e0 04             	shl    $0x4,%eax
  802b9c:	05 6c 40 90 00       	add    $0x90406c,%eax
  802ba1:	89 10                	mov    %edx,(%eax)
	    block =left;
  802ba3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ba6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  802ba9:	8a 45 f6             	mov    -0xa(%ebp),%al
  802bac:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802baf:	0f 87 12 ff ff ff    	ja     802ac7 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  802bb5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bb8:	8a 55 f7             	mov    -0x9(%ebp),%dl
  802bbb:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  802bbd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bc0:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  802bc4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bc7:	83 c0 0a             	add    $0xa,%eax
}
  802bca:	c9                   	leave  
  802bcb:	c3                   	ret    

00802bcc <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  802bcc:	55                   	push   %ebp
  802bcd:	89 e5                	mov    %esp,%ebp
  802bcf:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802bd2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bd6:	0f 84 3c 02 00 00    	je     802e18 <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  802bdc:	8b 45 08             	mov    0x8(%ebp),%eax
  802bdf:	83 e8 0a             	sub    $0xa,%eax
  802be2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  802be5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802be8:	8a 40 01             	mov    0x1(%eax),%al
  802beb:	3c 01                	cmp    $0x1,%al
  802bed:	0f 84 28 02 00 00    	je     802e1b <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  802bf3:	e9 5b 01 00 00       	jmp    802d53 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  802bf8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bfb:	8a 00                	mov    (%eax),%al
  802bfd:	0f b6 c0             	movzbl %al,%eax
  802c00:	ba 01 00 00 00       	mov    $0x1,%edx
  802c05:	88 c1                	mov    %al,%cl
  802c07:	d3 e2                	shl    %cl,%edx
  802c09:	89 d0                	mov    %edx,%eax
  802c0b:	89 c2                	mov    %eax,%edx
  802c0d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c10:	31 d0                	xor    %edx,%eax
  802c12:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  802c15:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c18:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  802c1b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c1e:	8a 40 01             	mov    0x1(%eax),%al
  802c21:	84 c0                	test   %al,%al
  802c23:	0f 84 37 01 00 00    	je     802d60 <free_block+0x194>
  802c29:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c2c:	8a 10                	mov    (%eax),%dl
  802c2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c31:	8a 00                	mov    (%eax),%al
  802c33:	38 c2                	cmp    %al,%dl
  802c35:	0f 85 25 01 00 00    	jne    802d60 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  802c3b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802c3f:	75 14                	jne    802c55 <free_block+0x89>
  802c41:	83 ec 04             	sub    $0x4,%esp
  802c44:	68 8f 3a 80 00       	push   $0x803a8f
  802c49:	6a 7a                	push   $0x7a
  802c4b:	68 77 3a 80 00       	push   $0x803a77
  802c50:	e8 d3 d7 ff ff       	call   800428 <_panic>
  802c55:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c58:	8b 40 02             	mov    0x2(%eax),%eax
  802c5b:	85 c0                	test   %eax,%eax
  802c5d:	74 11                	je     802c70 <free_block+0xa4>
  802c5f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c62:	8b 40 02             	mov    0x2(%eax),%eax
  802c65:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c68:	8b 52 06             	mov    0x6(%edx),%edx
  802c6b:	89 50 06             	mov    %edx,0x6(%eax)
  802c6e:	eb 19                	jmp    802c89 <free_block+0xbd>
  802c70:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c73:	8a 00                	mov    (%eax),%al
  802c75:	0f b6 d0             	movzbl %al,%edx
  802c78:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c7b:	8b 40 06             	mov    0x6(%eax),%eax
  802c7e:	c1 e2 04             	shl    $0x4,%edx
  802c81:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802c87:	89 02                	mov    %eax,(%edx)
  802c89:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c8c:	8b 40 06             	mov    0x6(%eax),%eax
  802c8f:	85 c0                	test   %eax,%eax
  802c91:	74 11                	je     802ca4 <free_block+0xd8>
  802c93:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c96:	8b 40 06             	mov    0x6(%eax),%eax
  802c99:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c9c:	8b 52 02             	mov    0x2(%edx),%edx
  802c9f:	89 50 02             	mov    %edx,0x2(%eax)
  802ca2:	eb 19                	jmp    802cbd <free_block+0xf1>
  802ca4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ca7:	8a 00                	mov    (%eax),%al
  802ca9:	0f b6 d0             	movzbl %al,%edx
  802cac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802caf:	8b 40 02             	mov    0x2(%eax),%eax
  802cb2:	c1 e2 04             	shl    $0x4,%edx
  802cb5:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802cbb:	89 02                	mov    %eax,(%edx)
  802cbd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cc0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802cc7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cca:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802cd1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd4:	8a 00                	mov    (%eax),%al
  802cd6:	0f b6 c0             	movzbl %al,%eax
  802cd9:	89 c2                	mov    %eax,%edx
  802cdb:	c1 e2 04             	shl    $0x4,%edx
  802cde:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802ce4:	8b 12                	mov    (%edx),%edx
  802ce6:	4a                   	dec    %edx
  802ce7:	c1 e0 04             	shl    $0x4,%eax
  802cea:	05 6c 40 90 00       	add    $0x90406c,%eax
  802cef:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  802cf1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802cf4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cf7:	39 c2                	cmp    %eax,%edx
  802cf9:	73 15                	jae    802d10 <free_block+0x144>
			block->level =0;
  802cfb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cfe:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802d01:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d04:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  802d08:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d0b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802d0e:	eb 0d                	jmp    802d1d <free_block+0x151>
		} else {
			buddy->level =0;
  802d10:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d13:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  802d16:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d19:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  802d1d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d20:	8a 00                	mov    (%eax),%al
  802d22:	3c 0b                	cmp    $0xb,%al
  802d24:	75 20                	jne    802d46 <free_block+0x17a>
			block->level =0;
  802d26:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d29:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802d2c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d2f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  802d33:	83 ec 0c             	sub    $0xc,%esp
  802d36:	ff 75 f4             	pushl  -0xc(%ebp)
  802d39:	e8 23 e9 ff ff       	call   801661 <delete_buddy_space>
  802d3e:	83 c4 10             	add    $0x10,%esp
			return;
  802d41:	e9 d6 00 00 00       	jmp    802e1c <free_block+0x250>
		}
		block->level++;
  802d46:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d49:	8a 00                	mov    (%eax),%al
  802d4b:	8d 50 01             	lea    0x1(%eax),%edx
  802d4e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d51:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  802d53:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d56:	8a 00                	mov    (%eax),%al
  802d58:	3c 0b                	cmp    $0xb,%al
  802d5a:	0f 86 98 fe ff ff    	jbe    802bf8 <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  802d60:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d63:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  802d67:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802d6b:	75 17                	jne    802d84 <free_block+0x1b8>
  802d6d:	83 ec 04             	sub    $0x4,%esp
  802d70:	68 b0 3a 80 00       	push   $0x803ab0
  802d75:	68 8c 00 00 00       	push   $0x8c
  802d7a:	68 77 3a 80 00       	push   $0x803a77
  802d7f:	e8 a4 d6 ff ff       	call   800428 <_panic>
  802d84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d87:	8a 00                	mov    (%eax),%al
  802d89:	0f b6 c0             	movzbl %al,%eax
  802d8c:	c1 e0 04             	shl    $0x4,%eax
  802d8f:	05 64 40 90 00       	add    $0x904064,%eax
  802d94:	8b 10                	mov    (%eax),%edx
  802d96:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d99:	89 50 06             	mov    %edx,0x6(%eax)
  802d9c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d9f:	8b 40 06             	mov    0x6(%eax),%eax
  802da2:	85 c0                	test   %eax,%eax
  802da4:	74 1a                	je     802dc0 <free_block+0x1f4>
  802da6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802da9:	8a 00                	mov    (%eax),%al
  802dab:	0f b6 c0             	movzbl %al,%eax
  802dae:	c1 e0 04             	shl    $0x4,%eax
  802db1:	05 64 40 90 00       	add    $0x904064,%eax
  802db6:	8b 00                	mov    (%eax),%eax
  802db8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dbb:	89 50 02             	mov    %edx,0x2(%eax)
  802dbe:	eb 16                	jmp    802dd6 <free_block+0x20a>
  802dc0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dc3:	8a 00                	mov    (%eax),%al
  802dc5:	0f b6 c0             	movzbl %al,%eax
  802dc8:	c1 e0 04             	shl    $0x4,%eax
  802dcb:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802dd1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dd4:	89 02                	mov    %eax,(%edx)
  802dd6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dd9:	8a 00                	mov    (%eax),%al
  802ddb:	0f b6 c0             	movzbl %al,%eax
  802dde:	c1 e0 04             	shl    $0x4,%eax
  802de1:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802de7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dea:	89 02                	mov    %eax,(%edx)
  802dec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802def:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802df6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802df9:	8a 00                	mov    (%eax),%al
  802dfb:	0f b6 c0             	movzbl %al,%eax
  802dfe:	89 c2                	mov    %eax,%edx
  802e00:	c1 e2 04             	shl    $0x4,%edx
  802e03:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802e09:	8b 12                	mov    (%edx),%edx
  802e0b:	42                   	inc    %edx
  802e0c:	c1 e0 04             	shl    $0x4,%eax
  802e0f:	05 6c 40 90 00       	add    $0x90406c,%eax
  802e14:	89 10                	mov    %edx,(%eax)
  802e16:	eb 04                	jmp    802e1c <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802e18:	90                   	nop
  802e19:	eb 01                	jmp    802e1c <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  802e1b:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  802e1c:	c9                   	leave  
  802e1d:	c3                   	ret    

00802e1e <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  802e1e:	55                   	push   %ebp
  802e1f:	89 e5                	mov    %esp,%ebp
  802e21:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  802e24:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e28:	75 13                	jne    802e3d <realloc_block+0x1f>
  802e2a:	83 ec 0c             	sub    $0xc,%esp
  802e2d:	ff 75 0c             	pushl  0xc(%ebp)
  802e30:	e8 31 fa ff ff       	call   802866 <alloc_block>
  802e35:	83 c4 10             	add    $0x10,%esp
  802e38:	e9 cb 01 00 00       	jmp    803008 <realloc_block+0x1ea>
	if (newSize == 0) {
  802e3d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802e41:	75 18                	jne    802e5b <realloc_block+0x3d>
		free_block(va);
  802e43:	83 ec 0c             	sub    $0xc,%esp
  802e46:	ff 75 08             	pushl  0x8(%ebp)
  802e49:	e8 7e fd ff ff       	call   802bcc <free_block>
  802e4e:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802e51:	b8 00 00 00 00       	mov    $0x0,%eax
  802e56:	e9 ad 01 00 00       	jmp    803008 <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  802e5b:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  802e62:	76 0a                	jbe    802e6e <realloc_block+0x50>
  802e64:	b8 00 00 00 00       	mov    $0x0,%eax
  802e69:	e9 9a 01 00 00       	jmp    803008 <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  802e71:	83 e8 0a             	sub    $0xa,%eax
  802e74:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  802e77:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e7a:	83 c0 0a             	add    $0xa,%eax
  802e7d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  802e80:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  802e84:	eb 07                	jmp    802e8d <realloc_block+0x6f>
  802e86:	8a 45 f7             	mov    -0x9(%ebp),%al
  802e89:	40                   	inc    %eax
  802e8a:	88 45 f7             	mov    %al,-0x9(%ebp)
  802e8d:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802e91:	ba 01 00 00 00       	mov    $0x1,%edx
  802e96:	88 c1                	mov    %al,%cl
  802e98:	d3 e2                	shl    %cl,%edx
  802e9a:	89 d0                	mov    %edx,%eax
  802e9c:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e9f:	72 e5                	jb     802e86 <realloc_block+0x68>
	if (newLevel <= block->level) {
  802ea1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea4:	8a 00                	mov    (%eax),%al
  802ea6:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802ea9:	0f 82 02 01 00 00    	jb     802fb1 <realloc_block+0x193>
		while (block->level > newLevel) {
  802eaf:	e9 ea 00 00 00       	jmp    802f9e <realloc_block+0x180>
			block->level--;
  802eb4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb7:	8a 00                	mov    (%eax),%al
  802eb9:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ebc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ebf:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  802ec1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ec4:	8a 00                	mov    (%eax),%al
  802ec6:	0f b6 c0             	movzbl %al,%eax
  802ec9:	ba 01 00 00 00       	mov    $0x1,%edx
  802ece:	88 c1                	mov    %al,%cl
  802ed0:	d3 e2                	shl    %cl,%edx
  802ed2:	89 d0                	mov    %edx,%eax
  802ed4:	89 c2                	mov    %eax,%edx
  802ed6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ed9:	01 d0                	add    %edx,%eax
  802edb:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  802ede:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ee1:	8a 10                	mov    (%eax),%dl
  802ee3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ee6:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  802ee8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802eeb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  802eef:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802ef3:	75 17                	jne    802f0c <realloc_block+0xee>
  802ef5:	83 ec 04             	sub    $0x4,%esp
  802ef8:	68 54 3a 80 00       	push   $0x803a54
  802efd:	68 ab 00 00 00       	push   $0xab
  802f02:	68 77 3a 80 00       	push   $0x803a77
  802f07:	e8 1c d5 ff ff       	call   800428 <_panic>
  802f0c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f0f:	8a 00                	mov    (%eax),%al
  802f11:	0f b6 c0             	movzbl %al,%eax
  802f14:	c1 e0 04             	shl    $0x4,%eax
  802f17:	05 60 40 90 00       	add    $0x904060,%eax
  802f1c:	8b 10                	mov    (%eax),%edx
  802f1e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f21:	89 50 02             	mov    %edx,0x2(%eax)
  802f24:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f27:	8b 40 02             	mov    0x2(%eax),%eax
  802f2a:	85 c0                	test   %eax,%eax
  802f2c:	74 1a                	je     802f48 <realloc_block+0x12a>
  802f2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f31:	8a 00                	mov    (%eax),%al
  802f33:	0f b6 c0             	movzbl %al,%eax
  802f36:	c1 e0 04             	shl    $0x4,%eax
  802f39:	05 60 40 90 00       	add    $0x904060,%eax
  802f3e:	8b 00                	mov    (%eax),%eax
  802f40:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802f43:	89 50 06             	mov    %edx,0x6(%eax)
  802f46:	eb 16                	jmp    802f5e <realloc_block+0x140>
  802f48:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f4b:	8a 00                	mov    (%eax),%al
  802f4d:	0f b6 c0             	movzbl %al,%eax
  802f50:	c1 e0 04             	shl    $0x4,%eax
  802f53:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802f59:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f5c:	89 02                	mov    %eax,(%edx)
  802f5e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f61:	8a 00                	mov    (%eax),%al
  802f63:	0f b6 c0             	movzbl %al,%eax
  802f66:	c1 e0 04             	shl    $0x4,%eax
  802f69:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802f6f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f72:	89 02                	mov    %eax,(%edx)
  802f74:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f77:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f7e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f81:	8a 00                	mov    (%eax),%al
  802f83:	0f b6 c0             	movzbl %al,%eax
  802f86:	89 c2                	mov    %eax,%edx
  802f88:	c1 e2 04             	shl    $0x4,%edx
  802f8b:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802f91:	8b 12                	mov    (%edx),%edx
  802f93:	42                   	inc    %edx
  802f94:	c1 e0 04             	shl    $0x4,%eax
  802f97:	05 6c 40 90 00       	add    $0x90406c,%eax
  802f9c:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  802f9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fa1:	8a 00                	mov    (%eax),%al
  802fa3:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802fa6:	0f 87 08 ff ff ff    	ja     802eb4 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  802fac:	8b 45 08             	mov    0x8(%ebp),%eax
  802faf:	eb 57                	jmp    803008 <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  802fb1:	83 ec 0c             	sub    $0xc,%esp
  802fb4:	ff 75 0c             	pushl  0xc(%ebp)
  802fb7:	e8 aa f8 ff ff       	call   802866 <alloc_block>
  802fbc:	83 c4 10             	add    $0x10,%esp
  802fbf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  802fc2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802fc6:	75 07                	jne    802fcf <realloc_block+0x1b1>
  802fc8:	b8 00 00 00 00       	mov    $0x0,%eax
  802fcd:	eb 39                	jmp    803008 <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  802fcf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fd2:	8a 00                	mov    (%eax),%al
  802fd4:	0f b6 c0             	movzbl %al,%eax
  802fd7:	ba 01 00 00 00       	mov    $0x1,%edx
  802fdc:	88 c1                	mov    %al,%cl
  802fde:	d3 e2                	shl    %cl,%edx
  802fe0:	89 d0                	mov    %edx,%eax
  802fe2:	83 e8 0a             	sub    $0xa,%eax
  802fe5:	83 ec 04             	sub    $0x4,%esp
  802fe8:	50                   	push   %eax
  802fe9:	ff 75 08             	pushl  0x8(%ebp)
  802fec:	ff 75 e4             	pushl  -0x1c(%ebp)
  802fef:	e8 6c e0 ff ff       	call   801060 <memcpy>
  802ff4:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  802ff7:	83 ec 0c             	sub    $0xc,%esp
  802ffa:	ff 75 08             	pushl  0x8(%ebp)
  802ffd:	e8 ca fb ff ff       	call   802bcc <free_block>
  803002:	83 c4 10             	add    $0x10,%esp
	return newVA;
  803005:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  803008:	c9                   	leave  
  803009:	c3                   	ret    
  80300a:	66 90                	xchg   %ax,%ax

0080300c <__udivdi3>:
  80300c:	55                   	push   %ebp
  80300d:	57                   	push   %edi
  80300e:	56                   	push   %esi
  80300f:	53                   	push   %ebx
  803010:	83 ec 1c             	sub    $0x1c,%esp
  803013:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803017:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80301b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80301f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803023:	89 ca                	mov    %ecx,%edx
  803025:	89 f8                	mov    %edi,%eax
  803027:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80302b:	85 f6                	test   %esi,%esi
  80302d:	75 2d                	jne    80305c <__udivdi3+0x50>
  80302f:	39 cf                	cmp    %ecx,%edi
  803031:	77 65                	ja     803098 <__udivdi3+0x8c>
  803033:	89 fd                	mov    %edi,%ebp
  803035:	85 ff                	test   %edi,%edi
  803037:	75 0b                	jne    803044 <__udivdi3+0x38>
  803039:	b8 01 00 00 00       	mov    $0x1,%eax
  80303e:	31 d2                	xor    %edx,%edx
  803040:	f7 f7                	div    %edi
  803042:	89 c5                	mov    %eax,%ebp
  803044:	31 d2                	xor    %edx,%edx
  803046:	89 c8                	mov    %ecx,%eax
  803048:	f7 f5                	div    %ebp
  80304a:	89 c1                	mov    %eax,%ecx
  80304c:	89 d8                	mov    %ebx,%eax
  80304e:	f7 f5                	div    %ebp
  803050:	89 cf                	mov    %ecx,%edi
  803052:	89 fa                	mov    %edi,%edx
  803054:	83 c4 1c             	add    $0x1c,%esp
  803057:	5b                   	pop    %ebx
  803058:	5e                   	pop    %esi
  803059:	5f                   	pop    %edi
  80305a:	5d                   	pop    %ebp
  80305b:	c3                   	ret    
  80305c:	39 ce                	cmp    %ecx,%esi
  80305e:	77 28                	ja     803088 <__udivdi3+0x7c>
  803060:	0f bd fe             	bsr    %esi,%edi
  803063:	83 f7 1f             	xor    $0x1f,%edi
  803066:	75 40                	jne    8030a8 <__udivdi3+0x9c>
  803068:	39 ce                	cmp    %ecx,%esi
  80306a:	72 0a                	jb     803076 <__udivdi3+0x6a>
  80306c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803070:	0f 87 9e 00 00 00    	ja     803114 <__udivdi3+0x108>
  803076:	b8 01 00 00 00       	mov    $0x1,%eax
  80307b:	89 fa                	mov    %edi,%edx
  80307d:	83 c4 1c             	add    $0x1c,%esp
  803080:	5b                   	pop    %ebx
  803081:	5e                   	pop    %esi
  803082:	5f                   	pop    %edi
  803083:	5d                   	pop    %ebp
  803084:	c3                   	ret    
  803085:	8d 76 00             	lea    0x0(%esi),%esi
  803088:	31 ff                	xor    %edi,%edi
  80308a:	31 c0                	xor    %eax,%eax
  80308c:	89 fa                	mov    %edi,%edx
  80308e:	83 c4 1c             	add    $0x1c,%esp
  803091:	5b                   	pop    %ebx
  803092:	5e                   	pop    %esi
  803093:	5f                   	pop    %edi
  803094:	5d                   	pop    %ebp
  803095:	c3                   	ret    
  803096:	66 90                	xchg   %ax,%ax
  803098:	89 d8                	mov    %ebx,%eax
  80309a:	f7 f7                	div    %edi
  80309c:	31 ff                	xor    %edi,%edi
  80309e:	89 fa                	mov    %edi,%edx
  8030a0:	83 c4 1c             	add    $0x1c,%esp
  8030a3:	5b                   	pop    %ebx
  8030a4:	5e                   	pop    %esi
  8030a5:	5f                   	pop    %edi
  8030a6:	5d                   	pop    %ebp
  8030a7:	c3                   	ret    
  8030a8:	bd 20 00 00 00       	mov    $0x20,%ebp
  8030ad:	89 eb                	mov    %ebp,%ebx
  8030af:	29 fb                	sub    %edi,%ebx
  8030b1:	89 f9                	mov    %edi,%ecx
  8030b3:	d3 e6                	shl    %cl,%esi
  8030b5:	89 c5                	mov    %eax,%ebp
  8030b7:	88 d9                	mov    %bl,%cl
  8030b9:	d3 ed                	shr    %cl,%ebp
  8030bb:	89 e9                	mov    %ebp,%ecx
  8030bd:	09 f1                	or     %esi,%ecx
  8030bf:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8030c3:	89 f9                	mov    %edi,%ecx
  8030c5:	d3 e0                	shl    %cl,%eax
  8030c7:	89 c5                	mov    %eax,%ebp
  8030c9:	89 d6                	mov    %edx,%esi
  8030cb:	88 d9                	mov    %bl,%cl
  8030cd:	d3 ee                	shr    %cl,%esi
  8030cf:	89 f9                	mov    %edi,%ecx
  8030d1:	d3 e2                	shl    %cl,%edx
  8030d3:	8b 44 24 08          	mov    0x8(%esp),%eax
  8030d7:	88 d9                	mov    %bl,%cl
  8030d9:	d3 e8                	shr    %cl,%eax
  8030db:	09 c2                	or     %eax,%edx
  8030dd:	89 d0                	mov    %edx,%eax
  8030df:	89 f2                	mov    %esi,%edx
  8030e1:	f7 74 24 0c          	divl   0xc(%esp)
  8030e5:	89 d6                	mov    %edx,%esi
  8030e7:	89 c3                	mov    %eax,%ebx
  8030e9:	f7 e5                	mul    %ebp
  8030eb:	39 d6                	cmp    %edx,%esi
  8030ed:	72 19                	jb     803108 <__udivdi3+0xfc>
  8030ef:	74 0b                	je     8030fc <__udivdi3+0xf0>
  8030f1:	89 d8                	mov    %ebx,%eax
  8030f3:	31 ff                	xor    %edi,%edi
  8030f5:	e9 58 ff ff ff       	jmp    803052 <__udivdi3+0x46>
  8030fa:	66 90                	xchg   %ax,%ax
  8030fc:	8b 54 24 08          	mov    0x8(%esp),%edx
  803100:	89 f9                	mov    %edi,%ecx
  803102:	d3 e2                	shl    %cl,%edx
  803104:	39 c2                	cmp    %eax,%edx
  803106:	73 e9                	jae    8030f1 <__udivdi3+0xe5>
  803108:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80310b:	31 ff                	xor    %edi,%edi
  80310d:	e9 40 ff ff ff       	jmp    803052 <__udivdi3+0x46>
  803112:	66 90                	xchg   %ax,%ax
  803114:	31 c0                	xor    %eax,%eax
  803116:	e9 37 ff ff ff       	jmp    803052 <__udivdi3+0x46>
  80311b:	90                   	nop

0080311c <__umoddi3>:
  80311c:	55                   	push   %ebp
  80311d:	57                   	push   %edi
  80311e:	56                   	push   %esi
  80311f:	53                   	push   %ebx
  803120:	83 ec 1c             	sub    $0x1c,%esp
  803123:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803127:	8b 74 24 34          	mov    0x34(%esp),%esi
  80312b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80312f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803133:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803137:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80313b:	89 f3                	mov    %esi,%ebx
  80313d:	89 fa                	mov    %edi,%edx
  80313f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803143:	89 34 24             	mov    %esi,(%esp)
  803146:	85 c0                	test   %eax,%eax
  803148:	75 1a                	jne    803164 <__umoddi3+0x48>
  80314a:	39 f7                	cmp    %esi,%edi
  80314c:	0f 86 a2 00 00 00    	jbe    8031f4 <__umoddi3+0xd8>
  803152:	89 c8                	mov    %ecx,%eax
  803154:	89 f2                	mov    %esi,%edx
  803156:	f7 f7                	div    %edi
  803158:	89 d0                	mov    %edx,%eax
  80315a:	31 d2                	xor    %edx,%edx
  80315c:	83 c4 1c             	add    $0x1c,%esp
  80315f:	5b                   	pop    %ebx
  803160:	5e                   	pop    %esi
  803161:	5f                   	pop    %edi
  803162:	5d                   	pop    %ebp
  803163:	c3                   	ret    
  803164:	39 f0                	cmp    %esi,%eax
  803166:	0f 87 ac 00 00 00    	ja     803218 <__umoddi3+0xfc>
  80316c:	0f bd e8             	bsr    %eax,%ebp
  80316f:	83 f5 1f             	xor    $0x1f,%ebp
  803172:	0f 84 ac 00 00 00    	je     803224 <__umoddi3+0x108>
  803178:	bf 20 00 00 00       	mov    $0x20,%edi
  80317d:	29 ef                	sub    %ebp,%edi
  80317f:	89 fe                	mov    %edi,%esi
  803181:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803185:	89 e9                	mov    %ebp,%ecx
  803187:	d3 e0                	shl    %cl,%eax
  803189:	89 d7                	mov    %edx,%edi
  80318b:	89 f1                	mov    %esi,%ecx
  80318d:	d3 ef                	shr    %cl,%edi
  80318f:	09 c7                	or     %eax,%edi
  803191:	89 e9                	mov    %ebp,%ecx
  803193:	d3 e2                	shl    %cl,%edx
  803195:	89 14 24             	mov    %edx,(%esp)
  803198:	89 d8                	mov    %ebx,%eax
  80319a:	d3 e0                	shl    %cl,%eax
  80319c:	89 c2                	mov    %eax,%edx
  80319e:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031a2:	d3 e0                	shl    %cl,%eax
  8031a4:	89 44 24 04          	mov    %eax,0x4(%esp)
  8031a8:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031ac:	89 f1                	mov    %esi,%ecx
  8031ae:	d3 e8                	shr    %cl,%eax
  8031b0:	09 d0                	or     %edx,%eax
  8031b2:	d3 eb                	shr    %cl,%ebx
  8031b4:	89 da                	mov    %ebx,%edx
  8031b6:	f7 f7                	div    %edi
  8031b8:	89 d3                	mov    %edx,%ebx
  8031ba:	f7 24 24             	mull   (%esp)
  8031bd:	89 c6                	mov    %eax,%esi
  8031bf:	89 d1                	mov    %edx,%ecx
  8031c1:	39 d3                	cmp    %edx,%ebx
  8031c3:	0f 82 87 00 00 00    	jb     803250 <__umoddi3+0x134>
  8031c9:	0f 84 91 00 00 00    	je     803260 <__umoddi3+0x144>
  8031cf:	8b 54 24 04          	mov    0x4(%esp),%edx
  8031d3:	29 f2                	sub    %esi,%edx
  8031d5:	19 cb                	sbb    %ecx,%ebx
  8031d7:	89 d8                	mov    %ebx,%eax
  8031d9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8031dd:	d3 e0                	shl    %cl,%eax
  8031df:	89 e9                	mov    %ebp,%ecx
  8031e1:	d3 ea                	shr    %cl,%edx
  8031e3:	09 d0                	or     %edx,%eax
  8031e5:	89 e9                	mov    %ebp,%ecx
  8031e7:	d3 eb                	shr    %cl,%ebx
  8031e9:	89 da                	mov    %ebx,%edx
  8031eb:	83 c4 1c             	add    $0x1c,%esp
  8031ee:	5b                   	pop    %ebx
  8031ef:	5e                   	pop    %esi
  8031f0:	5f                   	pop    %edi
  8031f1:	5d                   	pop    %ebp
  8031f2:	c3                   	ret    
  8031f3:	90                   	nop
  8031f4:	89 fd                	mov    %edi,%ebp
  8031f6:	85 ff                	test   %edi,%edi
  8031f8:	75 0b                	jne    803205 <__umoddi3+0xe9>
  8031fa:	b8 01 00 00 00       	mov    $0x1,%eax
  8031ff:	31 d2                	xor    %edx,%edx
  803201:	f7 f7                	div    %edi
  803203:	89 c5                	mov    %eax,%ebp
  803205:	89 f0                	mov    %esi,%eax
  803207:	31 d2                	xor    %edx,%edx
  803209:	f7 f5                	div    %ebp
  80320b:	89 c8                	mov    %ecx,%eax
  80320d:	f7 f5                	div    %ebp
  80320f:	89 d0                	mov    %edx,%eax
  803211:	e9 44 ff ff ff       	jmp    80315a <__umoddi3+0x3e>
  803216:	66 90                	xchg   %ax,%ax
  803218:	89 c8                	mov    %ecx,%eax
  80321a:	89 f2                	mov    %esi,%edx
  80321c:	83 c4 1c             	add    $0x1c,%esp
  80321f:	5b                   	pop    %ebx
  803220:	5e                   	pop    %esi
  803221:	5f                   	pop    %edi
  803222:	5d                   	pop    %ebp
  803223:	c3                   	ret    
  803224:	3b 04 24             	cmp    (%esp),%eax
  803227:	72 06                	jb     80322f <__umoddi3+0x113>
  803229:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  80322d:	77 0f                	ja     80323e <__umoddi3+0x122>
  80322f:	89 f2                	mov    %esi,%edx
  803231:	29 f9                	sub    %edi,%ecx
  803233:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803237:	89 14 24             	mov    %edx,(%esp)
  80323a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80323e:	8b 44 24 04          	mov    0x4(%esp),%eax
  803242:	8b 14 24             	mov    (%esp),%edx
  803245:	83 c4 1c             	add    $0x1c,%esp
  803248:	5b                   	pop    %ebx
  803249:	5e                   	pop    %esi
  80324a:	5f                   	pop    %edi
  80324b:	5d                   	pop    %ebp
  80324c:	c3                   	ret    
  80324d:	8d 76 00             	lea    0x0(%esi),%esi
  803250:	2b 04 24             	sub    (%esp),%eax
  803253:	19 fa                	sbb    %edi,%edx
  803255:	89 d1                	mov    %edx,%ecx
  803257:	89 c6                	mov    %eax,%esi
  803259:	e9 71 ff ff ff       	jmp    8031cf <__umoddi3+0xb3>
  80325e:	66 90                	xchg   %ax,%ax
  803260:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803264:	72 ea                	jb     803250 <__umoddi3+0x134>
  803266:	89 d9                	mov    %ebx,%ecx
  803268:	e9 62 ff ff ff       	jmp    8031cf <__umoddi3+0xb3>
