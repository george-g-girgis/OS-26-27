
obj/user/sc_fib_loop:     file format elf32-i386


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
  800031:	e8 38 01 00 00       	call   80016e <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

int64 fibonacci(int n, int64 *memo);

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	int index=0;
  800041:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	char buff1[256];
//	atomic_readline("Please enter Fibonacci index:", buff1);
//	index = strtol(buff1, NULL, 10);

	index = 200;
  800048:	c7 45 f4 c8 00 00 00 	movl   $0xc8,-0xc(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  80004f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800052:	40                   	inc    %eax
  800053:	c1 e0 03             	shl    $0x3,%eax
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	50                   	push   %eax
  80005a:	e8 f7 15 00 00       	call   801656 <malloc>
  80005f:	83 c4 10             	add    $0x10,%esp
  800062:	89 45 f0             	mov    %eax,-0x10(%ebp)

	int64 res = fibonacci(index, memo) ;
  800065:	83 ec 08             	sub    $0x8,%esp
  800068:	ff 75 f0             	pushl  -0x10(%ebp)
  80006b:	ff 75 f4             	pushl  -0xc(%ebp)
  80006e:	e8 55 00 00 00       	call   8000c8 <fibonacci>
  800073:	83 c4 10             	add    $0x10,%esp
  800076:	89 45 e8             	mov    %eax,-0x18(%ebp)
  800079:	89 55 ec             	mov    %edx,-0x14(%ebp)

	if (uheapPageAllocBreak > USER_HEAP_START + DYN_ALLOC_MAX_SIZE + PAGE_SIZE)
  80007c:	a1 4c 40 90 00       	mov    0x90404c,%eax
  800081:	3d 00 10 00 80       	cmp    $0x80001000,%eax
  800086:	76 14                	jbe    80009c <_main+0x64>
		panic("page alloc is invoked!!");
  800088:	83 ec 04             	sub    $0x4,%esp
  80008b:	68 40 32 80 00       	push   $0x803240
  800090:	6a 16                	push   $0x16
  800092:	68 58 32 80 00       	push   $0x803258
  800097:	e8 4e 03 00 00       	call   8003ea <_panic>

	free(memo);
  80009c:	83 ec 0c             	sub    $0xc,%esp
  80009f:	ff 75 f0             	pushl  -0x10(%ebp)
  8000a2:	e8 6b 17 00 00       	call   801812 <free>
  8000a7:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	ff 75 e8             	pushl  -0x18(%ebp)
  8000b0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000b3:	68 6b 32 80 00       	push   $0x80326b
  8000b8:	e8 6d 06 00 00       	call   80072a <atomic_cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  8000c0:	e8 24 25 00 00       	call   8025e9 <inctst>
	return;
  8000c5:	90                   	nop
}
  8000c6:	c9                   	leave  
  8000c7:	c3                   	ret    

008000c8 <fibonacci>:


int64 fibonacci(int n, int64 *memo)
{
  8000c8:	55                   	push   %ebp
  8000c9:	89 e5                	mov    %esp,%ebp
  8000cb:	56                   	push   %esi
  8000cc:	53                   	push   %ebx
  8000cd:	83 ec 10             	sub    $0x10,%esp
	for (int i = 0; i <= n; ++i)
  8000d0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8000d7:	eb 72                	jmp    80014b <fibonacci+0x83>
	{
		if (i <= 1)
  8000d9:	83 7d f4 01          	cmpl   $0x1,-0xc(%ebp)
  8000dd:	7f 1e                	jg     8000fd <fibonacci+0x35>
			memo[i] = 1;
  8000df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000e2:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  8000e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000ec:	01 d0                	add    %edx,%eax
  8000ee:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  8000f4:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
  8000fb:	eb 4b                	jmp    800148 <fibonacci+0x80>
		else
			memo[i] = memo[i-1] + memo[i-2] ;
  8000fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800100:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800107:	8b 45 0c             	mov    0xc(%ebp),%eax
  80010a:	8d 34 02             	lea    (%edx,%eax,1),%esi
  80010d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800110:	05 ff ff ff 1f       	add    $0x1fffffff,%eax
  800115:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80011c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80011f:	01 d0                	add    %edx,%eax
  800121:	8b 08                	mov    (%eax),%ecx
  800123:	8b 58 04             	mov    0x4(%eax),%ebx
  800126:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800129:	05 fe ff ff 1f       	add    $0x1ffffffe,%eax
  80012e:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800135:	8b 45 0c             	mov    0xc(%ebp),%eax
  800138:	01 d0                	add    %edx,%eax
  80013a:	8b 50 04             	mov    0x4(%eax),%edx
  80013d:	8b 00                	mov    (%eax),%eax
  80013f:	01 c8                	add    %ecx,%eax
  800141:	11 da                	adc    %ebx,%edx
  800143:	89 06                	mov    %eax,(%esi)
  800145:	89 56 04             	mov    %edx,0x4(%esi)
}


int64 fibonacci(int n, int64 *memo)
{
	for (int i = 0; i <= n; ++i)
  800148:	ff 45 f4             	incl   -0xc(%ebp)
  80014b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80014e:	3b 45 08             	cmp    0x8(%ebp),%eax
  800151:	7e 86                	jle    8000d9 <fibonacci+0x11>
		if (i <= 1)
			memo[i] = 1;
		else
			memo[i] = memo[i-1] + memo[i-2] ;
	}
	return memo[n];
  800153:	8b 45 08             	mov    0x8(%ebp),%eax
  800156:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80015d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800160:	01 d0                	add    %edx,%eax
  800162:	8b 50 04             	mov    0x4(%eax),%edx
  800165:	8b 00                	mov    (%eax),%eax
}
  800167:	83 c4 10             	add    $0x10,%esp
  80016a:	5b                   	pop    %ebx
  80016b:	5e                   	pop    %esi
  80016c:	5d                   	pop    %ebp
  80016d:	c3                   	ret    

0080016e <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80016e:	55                   	push   %ebp
  80016f:	89 e5                	mov    %esp,%ebp
  800171:	57                   	push   %edi
  800172:	56                   	push   %esi
  800173:	53                   	push   %ebx
  800174:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80017a:	e8 62 23 00 00       	call   8024e1 <sys_getenvindex>
  80017f:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800182:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800185:	89 d0                	mov    %edx,%eax
  800187:	c1 e0 03             	shl    $0x3,%eax
  80018a:	01 d0                	add    %edx,%eax
  80018c:	c1 e0 05             	shl    $0x5,%eax
  80018f:	01 d0                	add    %edx,%eax
  800191:	c1 e0 04             	shl    $0x4,%eax
  800194:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800199:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80019e:	a1 20 40 80 00       	mov    0x804020,%eax
  8001a3:	8a 40 10             	mov    0x10(%eax),%al
  8001a6:	84 c0                	test   %al,%al
  8001a8:	74 0d                	je     8001b7 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001aa:	a1 20 40 80 00       	mov    0x804020,%eax
  8001af:	83 c0 10             	add    $0x10,%eax
  8001b2:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001b7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001bb:	7e 0a                	jle    8001c7 <libmain+0x59>
		binaryname = argv[0];
  8001bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001c0:	8b 00                	mov    (%eax),%eax
  8001c2:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8001c7:	83 ec 08             	sub    $0x8,%esp
  8001ca:	ff 75 0c             	pushl  0xc(%ebp)
  8001cd:	ff 75 08             	pushl  0x8(%ebp)
  8001d0:	e8 63 fe ff ff       	call   800038 <_main>
  8001d5:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001d8:	a1 00 40 80 00       	mov    0x804000,%eax
  8001dd:	85 c0                	test   %eax,%eax
  8001df:	0f 84 d3 01 00 00    	je     8003b8 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001e5:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001eb:	bb ff 33 80 00       	mov    $0x8033ff,%ebx
  8001f0:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001f5:	89 c7                	mov    %eax,%edi
  8001f7:	89 de                	mov    %ebx,%esi
  8001f9:	89 d1                	mov    %edx,%ecx
  8001fb:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001fd:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800203:	b9 56 00 00 00       	mov    $0x56,%ecx
  800208:	b0 00                	mov    $0x0,%al
  80020a:	89 d7                	mov    %edx,%edi
  80020c:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80020e:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800215:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800218:	83 ec 08             	sub    $0x8,%esp
  80021b:	50                   	push   %eax
  80021c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800222:	50                   	push   %eax
  800223:	e8 b9 24 00 00       	call   8026e1 <sys_utilities>
  800228:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80022b:	e8 39 20 00 00       	call   802269 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800230:	83 ec 0c             	sub    $0xc,%esp
  800233:	68 9c 32 80 00       	push   $0x80329c
  800238:	e8 7b 04 00 00       	call   8006b8 <cprintf>
  80023d:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800240:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800243:	85 c0                	test   %eax,%eax
  800245:	74 58                	je     80029f <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800247:	e8 b3 24 00 00       	call   8026ff <sys_get_optimal_num_faults>
  80024c:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80024f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800255:	bb 63 34 80 00       	mov    $0x803463,%ebx
  80025a:	ba 11 00 00 00       	mov    $0x11,%edx
  80025f:	89 c7                	mov    %eax,%edi
  800261:	89 de                	mov    %ebx,%esi
  800263:	89 d1                	mov    %edx,%ecx
  800265:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800267:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80026a:	b9 53 00 00 00       	mov    $0x53,%ecx
  80026f:	b0 00                	mov    $0x0,%al
  800271:	89 d7                	mov    %edx,%edi
  800273:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800275:	83 ec 08             	sub    $0x8,%esp
  800278:	ff 75 dc             	pushl  -0x24(%ebp)
  80027b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800281:	50                   	push   %eax
  800282:	e8 5a 24 00 00       	call   8026e1 <sys_utilities>
  800287:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80028a:	83 ec 08             	sub    $0x8,%esp
  80028d:	ff 75 dc             	pushl  -0x24(%ebp)
  800290:	68 c4 32 80 00       	push   $0x8032c4
  800295:	e8 1e 04 00 00       	call   8006b8 <cprintf>
  80029a:	83 c4 10             	add    $0x10,%esp
  80029d:	eb 59                	jmp    8002f8 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80029f:	a1 20 40 80 00       	mov    0x804020,%eax
  8002a4:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8002aa:	a1 20 40 80 00       	mov    0x804020,%eax
  8002af:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002b5:	83 ec 04             	sub    $0x4,%esp
  8002b8:	52                   	push   %edx
  8002b9:	50                   	push   %eax
  8002ba:	68 e8 32 80 00       	push   $0x8032e8
  8002bf:	e8 f4 03 00 00       	call   8006b8 <cprintf>
  8002c4:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002c7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002cc:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8002d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d7:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002dd:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e2:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002e8:	51                   	push   %ecx
  8002e9:	52                   	push   %edx
  8002ea:	50                   	push   %eax
  8002eb:	68 14 33 80 00       	push   $0x803314
  8002f0:	e8 c3 03 00 00       	call   8006b8 <cprintf>
  8002f5:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002f8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fd:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800303:	83 ec 08             	sub    $0x8,%esp
  800306:	50                   	push   %eax
  800307:	68 71 33 80 00       	push   $0x803371
  80030c:	e8 a7 03 00 00       	call   8006b8 <cprintf>
  800311:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800314:	83 ec 0c             	sub    $0xc,%esp
  800317:	68 8a 33 80 00       	push   $0x80338a
  80031c:	e8 97 03 00 00       	call   8006b8 <cprintf>
  800321:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800324:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80032b:	eb 28                	jmp    800355 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80032d:	a1 20 40 80 00       	mov    0x804020,%eax
  800332:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800335:	81 c2 74 04 00 00    	add    $0x474,%edx
  80033b:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80033e:	83 ec 04             	sub    $0x4,%esp
  800341:	50                   	push   %eax
  800342:	ff 75 e4             	pushl  -0x1c(%ebp)
  800345:	68 a6 33 80 00       	push   $0x8033a6
  80034a:	e8 69 03 00 00       	call   8006b8 <cprintf>
  80034f:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800352:	ff 45 e4             	incl   -0x1c(%ebp)
  800355:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800359:	7e d2                	jle    80032d <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80035b:	83 ec 0c             	sub    $0xc,%esp
  80035e:	68 b5 33 80 00       	push   $0x8033b5
  800363:	e8 50 03 00 00       	call   8006b8 <cprintf>
  800368:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80036b:	a1 20 40 80 00       	mov    0x804020,%eax
  800370:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800376:	83 ec 08             	sub    $0x8,%esp
  800379:	50                   	push   %eax
  80037a:	68 bc 33 80 00       	push   $0x8033bc
  80037f:	e8 34 03 00 00       	call   8006b8 <cprintf>
  800384:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800387:	a1 20 40 80 00       	mov    0x804020,%eax
  80038c:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800392:	83 ec 08             	sub    $0x8,%esp
  800395:	50                   	push   %eax
  800396:	68 dc 33 80 00       	push   $0x8033dc
  80039b:	e8 18 03 00 00       	call   8006b8 <cprintf>
  8003a0:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003a3:	83 ec 0c             	sub    $0xc,%esp
  8003a6:	68 9c 32 80 00       	push   $0x80329c
  8003ab:	e8 08 03 00 00       	call   8006b8 <cprintf>
  8003b0:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003b3:	e8 cb 1e 00 00       	call   802283 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003b8:	e8 1f 00 00 00       	call   8003dc <exit>
}
  8003bd:	90                   	nop
  8003be:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003c1:	5b                   	pop    %ebx
  8003c2:	5e                   	pop    %esi
  8003c3:	5f                   	pop    %edi
  8003c4:	5d                   	pop    %ebp
  8003c5:	c3                   	ret    

008003c6 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003c6:	55                   	push   %ebp
  8003c7:	89 e5                	mov    %esp,%ebp
  8003c9:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003cc:	83 ec 0c             	sub    $0xc,%esp
  8003cf:	6a 00                	push   $0x0
  8003d1:	e8 d7 20 00 00       	call   8024ad <sys_destroy_env>
  8003d6:	83 c4 10             	add    $0x10,%esp
}
  8003d9:	90                   	nop
  8003da:	c9                   	leave  
  8003db:	c3                   	ret    

008003dc <exit>:

void
exit(void)
{
  8003dc:	55                   	push   %ebp
  8003dd:	89 e5                	mov    %esp,%ebp
  8003df:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003e2:	e8 2c 21 00 00       	call   802513 <sys_exit_env>
}
  8003e7:	90                   	nop
  8003e8:	c9                   	leave  
  8003e9:	c3                   	ret    

008003ea <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003ea:	55                   	push   %ebp
  8003eb:	89 e5                	mov    %esp,%ebp
  8003ed:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003f0:	8d 45 10             	lea    0x10(%ebp),%eax
  8003f3:	83 c0 04             	add    $0x4,%eax
  8003f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003f9:	a1 28 41 90 00       	mov    0x904128,%eax
  8003fe:	85 c0                	test   %eax,%eax
  800400:	74 16                	je     800418 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800402:	a1 28 41 90 00       	mov    0x904128,%eax
  800407:	83 ec 08             	sub    $0x8,%esp
  80040a:	50                   	push   %eax
  80040b:	68 c8 34 80 00       	push   $0x8034c8
  800410:	e8 a3 02 00 00       	call   8006b8 <cprintf>
  800415:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800418:	a1 04 40 80 00       	mov    0x804004,%eax
  80041d:	83 ec 0c             	sub    $0xc,%esp
  800420:	ff 75 0c             	pushl  0xc(%ebp)
  800423:	ff 75 08             	pushl  0x8(%ebp)
  800426:	50                   	push   %eax
  800427:	68 d0 34 80 00       	push   $0x8034d0
  80042c:	6a 74                	push   $0x74
  80042e:	e8 b2 02 00 00       	call   8006e5 <cprintf_colored>
  800433:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800436:	8b 45 10             	mov    0x10(%ebp),%eax
  800439:	83 ec 08             	sub    $0x8,%esp
  80043c:	ff 75 f4             	pushl  -0xc(%ebp)
  80043f:	50                   	push   %eax
  800440:	e8 04 02 00 00       	call   800649 <vcprintf>
  800445:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800448:	83 ec 08             	sub    $0x8,%esp
  80044b:	6a 00                	push   $0x0
  80044d:	68 f8 34 80 00       	push   $0x8034f8
  800452:	e8 f2 01 00 00       	call   800649 <vcprintf>
  800457:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80045a:	e8 7d ff ff ff       	call   8003dc <exit>

	// should not return here
	while (1) ;
  80045f:	eb fe                	jmp    80045f <_panic+0x75>

00800461 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800461:	55                   	push   %ebp
  800462:	89 e5                	mov    %esp,%ebp
  800464:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800467:	a1 20 40 80 00       	mov    0x804020,%eax
  80046c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800472:	8b 45 0c             	mov    0xc(%ebp),%eax
  800475:	39 c2                	cmp    %eax,%edx
  800477:	74 14                	je     80048d <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800479:	83 ec 04             	sub    $0x4,%esp
  80047c:	68 fc 34 80 00       	push   $0x8034fc
  800481:	6a 26                	push   $0x26
  800483:	68 48 35 80 00       	push   $0x803548
  800488:	e8 5d ff ff ff       	call   8003ea <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80048d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800494:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80049b:	e9 c5 00 00 00       	jmp    800565 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8004a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004a3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ad:	01 d0                	add    %edx,%eax
  8004af:	8b 00                	mov    (%eax),%eax
  8004b1:	85 c0                	test   %eax,%eax
  8004b3:	75 08                	jne    8004bd <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004b5:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004b8:	e9 a5 00 00 00       	jmp    800562 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004bd:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004c4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004cb:	eb 69                	jmp    800536 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004cd:	a1 20 40 80 00       	mov    0x804020,%eax
  8004d2:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004d8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004db:	89 d0                	mov    %edx,%eax
  8004dd:	01 c0                	add    %eax,%eax
  8004df:	01 d0                	add    %edx,%eax
  8004e1:	c1 e0 03             	shl    $0x3,%eax
  8004e4:	01 c8                	add    %ecx,%eax
  8004e6:	8a 40 04             	mov    0x4(%eax),%al
  8004e9:	84 c0                	test   %al,%al
  8004eb:	75 46                	jne    800533 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004ed:	a1 20 40 80 00       	mov    0x804020,%eax
  8004f2:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004f8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004fb:	89 d0                	mov    %edx,%eax
  8004fd:	01 c0                	add    %eax,%eax
  8004ff:	01 d0                	add    %edx,%eax
  800501:	c1 e0 03             	shl    $0x3,%eax
  800504:	01 c8                	add    %ecx,%eax
  800506:	8b 00                	mov    (%eax),%eax
  800508:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80050b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80050e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800513:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800515:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800518:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80051f:	8b 45 08             	mov    0x8(%ebp),%eax
  800522:	01 c8                	add    %ecx,%eax
  800524:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800526:	39 c2                	cmp    %eax,%edx
  800528:	75 09                	jne    800533 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80052a:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800531:	eb 15                	jmp    800548 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800533:	ff 45 e8             	incl   -0x18(%ebp)
  800536:	a1 20 40 80 00       	mov    0x804020,%eax
  80053b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800541:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800544:	39 c2                	cmp    %eax,%edx
  800546:	77 85                	ja     8004cd <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800548:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80054c:	75 14                	jne    800562 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80054e:	83 ec 04             	sub    $0x4,%esp
  800551:	68 54 35 80 00       	push   $0x803554
  800556:	6a 3a                	push   $0x3a
  800558:	68 48 35 80 00       	push   $0x803548
  80055d:	e8 88 fe ff ff       	call   8003ea <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800562:	ff 45 f0             	incl   -0x10(%ebp)
  800565:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800568:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80056b:	0f 8c 2f ff ff ff    	jl     8004a0 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800571:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800578:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80057f:	eb 26                	jmp    8005a7 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800581:	a1 20 40 80 00       	mov    0x804020,%eax
  800586:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80058c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80058f:	89 d0                	mov    %edx,%eax
  800591:	01 c0                	add    %eax,%eax
  800593:	01 d0                	add    %edx,%eax
  800595:	c1 e0 03             	shl    $0x3,%eax
  800598:	01 c8                	add    %ecx,%eax
  80059a:	8a 40 04             	mov    0x4(%eax),%al
  80059d:	3c 01                	cmp    $0x1,%al
  80059f:	75 03                	jne    8005a4 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8005a1:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005a4:	ff 45 e0             	incl   -0x20(%ebp)
  8005a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8005ac:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005b5:	39 c2                	cmp    %eax,%edx
  8005b7:	77 c8                	ja     800581 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005bc:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005bf:	74 14                	je     8005d5 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005c1:	83 ec 04             	sub    $0x4,%esp
  8005c4:	68 a8 35 80 00       	push   $0x8035a8
  8005c9:	6a 44                	push   $0x44
  8005cb:	68 48 35 80 00       	push   $0x803548
  8005d0:	e8 15 fe ff ff       	call   8003ea <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005d5:	90                   	nop
  8005d6:	c9                   	leave  
  8005d7:	c3                   	ret    

008005d8 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005d8:	55                   	push   %ebp
  8005d9:	89 e5                	mov    %esp,%ebp
  8005db:	53                   	push   %ebx
  8005dc:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e2:	8b 00                	mov    (%eax),%eax
  8005e4:	8d 48 01             	lea    0x1(%eax),%ecx
  8005e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005ea:	89 0a                	mov    %ecx,(%edx)
  8005ec:	8b 55 08             	mov    0x8(%ebp),%edx
  8005ef:	88 d1                	mov    %dl,%cl
  8005f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005f4:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005fb:	8b 00                	mov    (%eax),%eax
  8005fd:	3d ff 00 00 00       	cmp    $0xff,%eax
  800602:	75 30                	jne    800634 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800604:	8b 15 2c 41 90 00    	mov    0x90412c,%edx
  80060a:	a0 40 40 90 00       	mov    0x904040,%al
  80060f:	0f b6 c0             	movzbl %al,%eax
  800612:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800615:	8b 09                	mov    (%ecx),%ecx
  800617:	89 cb                	mov    %ecx,%ebx
  800619:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80061c:	83 c1 08             	add    $0x8,%ecx
  80061f:	52                   	push   %edx
  800620:	50                   	push   %eax
  800621:	53                   	push   %ebx
  800622:	51                   	push   %ecx
  800623:	e8 fd 1b 00 00       	call   802225 <sys_cputs>
  800628:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80062b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80062e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800634:	8b 45 0c             	mov    0xc(%ebp),%eax
  800637:	8b 40 04             	mov    0x4(%eax),%eax
  80063a:	8d 50 01             	lea    0x1(%eax),%edx
  80063d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800640:	89 50 04             	mov    %edx,0x4(%eax)
}
  800643:	90                   	nop
  800644:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800647:	c9                   	leave  
  800648:	c3                   	ret    

00800649 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800649:	55                   	push   %ebp
  80064a:	89 e5                	mov    %esp,%ebp
  80064c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800652:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800659:	00 00 00 
	b.cnt = 0;
  80065c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800663:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800666:	ff 75 0c             	pushl  0xc(%ebp)
  800669:	ff 75 08             	pushl  0x8(%ebp)
  80066c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800672:	50                   	push   %eax
  800673:	68 d8 05 80 00       	push   $0x8005d8
  800678:	e8 5a 02 00 00       	call   8008d7 <vprintfmt>
  80067d:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800680:	8b 15 2c 41 90 00    	mov    0x90412c,%edx
  800686:	a0 40 40 90 00       	mov    0x904040,%al
  80068b:	0f b6 c0             	movzbl %al,%eax
  80068e:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800694:	52                   	push   %edx
  800695:	50                   	push   %eax
  800696:	51                   	push   %ecx
  800697:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80069d:	83 c0 08             	add    $0x8,%eax
  8006a0:	50                   	push   %eax
  8006a1:	e8 7f 1b 00 00       	call   802225 <sys_cputs>
  8006a6:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006a9:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
	return b.cnt;
  8006b0:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006b6:	c9                   	leave  
  8006b7:	c3                   	ret    

008006b8 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006b8:	55                   	push   %ebp
  8006b9:	89 e5                	mov    %esp,%ebp
  8006bb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006be:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	va_start(ap, fmt);
  8006c5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ce:	83 ec 08             	sub    $0x8,%esp
  8006d1:	ff 75 f4             	pushl  -0xc(%ebp)
  8006d4:	50                   	push   %eax
  8006d5:	e8 6f ff ff ff       	call   800649 <vcprintf>
  8006da:	83 c4 10             	add    $0x10,%esp
  8006dd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006e3:	c9                   	leave  
  8006e4:	c3                   	ret    

008006e5 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006e5:	55                   	push   %ebp
  8006e6:	89 e5                	mov    %esp,%ebp
  8006e8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006eb:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f5:	c1 e0 08             	shl    $0x8,%eax
  8006f8:	a3 2c 41 90 00       	mov    %eax,0x90412c
	va_start(ap, fmt);
  8006fd:	8d 45 0c             	lea    0xc(%ebp),%eax
  800700:	83 c0 04             	add    $0x4,%eax
  800703:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800706:	8b 45 0c             	mov    0xc(%ebp),%eax
  800709:	83 ec 08             	sub    $0x8,%esp
  80070c:	ff 75 f4             	pushl  -0xc(%ebp)
  80070f:	50                   	push   %eax
  800710:	e8 34 ff ff ff       	call   800649 <vcprintf>
  800715:	83 c4 10             	add    $0x10,%esp
  800718:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80071b:	c7 05 2c 41 90 00 00 	movl   $0x700,0x90412c
  800722:	07 00 00 

	return cnt;
  800725:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800728:	c9                   	leave  
  800729:	c3                   	ret    

0080072a <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80072a:	55                   	push   %ebp
  80072b:	89 e5                	mov    %esp,%ebp
  80072d:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800730:	e8 34 1b 00 00       	call   802269 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800735:	8d 45 0c             	lea    0xc(%ebp),%eax
  800738:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80073b:	8b 45 08             	mov    0x8(%ebp),%eax
  80073e:	83 ec 08             	sub    $0x8,%esp
  800741:	ff 75 f4             	pushl  -0xc(%ebp)
  800744:	50                   	push   %eax
  800745:	e8 ff fe ff ff       	call   800649 <vcprintf>
  80074a:	83 c4 10             	add    $0x10,%esp
  80074d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800750:	e8 2e 1b 00 00       	call   802283 <sys_unlock_cons>
	return cnt;
  800755:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800758:	c9                   	leave  
  800759:	c3                   	ret    

0080075a <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80075a:	55                   	push   %ebp
  80075b:	89 e5                	mov    %esp,%ebp
  80075d:	53                   	push   %ebx
  80075e:	83 ec 14             	sub    $0x14,%esp
  800761:	8b 45 10             	mov    0x10(%ebp),%eax
  800764:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800767:	8b 45 14             	mov    0x14(%ebp),%eax
  80076a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80076d:	8b 45 18             	mov    0x18(%ebp),%eax
  800770:	ba 00 00 00 00       	mov    $0x0,%edx
  800775:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800778:	77 55                	ja     8007cf <printnum+0x75>
  80077a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80077d:	72 05                	jb     800784 <printnum+0x2a>
  80077f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800782:	77 4b                	ja     8007cf <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800784:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800787:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80078a:	8b 45 18             	mov    0x18(%ebp),%eax
  80078d:	ba 00 00 00 00       	mov    $0x0,%edx
  800792:	52                   	push   %edx
  800793:	50                   	push   %eax
  800794:	ff 75 f4             	pushl  -0xc(%ebp)
  800797:	ff 75 f0             	pushl  -0x10(%ebp)
  80079a:	e8 2d 28 00 00       	call   802fcc <__udivdi3>
  80079f:	83 c4 10             	add    $0x10,%esp
  8007a2:	83 ec 04             	sub    $0x4,%esp
  8007a5:	ff 75 20             	pushl  0x20(%ebp)
  8007a8:	53                   	push   %ebx
  8007a9:	ff 75 18             	pushl  0x18(%ebp)
  8007ac:	52                   	push   %edx
  8007ad:	50                   	push   %eax
  8007ae:	ff 75 0c             	pushl  0xc(%ebp)
  8007b1:	ff 75 08             	pushl  0x8(%ebp)
  8007b4:	e8 a1 ff ff ff       	call   80075a <printnum>
  8007b9:	83 c4 20             	add    $0x20,%esp
  8007bc:	eb 1a                	jmp    8007d8 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007be:	83 ec 08             	sub    $0x8,%esp
  8007c1:	ff 75 0c             	pushl  0xc(%ebp)
  8007c4:	ff 75 20             	pushl  0x20(%ebp)
  8007c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ca:	ff d0                	call   *%eax
  8007cc:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007cf:	ff 4d 1c             	decl   0x1c(%ebp)
  8007d2:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007d6:	7f e6                	jg     8007be <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007d8:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007db:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007e3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007e6:	53                   	push   %ebx
  8007e7:	51                   	push   %ecx
  8007e8:	52                   	push   %edx
  8007e9:	50                   	push   %eax
  8007ea:	e8 ed 28 00 00       	call   8030dc <__umoddi3>
  8007ef:	83 c4 10             	add    $0x10,%esp
  8007f2:	05 14 38 80 00       	add    $0x803814,%eax
  8007f7:	8a 00                	mov    (%eax),%al
  8007f9:	0f be c0             	movsbl %al,%eax
  8007fc:	83 ec 08             	sub    $0x8,%esp
  8007ff:	ff 75 0c             	pushl  0xc(%ebp)
  800802:	50                   	push   %eax
  800803:	8b 45 08             	mov    0x8(%ebp),%eax
  800806:	ff d0                	call   *%eax
  800808:	83 c4 10             	add    $0x10,%esp
}
  80080b:	90                   	nop
  80080c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80080f:	c9                   	leave  
  800810:	c3                   	ret    

00800811 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800811:	55                   	push   %ebp
  800812:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800814:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800818:	7e 1c                	jle    800836 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80081a:	8b 45 08             	mov    0x8(%ebp),%eax
  80081d:	8b 00                	mov    (%eax),%eax
  80081f:	8d 50 08             	lea    0x8(%eax),%edx
  800822:	8b 45 08             	mov    0x8(%ebp),%eax
  800825:	89 10                	mov    %edx,(%eax)
  800827:	8b 45 08             	mov    0x8(%ebp),%eax
  80082a:	8b 00                	mov    (%eax),%eax
  80082c:	83 e8 08             	sub    $0x8,%eax
  80082f:	8b 50 04             	mov    0x4(%eax),%edx
  800832:	8b 00                	mov    (%eax),%eax
  800834:	eb 40                	jmp    800876 <getuint+0x65>
	else if (lflag)
  800836:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80083a:	74 1e                	je     80085a <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80083c:	8b 45 08             	mov    0x8(%ebp),%eax
  80083f:	8b 00                	mov    (%eax),%eax
  800841:	8d 50 04             	lea    0x4(%eax),%edx
  800844:	8b 45 08             	mov    0x8(%ebp),%eax
  800847:	89 10                	mov    %edx,(%eax)
  800849:	8b 45 08             	mov    0x8(%ebp),%eax
  80084c:	8b 00                	mov    (%eax),%eax
  80084e:	83 e8 04             	sub    $0x4,%eax
  800851:	8b 00                	mov    (%eax),%eax
  800853:	ba 00 00 00 00       	mov    $0x0,%edx
  800858:	eb 1c                	jmp    800876 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80085a:	8b 45 08             	mov    0x8(%ebp),%eax
  80085d:	8b 00                	mov    (%eax),%eax
  80085f:	8d 50 04             	lea    0x4(%eax),%edx
  800862:	8b 45 08             	mov    0x8(%ebp),%eax
  800865:	89 10                	mov    %edx,(%eax)
  800867:	8b 45 08             	mov    0x8(%ebp),%eax
  80086a:	8b 00                	mov    (%eax),%eax
  80086c:	83 e8 04             	sub    $0x4,%eax
  80086f:	8b 00                	mov    (%eax),%eax
  800871:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800876:	5d                   	pop    %ebp
  800877:	c3                   	ret    

00800878 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800878:	55                   	push   %ebp
  800879:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80087b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80087f:	7e 1c                	jle    80089d <getint+0x25>
		return va_arg(*ap, long long);
  800881:	8b 45 08             	mov    0x8(%ebp),%eax
  800884:	8b 00                	mov    (%eax),%eax
  800886:	8d 50 08             	lea    0x8(%eax),%edx
  800889:	8b 45 08             	mov    0x8(%ebp),%eax
  80088c:	89 10                	mov    %edx,(%eax)
  80088e:	8b 45 08             	mov    0x8(%ebp),%eax
  800891:	8b 00                	mov    (%eax),%eax
  800893:	83 e8 08             	sub    $0x8,%eax
  800896:	8b 50 04             	mov    0x4(%eax),%edx
  800899:	8b 00                	mov    (%eax),%eax
  80089b:	eb 38                	jmp    8008d5 <getint+0x5d>
	else if (lflag)
  80089d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008a1:	74 1a                	je     8008bd <getint+0x45>
		return va_arg(*ap, long);
  8008a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a6:	8b 00                	mov    (%eax),%eax
  8008a8:	8d 50 04             	lea    0x4(%eax),%edx
  8008ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ae:	89 10                	mov    %edx,(%eax)
  8008b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b3:	8b 00                	mov    (%eax),%eax
  8008b5:	83 e8 04             	sub    $0x4,%eax
  8008b8:	8b 00                	mov    (%eax),%eax
  8008ba:	99                   	cltd   
  8008bb:	eb 18                	jmp    8008d5 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c0:	8b 00                	mov    (%eax),%eax
  8008c2:	8d 50 04             	lea    0x4(%eax),%edx
  8008c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c8:	89 10                	mov    %edx,(%eax)
  8008ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cd:	8b 00                	mov    (%eax),%eax
  8008cf:	83 e8 04             	sub    $0x4,%eax
  8008d2:	8b 00                	mov    (%eax),%eax
  8008d4:	99                   	cltd   
}
  8008d5:	5d                   	pop    %ebp
  8008d6:	c3                   	ret    

008008d7 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008d7:	55                   	push   %ebp
  8008d8:	89 e5                	mov    %esp,%ebp
  8008da:	56                   	push   %esi
  8008db:	53                   	push   %ebx
  8008dc:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008df:	eb 17                	jmp    8008f8 <vprintfmt+0x21>
			if (ch == '\0')
  8008e1:	85 db                	test   %ebx,%ebx
  8008e3:	0f 84 c1 03 00 00    	je     800caa <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008e9:	83 ec 08             	sub    $0x8,%esp
  8008ec:	ff 75 0c             	pushl  0xc(%ebp)
  8008ef:	53                   	push   %ebx
  8008f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f3:	ff d0                	call   *%eax
  8008f5:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8008fb:	8d 50 01             	lea    0x1(%eax),%edx
  8008fe:	89 55 10             	mov    %edx,0x10(%ebp)
  800901:	8a 00                	mov    (%eax),%al
  800903:	0f b6 d8             	movzbl %al,%ebx
  800906:	83 fb 25             	cmp    $0x25,%ebx
  800909:	75 d6                	jne    8008e1 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80090b:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80090f:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800916:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80091d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800924:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80092b:	8b 45 10             	mov    0x10(%ebp),%eax
  80092e:	8d 50 01             	lea    0x1(%eax),%edx
  800931:	89 55 10             	mov    %edx,0x10(%ebp)
  800934:	8a 00                	mov    (%eax),%al
  800936:	0f b6 d8             	movzbl %al,%ebx
  800939:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80093c:	83 f8 5b             	cmp    $0x5b,%eax
  80093f:	0f 87 3d 03 00 00    	ja     800c82 <vprintfmt+0x3ab>
  800945:	8b 04 85 38 38 80 00 	mov    0x803838(,%eax,4),%eax
  80094c:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80094e:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800952:	eb d7                	jmp    80092b <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800954:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800958:	eb d1                	jmp    80092b <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80095a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800961:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800964:	89 d0                	mov    %edx,%eax
  800966:	c1 e0 02             	shl    $0x2,%eax
  800969:	01 d0                	add    %edx,%eax
  80096b:	01 c0                	add    %eax,%eax
  80096d:	01 d8                	add    %ebx,%eax
  80096f:	83 e8 30             	sub    $0x30,%eax
  800972:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800975:	8b 45 10             	mov    0x10(%ebp),%eax
  800978:	8a 00                	mov    (%eax),%al
  80097a:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80097d:	83 fb 2f             	cmp    $0x2f,%ebx
  800980:	7e 3e                	jle    8009c0 <vprintfmt+0xe9>
  800982:	83 fb 39             	cmp    $0x39,%ebx
  800985:	7f 39                	jg     8009c0 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800987:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80098a:	eb d5                	jmp    800961 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80098c:	8b 45 14             	mov    0x14(%ebp),%eax
  80098f:	83 c0 04             	add    $0x4,%eax
  800992:	89 45 14             	mov    %eax,0x14(%ebp)
  800995:	8b 45 14             	mov    0x14(%ebp),%eax
  800998:	83 e8 04             	sub    $0x4,%eax
  80099b:	8b 00                	mov    (%eax),%eax
  80099d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8009a0:	eb 1f                	jmp    8009c1 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8009a2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009a6:	79 83                	jns    80092b <vprintfmt+0x54>
				width = 0;
  8009a8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8009af:	e9 77 ff ff ff       	jmp    80092b <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009b4:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009bb:	e9 6b ff ff ff       	jmp    80092b <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009c0:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009c1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009c5:	0f 89 60 ff ff ff    	jns    80092b <vprintfmt+0x54>
				width = precision, precision = -1;
  8009cb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009ce:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009d1:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009d8:	e9 4e ff ff ff       	jmp    80092b <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009dd:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009e0:	e9 46 ff ff ff       	jmp    80092b <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8009e8:	83 c0 04             	add    $0x4,%eax
  8009eb:	89 45 14             	mov    %eax,0x14(%ebp)
  8009ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8009f1:	83 e8 04             	sub    $0x4,%eax
  8009f4:	8b 00                	mov    (%eax),%eax
  8009f6:	83 ec 08             	sub    $0x8,%esp
  8009f9:	ff 75 0c             	pushl  0xc(%ebp)
  8009fc:	50                   	push   %eax
  8009fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800a00:	ff d0                	call   *%eax
  800a02:	83 c4 10             	add    $0x10,%esp
			break;
  800a05:	e9 9b 02 00 00       	jmp    800ca5 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a0a:	8b 45 14             	mov    0x14(%ebp),%eax
  800a0d:	83 c0 04             	add    $0x4,%eax
  800a10:	89 45 14             	mov    %eax,0x14(%ebp)
  800a13:	8b 45 14             	mov    0x14(%ebp),%eax
  800a16:	83 e8 04             	sub    $0x4,%eax
  800a19:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a1b:	85 db                	test   %ebx,%ebx
  800a1d:	79 02                	jns    800a21 <vprintfmt+0x14a>
				err = -err;
  800a1f:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a21:	83 fb 64             	cmp    $0x64,%ebx
  800a24:	7f 0b                	jg     800a31 <vprintfmt+0x15a>
  800a26:	8b 34 9d 80 36 80 00 	mov    0x803680(,%ebx,4),%esi
  800a2d:	85 f6                	test   %esi,%esi
  800a2f:	75 19                	jne    800a4a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a31:	53                   	push   %ebx
  800a32:	68 25 38 80 00       	push   $0x803825
  800a37:	ff 75 0c             	pushl  0xc(%ebp)
  800a3a:	ff 75 08             	pushl  0x8(%ebp)
  800a3d:	e8 70 02 00 00       	call   800cb2 <printfmt>
  800a42:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a45:	e9 5b 02 00 00       	jmp    800ca5 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a4a:	56                   	push   %esi
  800a4b:	68 2e 38 80 00       	push   $0x80382e
  800a50:	ff 75 0c             	pushl  0xc(%ebp)
  800a53:	ff 75 08             	pushl  0x8(%ebp)
  800a56:	e8 57 02 00 00       	call   800cb2 <printfmt>
  800a5b:	83 c4 10             	add    $0x10,%esp
			break;
  800a5e:	e9 42 02 00 00       	jmp    800ca5 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a63:	8b 45 14             	mov    0x14(%ebp),%eax
  800a66:	83 c0 04             	add    $0x4,%eax
  800a69:	89 45 14             	mov    %eax,0x14(%ebp)
  800a6c:	8b 45 14             	mov    0x14(%ebp),%eax
  800a6f:	83 e8 04             	sub    $0x4,%eax
  800a72:	8b 30                	mov    (%eax),%esi
  800a74:	85 f6                	test   %esi,%esi
  800a76:	75 05                	jne    800a7d <vprintfmt+0x1a6>
				p = "(null)";
  800a78:	be 31 38 80 00       	mov    $0x803831,%esi
			if (width > 0 && padc != '-')
  800a7d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a81:	7e 6d                	jle    800af0 <vprintfmt+0x219>
  800a83:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a87:	74 67                	je     800af0 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a89:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a8c:	83 ec 08             	sub    $0x8,%esp
  800a8f:	50                   	push   %eax
  800a90:	56                   	push   %esi
  800a91:	e8 1e 03 00 00       	call   800db4 <strnlen>
  800a96:	83 c4 10             	add    $0x10,%esp
  800a99:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a9c:	eb 16                	jmp    800ab4 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a9e:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800aa2:	83 ec 08             	sub    $0x8,%esp
  800aa5:	ff 75 0c             	pushl  0xc(%ebp)
  800aa8:	50                   	push   %eax
  800aa9:	8b 45 08             	mov    0x8(%ebp),%eax
  800aac:	ff d0                	call   *%eax
  800aae:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800ab1:	ff 4d e4             	decl   -0x1c(%ebp)
  800ab4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ab8:	7f e4                	jg     800a9e <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aba:	eb 34                	jmp    800af0 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800abc:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800ac0:	74 1c                	je     800ade <vprintfmt+0x207>
  800ac2:	83 fb 1f             	cmp    $0x1f,%ebx
  800ac5:	7e 05                	jle    800acc <vprintfmt+0x1f5>
  800ac7:	83 fb 7e             	cmp    $0x7e,%ebx
  800aca:	7e 12                	jle    800ade <vprintfmt+0x207>
					putch('?', putdat);
  800acc:	83 ec 08             	sub    $0x8,%esp
  800acf:	ff 75 0c             	pushl  0xc(%ebp)
  800ad2:	6a 3f                	push   $0x3f
  800ad4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad7:	ff d0                	call   *%eax
  800ad9:	83 c4 10             	add    $0x10,%esp
  800adc:	eb 0f                	jmp    800aed <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800ade:	83 ec 08             	sub    $0x8,%esp
  800ae1:	ff 75 0c             	pushl  0xc(%ebp)
  800ae4:	53                   	push   %ebx
  800ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae8:	ff d0                	call   *%eax
  800aea:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aed:	ff 4d e4             	decl   -0x1c(%ebp)
  800af0:	89 f0                	mov    %esi,%eax
  800af2:	8d 70 01             	lea    0x1(%eax),%esi
  800af5:	8a 00                	mov    (%eax),%al
  800af7:	0f be d8             	movsbl %al,%ebx
  800afa:	85 db                	test   %ebx,%ebx
  800afc:	74 24                	je     800b22 <vprintfmt+0x24b>
  800afe:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b02:	78 b8                	js     800abc <vprintfmt+0x1e5>
  800b04:	ff 4d e0             	decl   -0x20(%ebp)
  800b07:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b0b:	79 af                	jns    800abc <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b0d:	eb 13                	jmp    800b22 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b0f:	83 ec 08             	sub    $0x8,%esp
  800b12:	ff 75 0c             	pushl  0xc(%ebp)
  800b15:	6a 20                	push   $0x20
  800b17:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1a:	ff d0                	call   *%eax
  800b1c:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b1f:	ff 4d e4             	decl   -0x1c(%ebp)
  800b22:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b26:	7f e7                	jg     800b0f <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b28:	e9 78 01 00 00       	jmp    800ca5 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b2d:	83 ec 08             	sub    $0x8,%esp
  800b30:	ff 75 e8             	pushl  -0x18(%ebp)
  800b33:	8d 45 14             	lea    0x14(%ebp),%eax
  800b36:	50                   	push   %eax
  800b37:	e8 3c fd ff ff       	call   800878 <getint>
  800b3c:	83 c4 10             	add    $0x10,%esp
  800b3f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b42:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b45:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b48:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b4b:	85 d2                	test   %edx,%edx
  800b4d:	79 23                	jns    800b72 <vprintfmt+0x29b>
				putch('-', putdat);
  800b4f:	83 ec 08             	sub    $0x8,%esp
  800b52:	ff 75 0c             	pushl  0xc(%ebp)
  800b55:	6a 2d                	push   $0x2d
  800b57:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5a:	ff d0                	call   *%eax
  800b5c:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b62:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b65:	f7 d8                	neg    %eax
  800b67:	83 d2 00             	adc    $0x0,%edx
  800b6a:	f7 da                	neg    %edx
  800b6c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b6f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b72:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b79:	e9 bc 00 00 00       	jmp    800c3a <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b7e:	83 ec 08             	sub    $0x8,%esp
  800b81:	ff 75 e8             	pushl  -0x18(%ebp)
  800b84:	8d 45 14             	lea    0x14(%ebp),%eax
  800b87:	50                   	push   %eax
  800b88:	e8 84 fc ff ff       	call   800811 <getuint>
  800b8d:	83 c4 10             	add    $0x10,%esp
  800b90:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b93:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b96:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b9d:	e9 98 00 00 00       	jmp    800c3a <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ba2:	83 ec 08             	sub    $0x8,%esp
  800ba5:	ff 75 0c             	pushl  0xc(%ebp)
  800ba8:	6a 58                	push   $0x58
  800baa:	8b 45 08             	mov    0x8(%ebp),%eax
  800bad:	ff d0                	call   *%eax
  800baf:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bb2:	83 ec 08             	sub    $0x8,%esp
  800bb5:	ff 75 0c             	pushl  0xc(%ebp)
  800bb8:	6a 58                	push   $0x58
  800bba:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbd:	ff d0                	call   *%eax
  800bbf:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bc2:	83 ec 08             	sub    $0x8,%esp
  800bc5:	ff 75 0c             	pushl  0xc(%ebp)
  800bc8:	6a 58                	push   $0x58
  800bca:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcd:	ff d0                	call   *%eax
  800bcf:	83 c4 10             	add    $0x10,%esp
			break;
  800bd2:	e9 ce 00 00 00       	jmp    800ca5 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800bd7:	83 ec 08             	sub    $0x8,%esp
  800bda:	ff 75 0c             	pushl  0xc(%ebp)
  800bdd:	6a 30                	push   $0x30
  800bdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800be2:	ff d0                	call   *%eax
  800be4:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800be7:	83 ec 08             	sub    $0x8,%esp
  800bea:	ff 75 0c             	pushl  0xc(%ebp)
  800bed:	6a 78                	push   $0x78
  800bef:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf2:	ff d0                	call   *%eax
  800bf4:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bf7:	8b 45 14             	mov    0x14(%ebp),%eax
  800bfa:	83 c0 04             	add    $0x4,%eax
  800bfd:	89 45 14             	mov    %eax,0x14(%ebp)
  800c00:	8b 45 14             	mov    0x14(%ebp),%eax
  800c03:	83 e8 04             	sub    $0x4,%eax
  800c06:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c08:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c0b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c12:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c19:	eb 1f                	jmp    800c3a <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c1b:	83 ec 08             	sub    $0x8,%esp
  800c1e:	ff 75 e8             	pushl  -0x18(%ebp)
  800c21:	8d 45 14             	lea    0x14(%ebp),%eax
  800c24:	50                   	push   %eax
  800c25:	e8 e7 fb ff ff       	call   800811 <getuint>
  800c2a:	83 c4 10             	add    $0x10,%esp
  800c2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c30:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c33:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c3a:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c3e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c41:	83 ec 04             	sub    $0x4,%esp
  800c44:	52                   	push   %edx
  800c45:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c48:	50                   	push   %eax
  800c49:	ff 75 f4             	pushl  -0xc(%ebp)
  800c4c:	ff 75 f0             	pushl  -0x10(%ebp)
  800c4f:	ff 75 0c             	pushl  0xc(%ebp)
  800c52:	ff 75 08             	pushl  0x8(%ebp)
  800c55:	e8 00 fb ff ff       	call   80075a <printnum>
  800c5a:	83 c4 20             	add    $0x20,%esp
			break;
  800c5d:	eb 46                	jmp    800ca5 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c5f:	83 ec 08             	sub    $0x8,%esp
  800c62:	ff 75 0c             	pushl  0xc(%ebp)
  800c65:	53                   	push   %ebx
  800c66:	8b 45 08             	mov    0x8(%ebp),%eax
  800c69:	ff d0                	call   *%eax
  800c6b:	83 c4 10             	add    $0x10,%esp
			break;
  800c6e:	eb 35                	jmp    800ca5 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c70:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
			break;
  800c77:	eb 2c                	jmp    800ca5 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c79:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
			break;
  800c80:	eb 23                	jmp    800ca5 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c82:	83 ec 08             	sub    $0x8,%esp
  800c85:	ff 75 0c             	pushl  0xc(%ebp)
  800c88:	6a 25                	push   $0x25
  800c8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8d:	ff d0                	call   *%eax
  800c8f:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c92:	ff 4d 10             	decl   0x10(%ebp)
  800c95:	eb 03                	jmp    800c9a <vprintfmt+0x3c3>
  800c97:	ff 4d 10             	decl   0x10(%ebp)
  800c9a:	8b 45 10             	mov    0x10(%ebp),%eax
  800c9d:	48                   	dec    %eax
  800c9e:	8a 00                	mov    (%eax),%al
  800ca0:	3c 25                	cmp    $0x25,%al
  800ca2:	75 f3                	jne    800c97 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ca4:	90                   	nop
		}
	}
  800ca5:	e9 35 fc ff ff       	jmp    8008df <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800caa:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800cab:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800cae:	5b                   	pop    %ebx
  800caf:	5e                   	pop    %esi
  800cb0:	5d                   	pop    %ebp
  800cb1:	c3                   	ret    

00800cb2 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800cb2:	55                   	push   %ebp
  800cb3:	89 e5                	mov    %esp,%ebp
  800cb5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800cb8:	8d 45 10             	lea    0x10(%ebp),%eax
  800cbb:	83 c0 04             	add    $0x4,%eax
  800cbe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800cc1:	8b 45 10             	mov    0x10(%ebp),%eax
  800cc4:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc7:	50                   	push   %eax
  800cc8:	ff 75 0c             	pushl  0xc(%ebp)
  800ccb:	ff 75 08             	pushl  0x8(%ebp)
  800cce:	e8 04 fc ff ff       	call   8008d7 <vprintfmt>
  800cd3:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800cd6:	90                   	nop
  800cd7:	c9                   	leave  
  800cd8:	c3                   	ret    

00800cd9 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800cd9:	55                   	push   %ebp
  800cda:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cdf:	8b 40 08             	mov    0x8(%eax),%eax
  800ce2:	8d 50 01             	lea    0x1(%eax),%edx
  800ce5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce8:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800ceb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cee:	8b 10                	mov    (%eax),%edx
  800cf0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf3:	8b 40 04             	mov    0x4(%eax),%eax
  800cf6:	39 c2                	cmp    %eax,%edx
  800cf8:	73 12                	jae    800d0c <sprintputch+0x33>
		*b->buf++ = ch;
  800cfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cfd:	8b 00                	mov    (%eax),%eax
  800cff:	8d 48 01             	lea    0x1(%eax),%ecx
  800d02:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d05:	89 0a                	mov    %ecx,(%edx)
  800d07:	8b 55 08             	mov    0x8(%ebp),%edx
  800d0a:	88 10                	mov    %dl,(%eax)
}
  800d0c:	90                   	nop
  800d0d:	5d                   	pop    %ebp
  800d0e:	c3                   	ret    

00800d0f <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d0f:	55                   	push   %ebp
  800d10:	89 e5                	mov    %esp,%ebp
  800d12:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d15:	8b 45 08             	mov    0x8(%ebp),%eax
  800d18:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d21:	8b 45 08             	mov    0x8(%ebp),%eax
  800d24:	01 d0                	add    %edx,%eax
  800d26:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d29:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d30:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d34:	74 06                	je     800d3c <vsnprintf+0x2d>
  800d36:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d3a:	7f 07                	jg     800d43 <vsnprintf+0x34>
		return -E_INVAL;
  800d3c:	b8 03 00 00 00       	mov    $0x3,%eax
  800d41:	eb 20                	jmp    800d63 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d43:	ff 75 14             	pushl  0x14(%ebp)
  800d46:	ff 75 10             	pushl  0x10(%ebp)
  800d49:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d4c:	50                   	push   %eax
  800d4d:	68 d9 0c 80 00       	push   $0x800cd9
  800d52:	e8 80 fb ff ff       	call   8008d7 <vprintfmt>
  800d57:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d5a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d5d:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d60:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d63:	c9                   	leave  
  800d64:	c3                   	ret    

00800d65 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d65:	55                   	push   %ebp
  800d66:	89 e5                	mov    %esp,%ebp
  800d68:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d6b:	8d 45 10             	lea    0x10(%ebp),%eax
  800d6e:	83 c0 04             	add    $0x4,%eax
  800d71:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d74:	8b 45 10             	mov    0x10(%ebp),%eax
  800d77:	ff 75 f4             	pushl  -0xc(%ebp)
  800d7a:	50                   	push   %eax
  800d7b:	ff 75 0c             	pushl  0xc(%ebp)
  800d7e:	ff 75 08             	pushl  0x8(%ebp)
  800d81:	e8 89 ff ff ff       	call   800d0f <vsnprintf>
  800d86:	83 c4 10             	add    $0x10,%esp
  800d89:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d8f:	c9                   	leave  
  800d90:	c3                   	ret    

00800d91 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d91:	55                   	push   %ebp
  800d92:	89 e5                	mov    %esp,%ebp
  800d94:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d97:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d9e:	eb 06                	jmp    800da6 <strlen+0x15>
		n++;
  800da0:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800da3:	ff 45 08             	incl   0x8(%ebp)
  800da6:	8b 45 08             	mov    0x8(%ebp),%eax
  800da9:	8a 00                	mov    (%eax),%al
  800dab:	84 c0                	test   %al,%al
  800dad:	75 f1                	jne    800da0 <strlen+0xf>
		n++;
	return n;
  800daf:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800db2:	c9                   	leave  
  800db3:	c3                   	ret    

00800db4 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800db4:	55                   	push   %ebp
  800db5:	89 e5                	mov    %esp,%ebp
  800db7:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dc1:	eb 09                	jmp    800dcc <strnlen+0x18>
		n++;
  800dc3:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dc6:	ff 45 08             	incl   0x8(%ebp)
  800dc9:	ff 4d 0c             	decl   0xc(%ebp)
  800dcc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dd0:	74 09                	je     800ddb <strnlen+0x27>
  800dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd5:	8a 00                	mov    (%eax),%al
  800dd7:	84 c0                	test   %al,%al
  800dd9:	75 e8                	jne    800dc3 <strnlen+0xf>
		n++;
	return n;
  800ddb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dde:	c9                   	leave  
  800ddf:	c3                   	ret    

00800de0 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800de0:	55                   	push   %ebp
  800de1:	89 e5                	mov    %esp,%ebp
  800de3:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800de6:	8b 45 08             	mov    0x8(%ebp),%eax
  800de9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800dec:	90                   	nop
  800ded:	8b 45 08             	mov    0x8(%ebp),%eax
  800df0:	8d 50 01             	lea    0x1(%eax),%edx
  800df3:	89 55 08             	mov    %edx,0x8(%ebp)
  800df6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800df9:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dfc:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dff:	8a 12                	mov    (%edx),%dl
  800e01:	88 10                	mov    %dl,(%eax)
  800e03:	8a 00                	mov    (%eax),%al
  800e05:	84 c0                	test   %al,%al
  800e07:	75 e4                	jne    800ded <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e09:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e0c:	c9                   	leave  
  800e0d:	c3                   	ret    

00800e0e <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e0e:	55                   	push   %ebp
  800e0f:	89 e5                	mov    %esp,%ebp
  800e11:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e14:	8b 45 08             	mov    0x8(%ebp),%eax
  800e17:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e1a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e21:	eb 1f                	jmp    800e42 <strncpy+0x34>
		*dst++ = *src;
  800e23:	8b 45 08             	mov    0x8(%ebp),%eax
  800e26:	8d 50 01             	lea    0x1(%eax),%edx
  800e29:	89 55 08             	mov    %edx,0x8(%ebp)
  800e2c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e2f:	8a 12                	mov    (%edx),%dl
  800e31:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e33:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e36:	8a 00                	mov    (%eax),%al
  800e38:	84 c0                	test   %al,%al
  800e3a:	74 03                	je     800e3f <strncpy+0x31>
			src++;
  800e3c:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e3f:	ff 45 fc             	incl   -0x4(%ebp)
  800e42:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e45:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e48:	72 d9                	jb     800e23 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e4a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e4d:	c9                   	leave  
  800e4e:	c3                   	ret    

00800e4f <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e4f:	55                   	push   %ebp
  800e50:	89 e5                	mov    %esp,%ebp
  800e52:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e55:	8b 45 08             	mov    0x8(%ebp),%eax
  800e58:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e5b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e5f:	74 30                	je     800e91 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e61:	eb 16                	jmp    800e79 <strlcpy+0x2a>
			*dst++ = *src++;
  800e63:	8b 45 08             	mov    0x8(%ebp),%eax
  800e66:	8d 50 01             	lea    0x1(%eax),%edx
  800e69:	89 55 08             	mov    %edx,0x8(%ebp)
  800e6c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e6f:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e72:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e75:	8a 12                	mov    (%edx),%dl
  800e77:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e79:	ff 4d 10             	decl   0x10(%ebp)
  800e7c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e80:	74 09                	je     800e8b <strlcpy+0x3c>
  800e82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e85:	8a 00                	mov    (%eax),%al
  800e87:	84 c0                	test   %al,%al
  800e89:	75 d8                	jne    800e63 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8e:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e91:	8b 55 08             	mov    0x8(%ebp),%edx
  800e94:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e97:	29 c2                	sub    %eax,%edx
  800e99:	89 d0                	mov    %edx,%eax
}
  800e9b:	c9                   	leave  
  800e9c:	c3                   	ret    

00800e9d <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e9d:	55                   	push   %ebp
  800e9e:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ea0:	eb 06                	jmp    800ea8 <strcmp+0xb>
		p++, q++;
  800ea2:	ff 45 08             	incl   0x8(%ebp)
  800ea5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eab:	8a 00                	mov    (%eax),%al
  800ead:	84 c0                	test   %al,%al
  800eaf:	74 0e                	je     800ebf <strcmp+0x22>
  800eb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb4:	8a 10                	mov    (%eax),%dl
  800eb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb9:	8a 00                	mov    (%eax),%al
  800ebb:	38 c2                	cmp    %al,%dl
  800ebd:	74 e3                	je     800ea2 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ebf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec2:	8a 00                	mov    (%eax),%al
  800ec4:	0f b6 d0             	movzbl %al,%edx
  800ec7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eca:	8a 00                	mov    (%eax),%al
  800ecc:	0f b6 c0             	movzbl %al,%eax
  800ecf:	29 c2                	sub    %eax,%edx
  800ed1:	89 d0                	mov    %edx,%eax
}
  800ed3:	5d                   	pop    %ebp
  800ed4:	c3                   	ret    

00800ed5 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ed5:	55                   	push   %ebp
  800ed6:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ed8:	eb 09                	jmp    800ee3 <strncmp+0xe>
		n--, p++, q++;
  800eda:	ff 4d 10             	decl   0x10(%ebp)
  800edd:	ff 45 08             	incl   0x8(%ebp)
  800ee0:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ee3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee7:	74 17                	je     800f00 <strncmp+0x2b>
  800ee9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eec:	8a 00                	mov    (%eax),%al
  800eee:	84 c0                	test   %al,%al
  800ef0:	74 0e                	je     800f00 <strncmp+0x2b>
  800ef2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef5:	8a 10                	mov    (%eax),%dl
  800ef7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efa:	8a 00                	mov    (%eax),%al
  800efc:	38 c2                	cmp    %al,%dl
  800efe:	74 da                	je     800eda <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f00:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f04:	75 07                	jne    800f0d <strncmp+0x38>
		return 0;
  800f06:	b8 00 00 00 00       	mov    $0x0,%eax
  800f0b:	eb 14                	jmp    800f21 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f10:	8a 00                	mov    (%eax),%al
  800f12:	0f b6 d0             	movzbl %al,%edx
  800f15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f18:	8a 00                	mov    (%eax),%al
  800f1a:	0f b6 c0             	movzbl %al,%eax
  800f1d:	29 c2                	sub    %eax,%edx
  800f1f:	89 d0                	mov    %edx,%eax
}
  800f21:	5d                   	pop    %ebp
  800f22:	c3                   	ret    

00800f23 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f23:	55                   	push   %ebp
  800f24:	89 e5                	mov    %esp,%ebp
  800f26:	83 ec 04             	sub    $0x4,%esp
  800f29:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f2c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f2f:	eb 12                	jmp    800f43 <strchr+0x20>
		if (*s == c)
  800f31:	8b 45 08             	mov    0x8(%ebp),%eax
  800f34:	8a 00                	mov    (%eax),%al
  800f36:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f39:	75 05                	jne    800f40 <strchr+0x1d>
			return (char *) s;
  800f3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3e:	eb 11                	jmp    800f51 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f40:	ff 45 08             	incl   0x8(%ebp)
  800f43:	8b 45 08             	mov    0x8(%ebp),%eax
  800f46:	8a 00                	mov    (%eax),%al
  800f48:	84 c0                	test   %al,%al
  800f4a:	75 e5                	jne    800f31 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f4c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f51:	c9                   	leave  
  800f52:	c3                   	ret    

00800f53 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f53:	55                   	push   %ebp
  800f54:	89 e5                	mov    %esp,%ebp
  800f56:	83 ec 04             	sub    $0x4,%esp
  800f59:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f5f:	eb 0d                	jmp    800f6e <strfind+0x1b>
		if (*s == c)
  800f61:	8b 45 08             	mov    0x8(%ebp),%eax
  800f64:	8a 00                	mov    (%eax),%al
  800f66:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f69:	74 0e                	je     800f79 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f6b:	ff 45 08             	incl   0x8(%ebp)
  800f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f71:	8a 00                	mov    (%eax),%al
  800f73:	84 c0                	test   %al,%al
  800f75:	75 ea                	jne    800f61 <strfind+0xe>
  800f77:	eb 01                	jmp    800f7a <strfind+0x27>
		if (*s == c)
			break;
  800f79:	90                   	nop
	return (char *) s;
  800f7a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f7d:	c9                   	leave  
  800f7e:	c3                   	ret    

00800f7f <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f7f:	55                   	push   %ebp
  800f80:	89 e5                	mov    %esp,%ebp
  800f82:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f85:	8b 45 08             	mov    0x8(%ebp),%eax
  800f88:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f8b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f8f:	76 63                	jbe    800ff4 <memset+0x75>
		uint64 data_block = c;
  800f91:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f94:	99                   	cltd   
  800f95:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f98:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f9b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f9e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa1:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fa5:	c1 e0 08             	shl    $0x8,%eax
  800fa8:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fab:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb4:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fb8:	c1 e0 10             	shl    $0x10,%eax
  800fbb:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fbe:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc7:	89 c2                	mov    %eax,%edx
  800fc9:	b8 00 00 00 00       	mov    $0x0,%eax
  800fce:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fd1:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fd4:	eb 18                	jmp    800fee <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fd6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fd9:	8d 41 08             	lea    0x8(%ecx),%eax
  800fdc:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fdf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fe2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe5:	89 01                	mov    %eax,(%ecx)
  800fe7:	89 51 04             	mov    %edx,0x4(%ecx)
  800fea:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fee:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff2:	77 e2                	ja     800fd6 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800ff4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ff8:	74 23                	je     80101d <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800ffa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ffd:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801000:	eb 0e                	jmp    801010 <memset+0x91>
			*p8++ = (uint8)c;
  801002:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801005:	8d 50 01             	lea    0x1(%eax),%edx
  801008:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80100b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80100e:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801010:	8b 45 10             	mov    0x10(%ebp),%eax
  801013:	8d 50 ff             	lea    -0x1(%eax),%edx
  801016:	89 55 10             	mov    %edx,0x10(%ebp)
  801019:	85 c0                	test   %eax,%eax
  80101b:	75 e5                	jne    801002 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80101d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801020:	c9                   	leave  
  801021:	c3                   	ret    

00801022 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801022:	55                   	push   %ebp
  801023:	89 e5                	mov    %esp,%ebp
  801025:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801028:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80102e:	8b 45 08             	mov    0x8(%ebp),%eax
  801031:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801034:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801038:	76 24                	jbe    80105e <memcpy+0x3c>
		while(n >= 8){
  80103a:	eb 1c                	jmp    801058 <memcpy+0x36>
			*d64 = *s64;
  80103c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80103f:	8b 50 04             	mov    0x4(%eax),%edx
  801042:	8b 00                	mov    (%eax),%eax
  801044:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801047:	89 01                	mov    %eax,(%ecx)
  801049:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80104c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801050:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801054:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801058:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80105c:	77 de                	ja     80103c <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80105e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801062:	74 31                	je     801095 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801064:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801067:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80106a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80106d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801070:	eb 16                	jmp    801088 <memcpy+0x66>
			*d8++ = *s8++;
  801072:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801075:	8d 50 01             	lea    0x1(%eax),%edx
  801078:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80107b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107e:	8d 4a 01             	lea    0x1(%edx),%ecx
  801081:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801084:	8a 12                	mov    (%edx),%dl
  801086:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801088:	8b 45 10             	mov    0x10(%ebp),%eax
  80108b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80108e:	89 55 10             	mov    %edx,0x10(%ebp)
  801091:	85 c0                	test   %eax,%eax
  801093:	75 dd                	jne    801072 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801095:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801098:	c9                   	leave  
  801099:	c3                   	ret    

0080109a <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80109a:	55                   	push   %ebp
  80109b:	89 e5                	mov    %esp,%ebp
  80109d:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010af:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010b2:	73 50                	jae    801104 <memmove+0x6a>
  8010b4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ba:	01 d0                	add    %edx,%eax
  8010bc:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010bf:	76 43                	jbe    801104 <memmove+0x6a>
		s += n;
  8010c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c4:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ca:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010cd:	eb 10                	jmp    8010df <memmove+0x45>
			*--d = *--s;
  8010cf:	ff 4d f8             	decl   -0x8(%ebp)
  8010d2:	ff 4d fc             	decl   -0x4(%ebp)
  8010d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d8:	8a 10                	mov    (%eax),%dl
  8010da:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010dd:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010df:	8b 45 10             	mov    0x10(%ebp),%eax
  8010e2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010e5:	89 55 10             	mov    %edx,0x10(%ebp)
  8010e8:	85 c0                	test   %eax,%eax
  8010ea:	75 e3                	jne    8010cf <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010ec:	eb 23                	jmp    801111 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010ee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010f1:	8d 50 01             	lea    0x1(%eax),%edx
  8010f4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010f7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010fa:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010fd:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801100:	8a 12                	mov    (%edx),%dl
  801102:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801104:	8b 45 10             	mov    0x10(%ebp),%eax
  801107:	8d 50 ff             	lea    -0x1(%eax),%edx
  80110a:	89 55 10             	mov    %edx,0x10(%ebp)
  80110d:	85 c0                	test   %eax,%eax
  80110f:	75 dd                	jne    8010ee <memmove+0x54>
			*d++ = *s++;

	return dst;
  801111:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801114:	c9                   	leave  
  801115:	c3                   	ret    

00801116 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801116:	55                   	push   %ebp
  801117:	89 e5                	mov    %esp,%ebp
  801119:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80111c:	8b 45 08             	mov    0x8(%ebp),%eax
  80111f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801122:	8b 45 0c             	mov    0xc(%ebp),%eax
  801125:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801128:	eb 2a                	jmp    801154 <memcmp+0x3e>
		if (*s1 != *s2)
  80112a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80112d:	8a 10                	mov    (%eax),%dl
  80112f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801132:	8a 00                	mov    (%eax),%al
  801134:	38 c2                	cmp    %al,%dl
  801136:	74 16                	je     80114e <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801138:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80113b:	8a 00                	mov    (%eax),%al
  80113d:	0f b6 d0             	movzbl %al,%edx
  801140:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801143:	8a 00                	mov    (%eax),%al
  801145:	0f b6 c0             	movzbl %al,%eax
  801148:	29 c2                	sub    %eax,%edx
  80114a:	89 d0                	mov    %edx,%eax
  80114c:	eb 18                	jmp    801166 <memcmp+0x50>
		s1++, s2++;
  80114e:	ff 45 fc             	incl   -0x4(%ebp)
  801151:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801154:	8b 45 10             	mov    0x10(%ebp),%eax
  801157:	8d 50 ff             	lea    -0x1(%eax),%edx
  80115a:	89 55 10             	mov    %edx,0x10(%ebp)
  80115d:	85 c0                	test   %eax,%eax
  80115f:	75 c9                	jne    80112a <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801161:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801166:	c9                   	leave  
  801167:	c3                   	ret    

00801168 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801168:	55                   	push   %ebp
  801169:	89 e5                	mov    %esp,%ebp
  80116b:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80116e:	8b 55 08             	mov    0x8(%ebp),%edx
  801171:	8b 45 10             	mov    0x10(%ebp),%eax
  801174:	01 d0                	add    %edx,%eax
  801176:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801179:	eb 15                	jmp    801190 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80117b:	8b 45 08             	mov    0x8(%ebp),%eax
  80117e:	8a 00                	mov    (%eax),%al
  801180:	0f b6 d0             	movzbl %al,%edx
  801183:	8b 45 0c             	mov    0xc(%ebp),%eax
  801186:	0f b6 c0             	movzbl %al,%eax
  801189:	39 c2                	cmp    %eax,%edx
  80118b:	74 0d                	je     80119a <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80118d:	ff 45 08             	incl   0x8(%ebp)
  801190:	8b 45 08             	mov    0x8(%ebp),%eax
  801193:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801196:	72 e3                	jb     80117b <memfind+0x13>
  801198:	eb 01                	jmp    80119b <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80119a:	90                   	nop
	return (void *) s;
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80119e:	c9                   	leave  
  80119f:	c3                   	ret    

008011a0 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011a0:	55                   	push   %ebp
  8011a1:	89 e5                	mov    %esp,%ebp
  8011a3:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011a6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011ad:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011b4:	eb 03                	jmp    8011b9 <strtol+0x19>
		s++;
  8011b6:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	8a 00                	mov    (%eax),%al
  8011be:	3c 20                	cmp    $0x20,%al
  8011c0:	74 f4                	je     8011b6 <strtol+0x16>
  8011c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c5:	8a 00                	mov    (%eax),%al
  8011c7:	3c 09                	cmp    $0x9,%al
  8011c9:	74 eb                	je     8011b6 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ce:	8a 00                	mov    (%eax),%al
  8011d0:	3c 2b                	cmp    $0x2b,%al
  8011d2:	75 05                	jne    8011d9 <strtol+0x39>
		s++;
  8011d4:	ff 45 08             	incl   0x8(%ebp)
  8011d7:	eb 13                	jmp    8011ec <strtol+0x4c>
	else if (*s == '-')
  8011d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dc:	8a 00                	mov    (%eax),%al
  8011de:	3c 2d                	cmp    $0x2d,%al
  8011e0:	75 0a                	jne    8011ec <strtol+0x4c>
		s++, neg = 1;
  8011e2:	ff 45 08             	incl   0x8(%ebp)
  8011e5:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011ec:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011f0:	74 06                	je     8011f8 <strtol+0x58>
  8011f2:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011f6:	75 20                	jne    801218 <strtol+0x78>
  8011f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fb:	8a 00                	mov    (%eax),%al
  8011fd:	3c 30                	cmp    $0x30,%al
  8011ff:	75 17                	jne    801218 <strtol+0x78>
  801201:	8b 45 08             	mov    0x8(%ebp),%eax
  801204:	40                   	inc    %eax
  801205:	8a 00                	mov    (%eax),%al
  801207:	3c 78                	cmp    $0x78,%al
  801209:	75 0d                	jne    801218 <strtol+0x78>
		s += 2, base = 16;
  80120b:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80120f:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801216:	eb 28                	jmp    801240 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801218:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80121c:	75 15                	jne    801233 <strtol+0x93>
  80121e:	8b 45 08             	mov    0x8(%ebp),%eax
  801221:	8a 00                	mov    (%eax),%al
  801223:	3c 30                	cmp    $0x30,%al
  801225:	75 0c                	jne    801233 <strtol+0x93>
		s++, base = 8;
  801227:	ff 45 08             	incl   0x8(%ebp)
  80122a:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801231:	eb 0d                	jmp    801240 <strtol+0xa0>
	else if (base == 0)
  801233:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801237:	75 07                	jne    801240 <strtol+0xa0>
		base = 10;
  801239:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801240:	8b 45 08             	mov    0x8(%ebp),%eax
  801243:	8a 00                	mov    (%eax),%al
  801245:	3c 2f                	cmp    $0x2f,%al
  801247:	7e 19                	jle    801262 <strtol+0xc2>
  801249:	8b 45 08             	mov    0x8(%ebp),%eax
  80124c:	8a 00                	mov    (%eax),%al
  80124e:	3c 39                	cmp    $0x39,%al
  801250:	7f 10                	jg     801262 <strtol+0xc2>
			dig = *s - '0';
  801252:	8b 45 08             	mov    0x8(%ebp),%eax
  801255:	8a 00                	mov    (%eax),%al
  801257:	0f be c0             	movsbl %al,%eax
  80125a:	83 e8 30             	sub    $0x30,%eax
  80125d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801260:	eb 42                	jmp    8012a4 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801262:	8b 45 08             	mov    0x8(%ebp),%eax
  801265:	8a 00                	mov    (%eax),%al
  801267:	3c 60                	cmp    $0x60,%al
  801269:	7e 19                	jle    801284 <strtol+0xe4>
  80126b:	8b 45 08             	mov    0x8(%ebp),%eax
  80126e:	8a 00                	mov    (%eax),%al
  801270:	3c 7a                	cmp    $0x7a,%al
  801272:	7f 10                	jg     801284 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801274:	8b 45 08             	mov    0x8(%ebp),%eax
  801277:	8a 00                	mov    (%eax),%al
  801279:	0f be c0             	movsbl %al,%eax
  80127c:	83 e8 57             	sub    $0x57,%eax
  80127f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801282:	eb 20                	jmp    8012a4 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801284:	8b 45 08             	mov    0x8(%ebp),%eax
  801287:	8a 00                	mov    (%eax),%al
  801289:	3c 40                	cmp    $0x40,%al
  80128b:	7e 39                	jle    8012c6 <strtol+0x126>
  80128d:	8b 45 08             	mov    0x8(%ebp),%eax
  801290:	8a 00                	mov    (%eax),%al
  801292:	3c 5a                	cmp    $0x5a,%al
  801294:	7f 30                	jg     8012c6 <strtol+0x126>
			dig = *s - 'A' + 10;
  801296:	8b 45 08             	mov    0x8(%ebp),%eax
  801299:	8a 00                	mov    (%eax),%al
  80129b:	0f be c0             	movsbl %al,%eax
  80129e:	83 e8 37             	sub    $0x37,%eax
  8012a1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012a7:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012aa:	7d 19                	jge    8012c5 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012ac:	ff 45 08             	incl   0x8(%ebp)
  8012af:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012b2:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012b6:	89 c2                	mov    %eax,%edx
  8012b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012bb:	01 d0                	add    %edx,%eax
  8012bd:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012c0:	e9 7b ff ff ff       	jmp    801240 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012c5:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012c6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012ca:	74 08                	je     8012d4 <strtol+0x134>
		*endptr = (char *) s;
  8012cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cf:	8b 55 08             	mov    0x8(%ebp),%edx
  8012d2:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012d4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012d8:	74 07                	je     8012e1 <strtol+0x141>
  8012da:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012dd:	f7 d8                	neg    %eax
  8012df:	eb 03                	jmp    8012e4 <strtol+0x144>
  8012e1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012e4:	c9                   	leave  
  8012e5:	c3                   	ret    

008012e6 <ltostr>:

void
ltostr(long value, char *str)
{
  8012e6:	55                   	push   %ebp
  8012e7:	89 e5                	mov    %esp,%ebp
  8012e9:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012ec:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012f3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012fa:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012fe:	79 13                	jns    801313 <ltostr+0x2d>
	{
		neg = 1;
  801300:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801307:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130a:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80130d:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801310:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801313:	8b 45 08             	mov    0x8(%ebp),%eax
  801316:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80131b:	99                   	cltd   
  80131c:	f7 f9                	idiv   %ecx
  80131e:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801321:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801324:	8d 50 01             	lea    0x1(%eax),%edx
  801327:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80132a:	89 c2                	mov    %eax,%edx
  80132c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132f:	01 d0                	add    %edx,%eax
  801331:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801334:	83 c2 30             	add    $0x30,%edx
  801337:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801339:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80133c:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801341:	f7 e9                	imul   %ecx
  801343:	c1 fa 02             	sar    $0x2,%edx
  801346:	89 c8                	mov    %ecx,%eax
  801348:	c1 f8 1f             	sar    $0x1f,%eax
  80134b:	29 c2                	sub    %eax,%edx
  80134d:	89 d0                	mov    %edx,%eax
  80134f:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801352:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801356:	75 bb                	jne    801313 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801358:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80135f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801362:	48                   	dec    %eax
  801363:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801366:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80136a:	74 3d                	je     8013a9 <ltostr+0xc3>
		start = 1 ;
  80136c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801373:	eb 34                	jmp    8013a9 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801375:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801378:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137b:	01 d0                	add    %edx,%eax
  80137d:	8a 00                	mov    (%eax),%al
  80137f:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801382:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801385:	8b 45 0c             	mov    0xc(%ebp),%eax
  801388:	01 c2                	add    %eax,%edx
  80138a:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80138d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801390:	01 c8                	add    %ecx,%eax
  801392:	8a 00                	mov    (%eax),%al
  801394:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801396:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801399:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139c:	01 c2                	add    %eax,%edx
  80139e:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013a1:	88 02                	mov    %al,(%edx)
		start++ ;
  8013a3:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013a6:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ac:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013af:	7c c4                	jl     801375 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013b1:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b7:	01 d0                	add    %edx,%eax
  8013b9:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013bc:	90                   	nop
  8013bd:	c9                   	leave  
  8013be:	c3                   	ret    

008013bf <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013bf:	55                   	push   %ebp
  8013c0:	89 e5                	mov    %esp,%ebp
  8013c2:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013c5:	ff 75 08             	pushl  0x8(%ebp)
  8013c8:	e8 c4 f9 ff ff       	call   800d91 <strlen>
  8013cd:	83 c4 04             	add    $0x4,%esp
  8013d0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013d3:	ff 75 0c             	pushl  0xc(%ebp)
  8013d6:	e8 b6 f9 ff ff       	call   800d91 <strlen>
  8013db:	83 c4 04             	add    $0x4,%esp
  8013de:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013e1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013e8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013ef:	eb 17                	jmp    801408 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013f1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f7:	01 c2                	add    %eax,%edx
  8013f9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ff:	01 c8                	add    %ecx,%eax
  801401:	8a 00                	mov    (%eax),%al
  801403:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801405:	ff 45 fc             	incl   -0x4(%ebp)
  801408:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80140b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80140e:	7c e1                	jl     8013f1 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801410:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801417:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80141e:	eb 1f                	jmp    80143f <strcconcat+0x80>
		final[s++] = str2[i] ;
  801420:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801423:	8d 50 01             	lea    0x1(%eax),%edx
  801426:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801429:	89 c2                	mov    %eax,%edx
  80142b:	8b 45 10             	mov    0x10(%ebp),%eax
  80142e:	01 c2                	add    %eax,%edx
  801430:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801433:	8b 45 0c             	mov    0xc(%ebp),%eax
  801436:	01 c8                	add    %ecx,%eax
  801438:	8a 00                	mov    (%eax),%al
  80143a:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80143c:	ff 45 f8             	incl   -0x8(%ebp)
  80143f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801442:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801445:	7c d9                	jl     801420 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801447:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80144a:	8b 45 10             	mov    0x10(%ebp),%eax
  80144d:	01 d0                	add    %edx,%eax
  80144f:	c6 00 00             	movb   $0x0,(%eax)
}
  801452:	90                   	nop
  801453:	c9                   	leave  
  801454:	c3                   	ret    

00801455 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801455:	55                   	push   %ebp
  801456:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801458:	8b 45 14             	mov    0x14(%ebp),%eax
  80145b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801461:	8b 45 14             	mov    0x14(%ebp),%eax
  801464:	8b 00                	mov    (%eax),%eax
  801466:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80146d:	8b 45 10             	mov    0x10(%ebp),%eax
  801470:	01 d0                	add    %edx,%eax
  801472:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801478:	eb 0c                	jmp    801486 <strsplit+0x31>
			*string++ = 0;
  80147a:	8b 45 08             	mov    0x8(%ebp),%eax
  80147d:	8d 50 01             	lea    0x1(%eax),%edx
  801480:	89 55 08             	mov    %edx,0x8(%ebp)
  801483:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801486:	8b 45 08             	mov    0x8(%ebp),%eax
  801489:	8a 00                	mov    (%eax),%al
  80148b:	84 c0                	test   %al,%al
  80148d:	74 18                	je     8014a7 <strsplit+0x52>
  80148f:	8b 45 08             	mov    0x8(%ebp),%eax
  801492:	8a 00                	mov    (%eax),%al
  801494:	0f be c0             	movsbl %al,%eax
  801497:	50                   	push   %eax
  801498:	ff 75 0c             	pushl  0xc(%ebp)
  80149b:	e8 83 fa ff ff       	call   800f23 <strchr>
  8014a0:	83 c4 08             	add    $0x8,%esp
  8014a3:	85 c0                	test   %eax,%eax
  8014a5:	75 d3                	jne    80147a <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014aa:	8a 00                	mov    (%eax),%al
  8014ac:	84 c0                	test   %al,%al
  8014ae:	74 5a                	je     80150a <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8014b3:	8b 00                	mov    (%eax),%eax
  8014b5:	83 f8 0f             	cmp    $0xf,%eax
  8014b8:	75 07                	jne    8014c1 <strsplit+0x6c>
		{
			return 0;
  8014ba:	b8 00 00 00 00       	mov    $0x0,%eax
  8014bf:	eb 66                	jmp    801527 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014c1:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c4:	8b 00                	mov    (%eax),%eax
  8014c6:	8d 48 01             	lea    0x1(%eax),%ecx
  8014c9:	8b 55 14             	mov    0x14(%ebp),%edx
  8014cc:	89 0a                	mov    %ecx,(%edx)
  8014ce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d8:	01 c2                	add    %eax,%edx
  8014da:	8b 45 08             	mov    0x8(%ebp),%eax
  8014dd:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014df:	eb 03                	jmp    8014e4 <strsplit+0x8f>
			string++;
  8014e1:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e7:	8a 00                	mov    (%eax),%al
  8014e9:	84 c0                	test   %al,%al
  8014eb:	74 8b                	je     801478 <strsplit+0x23>
  8014ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f0:	8a 00                	mov    (%eax),%al
  8014f2:	0f be c0             	movsbl %al,%eax
  8014f5:	50                   	push   %eax
  8014f6:	ff 75 0c             	pushl  0xc(%ebp)
  8014f9:	e8 25 fa ff ff       	call   800f23 <strchr>
  8014fe:	83 c4 08             	add    $0x8,%esp
  801501:	85 c0                	test   %eax,%eax
  801503:	74 dc                	je     8014e1 <strsplit+0x8c>
			string++;
	}
  801505:	e9 6e ff ff ff       	jmp    801478 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80150a:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80150b:	8b 45 14             	mov    0x14(%ebp),%eax
  80150e:	8b 00                	mov    (%eax),%eax
  801510:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801517:	8b 45 10             	mov    0x10(%ebp),%eax
  80151a:	01 d0                	add    %edx,%eax
  80151c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801522:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801527:	c9                   	leave  
  801528:	c3                   	ret    

00801529 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801529:	55                   	push   %ebp
  80152a:	89 e5                	mov    %esp,%ebp
  80152c:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80152f:	8b 45 08             	mov    0x8(%ebp),%eax
  801532:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801535:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80153c:	eb 4a                	jmp    801588 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80153e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801541:	8b 45 08             	mov    0x8(%ebp),%eax
  801544:	01 c2                	add    %eax,%edx
  801546:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801549:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154c:	01 c8                	add    %ecx,%eax
  80154e:	8a 00                	mov    (%eax),%al
  801550:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801552:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801555:	8b 45 0c             	mov    0xc(%ebp),%eax
  801558:	01 d0                	add    %edx,%eax
  80155a:	8a 00                	mov    (%eax),%al
  80155c:	3c 40                	cmp    $0x40,%al
  80155e:	7e 25                	jle    801585 <str2lower+0x5c>
  801560:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801563:	8b 45 0c             	mov    0xc(%ebp),%eax
  801566:	01 d0                	add    %edx,%eax
  801568:	8a 00                	mov    (%eax),%al
  80156a:	3c 5a                	cmp    $0x5a,%al
  80156c:	7f 17                	jg     801585 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80156e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801571:	8b 45 08             	mov    0x8(%ebp),%eax
  801574:	01 d0                	add    %edx,%eax
  801576:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801579:	8b 55 08             	mov    0x8(%ebp),%edx
  80157c:	01 ca                	add    %ecx,%edx
  80157e:	8a 12                	mov    (%edx),%dl
  801580:	83 c2 20             	add    $0x20,%edx
  801583:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801585:	ff 45 fc             	incl   -0x4(%ebp)
  801588:	ff 75 0c             	pushl  0xc(%ebp)
  80158b:	e8 01 f8 ff ff       	call   800d91 <strlen>
  801590:	83 c4 04             	add    $0x4,%esp
  801593:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801596:	7f a6                	jg     80153e <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801598:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80159b:	c9                   	leave  
  80159c:	c3                   	ret    

0080159d <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80159d:	55                   	push   %ebp
  80159e:	89 e5                	mov    %esp,%ebp
  8015a0:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015a3:	a1 08 40 80 00       	mov    0x804008,%eax
  8015a8:	85 c0                	test   %eax,%eax
  8015aa:	74 2d                	je     8015d9 <uheap_init+0x3c>
	{
		buddy_init();
  8015ac:	e8 bc 11 00 00       	call   80276d <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015b1:	e8 66 10 00 00       	call   80261c <sys_get_uheap_strategy>
  8015b6:	a3 48 40 90 00       	mov    %eax,0x904048
		uheapPageAllocStart = USER_HEAP_START;
  8015bb:	c7 05 20 41 90 00 00 	movl   $0x80000000,0x904120
  8015c2:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015c5:	c7 05 4c 40 90 00 00 	movl   $0x80000000,0x90404c
  8015cc:	00 00 80 
		__firstTimeFlag = 0;
  8015cf:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  8015d6:	00 00 00 
	}
}
  8015d9:	90                   	nop
  8015da:	c9                   	leave  
  8015db:	c3                   	ret    

008015dc <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  8015dc:	55                   	push   %ebp
  8015dd:	89 e5                	mov    %esp,%ebp
  8015df:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  8015e2:	83 ec 0c             	sub    $0xc,%esp
  8015e5:	68 00 10 00 00       	push   $0x1000
  8015ea:	e8 67 00 00 00       	call   801656 <malloc>
  8015ef:	83 c4 10             	add    $0x10,%esp
  8015f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  8015f5:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8015f9:	75 07                	jne    801602 <create_buddy_space+0x26>
  8015fb:	b8 00 00 00 00       	mov    $0x0,%eax
  801600:	eb 1f                	jmp    801621 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801602:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801605:	05 00 00 00 80       	add    $0x80000000,%eax
  80160a:	c1 e8 0c             	shr    $0xc,%eax
  80160d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801610:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801613:	c7 04 85 40 40 88 00 	movl   $0x3,0x884040(,%eax,4)
  80161a:	03 00 00 00 
	return va;
  80161e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801621:	c9                   	leave  
  801622:	c3                   	ret    

00801623 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801623:	55                   	push   %ebp
  801624:	89 e5                	mov    %esp,%ebp
  801626:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801629:	8b 45 08             	mov    0x8(%ebp),%eax
  80162c:	05 00 00 00 80       	add    $0x80000000,%eax
  801631:	c1 e8 0c             	shr    $0xc,%eax
  801634:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801637:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80163a:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801641:	01 00 00 00 
	free(va);
  801645:	83 ec 0c             	sub    $0xc,%esp
  801648:	ff 75 08             	pushl  0x8(%ebp)
  80164b:	e8 c2 01 00 00       	call   801812 <free>
  801650:	83 c4 10             	add    $0x10,%esp

}
  801653:	90                   	nop
  801654:	c9                   	leave  
  801655:	c3                   	ret    

00801656 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801656:	55                   	push   %ebp
  801657:	89 e5                	mov    %esp,%ebp
  801659:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80165c:	e8 3c ff ff ff       	call   80159d <uheap_init>
	if (size == 0) return NULL ;
  801661:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801665:	75 0a                	jne    801671 <malloc+0x1b>
  801667:	b8 00 00 00 00       	mov    $0x0,%eax
  80166c:	e9 9f 01 00 00       	jmp    801810 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801671:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801678:	77 13                	ja     80168d <malloc+0x37>
  80167a:	83 ec 0c             	sub    $0xc,%esp
  80167d:	ff 75 08             	pushl  0x8(%ebp)
  801680:	e8 a3 11 00 00       	call   802828 <alloc_block>
  801685:	83 c4 10             	add    $0x10,%esp
  801688:	e9 83 01 00 00       	jmp    801810 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  80168d:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  801694:	8b 55 08             	mov    0x8(%ebp),%edx
  801697:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80169a:	01 d0                	add    %edx,%eax
  80169c:	48                   	dec    %eax
  80169d:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8016a0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8016a3:	ba 00 00 00 00       	mov    $0x0,%edx
  8016a8:	f7 75 e4             	divl   -0x1c(%ebp)
  8016ab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8016ae:	29 d0                	sub    %edx,%eax
  8016b0:	c1 e8 0c             	shr    $0xc,%eax
  8016b3:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  8016b6:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8016bb:	05 00 00 00 80       	add    $0x80000000,%eax
  8016c0:	c1 e8 0c             	shr    $0xc,%eax
  8016c3:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  8016c6:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  8016cd:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  8016d4:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  8016db:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  8016e2:	eb 64                	jmp    801748 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  8016e4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8016e7:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8016ee:	83 f8 02             	cmp    $0x2,%eax
  8016f1:	75 48                	jne    80173b <malloc+0xe5>
			if (areaSize[i] ==needed) {
  8016f3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8016f6:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8016fd:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801700:	75 08                	jne    80170a <malloc+0xb4>
				start=i;
  801702:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801705:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801708:	eb 46                	jmp    801750 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  80170a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80170d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801714:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801717:	76 22                	jbe    80173b <malloc+0xe5>
  801719:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80171c:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801723:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801726:	76 13                	jbe    80173b <malloc+0xe5>
				worstIndex = i;
  801728:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80172b:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  80172e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801731:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801738:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  80173b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80173e:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801745:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  801748:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80174b:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80174e:	72 94                	jb     8016e4 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801750:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801754:	75 36                	jne    80178c <malloc+0x136>
  801756:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  80175a:	74 30                	je     80178c <malloc+0x136>
		start = worstIndex;
  80175c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80175f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  801762:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801765:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801768:	01 c2                	add    %eax,%edx
  80176a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80176d:	2b 45 dc             	sub    -0x24(%ebp),%eax
  801770:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  801777:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80177a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80177d:	01 d0                	add    %edx,%eax
  80177f:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801786:	02 00 00 00 
  80178a:	eb 43                	jmp    8017cf <malloc+0x179>

	else if (start ==NO_AREA){
  80178c:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801790:	75 3d                	jne    8017cf <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  801792:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801797:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80179c:	29 c2                	sub    %eax,%edx
  80179e:	89 d0                	mov    %edx,%eax
  8017a0:	c1 e8 0c             	shr    $0xc,%eax
  8017a3:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  8017a6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017a9:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  8017ac:	76 07                	jbe    8017b5 <malloc+0x15f>
  8017ae:	b8 00 00 00 00       	mov    $0x0,%eax
  8017b3:	eb 5b                	jmp    801810 <malloc+0x1ba>

		start=usedPages;
  8017b5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  8017bb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017be:	c1 e0 0c             	shl    $0xc,%eax
  8017c1:	89 c2                	mov    %eax,%edx
  8017c3:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8017c8:	01 d0                	add    %edx,%eax
  8017ca:	a3 4c 40 90 00       	mov    %eax,0x90404c

	areaSize[start]= needed;
  8017cf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017d2:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8017d5:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[start]= AREA_USED;
  8017dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017df:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  8017e6:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  8017ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017ed:	05 00 00 08 00       	add    $0x80000,%eax
  8017f2:	c1 e0 0c             	shl    $0xc,%eax
  8017f5:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  8017f8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017fb:	c1 e0 0c             	shl    $0xc,%eax
  8017fe:	83 ec 08             	sub    $0x8,%esp
  801801:	50                   	push   %eax
  801802:	ff 75 d0             	pushl  -0x30(%ebp)
  801805:	e8 47 0f 00 00       	call   802751 <sys_allocate_user_mem>
  80180a:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  80180d:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801810:	c9                   	leave  
  801811:	c3                   	ret    

00801812 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801812:	55                   	push   %ebp
  801813:	89 e5                	mov    %esp,%ebp
  801815:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801818:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80181c:	0f 84 ea 01 00 00    	je     801a0c <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801822:	8b 45 08             	mov    0x8(%ebp),%eax
  801825:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801828:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80182b:	85 c0                	test   %eax,%eax
  80182d:	79 0a                	jns    801839 <free+0x27>
  80182f:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801834:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801837:	72 17                	jb     801850 <free+0x3e>
  801839:	83 ec 04             	sub    $0x4,%esp
  80183c:	68 a8 39 80 00       	push   $0x8039a8
  801841:	68 86 00 00 00       	push   $0x86
  801846:	68 bf 39 80 00       	push   $0x8039bf
  80184b:	e8 9a eb ff ff       	call   8003ea <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801850:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801853:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801856:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801859:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80185e:	05 00 00 00 80       	add    $0x80000000,%eax
  801863:	c1 e8 0c             	shr    $0xc,%eax
  801866:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  801869:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186c:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801873:	83 f8 03             	cmp    $0x3,%eax
  801876:	75 13                	jne    80188b <free+0x79>
		free_block(virtual_address);
  801878:	83 ec 0c             	sub    $0xc,%esp
  80187b:	ff 75 08             	pushl  0x8(%ebp)
  80187e:	e8 0b 13 00 00       	call   802b8e <free_block>
  801883:	83 c4 10             	add    $0x10,%esp
		return;}
  801886:	e9 82 01 00 00       	jmp    801a0d <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  80188b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80188e:	25 ff 0f 00 00       	and    $0xfff,%eax
  801893:	85 c0                	test   %eax,%eax
  801895:	75 0f                	jne    8018a6 <free+0x94>
  801897:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80189a:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8018a1:	83 f8 01             	cmp    $0x1,%eax
  8018a4:	74 17                	je     8018bd <free+0xab>
  8018a6:	83 ec 04             	sub    $0x4,%esp
  8018a9:	68 a8 39 80 00       	push   $0x8039a8
  8018ae:	68 8e 00 00 00       	push   $0x8e
  8018b3:	68 bf 39 80 00       	push   $0x8039bf
  8018b8:	e8 2d eb ff ff       	call   8003ea <_panic>

	uint32 n =areaSize[index];
  8018bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018c0:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8018c7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  8018ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018cd:	c1 e0 0c             	shl    $0xc,%eax
  8018d0:	83 ec 08             	sub    $0x8,%esp
  8018d3:	50                   	push   %eax
  8018d4:	ff 75 e4             	pushl  -0x1c(%ebp)
  8018d7:	e8 59 0e 00 00       	call   802735 <sys_free_user_mem>
  8018dc:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  8018df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018e2:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8018e9:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  8018ed:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8018f2:	05 00 00 00 80       	add    $0x80000000,%eax
  8018f7:	c1 e8 0c             	shr    $0xc,%eax
  8018fa:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  8018fd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801900:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801903:	01 d0                	add    %edx,%eax
  801905:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801908:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80190b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80190e:	73 45                	jae    801955 <free+0x143>
  801910:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801913:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80191a:	83 f8 02             	cmp    $0x2,%eax
  80191d:	75 36                	jne    801955 <free+0x143>
		n +=areaSize[next];
  80191f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801922:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801929:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  80192c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80192f:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801936:	00 00 00 00 
		areaState[next] =AREA_NONE;
  80193a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80193d:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801944:	00 00 00 00 
		areaSize[index] =n;}
  801948:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80194b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80194e:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)

	uint32 prev =NO_AREA;
  801955:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  80195c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  801963:	eb 13                	jmp    801978 <free+0x166>
		prev =i;
  801965:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801968:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  80196b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80196e:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801975:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  801978:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80197b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80197e:	72 e5                	jb     801965 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  801980:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  801984:	74 4b                	je     8019d1 <free+0x1bf>
  801986:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801989:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801990:	83 f8 02             	cmp    $0x2,%eax
  801993:	75 3c                	jne    8019d1 <free+0x1bf>
		n +=areaSize[prev];
  801995:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801998:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80199f:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  8019a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019a5:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8019ac:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8019b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019b3:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8019ba:	00 00 00 00 
		areaSize[prev] =n;
  8019be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019c1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8019c4:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		index = prev;}
  8019cb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019ce:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  8019d1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8019d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019d7:	01 d0                	add    %edx,%eax
  8019d9:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8019dc:	75 2f                	jne    801a0d <free+0x1fb>
		areaSize[index] =0;
  8019de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019e1:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8019e8:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8019ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019ef:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8019f6:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  8019fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019fd:	05 00 00 08 00       	add    $0x80000,%eax
  801a02:	c1 e0 0c             	shl    $0xc,%eax
  801a05:	a3 4c 40 90 00       	mov    %eax,0x90404c
  801a0a:	eb 01                	jmp    801a0d <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801a0c:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  801a0d:	c9                   	leave  
  801a0e:	c3                   	ret    

00801a0f <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  801a0f:	55                   	push   %ebp
  801a10:	89 e5                	mov    %esp,%ebp
  801a12:	83 ec 58             	sub    $0x58,%esp
  801a15:	8b 45 10             	mov    0x10(%ebp),%eax
  801a18:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801a1b:	e8 7d fb ff ff       	call   80159d <uheap_init>
	if (size == 0) return NULL ;
  801a20:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801a24:	75 0a                	jne    801a30 <smalloc+0x21>
  801a26:	b8 00 00 00 00       	mov    $0x0,%eax
  801a2b:	e9 e4 02 00 00       	jmp    801d14 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801a30:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a34:	75 0a                	jne    801a40 <smalloc+0x31>
  801a36:	b8 00 00 00 00       	mov    $0x0,%eax
  801a3b:	e9 d4 02 00 00       	jmp    801d14 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801a40:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  801a47:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a4a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a4d:	01 d0                	add    %edx,%eax
  801a4f:	48                   	dec    %eax
  801a50:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  801a53:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a56:	ba 00 00 00 00       	mov    $0x0,%edx
  801a5b:	f7 75 d8             	divl   -0x28(%ebp)
  801a5e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a61:	29 d0                	sub    %edx,%eax
  801a63:	c1 e8 0c             	shr    $0xc,%eax
  801a66:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801a69:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801a6e:	05 00 00 00 80       	add    $0x80000000,%eax
  801a73:	c1 e8 0c             	shr    $0xc,%eax
  801a76:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  801a79:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801a80:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  801a87:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801a8e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  801a95:	eb 64                	jmp    801afb <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  801a97:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a9a:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801aa1:	83 f8 02             	cmp    $0x2,%eax
  801aa4:	75 48                	jne    801aee <smalloc+0xdf>
		if (areaSize[i] == need){
  801aa6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801aa9:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ab0:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801ab3:	75 08                	jne    801abd <smalloc+0xae>
		 bgin = i;
  801ab5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ab8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  801abb:	eb 46                	jmp    801b03 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  801abd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ac0:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ac7:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801aca:	76 22                	jbe    801aee <smalloc+0xdf>
  801acc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801acf:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ad6:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801ad9:	76 13                	jbe    801aee <smalloc+0xdf>
				gindex=i;
  801adb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ade:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  801ae1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ae4:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801aeb:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  801aee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801af1:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801af8:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  801afb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801afe:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801b01:	72 94                	jb     801a97 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  801b03:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801b07:	75 36                	jne    801b3f <smalloc+0x130>
  801b09:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801b0d:	74 30                	je     801b3f <smalloc+0x130>
		bgin = gindex;
  801b0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b12:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  801b15:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b18:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b1b:	01 c2                	add    %eax,%edx
  801b1d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b20:	2b 45 d0             	sub    -0x30(%ebp),%eax
  801b23:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  801b2a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b2d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b30:	01 d0                	add    %edx,%eax
  801b32:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801b39:	02 00 00 00 
  801b3d:	eb 46                	jmp    801b85 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  801b3f:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801b43:	75 40                	jne    801b85 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801b45:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801b4a:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801b4f:	29 c2                	sub    %eax,%edx
  801b51:	89 d0                	mov    %edx,%eax
  801b53:	c1 e8 0c             	shr    $0xc,%eax
  801b56:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  801b59:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b5c:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801b5f:	76 0a                	jbe    801b6b <smalloc+0x15c>
  801b61:	b8 00 00 00 00       	mov    $0x0,%eax
  801b66:	e9 a9 01 00 00       	jmp    801d14 <smalloc+0x305>
	bgin = uPag;
  801b6b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801b6e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  801b71:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b74:	c1 e0 0c             	shl    $0xc,%eax
  801b77:	89 c2                	mov    %eax,%edx
  801b79:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801b7e:	01 d0                	add    %edx,%eax
  801b80:	a3 4c 40 90 00       	mov    %eax,0x90404c
}
	areaSize[bgin]=need;
  801b85:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b88:	8b 55 d0             	mov    -0x30(%ebp),%edx
  801b8b:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin]=AREA_USED;
  801b92:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b95:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801b9c:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  801ba0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ba3:	05 00 00 08 00       	add    $0x80000,%eax
  801ba8:	c1 e0 0c             	shl    $0xc,%eax
  801bab:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  801bae:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801bb1:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  801bb5:	52                   	push   %edx
  801bb6:	50                   	push   %eax
  801bb7:	ff 75 0c             	pushl  0xc(%ebp)
  801bba:	ff 75 08             	pushl  0x8(%ebp)
  801bbd:	e8 2f 08 00 00       	call   8023f1 <sys_create_shared_object>
  801bc2:	83 c4 10             	add    $0x10,%esp
  801bc5:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  801bc8:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  801bcc:	0f 89 3f 01 00 00    	jns    801d11 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  801bd2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bd5:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801bdc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  801bdf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801be2:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801be9:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801bed:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801bf2:	05 00 00 00 80       	add    $0x80000000,%eax
  801bf7:	c1 e8 0c             	shr    $0xc,%eax
  801bfa:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  801bfd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c00:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c03:	01 d0                	add    %edx,%eax
  801c05:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  801c08:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c0b:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801c0e:	73 45                	jae    801c55 <smalloc+0x246>
  801c10:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c13:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801c1a:	83 f8 02             	cmp    $0x2,%eax
  801c1d:	75 36                	jne    801c55 <smalloc+0x246>
				n +=areaSize[next];
  801c1f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c22:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c29:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  801c2c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c2f:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801c36:	00 00 00 00 
				areaState[next] = AREA_NONE;
  801c3a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c3d:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801c44:	00 00 00 00 
                areaSize[bgin] = n; }
  801c48:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c4b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c4e:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			    uint32 pre = NO_AREA;
  801c55:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  801c5c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  801c63:	eb 13                	jmp    801c78 <smalloc+0x269>
				pre = scann;
  801c65:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c68:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  801c6b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c6e:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c75:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  801c78:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c7b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801c7e:	72 e5                	jb     801c65 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  801c80:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801c84:	74 4b                	je     801cd1 <smalloc+0x2c2>
  801c86:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c89:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801c90:	83 f8 02             	cmp    $0x2,%eax
  801c93:	75 3c                	jne    801cd1 <smalloc+0x2c2>
				n+=areaSize[pre];
  801c95:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c98:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c9f:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  801ca2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ca5:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801cac:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801cb0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cb3:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801cba:	00 00 00 00 
				areaSize[pre] = n;
  801cbe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cc1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801cc4:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
				bgin = pre;
  801ccb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cce:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  801cd1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801cd4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801cd7:	01 d0                	add    %edx,%eax
  801cd9:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801cdc:	75 2c                	jne    801d0a <smalloc+0x2fb>
				areaSize[bgin]= 0;
  801cde:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ce1:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801ce8:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801cec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cef:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801cf6:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801cfa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cfd:	05 00 00 08 00       	add    $0x80000,%eax
  801d02:	c1 e0 0c             	shl    $0xc,%eax
  801d05:	a3 4c 40 90 00       	mov    %eax,0x90404c
			return NULL; }
  801d0a:	b8 00 00 00 00       	mov    $0x0,%eax
  801d0f:	eb 03                	jmp    801d14 <smalloc+0x305>
	return (void*)address;
  801d11:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  801d14:	c9                   	leave  
  801d15:	c3                   	ret    

00801d16 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  801d16:	55                   	push   %ebp
  801d17:	89 e5                	mov    %esp,%ebp
  801d19:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d1c:	e8 7c f8 ff ff       	call   80159d <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801d21:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d25:	75 0a                	jne    801d31 <sget+0x1b>
  801d27:	b8 00 00 00 00       	mov    $0x0,%eax
  801d2c:	e9 08 03 00 00       	jmp    802039 <sget+0x323>
	int size = 0;
  801d31:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d38:	8b 45 08             	mov    0x8(%ebp),%eax
  801d3b:	83 ec 04             	sub    $0x4,%esp
  801d3e:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  801d41:	52                   	push   %edx
  801d42:	ff 75 0c             	pushl  0xc(%ebp)
  801d45:	50                   	push   %eax
  801d46:	e8 d0 06 00 00       	call   80241b <sys_get_share_info>
  801d4b:	83 c4 10             	add    $0x10,%esp
  801d4e:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  801d51:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  801d55:	78 07                	js     801d5e <sget+0x48>
  801d57:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801d5a:	85 c0                	test   %eax,%eax
  801d5c:	7f 0a                	jg     801d68 <sget+0x52>
  801d5e:	b8 00 00 00 00       	mov    $0x0,%eax
  801d63:	e9 d1 02 00 00       	jmp    802039 <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  801d68:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801d6f:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801d72:	89 c2                	mov    %eax,%edx
  801d74:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d77:	01 d0                	add    %edx,%eax
  801d79:	48                   	dec    %eax
  801d7a:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801d7d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801d80:	ba 00 00 00 00       	mov    $0x0,%edx
  801d85:	f7 75 d4             	divl   -0x2c(%ebp)
  801d88:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801d8b:	29 d0                	sub    %edx,%eax
  801d8d:	c1 e8 0c             	shr    $0xc,%eax
  801d90:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801d93:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801d98:	05 00 00 00 80       	add    $0x80000000,%eax
  801d9d:	c1 e8 0c             	shr    $0xc,%eax
  801da0:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  801da3:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801daa:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  801db1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801db8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  801dbf:	eb 64                	jmp    801e25 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  801dc1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dc4:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801dcb:	83 f8 02             	cmp    $0x2,%eax
  801dce:	75 48                	jne    801e18 <sget+0x102>
		if (areaSize[i]==need) {
  801dd0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dd3:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801dda:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801ddd:	75 08                	jne    801de7 <sget+0xd1>
			bgin =i;
  801ddf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de2:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  801de5:	eb 46                	jmp    801e2d <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  801de7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dea:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801df1:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801df4:	76 22                	jbe    801e18 <sget+0x102>
  801df6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801df9:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e00:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801e03:	76 13                	jbe    801e18 <sget+0x102>
			gindex = i;
  801e05:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e08:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  801e0b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e0e:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e15:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  801e18:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e1b:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e22:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  801e25:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e28:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801e2b:	72 94                	jb     801dc1 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  801e2d:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801e31:	75 36                	jne    801e69 <sget+0x153>
  801e33:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801e37:	74 30                	je     801e69 <sget+0x153>
	 bgin = gindex;
  801e39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e3c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  801e3f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e42:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e45:	01 c2                	add    %eax,%edx
  801e47:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e4a:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801e4d:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  801e54:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e57:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e5a:	01 d0                	add    %edx,%eax
  801e5c:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801e63:	02 00 00 00 
  801e67:	eb 46                	jmp    801eaf <sget+0x199>
  801e69:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801e6d:	75 40                	jne    801eaf <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801e6f:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801e74:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801e79:	29 c2                	sub    %eax,%edx
  801e7b:	89 d0                	mov    %edx,%eax
  801e7d:	c1 e8 0c             	shr    $0xc,%eax
  801e80:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  801e83:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e86:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801e89:	76 0a                	jbe    801e95 <sget+0x17f>
  801e8b:	b8 00 00 00 00       	mov    $0x0,%eax
  801e90:	e9 a4 01 00 00       	jmp    802039 <sget+0x323>
		bgin = usPag;
  801e95:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801e98:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  801e9b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e9e:	c1 e0 0c             	shl    $0xc,%eax
  801ea1:	89 c2                	mov    %eax,%edx
  801ea3:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ea8:	01 d0                	add    %edx,%eax
  801eaa:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
	areaSize[bgin] = need;
  801eaf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eb2:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801eb5:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin] = AREA_USED;
  801ebc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ebf:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801ec6:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  801eca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ecd:	05 00 00 08 00       	add    $0x80000,%eax
  801ed2:	c1 e0 0c             	shl    $0xc,%eax
  801ed5:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  801ed8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801edb:	83 ec 08             	sub    $0x8,%esp
  801ede:	50                   	push   %eax
  801edf:	ff 75 d8             	pushl  -0x28(%ebp)
  801ee2:	e8 52 05 00 00       	call   802439 <sys_get_shared_object>
  801ee7:	83 c4 10             	add    $0x10,%esp
  801eea:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  801eed:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  801ef1:	0f 89 3f 01 00 00    	jns    802036 <sget+0x320>
		uint32 n = areaSize[bgin];
  801ef7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801efa:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f01:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  801f04:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f07:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801f0e:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801f12:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801f17:	05 00 00 00 80       	add    $0x80000000,%eax
  801f1c:	c1 e8 0c             	shr    $0xc,%eax
  801f1f:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  801f22:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f25:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f28:	01 d0                	add    %edx,%eax
  801f2a:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  801f2d:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f30:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801f33:	73 45                	jae    801f7a <sget+0x264>
  801f35:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f38:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801f3f:	83 f8 02             	cmp    $0x2,%eax
  801f42:	75 36                	jne    801f7a <sget+0x264>
		n += areaSize[next];
  801f44:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f47:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f4e:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  801f51:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f54:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801f5b:	00 00 00 00 
			areaState[next] = AREA_NONE;
  801f5f:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f62:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801f69:	00 00 00 00 
			areaSize[bgin] = n;}
  801f6d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f70:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f73:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		uint32 pre = NO_AREA;
  801f7a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  801f81:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  801f88:	eb 13                	jmp    801f9d <sget+0x287>
			 pre=scann;
  801f8a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f8d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  801f90:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f93:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f9a:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  801f9d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fa0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801fa3:	72 e5                	jb     801f8a <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  801fa5:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801fa9:	74 4b                	je     801ff6 <sget+0x2e0>
  801fab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fae:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801fb5:	83 f8 02             	cmp    $0x2,%eax
  801fb8:	75 3c                	jne    801ff6 <sget+0x2e0>
			n += areaSize[pre];
  801fba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fbd:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801fc4:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  801fc7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fca:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801fd1:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  801fd5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fd8:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801fdf:	00 00 00 00 
			areaSize[pre]=n;
  801fe3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fe6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801fe9:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			bgin = pre;}
  801ff0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ff3:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  801ff6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ff9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ffc:	01 d0                	add    %edx,%eax
  801ffe:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802001:	75 2c                	jne    80202f <sget+0x319>
			areaSize[bgin] = 0;
  802003:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802006:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  80200d:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  802011:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802014:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80201b:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  80201f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802022:	05 00 00 08 00       	add    $0x80000,%eax
  802027:	c1 e0 0c             	shl    $0xc,%eax
  80202a:	a3 4c 40 90 00       	mov    %eax,0x90404c
		return NULL;
  80202f:	b8 00 00 00 00       	mov    $0x0,%eax
  802034:	eb 03                	jmp    802039 <sget+0x323>
	}
	    return (void*)address;
  802036:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  802039:	c9                   	leave  
  80203a:	c3                   	ret    

0080203b <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80203b:	55                   	push   %ebp
  80203c:	89 e5                	mov    %esp,%ebp
  80203e:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802041:	8b 45 08             	mov    0x8(%ebp),%eax
  802044:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  802047:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80204a:	85 c0                	test   %eax,%eax
  80204c:	79 16                	jns    802064 <sfree+0x29>
  80204e:	a1 4c 40 90 00       	mov    0x90404c,%eax
  802053:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  802056:	73 0c                	jae    802064 <sfree+0x29>
  802058:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80205b:	25 ff 0f 00 00       	and    $0xfff,%eax
  802060:	85 c0                	test   %eax,%eax
  802062:	74 17                	je     80207b <sfree+0x40>
  802064:	83 ec 04             	sub    $0x4,%esp
  802067:	68 cb 39 80 00       	push   $0x8039cb
  80206c:	68 4e 01 00 00       	push   $0x14e
  802071:	68 bf 39 80 00       	push   $0x8039bf
  802076:	e8 6f e3 ff ff       	call   8003ea <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  80207b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80207e:	05 00 00 00 80       	add    $0x80000000,%eax
  802083:	c1 e8 0c             	shr    $0xc,%eax
  802086:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  802089:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80208c:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  802093:	83 f8 01             	cmp    $0x1,%eax
  802096:	74 17                	je     8020af <sfree+0x74>
  802098:	83 ec 04             	sub    $0x4,%esp
  80209b:	68 cb 39 80 00       	push   $0x8039cb
  8020a0:	68 50 01 00 00       	push   $0x150
  8020a5:	68 bf 39 80 00       	push   $0x8039bf
  8020aa:	e8 3b e3 ff ff       	call   8003ea <_panic>
	sys_delete_shared_object(0, virtual_address);
  8020af:	83 ec 08             	sub    $0x8,%esp
  8020b2:	ff 75 08             	pushl  0x8(%ebp)
  8020b5:	6a 00                	push   $0x0
  8020b7:	e8 9a 03 00 00       	call   802456 <sys_delete_shared_object>
  8020bc:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  8020bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020c2:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8020c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  8020cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020cf:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8020d6:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8020da:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8020df:	05 00 00 00 80       	add    $0x80000000,%eax
  8020e4:	c1 e8 0c             	shr    $0xc,%eax
  8020e7:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  8020ea:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8020ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020f0:	01 d0                	add    %edx,%eax
  8020f2:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  8020f5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020f8:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8020fb:	73 45                	jae    802142 <sfree+0x107>
  8020fd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802100:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  802107:	83 f8 02             	cmp    $0x2,%eax
  80210a:	75 36                	jne    802142 <sfree+0x107>
			n += areaSize[next];
  80210c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80210f:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802116:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  802119:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80211c:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802123:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802127:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80212a:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802131:	00 00 00 00 
			areaSize[start] = n;
  802135:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802138:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80213b:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  802142:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  802149:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  802150:	eb 13                	jmp    802165 <sfree+0x12a>
		prev = k;
  802152:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802155:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  802158:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80215b:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802162:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  802165:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802168:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80216b:	72 e5                	jb     802152 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  80216d:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  802171:	74 4b                	je     8021be <sfree+0x183>
  802173:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802176:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80217d:	83 f8 02             	cmp    $0x2,%eax
  802180:	75 3c                	jne    8021be <sfree+0x183>
		n += areaSize[prev];
  802182:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802185:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80218c:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  80218f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802192:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802199:	00 00 00 00 
		areaState[start] = AREA_NONE;
  80219d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021a0:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8021a7:	00 00 00 00 
		areaSize[prev] = n;
  8021ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021ae:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8021b1:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		start = prev;
  8021b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  8021be:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021c4:	01 d0                	add    %edx,%eax
  8021c6:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8021c9:	75 2c                	jne    8021f7 <sfree+0x1bc>
		areaSize[start] = 0;
  8021cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021ce:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8021d5:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8021d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021dc:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8021e3:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  8021e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021ea:	05 00 00 08 00       	add    $0x80000,%eax
  8021ef:	c1 e0 0c             	shl    $0xc,%eax
  8021f2:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
}
  8021f7:	90                   	nop
  8021f8:	c9                   	leave  
  8021f9:	c3                   	ret    

008021fa <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8021fa:	55                   	push   %ebp
  8021fb:	89 e5                	mov    %esp,%ebp
  8021fd:	57                   	push   %edi
  8021fe:	56                   	push   %esi
  8021ff:	53                   	push   %ebx
  802200:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802203:	8b 45 08             	mov    0x8(%ebp),%eax
  802206:	8b 55 0c             	mov    0xc(%ebp),%edx
  802209:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80220c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80220f:	8b 7d 18             	mov    0x18(%ebp),%edi
  802212:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802215:	cd 30                	int    $0x30
  802217:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80221a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80221d:	83 c4 10             	add    $0x10,%esp
  802220:	5b                   	pop    %ebx
  802221:	5e                   	pop    %esi
  802222:	5f                   	pop    %edi
  802223:	5d                   	pop    %ebp
  802224:	c3                   	ret    

00802225 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802225:	55                   	push   %ebp
  802226:	89 e5                	mov    %esp,%ebp
  802228:	83 ec 04             	sub    $0x4,%esp
  80222b:	8b 45 10             	mov    0x10(%ebp),%eax
  80222e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802231:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802234:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802238:	8b 45 08             	mov    0x8(%ebp),%eax
  80223b:	6a 00                	push   $0x0
  80223d:	51                   	push   %ecx
  80223e:	52                   	push   %edx
  80223f:	ff 75 0c             	pushl  0xc(%ebp)
  802242:	50                   	push   %eax
  802243:	6a 00                	push   $0x0
  802245:	e8 b0 ff ff ff       	call   8021fa <syscall>
  80224a:	83 c4 18             	add    $0x18,%esp
}
  80224d:	90                   	nop
  80224e:	c9                   	leave  
  80224f:	c3                   	ret    

00802250 <sys_cgetc>:

int
sys_cgetc(void)
{
  802250:	55                   	push   %ebp
  802251:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802253:	6a 00                	push   $0x0
  802255:	6a 00                	push   $0x0
  802257:	6a 00                	push   $0x0
  802259:	6a 00                	push   $0x0
  80225b:	6a 00                	push   $0x0
  80225d:	6a 02                	push   $0x2
  80225f:	e8 96 ff ff ff       	call   8021fa <syscall>
  802264:	83 c4 18             	add    $0x18,%esp
}
  802267:	c9                   	leave  
  802268:	c3                   	ret    

00802269 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802269:	55                   	push   %ebp
  80226a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80226c:	6a 00                	push   $0x0
  80226e:	6a 00                	push   $0x0
  802270:	6a 00                	push   $0x0
  802272:	6a 00                	push   $0x0
  802274:	6a 00                	push   $0x0
  802276:	6a 03                	push   $0x3
  802278:	e8 7d ff ff ff       	call   8021fa <syscall>
  80227d:	83 c4 18             	add    $0x18,%esp
}
  802280:	90                   	nop
  802281:	c9                   	leave  
  802282:	c3                   	ret    

00802283 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802283:	55                   	push   %ebp
  802284:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802286:	6a 00                	push   $0x0
  802288:	6a 00                	push   $0x0
  80228a:	6a 00                	push   $0x0
  80228c:	6a 00                	push   $0x0
  80228e:	6a 00                	push   $0x0
  802290:	6a 04                	push   $0x4
  802292:	e8 63 ff ff ff       	call   8021fa <syscall>
  802297:	83 c4 18             	add    $0x18,%esp
}
  80229a:	90                   	nop
  80229b:	c9                   	leave  
  80229c:	c3                   	ret    

0080229d <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80229d:	55                   	push   %ebp
  80229e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8022a0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a6:	6a 00                	push   $0x0
  8022a8:	6a 00                	push   $0x0
  8022aa:	6a 00                	push   $0x0
  8022ac:	52                   	push   %edx
  8022ad:	50                   	push   %eax
  8022ae:	6a 08                	push   $0x8
  8022b0:	e8 45 ff ff ff       	call   8021fa <syscall>
  8022b5:	83 c4 18             	add    $0x18,%esp
}
  8022b8:	c9                   	leave  
  8022b9:	c3                   	ret    

008022ba <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8022ba:	55                   	push   %ebp
  8022bb:	89 e5                	mov    %esp,%ebp
  8022bd:	56                   	push   %esi
  8022be:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8022bf:	8b 75 18             	mov    0x18(%ebp),%esi
  8022c2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022c5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022c8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ce:	56                   	push   %esi
  8022cf:	53                   	push   %ebx
  8022d0:	51                   	push   %ecx
  8022d1:	52                   	push   %edx
  8022d2:	50                   	push   %eax
  8022d3:	6a 09                	push   $0x9
  8022d5:	e8 20 ff ff ff       	call   8021fa <syscall>
  8022da:	83 c4 18             	add    $0x18,%esp
}
  8022dd:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8022e0:	5b                   	pop    %ebx
  8022e1:	5e                   	pop    %esi
  8022e2:	5d                   	pop    %ebp
  8022e3:	c3                   	ret    

008022e4 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8022e4:	55                   	push   %ebp
  8022e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8022e7:	6a 00                	push   $0x0
  8022e9:	6a 00                	push   $0x0
  8022eb:	6a 00                	push   $0x0
  8022ed:	6a 00                	push   $0x0
  8022ef:	ff 75 08             	pushl  0x8(%ebp)
  8022f2:	6a 0a                	push   $0xa
  8022f4:	e8 01 ff ff ff       	call   8021fa <syscall>
  8022f9:	83 c4 18             	add    $0x18,%esp
}
  8022fc:	c9                   	leave  
  8022fd:	c3                   	ret    

008022fe <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8022fe:	55                   	push   %ebp
  8022ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802301:	6a 00                	push   $0x0
  802303:	6a 00                	push   $0x0
  802305:	6a 00                	push   $0x0
  802307:	ff 75 0c             	pushl  0xc(%ebp)
  80230a:	ff 75 08             	pushl  0x8(%ebp)
  80230d:	6a 0b                	push   $0xb
  80230f:	e8 e6 fe ff ff       	call   8021fa <syscall>
  802314:	83 c4 18             	add    $0x18,%esp
}
  802317:	c9                   	leave  
  802318:	c3                   	ret    

00802319 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802319:	55                   	push   %ebp
  80231a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80231c:	6a 00                	push   $0x0
  80231e:	6a 00                	push   $0x0
  802320:	6a 00                	push   $0x0
  802322:	6a 00                	push   $0x0
  802324:	6a 00                	push   $0x0
  802326:	6a 0c                	push   $0xc
  802328:	e8 cd fe ff ff       	call   8021fa <syscall>
  80232d:	83 c4 18             	add    $0x18,%esp
}
  802330:	c9                   	leave  
  802331:	c3                   	ret    

00802332 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802332:	55                   	push   %ebp
  802333:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802335:	6a 00                	push   $0x0
  802337:	6a 00                	push   $0x0
  802339:	6a 00                	push   $0x0
  80233b:	6a 00                	push   $0x0
  80233d:	6a 00                	push   $0x0
  80233f:	6a 0d                	push   $0xd
  802341:	e8 b4 fe ff ff       	call   8021fa <syscall>
  802346:	83 c4 18             	add    $0x18,%esp
}
  802349:	c9                   	leave  
  80234a:	c3                   	ret    

0080234b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80234b:	55                   	push   %ebp
  80234c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80234e:	6a 00                	push   $0x0
  802350:	6a 00                	push   $0x0
  802352:	6a 00                	push   $0x0
  802354:	6a 00                	push   $0x0
  802356:	6a 00                	push   $0x0
  802358:	6a 0e                	push   $0xe
  80235a:	e8 9b fe ff ff       	call   8021fa <syscall>
  80235f:	83 c4 18             	add    $0x18,%esp
}
  802362:	c9                   	leave  
  802363:	c3                   	ret    

00802364 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802364:	55                   	push   %ebp
  802365:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802367:	6a 00                	push   $0x0
  802369:	6a 00                	push   $0x0
  80236b:	6a 00                	push   $0x0
  80236d:	6a 00                	push   $0x0
  80236f:	6a 00                	push   $0x0
  802371:	6a 0f                	push   $0xf
  802373:	e8 82 fe ff ff       	call   8021fa <syscall>
  802378:	83 c4 18             	add    $0x18,%esp
}
  80237b:	c9                   	leave  
  80237c:	c3                   	ret    

0080237d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80237d:	55                   	push   %ebp
  80237e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802380:	6a 00                	push   $0x0
  802382:	6a 00                	push   $0x0
  802384:	6a 00                	push   $0x0
  802386:	6a 00                	push   $0x0
  802388:	ff 75 08             	pushl  0x8(%ebp)
  80238b:	6a 10                	push   $0x10
  80238d:	e8 68 fe ff ff       	call   8021fa <syscall>
  802392:	83 c4 18             	add    $0x18,%esp
}
  802395:	c9                   	leave  
  802396:	c3                   	ret    

00802397 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802397:	55                   	push   %ebp
  802398:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80239a:	6a 00                	push   $0x0
  80239c:	6a 00                	push   $0x0
  80239e:	6a 00                	push   $0x0
  8023a0:	6a 00                	push   $0x0
  8023a2:	6a 00                	push   $0x0
  8023a4:	6a 11                	push   $0x11
  8023a6:	e8 4f fe ff ff       	call   8021fa <syscall>
  8023ab:	83 c4 18             	add    $0x18,%esp
}
  8023ae:	90                   	nop
  8023af:	c9                   	leave  
  8023b0:	c3                   	ret    

008023b1 <sys_cputc>:

void
sys_cputc(const char c)
{
  8023b1:	55                   	push   %ebp
  8023b2:	89 e5                	mov    %esp,%ebp
  8023b4:	83 ec 04             	sub    $0x4,%esp
  8023b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ba:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8023bd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8023c1:	6a 00                	push   $0x0
  8023c3:	6a 00                	push   $0x0
  8023c5:	6a 00                	push   $0x0
  8023c7:	6a 00                	push   $0x0
  8023c9:	50                   	push   %eax
  8023ca:	6a 01                	push   $0x1
  8023cc:	e8 29 fe ff ff       	call   8021fa <syscall>
  8023d1:	83 c4 18             	add    $0x18,%esp
}
  8023d4:	90                   	nop
  8023d5:	c9                   	leave  
  8023d6:	c3                   	ret    

008023d7 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8023d7:	55                   	push   %ebp
  8023d8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8023da:	6a 00                	push   $0x0
  8023dc:	6a 00                	push   $0x0
  8023de:	6a 00                	push   $0x0
  8023e0:	6a 00                	push   $0x0
  8023e2:	6a 00                	push   $0x0
  8023e4:	6a 14                	push   $0x14
  8023e6:	e8 0f fe ff ff       	call   8021fa <syscall>
  8023eb:	83 c4 18             	add    $0x18,%esp
}
  8023ee:	90                   	nop
  8023ef:	c9                   	leave  
  8023f0:	c3                   	ret    

008023f1 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8023f1:	55                   	push   %ebp
  8023f2:	89 e5                	mov    %esp,%ebp
  8023f4:	83 ec 04             	sub    $0x4,%esp
  8023f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8023fa:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8023fd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802400:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802404:	8b 45 08             	mov    0x8(%ebp),%eax
  802407:	6a 00                	push   $0x0
  802409:	51                   	push   %ecx
  80240a:	52                   	push   %edx
  80240b:	ff 75 0c             	pushl  0xc(%ebp)
  80240e:	50                   	push   %eax
  80240f:	6a 15                	push   $0x15
  802411:	e8 e4 fd ff ff       	call   8021fa <syscall>
  802416:	83 c4 18             	add    $0x18,%esp
}
  802419:	c9                   	leave  
  80241a:	c3                   	ret    

0080241b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80241b:	55                   	push   %ebp
  80241c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80241e:	8b 55 10             	mov    0x10(%ebp),%edx
  802421:	8b 45 0c             	mov    0xc(%ebp),%eax
  802424:	6a 00                	push   $0x0
  802426:	6a 00                	push   $0x0
  802428:	52                   	push   %edx
  802429:	50                   	push   %eax
  80242a:	ff 75 08             	pushl  0x8(%ebp)
  80242d:	6a 16                	push   $0x16
  80242f:	e8 c6 fd ff ff       	call   8021fa <syscall>
  802434:	83 c4 18             	add    $0x18,%esp
}
  802437:	c9                   	leave  
  802438:	c3                   	ret    

00802439 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802439:	55                   	push   %ebp
  80243a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80243c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80243f:	8b 45 08             	mov    0x8(%ebp),%eax
  802442:	6a 00                	push   $0x0
  802444:	6a 00                	push   $0x0
  802446:	6a 00                	push   $0x0
  802448:	52                   	push   %edx
  802449:	50                   	push   %eax
  80244a:	6a 17                	push   $0x17
  80244c:	e8 a9 fd ff ff       	call   8021fa <syscall>
  802451:	83 c4 18             	add    $0x18,%esp
}
  802454:	c9                   	leave  
  802455:	c3                   	ret    

00802456 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802456:	55                   	push   %ebp
  802457:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802459:	8b 55 0c             	mov    0xc(%ebp),%edx
  80245c:	8b 45 08             	mov    0x8(%ebp),%eax
  80245f:	6a 00                	push   $0x0
  802461:	6a 00                	push   $0x0
  802463:	6a 00                	push   $0x0
  802465:	52                   	push   %edx
  802466:	50                   	push   %eax
  802467:	6a 18                	push   $0x18
  802469:	e8 8c fd ff ff       	call   8021fa <syscall>
  80246e:	83 c4 18             	add    $0x18,%esp
}
  802471:	c9                   	leave  
  802472:	c3                   	ret    

00802473 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802473:	55                   	push   %ebp
  802474:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802476:	8b 45 08             	mov    0x8(%ebp),%eax
  802479:	6a 00                	push   $0x0
  80247b:	ff 75 14             	pushl  0x14(%ebp)
  80247e:	ff 75 10             	pushl  0x10(%ebp)
  802481:	ff 75 0c             	pushl  0xc(%ebp)
  802484:	50                   	push   %eax
  802485:	6a 19                	push   $0x19
  802487:	e8 6e fd ff ff       	call   8021fa <syscall>
  80248c:	83 c4 18             	add    $0x18,%esp
}
  80248f:	c9                   	leave  
  802490:	c3                   	ret    

00802491 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802491:	55                   	push   %ebp
  802492:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802494:	8b 45 08             	mov    0x8(%ebp),%eax
  802497:	6a 00                	push   $0x0
  802499:	6a 00                	push   $0x0
  80249b:	6a 00                	push   $0x0
  80249d:	6a 00                	push   $0x0
  80249f:	50                   	push   %eax
  8024a0:	6a 1a                	push   $0x1a
  8024a2:	e8 53 fd ff ff       	call   8021fa <syscall>
  8024a7:	83 c4 18             	add    $0x18,%esp
}
  8024aa:	90                   	nop
  8024ab:	c9                   	leave  
  8024ac:	c3                   	ret    

008024ad <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8024ad:	55                   	push   %ebp
  8024ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8024b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b3:	6a 00                	push   $0x0
  8024b5:	6a 00                	push   $0x0
  8024b7:	6a 00                	push   $0x0
  8024b9:	6a 00                	push   $0x0
  8024bb:	50                   	push   %eax
  8024bc:	6a 1b                	push   $0x1b
  8024be:	e8 37 fd ff ff       	call   8021fa <syscall>
  8024c3:	83 c4 18             	add    $0x18,%esp
}
  8024c6:	c9                   	leave  
  8024c7:	c3                   	ret    

008024c8 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8024c8:	55                   	push   %ebp
  8024c9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8024cb:	6a 00                	push   $0x0
  8024cd:	6a 00                	push   $0x0
  8024cf:	6a 00                	push   $0x0
  8024d1:	6a 00                	push   $0x0
  8024d3:	6a 00                	push   $0x0
  8024d5:	6a 05                	push   $0x5
  8024d7:	e8 1e fd ff ff       	call   8021fa <syscall>
  8024dc:	83 c4 18             	add    $0x18,%esp
}
  8024df:	c9                   	leave  
  8024e0:	c3                   	ret    

008024e1 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8024e1:	55                   	push   %ebp
  8024e2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8024e4:	6a 00                	push   $0x0
  8024e6:	6a 00                	push   $0x0
  8024e8:	6a 00                	push   $0x0
  8024ea:	6a 00                	push   $0x0
  8024ec:	6a 00                	push   $0x0
  8024ee:	6a 06                	push   $0x6
  8024f0:	e8 05 fd ff ff       	call   8021fa <syscall>
  8024f5:	83 c4 18             	add    $0x18,%esp
}
  8024f8:	c9                   	leave  
  8024f9:	c3                   	ret    

008024fa <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8024fa:	55                   	push   %ebp
  8024fb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8024fd:	6a 00                	push   $0x0
  8024ff:	6a 00                	push   $0x0
  802501:	6a 00                	push   $0x0
  802503:	6a 00                	push   $0x0
  802505:	6a 00                	push   $0x0
  802507:	6a 07                	push   $0x7
  802509:	e8 ec fc ff ff       	call   8021fa <syscall>
  80250e:	83 c4 18             	add    $0x18,%esp
}
  802511:	c9                   	leave  
  802512:	c3                   	ret    

00802513 <sys_exit_env>:


void sys_exit_env(void)
{
  802513:	55                   	push   %ebp
  802514:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802516:	6a 00                	push   $0x0
  802518:	6a 00                	push   $0x0
  80251a:	6a 00                	push   $0x0
  80251c:	6a 00                	push   $0x0
  80251e:	6a 00                	push   $0x0
  802520:	6a 1c                	push   $0x1c
  802522:	e8 d3 fc ff ff       	call   8021fa <syscall>
  802527:	83 c4 18             	add    $0x18,%esp
}
  80252a:	90                   	nop
  80252b:	c9                   	leave  
  80252c:	c3                   	ret    

0080252d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80252d:	55                   	push   %ebp
  80252e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802530:	6a 00                	push   $0x0
  802532:	6a 00                	push   $0x0
  802534:	ff 75 10             	pushl  0x10(%ebp)
  802537:	ff 75 0c             	pushl  0xc(%ebp)
  80253a:	ff 75 08             	pushl  0x8(%ebp)
  80253d:	6a 13                	push   $0x13
  80253f:	e8 b6 fc ff ff       	call   8021fa <syscall>
  802544:	83 c4 18             	add    $0x18,%esp
	return ;
  802547:	90                   	nop
}
  802548:	c9                   	leave  
  802549:	c3                   	ret    

0080254a <sys_rcr2>:
uint32 sys_rcr2()
{
  80254a:	55                   	push   %ebp
  80254b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80254d:	6a 00                	push   $0x0
  80254f:	6a 00                	push   $0x0
  802551:	6a 00                	push   $0x0
  802553:	6a 00                	push   $0x0
  802555:	6a 00                	push   $0x0
  802557:	6a 1e                	push   $0x1e
  802559:	e8 9c fc ff ff       	call   8021fa <syscall>
  80255e:	83 c4 18             	add    $0x18,%esp
}
  802561:	c9                   	leave  
  802562:	c3                   	ret    

00802563 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802563:	55                   	push   %ebp
  802564:	89 e5                	mov    %esp,%ebp
  802566:	83 ec 04             	sub    $0x4,%esp
  802569:	8b 45 08             	mov    0x8(%ebp),%eax
  80256c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80256f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802573:	6a 00                	push   $0x0
  802575:	6a 00                	push   $0x0
  802577:	6a 00                	push   $0x0
  802579:	6a 00                	push   $0x0
  80257b:	50                   	push   %eax
  80257c:	6a 1f                	push   $0x1f
  80257e:	e8 77 fc ff ff       	call   8021fa <syscall>
  802583:	83 c4 18             	add    $0x18,%esp
	return ;
  802586:	90                   	nop
}
  802587:	c9                   	leave  
  802588:	c3                   	ret    

00802589 <rsttst>:
void rsttst()
{
  802589:	55                   	push   %ebp
  80258a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80258c:	6a 00                	push   $0x0
  80258e:	6a 00                	push   $0x0
  802590:	6a 00                	push   $0x0
  802592:	6a 00                	push   $0x0
  802594:	6a 00                	push   $0x0
  802596:	6a 21                	push   $0x21
  802598:	e8 5d fc ff ff       	call   8021fa <syscall>
  80259d:	83 c4 18             	add    $0x18,%esp
	return ;
  8025a0:	90                   	nop
}
  8025a1:	c9                   	leave  
  8025a2:	c3                   	ret    

008025a3 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8025a3:	55                   	push   %ebp
  8025a4:	89 e5                	mov    %esp,%ebp
  8025a6:	83 ec 04             	sub    $0x4,%esp
  8025a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8025ac:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8025af:	8b 55 18             	mov    0x18(%ebp),%edx
  8025b2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025b6:	52                   	push   %edx
  8025b7:	50                   	push   %eax
  8025b8:	ff 75 10             	pushl  0x10(%ebp)
  8025bb:	ff 75 0c             	pushl  0xc(%ebp)
  8025be:	ff 75 08             	pushl  0x8(%ebp)
  8025c1:	6a 20                	push   $0x20
  8025c3:	e8 32 fc ff ff       	call   8021fa <syscall>
  8025c8:	83 c4 18             	add    $0x18,%esp
	return ;
  8025cb:	90                   	nop
}
  8025cc:	c9                   	leave  
  8025cd:	c3                   	ret    

008025ce <chktst>:
void chktst(uint32 n)
{
  8025ce:	55                   	push   %ebp
  8025cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8025d1:	6a 00                	push   $0x0
  8025d3:	6a 00                	push   $0x0
  8025d5:	6a 00                	push   $0x0
  8025d7:	6a 00                	push   $0x0
  8025d9:	ff 75 08             	pushl  0x8(%ebp)
  8025dc:	6a 22                	push   $0x22
  8025de:	e8 17 fc ff ff       	call   8021fa <syscall>
  8025e3:	83 c4 18             	add    $0x18,%esp
	return ;
  8025e6:	90                   	nop
}
  8025e7:	c9                   	leave  
  8025e8:	c3                   	ret    

008025e9 <inctst>:

void inctst()
{
  8025e9:	55                   	push   %ebp
  8025ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8025ec:	6a 00                	push   $0x0
  8025ee:	6a 00                	push   $0x0
  8025f0:	6a 00                	push   $0x0
  8025f2:	6a 00                	push   $0x0
  8025f4:	6a 00                	push   $0x0
  8025f6:	6a 23                	push   $0x23
  8025f8:	e8 fd fb ff ff       	call   8021fa <syscall>
  8025fd:	83 c4 18             	add    $0x18,%esp
	return ;
  802600:	90                   	nop
}
  802601:	c9                   	leave  
  802602:	c3                   	ret    

00802603 <gettst>:
uint32 gettst()
{
  802603:	55                   	push   %ebp
  802604:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802606:	6a 00                	push   $0x0
  802608:	6a 00                	push   $0x0
  80260a:	6a 00                	push   $0x0
  80260c:	6a 00                	push   $0x0
  80260e:	6a 00                	push   $0x0
  802610:	6a 24                	push   $0x24
  802612:	e8 e3 fb ff ff       	call   8021fa <syscall>
  802617:	83 c4 18             	add    $0x18,%esp
}
  80261a:	c9                   	leave  
  80261b:	c3                   	ret    

0080261c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80261c:	55                   	push   %ebp
  80261d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80261f:	6a 00                	push   $0x0
  802621:	6a 00                	push   $0x0
  802623:	6a 00                	push   $0x0
  802625:	6a 00                	push   $0x0
  802627:	6a 00                	push   $0x0
  802629:	6a 25                	push   $0x25
  80262b:	e8 ca fb ff ff       	call   8021fa <syscall>
  802630:	83 c4 18             	add    $0x18,%esp
  802633:	a3 48 40 90 00       	mov    %eax,0x904048
	return uheapPlaceStrategy ;
  802638:	a1 48 40 90 00       	mov    0x904048,%eax
}
  80263d:	c9                   	leave  
  80263e:	c3                   	ret    

0080263f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80263f:	55                   	push   %ebp
  802640:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802642:	8b 45 08             	mov    0x8(%ebp),%eax
  802645:	a3 48 40 90 00       	mov    %eax,0x904048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80264a:	6a 00                	push   $0x0
  80264c:	6a 00                	push   $0x0
  80264e:	6a 00                	push   $0x0
  802650:	6a 00                	push   $0x0
  802652:	ff 75 08             	pushl  0x8(%ebp)
  802655:	6a 26                	push   $0x26
  802657:	e8 9e fb ff ff       	call   8021fa <syscall>
  80265c:	83 c4 18             	add    $0x18,%esp
	return ;
  80265f:	90                   	nop
}
  802660:	c9                   	leave  
  802661:	c3                   	ret    

00802662 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802662:	55                   	push   %ebp
  802663:	89 e5                	mov    %esp,%ebp
  802665:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802666:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802669:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80266c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80266f:	8b 45 08             	mov    0x8(%ebp),%eax
  802672:	6a 00                	push   $0x0
  802674:	53                   	push   %ebx
  802675:	51                   	push   %ecx
  802676:	52                   	push   %edx
  802677:	50                   	push   %eax
  802678:	6a 27                	push   $0x27
  80267a:	e8 7b fb ff ff       	call   8021fa <syscall>
  80267f:	83 c4 18             	add    $0x18,%esp
}
  802682:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802685:	c9                   	leave  
  802686:	c3                   	ret    

00802687 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802687:	55                   	push   %ebp
  802688:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80268a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80268d:	8b 45 08             	mov    0x8(%ebp),%eax
  802690:	6a 00                	push   $0x0
  802692:	6a 00                	push   $0x0
  802694:	6a 00                	push   $0x0
  802696:	52                   	push   %edx
  802697:	50                   	push   %eax
  802698:	6a 28                	push   $0x28
  80269a:	e8 5b fb ff ff       	call   8021fa <syscall>
  80269f:	83 c4 18             	add    $0x18,%esp
}
  8026a2:	c9                   	leave  
  8026a3:	c3                   	ret    

008026a4 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8026a4:	55                   	push   %ebp
  8026a5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8026a7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8026aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b0:	6a 00                	push   $0x0
  8026b2:	51                   	push   %ecx
  8026b3:	ff 75 10             	pushl  0x10(%ebp)
  8026b6:	52                   	push   %edx
  8026b7:	50                   	push   %eax
  8026b8:	6a 29                	push   $0x29
  8026ba:	e8 3b fb ff ff       	call   8021fa <syscall>
  8026bf:	83 c4 18             	add    $0x18,%esp
}
  8026c2:	c9                   	leave  
  8026c3:	c3                   	ret    

008026c4 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8026c4:	55                   	push   %ebp
  8026c5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8026c7:	6a 00                	push   $0x0
  8026c9:	6a 00                	push   $0x0
  8026cb:	ff 75 10             	pushl  0x10(%ebp)
  8026ce:	ff 75 0c             	pushl  0xc(%ebp)
  8026d1:	ff 75 08             	pushl  0x8(%ebp)
  8026d4:	6a 12                	push   $0x12
  8026d6:	e8 1f fb ff ff       	call   8021fa <syscall>
  8026db:	83 c4 18             	add    $0x18,%esp
	return ;
  8026de:	90                   	nop
}
  8026df:	c9                   	leave  
  8026e0:	c3                   	ret    

008026e1 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8026e1:	55                   	push   %ebp
  8026e2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8026e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ea:	6a 00                	push   $0x0
  8026ec:	6a 00                	push   $0x0
  8026ee:	6a 00                	push   $0x0
  8026f0:	52                   	push   %edx
  8026f1:	50                   	push   %eax
  8026f2:	6a 2a                	push   $0x2a
  8026f4:	e8 01 fb ff ff       	call   8021fa <syscall>
  8026f9:	83 c4 18             	add    $0x18,%esp
	return;
  8026fc:	90                   	nop
}
  8026fd:	c9                   	leave  
  8026fe:	c3                   	ret    

008026ff <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8026ff:	55                   	push   %ebp
  802700:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802702:	6a 00                	push   $0x0
  802704:	6a 00                	push   $0x0
  802706:	6a 00                	push   $0x0
  802708:	6a 00                	push   $0x0
  80270a:	6a 00                	push   $0x0
  80270c:	6a 2b                	push   $0x2b
  80270e:	e8 e7 fa ff ff       	call   8021fa <syscall>
  802713:	83 c4 18             	add    $0x18,%esp
}
  802716:	c9                   	leave  
  802717:	c3                   	ret    

00802718 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802718:	55                   	push   %ebp
  802719:	89 e5                	mov    %esp,%ebp
  80271b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80271e:	83 ec 04             	sub    $0x4,%esp
  802721:	68 e3 39 80 00       	push   $0x8039e3
  802726:	68 0a 01 00 00       	push   $0x10a
  80272b:	68 f3 39 80 00       	push   $0x8039f3
  802730:	e8 b5 dc ff ff       	call   8003ea <_panic>

00802735 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802735:	55                   	push   %ebp
  802736:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802738:	6a 00                	push   $0x0
  80273a:	6a 00                	push   $0x0
  80273c:	6a 00                	push   $0x0
  80273e:	ff 75 0c             	pushl  0xc(%ebp)
  802741:	ff 75 08             	pushl  0x8(%ebp)
  802744:	6a 33                	push   $0x33
  802746:	e8 af fa ff ff       	call   8021fa <syscall>
  80274b:	83 c4 18             	add    $0x18,%esp
	return;
  80274e:	90                   	nop
}
  80274f:	c9                   	leave  
  802750:	c3                   	ret    

00802751 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802751:	55                   	push   %ebp
  802752:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802754:	6a 00                	push   $0x0
  802756:	6a 00                	push   $0x0
  802758:	6a 00                	push   $0x0
  80275a:	ff 75 0c             	pushl  0xc(%ebp)
  80275d:	ff 75 08             	pushl  0x8(%ebp)
  802760:	6a 34                	push   $0x34
  802762:	e8 93 fa ff ff       	call   8021fa <syscall>
  802767:	83 c4 18             	add    $0x18,%esp
	return ;
  80276a:	90                   	nop
}
  80276b:	c9                   	leave  
  80276c:	c3                   	ret    

0080276d <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80276d:	55                   	push   %ebp
  80276e:	89 e5                	mov    %esp,%ebp
  802770:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802773:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80277a:	eb 36                	jmp    8027b2 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80277c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80277f:	c1 e0 04             	shl    $0x4,%eax
  802782:	05 60 40 90 00       	add    $0x904060,%eax
  802787:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80278d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802790:	c1 e0 04             	shl    $0x4,%eax
  802793:	05 64 40 90 00       	add    $0x904064,%eax
  802798:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80279e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027a1:	c1 e0 04             	shl    $0x4,%eax
  8027a4:	05 6c 40 90 00       	add    $0x90406c,%eax
  8027a9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8027af:	ff 45 fc             	incl   -0x4(%ebp)
  8027b2:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8027b6:	7e c4                	jle    80277c <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8027b8:	90                   	nop
  8027b9:	c9                   	leave  
  8027ba:	c3                   	ret    

008027bb <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8027bb:	55                   	push   %ebp
  8027bc:	89 e5                	mov    %esp,%ebp
  8027be:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027c1:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8027c8:	eb 24                	jmp    8027ee <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8027ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027cd:	c1 e0 04             	shl    $0x4,%eax
  8027d0:	05 6c 40 90 00       	add    $0x90406c,%eax
  8027d5:	8b 00                	mov    (%eax),%eax
  8027d7:	83 ec 04             	sub    $0x4,%esp
  8027da:	50                   	push   %eax
  8027db:	ff 75 f4             	pushl  -0xc(%ebp)
  8027de:	68 04 3a 80 00       	push   $0x803a04
  8027e3:	e8 d0 de ff ff       	call   8006b8 <cprintf>
  8027e8:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027eb:	ff 45 f4             	incl   -0xc(%ebp)
  8027ee:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8027f2:	7e d6                	jle    8027ca <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8027f4:	90                   	nop
  8027f5:	c9                   	leave  
  8027f6:	c3                   	ret    

008027f7 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  8027f7:	55                   	push   %ebp
  8027f8:	89 e5                	mov    %esp,%ebp
  8027fa:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  8027fd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802801:	75 07                	jne    80280a <get_block_size+0x13>
  802803:	b8 00 00 00 00       	mov    $0x0,%eax
  802808:	eb 1c                	jmp    802826 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  80280a:	8b 45 08             	mov    0x8(%ebp),%eax
  80280d:	83 e8 0a             	sub    $0xa,%eax
  802810:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802813:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802816:	8a 00                	mov    (%eax),%al
  802818:	0f b6 c0             	movzbl %al,%eax
  80281b:	ba 01 00 00 00       	mov    $0x1,%edx
  802820:	88 c1                	mov    %al,%cl
  802822:	d3 e2                	shl    %cl,%edx
  802824:	89 d0                	mov    %edx,%eax
}
  802826:	c9                   	leave  
  802827:	c3                   	ret    

00802828 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802828:	55                   	push   %ebp
  802829:	89 e5                	mov    %esp,%ebp
  80282b:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  80282e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802832:	74 09                	je     80283d <alloc_block+0x15>
  802834:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  80283b:	76 0a                	jbe    802847 <alloc_block+0x1f>
  80283d:	b8 00 00 00 00       	mov    $0x0,%eax
  802842:	e9 45 03 00 00       	jmp    802b8c <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  802847:	8b 45 08             	mov    0x8(%ebp),%eax
  80284a:	83 c0 0a             	add    $0xa,%eax
  80284d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802850:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802854:	eb 1b                	jmp    802871 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802856:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  80285a:	ba 01 00 00 00       	mov    $0x1,%edx
  80285f:	88 c1                	mov    %al,%cl
  802861:	d3 e2                	shl    %cl,%edx
  802863:	89 d0                	mov    %edx,%eax
  802865:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802868:	73 0f                	jae    802879 <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  80286a:	8a 45 f7             	mov    -0x9(%ebp),%al
  80286d:	40                   	inc    %eax
  80286e:	88 45 f7             	mov    %al,-0x9(%ebp)
  802871:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802875:	76 df                	jbe    802856 <alloc_block+0x2e>
  802877:	eb 01                	jmp    80287a <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802879:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  80287a:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  80287e:	76 0a                	jbe    80288a <alloc_block+0x62>
  802880:	b8 00 00 00 00       	mov    $0x0,%eax
  802885:	e9 02 03 00 00       	jmp    802b8c <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  80288a:	8a 45 f7             	mov    -0x9(%ebp),%al
  80288d:	88 45 f6             	mov    %al,-0xa(%ebp)
  802890:	eb 19                	jmp    8028ab <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802892:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802896:	c1 e0 04             	shl    $0x4,%eax
  802899:	05 60 40 90 00       	add    $0x904060,%eax
  80289e:	8b 00                	mov    (%eax),%eax
  8028a0:	85 c0                	test   %eax,%eax
  8028a2:	75 0f                	jne    8028b3 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8028a4:	8a 45 f6             	mov    -0xa(%ebp),%al
  8028a7:	40                   	inc    %eax
  8028a8:	88 45 f6             	mov    %al,-0xa(%ebp)
  8028ab:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8028af:	76 e1                	jbe    802892 <alloc_block+0x6a>
  8028b1:	eb 01                	jmp    8028b4 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8028b3:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  8028b4:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8028b8:	0f 86 0b 01 00 00    	jbe    8029c9 <alloc_block+0x1a1>
		void *page =create_buddy_space();
  8028be:	e8 19 ed ff ff       	call   8015dc <create_buddy_space>
  8028c3:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  8028c6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8028ca:	75 0a                	jne    8028d6 <alloc_block+0xae>
  8028cc:	b8 00 00 00 00       	mov    $0x0,%eax
  8028d1:	e9 b6 02 00 00       	jmp    802b8c <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  8028d6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028d9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  8028dc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028df:	05 00 08 00 00       	add    $0x800,%eax
  8028e4:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  8028e7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ea:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  8028ed:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  8028f4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028f7:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  8028fa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8028fd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802901:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802905:	75 14                	jne    80291b <alloc_block+0xf3>
  802907:	83 ec 04             	sub    $0x4,%esp
  80290a:	68 14 3a 80 00       	push   $0x803a14
  80290f:	6a 55                	push   $0x55
  802911:	68 37 3a 80 00       	push   $0x803a37
  802916:	e8 cf da ff ff       	call   8003ea <_panic>
  80291b:	8b 15 10 41 90 00    	mov    0x904110,%edx
  802921:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802924:	89 50 02             	mov    %edx,0x2(%eax)
  802927:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80292a:	8b 40 02             	mov    0x2(%eax),%eax
  80292d:	85 c0                	test   %eax,%eax
  80292f:	74 0d                	je     80293e <alloc_block+0x116>
  802931:	a1 10 41 90 00       	mov    0x904110,%eax
  802936:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802939:	89 50 06             	mov    %edx,0x6(%eax)
  80293c:	eb 08                	jmp    802946 <alloc_block+0x11e>
  80293e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802941:	a3 14 41 90 00       	mov    %eax,0x904114
  802946:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802949:	a3 10 41 90 00       	mov    %eax,0x904110
  80294e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802951:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802958:	a1 1c 41 90 00       	mov    0x90411c,%eax
  80295d:	40                   	inc    %eax
  80295e:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  802963:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802967:	75 14                	jne    80297d <alloc_block+0x155>
  802969:	83 ec 04             	sub    $0x4,%esp
  80296c:	68 14 3a 80 00       	push   $0x803a14
  802971:	6a 56                	push   $0x56
  802973:	68 37 3a 80 00       	push   $0x803a37
  802978:	e8 6d da ff ff       	call   8003ea <_panic>
  80297d:	8b 15 10 41 90 00    	mov    0x904110,%edx
  802983:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802986:	89 50 02             	mov    %edx,0x2(%eax)
  802989:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80298c:	8b 40 02             	mov    0x2(%eax),%eax
  80298f:	85 c0                	test   %eax,%eax
  802991:	74 0d                	je     8029a0 <alloc_block+0x178>
  802993:	a1 10 41 90 00       	mov    0x904110,%eax
  802998:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80299b:	89 50 06             	mov    %edx,0x6(%eax)
  80299e:	eb 08                	jmp    8029a8 <alloc_block+0x180>
  8029a0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029a3:	a3 14 41 90 00       	mov    %eax,0x904114
  8029a8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029ab:	a3 10 41 90 00       	mov    %eax,0x904110
  8029b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029b3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029ba:	a1 1c 41 90 00       	mov    0x90411c,%eax
  8029bf:	40                   	inc    %eax
  8029c0:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  8029c5:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  8029c9:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8029cd:	c1 e0 04             	shl    $0x4,%eax
  8029d0:	05 60 40 90 00       	add    $0x904060,%eax
  8029d5:	8b 00                	mov    (%eax),%eax
  8029d7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  8029da:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8029de:	75 14                	jne    8029f4 <alloc_block+0x1cc>
  8029e0:	83 ec 04             	sub    $0x4,%esp
  8029e3:	68 4f 3a 80 00       	push   $0x803a4f
  8029e8:	6a 5a                	push   $0x5a
  8029ea:	68 37 3a 80 00       	push   $0x803a37
  8029ef:	e8 f6 d9 ff ff       	call   8003ea <_panic>
  8029f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f7:	8b 40 02             	mov    0x2(%eax),%eax
  8029fa:	85 c0                	test   %eax,%eax
  8029fc:	74 11                	je     802a0f <alloc_block+0x1e7>
  8029fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a01:	8b 40 02             	mov    0x2(%eax),%eax
  802a04:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a07:	8b 52 06             	mov    0x6(%edx),%edx
  802a0a:	89 50 06             	mov    %edx,0x6(%eax)
  802a0d:	eb 15                	jmp    802a24 <alloc_block+0x1fc>
  802a0f:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802a13:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a16:	8b 40 06             	mov    0x6(%eax),%eax
  802a19:	c1 e2 04             	shl    $0x4,%edx
  802a1c:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802a22:	89 02                	mov    %eax,(%edx)
  802a24:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a27:	8b 40 06             	mov    0x6(%eax),%eax
  802a2a:	85 c0                	test   %eax,%eax
  802a2c:	74 11                	je     802a3f <alloc_block+0x217>
  802a2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a31:	8b 40 06             	mov    0x6(%eax),%eax
  802a34:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a37:	8b 52 02             	mov    0x2(%edx),%edx
  802a3a:	89 50 02             	mov    %edx,0x2(%eax)
  802a3d:	eb 15                	jmp    802a54 <alloc_block+0x22c>
  802a3f:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802a43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a46:	8b 40 02             	mov    0x2(%eax),%eax
  802a49:	c1 e2 04             	shl    $0x4,%edx
  802a4c:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802a52:	89 02                	mov    %eax,(%edx)
  802a54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a57:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a61:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a68:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a6c:	89 c2                	mov    %eax,%edx
  802a6e:	c1 e2 04             	shl    $0x4,%edx
  802a71:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802a77:	8b 12                	mov    (%edx),%edx
  802a79:	4a                   	dec    %edx
  802a7a:	c1 e0 04             	shl    $0x4,%eax
  802a7d:	05 6c 40 90 00       	add    $0x90406c,%eax
  802a82:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  802a84:	e9 e2 00 00 00       	jmp    802b6b <alloc_block+0x343>
		foundLevel--;
  802a89:	8a 45 f6             	mov    -0xa(%ebp),%al
  802a8c:	48                   	dec    %eax
  802a8d:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  802a90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a93:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  802a96:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a9a:	ba 01 00 00 00       	mov    $0x1,%edx
  802a9f:	88 c1                	mov    %al,%cl
  802aa1:	d3 e2                	shl    %cl,%edx
  802aa3:	89 d0                	mov    %edx,%eax
  802aa5:	89 c2                	mov    %eax,%edx
  802aa7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aaa:	01 d0                	add    %edx,%eax
  802aac:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  802aaf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ab2:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802ab5:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  802ab7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802aba:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  802abe:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ac1:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802ac4:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  802ac6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ac9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  802acd:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802ad1:	75 14                	jne    802ae7 <alloc_block+0x2bf>
  802ad3:	83 ec 04             	sub    $0x4,%esp
  802ad6:	68 14 3a 80 00       	push   $0x803a14
  802adb:	6a 63                	push   $0x63
  802add:	68 37 3a 80 00       	push   $0x803a37
  802ae2:	e8 03 d9 ff ff       	call   8003ea <_panic>
  802ae7:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802aeb:	c1 e0 04             	shl    $0x4,%eax
  802aee:	05 60 40 90 00       	add    $0x904060,%eax
  802af3:	8b 10                	mov    (%eax),%edx
  802af5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802af8:	89 50 02             	mov    %edx,0x2(%eax)
  802afb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802afe:	8b 40 02             	mov    0x2(%eax),%eax
  802b01:	85 c0                	test   %eax,%eax
  802b03:	74 16                	je     802b1b <alloc_block+0x2f3>
  802b05:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b09:	c1 e0 04             	shl    $0x4,%eax
  802b0c:	05 60 40 90 00       	add    $0x904060,%eax
  802b11:	8b 00                	mov    (%eax),%eax
  802b13:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802b16:	89 50 06             	mov    %edx,0x6(%eax)
  802b19:	eb 12                	jmp    802b2d <alloc_block+0x305>
  802b1b:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b1f:	c1 e0 04             	shl    $0x4,%eax
  802b22:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802b28:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b2b:	89 02                	mov    %eax,(%edx)
  802b2d:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b31:	c1 e0 04             	shl    $0x4,%eax
  802b34:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802b3a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b3d:	89 02                	mov    %eax,(%edx)
  802b3f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b42:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b49:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b4d:	89 c2                	mov    %eax,%edx
  802b4f:	c1 e2 04             	shl    $0x4,%edx
  802b52:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802b58:	8b 12                	mov    (%edx),%edx
  802b5a:	42                   	inc    %edx
  802b5b:	c1 e0 04             	shl    $0x4,%eax
  802b5e:	05 6c 40 90 00       	add    $0x90406c,%eax
  802b63:	89 10                	mov    %edx,(%eax)
	    block =left;
  802b65:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b68:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  802b6b:	8a 45 f6             	mov    -0xa(%ebp),%al
  802b6e:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802b71:	0f 87 12 ff ff ff    	ja     802a89 <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  802b77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b7a:	8a 55 f7             	mov    -0x9(%ebp),%dl
  802b7d:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  802b7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b82:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  802b86:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b89:	83 c0 0a             	add    $0xa,%eax
}
  802b8c:	c9                   	leave  
  802b8d:	c3                   	ret    

00802b8e <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  802b8e:	55                   	push   %ebp
  802b8f:	89 e5                	mov    %esp,%ebp
  802b91:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802b94:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b98:	0f 84 3c 02 00 00    	je     802dda <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  802b9e:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba1:	83 e8 0a             	sub    $0xa,%eax
  802ba4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  802ba7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802baa:	8a 40 01             	mov    0x1(%eax),%al
  802bad:	3c 01                	cmp    $0x1,%al
  802baf:	0f 84 28 02 00 00    	je     802ddd <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  802bb5:	e9 5b 01 00 00       	jmp    802d15 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  802bba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bbd:	8a 00                	mov    (%eax),%al
  802bbf:	0f b6 c0             	movzbl %al,%eax
  802bc2:	ba 01 00 00 00       	mov    $0x1,%edx
  802bc7:	88 c1                	mov    %al,%cl
  802bc9:	d3 e2                	shl    %cl,%edx
  802bcb:	89 d0                	mov    %edx,%eax
  802bcd:	89 c2                	mov    %eax,%edx
  802bcf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bd2:	31 d0                	xor    %edx,%eax
  802bd4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  802bd7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bda:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  802bdd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802be0:	8a 40 01             	mov    0x1(%eax),%al
  802be3:	84 c0                	test   %al,%al
  802be5:	0f 84 37 01 00 00    	je     802d22 <free_block+0x194>
  802beb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bee:	8a 10                	mov    (%eax),%dl
  802bf0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bf3:	8a 00                	mov    (%eax),%al
  802bf5:	38 c2                	cmp    %al,%dl
  802bf7:	0f 85 25 01 00 00    	jne    802d22 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  802bfd:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802c01:	75 14                	jne    802c17 <free_block+0x89>
  802c03:	83 ec 04             	sub    $0x4,%esp
  802c06:	68 4f 3a 80 00       	push   $0x803a4f
  802c0b:	6a 7a                	push   $0x7a
  802c0d:	68 37 3a 80 00       	push   $0x803a37
  802c12:	e8 d3 d7 ff ff       	call   8003ea <_panic>
  802c17:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c1a:	8b 40 02             	mov    0x2(%eax),%eax
  802c1d:	85 c0                	test   %eax,%eax
  802c1f:	74 11                	je     802c32 <free_block+0xa4>
  802c21:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c24:	8b 40 02             	mov    0x2(%eax),%eax
  802c27:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c2a:	8b 52 06             	mov    0x6(%edx),%edx
  802c2d:	89 50 06             	mov    %edx,0x6(%eax)
  802c30:	eb 19                	jmp    802c4b <free_block+0xbd>
  802c32:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c35:	8a 00                	mov    (%eax),%al
  802c37:	0f b6 d0             	movzbl %al,%edx
  802c3a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c3d:	8b 40 06             	mov    0x6(%eax),%eax
  802c40:	c1 e2 04             	shl    $0x4,%edx
  802c43:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802c49:	89 02                	mov    %eax,(%edx)
  802c4b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c4e:	8b 40 06             	mov    0x6(%eax),%eax
  802c51:	85 c0                	test   %eax,%eax
  802c53:	74 11                	je     802c66 <free_block+0xd8>
  802c55:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c58:	8b 40 06             	mov    0x6(%eax),%eax
  802c5b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c5e:	8b 52 02             	mov    0x2(%edx),%edx
  802c61:	89 50 02             	mov    %edx,0x2(%eax)
  802c64:	eb 19                	jmp    802c7f <free_block+0xf1>
  802c66:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c69:	8a 00                	mov    (%eax),%al
  802c6b:	0f b6 d0             	movzbl %al,%edx
  802c6e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c71:	8b 40 02             	mov    0x2(%eax),%eax
  802c74:	c1 e2 04             	shl    $0x4,%edx
  802c77:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802c7d:	89 02                	mov    %eax,(%edx)
  802c7f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c82:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c89:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c8c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c93:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c96:	8a 00                	mov    (%eax),%al
  802c98:	0f b6 c0             	movzbl %al,%eax
  802c9b:	89 c2                	mov    %eax,%edx
  802c9d:	c1 e2 04             	shl    $0x4,%edx
  802ca0:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802ca6:	8b 12                	mov    (%edx),%edx
  802ca8:	4a                   	dec    %edx
  802ca9:	c1 e0 04             	shl    $0x4,%eax
  802cac:	05 6c 40 90 00       	add    $0x90406c,%eax
  802cb1:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  802cb3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802cb6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cb9:	39 c2                	cmp    %eax,%edx
  802cbb:	73 15                	jae    802cd2 <free_block+0x144>
			block->level =0;
  802cbd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cc0:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802cc3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cc6:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  802cca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ccd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802cd0:	eb 0d                	jmp    802cdf <free_block+0x151>
		} else {
			buddy->level =0;
  802cd2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd5:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  802cd8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cdb:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  802cdf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ce2:	8a 00                	mov    (%eax),%al
  802ce4:	3c 0b                	cmp    $0xb,%al
  802ce6:	75 20                	jne    802d08 <free_block+0x17a>
			block->level =0;
  802ce8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ceb:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802cee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cf1:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  802cf5:	83 ec 0c             	sub    $0xc,%esp
  802cf8:	ff 75 f4             	pushl  -0xc(%ebp)
  802cfb:	e8 23 e9 ff ff       	call   801623 <delete_buddy_space>
  802d00:	83 c4 10             	add    $0x10,%esp
			return;
  802d03:	e9 d6 00 00 00       	jmp    802dde <free_block+0x250>
		}
		block->level++;
  802d08:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d0b:	8a 00                	mov    (%eax),%al
  802d0d:	8d 50 01             	lea    0x1(%eax),%edx
  802d10:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d13:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  802d15:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d18:	8a 00                	mov    (%eax),%al
  802d1a:	3c 0b                	cmp    $0xb,%al
  802d1c:	0f 86 98 fe ff ff    	jbe    802bba <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  802d22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d25:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  802d29:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802d2d:	75 17                	jne    802d46 <free_block+0x1b8>
  802d2f:	83 ec 04             	sub    $0x4,%esp
  802d32:	68 70 3a 80 00       	push   $0x803a70
  802d37:	68 8c 00 00 00       	push   $0x8c
  802d3c:	68 37 3a 80 00       	push   $0x803a37
  802d41:	e8 a4 d6 ff ff       	call   8003ea <_panic>
  802d46:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d49:	8a 00                	mov    (%eax),%al
  802d4b:	0f b6 c0             	movzbl %al,%eax
  802d4e:	c1 e0 04             	shl    $0x4,%eax
  802d51:	05 64 40 90 00       	add    $0x904064,%eax
  802d56:	8b 10                	mov    (%eax),%edx
  802d58:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d5b:	89 50 06             	mov    %edx,0x6(%eax)
  802d5e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d61:	8b 40 06             	mov    0x6(%eax),%eax
  802d64:	85 c0                	test   %eax,%eax
  802d66:	74 1a                	je     802d82 <free_block+0x1f4>
  802d68:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d6b:	8a 00                	mov    (%eax),%al
  802d6d:	0f b6 c0             	movzbl %al,%eax
  802d70:	c1 e0 04             	shl    $0x4,%eax
  802d73:	05 64 40 90 00       	add    $0x904064,%eax
  802d78:	8b 00                	mov    (%eax),%eax
  802d7a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d7d:	89 50 02             	mov    %edx,0x2(%eax)
  802d80:	eb 16                	jmp    802d98 <free_block+0x20a>
  802d82:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d85:	8a 00                	mov    (%eax),%al
  802d87:	0f b6 c0             	movzbl %al,%eax
  802d8a:	c1 e0 04             	shl    $0x4,%eax
  802d8d:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802d93:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d96:	89 02                	mov    %eax,(%edx)
  802d98:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d9b:	8a 00                	mov    (%eax),%al
  802d9d:	0f b6 c0             	movzbl %al,%eax
  802da0:	c1 e0 04             	shl    $0x4,%eax
  802da3:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802da9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dac:	89 02                	mov    %eax,(%edx)
  802dae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802db1:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802db8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dbb:	8a 00                	mov    (%eax),%al
  802dbd:	0f b6 c0             	movzbl %al,%eax
  802dc0:	89 c2                	mov    %eax,%edx
  802dc2:	c1 e2 04             	shl    $0x4,%edx
  802dc5:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802dcb:	8b 12                	mov    (%edx),%edx
  802dcd:	42                   	inc    %edx
  802dce:	c1 e0 04             	shl    $0x4,%eax
  802dd1:	05 6c 40 90 00       	add    $0x90406c,%eax
  802dd6:	89 10                	mov    %edx,(%eax)
  802dd8:	eb 04                	jmp    802dde <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802dda:	90                   	nop
  802ddb:	eb 01                	jmp    802dde <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  802ddd:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  802dde:	c9                   	leave  
  802ddf:	c3                   	ret    

00802de0 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  802de0:	55                   	push   %ebp
  802de1:	89 e5                	mov    %esp,%ebp
  802de3:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  802de6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802dea:	75 13                	jne    802dff <realloc_block+0x1f>
  802dec:	83 ec 0c             	sub    $0xc,%esp
  802def:	ff 75 0c             	pushl  0xc(%ebp)
  802df2:	e8 31 fa ff ff       	call   802828 <alloc_block>
  802df7:	83 c4 10             	add    $0x10,%esp
  802dfa:	e9 cb 01 00 00       	jmp    802fca <realloc_block+0x1ea>
	if (newSize == 0) {
  802dff:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802e03:	75 18                	jne    802e1d <realloc_block+0x3d>
		free_block(va);
  802e05:	83 ec 0c             	sub    $0xc,%esp
  802e08:	ff 75 08             	pushl  0x8(%ebp)
  802e0b:	e8 7e fd ff ff       	call   802b8e <free_block>
  802e10:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802e13:	b8 00 00 00 00       	mov    $0x0,%eax
  802e18:	e9 ad 01 00 00       	jmp    802fca <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  802e1d:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  802e24:	76 0a                	jbe    802e30 <realloc_block+0x50>
  802e26:	b8 00 00 00 00       	mov    $0x0,%eax
  802e2b:	e9 9a 01 00 00       	jmp    802fca <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802e30:	8b 45 08             	mov    0x8(%ebp),%eax
  802e33:	83 e8 0a             	sub    $0xa,%eax
  802e36:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  802e39:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e3c:	83 c0 0a             	add    $0xa,%eax
  802e3f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  802e42:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  802e46:	eb 07                	jmp    802e4f <realloc_block+0x6f>
  802e48:	8a 45 f7             	mov    -0x9(%ebp),%al
  802e4b:	40                   	inc    %eax
  802e4c:	88 45 f7             	mov    %al,-0x9(%ebp)
  802e4f:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802e53:	ba 01 00 00 00       	mov    $0x1,%edx
  802e58:	88 c1                	mov    %al,%cl
  802e5a:	d3 e2                	shl    %cl,%edx
  802e5c:	89 d0                	mov    %edx,%eax
  802e5e:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e61:	72 e5                	jb     802e48 <realloc_block+0x68>
	if (newLevel <= block->level) {
  802e63:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e66:	8a 00                	mov    (%eax),%al
  802e68:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802e6b:	0f 82 02 01 00 00    	jb     802f73 <realloc_block+0x193>
		while (block->level > newLevel) {
  802e71:	e9 ea 00 00 00       	jmp    802f60 <realloc_block+0x180>
			block->level--;
  802e76:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e79:	8a 00                	mov    (%eax),%al
  802e7b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e7e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e81:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  802e83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e86:	8a 00                	mov    (%eax),%al
  802e88:	0f b6 c0             	movzbl %al,%eax
  802e8b:	ba 01 00 00 00       	mov    $0x1,%edx
  802e90:	88 c1                	mov    %al,%cl
  802e92:	d3 e2                	shl    %cl,%edx
  802e94:	89 d0                	mov    %edx,%eax
  802e96:	89 c2                	mov    %eax,%edx
  802e98:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e9b:	01 d0                	add    %edx,%eax
  802e9d:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  802ea0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea3:	8a 10                	mov    (%eax),%dl
  802ea5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ea8:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  802eaa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ead:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  802eb1:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802eb5:	75 17                	jne    802ece <realloc_block+0xee>
  802eb7:	83 ec 04             	sub    $0x4,%esp
  802eba:	68 14 3a 80 00       	push   $0x803a14
  802ebf:	68 ab 00 00 00       	push   $0xab
  802ec4:	68 37 3a 80 00       	push   $0x803a37
  802ec9:	e8 1c d5 ff ff       	call   8003ea <_panic>
  802ece:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ed1:	8a 00                	mov    (%eax),%al
  802ed3:	0f b6 c0             	movzbl %al,%eax
  802ed6:	c1 e0 04             	shl    $0x4,%eax
  802ed9:	05 60 40 90 00       	add    $0x904060,%eax
  802ede:	8b 10                	mov    (%eax),%edx
  802ee0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ee3:	89 50 02             	mov    %edx,0x2(%eax)
  802ee6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ee9:	8b 40 02             	mov    0x2(%eax),%eax
  802eec:	85 c0                	test   %eax,%eax
  802eee:	74 1a                	je     802f0a <realloc_block+0x12a>
  802ef0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ef3:	8a 00                	mov    (%eax),%al
  802ef5:	0f b6 c0             	movzbl %al,%eax
  802ef8:	c1 e0 04             	shl    $0x4,%eax
  802efb:	05 60 40 90 00       	add    $0x904060,%eax
  802f00:	8b 00                	mov    (%eax),%eax
  802f02:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802f05:	89 50 06             	mov    %edx,0x6(%eax)
  802f08:	eb 16                	jmp    802f20 <realloc_block+0x140>
  802f0a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f0d:	8a 00                	mov    (%eax),%al
  802f0f:	0f b6 c0             	movzbl %al,%eax
  802f12:	c1 e0 04             	shl    $0x4,%eax
  802f15:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802f1b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f1e:	89 02                	mov    %eax,(%edx)
  802f20:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f23:	8a 00                	mov    (%eax),%al
  802f25:	0f b6 c0             	movzbl %al,%eax
  802f28:	c1 e0 04             	shl    $0x4,%eax
  802f2b:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802f31:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f34:	89 02                	mov    %eax,(%edx)
  802f36:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f39:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f40:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f43:	8a 00                	mov    (%eax),%al
  802f45:	0f b6 c0             	movzbl %al,%eax
  802f48:	89 c2                	mov    %eax,%edx
  802f4a:	c1 e2 04             	shl    $0x4,%edx
  802f4d:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802f53:	8b 12                	mov    (%edx),%edx
  802f55:	42                   	inc    %edx
  802f56:	c1 e0 04             	shl    $0x4,%eax
  802f59:	05 6c 40 90 00       	add    $0x90406c,%eax
  802f5e:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  802f60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f63:	8a 00                	mov    (%eax),%al
  802f65:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802f68:	0f 87 08 ff ff ff    	ja     802e76 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  802f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  802f71:	eb 57                	jmp    802fca <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  802f73:	83 ec 0c             	sub    $0xc,%esp
  802f76:	ff 75 0c             	pushl  0xc(%ebp)
  802f79:	e8 aa f8 ff ff       	call   802828 <alloc_block>
  802f7e:	83 c4 10             	add    $0x10,%esp
  802f81:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  802f84:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f88:	75 07                	jne    802f91 <realloc_block+0x1b1>
  802f8a:	b8 00 00 00 00       	mov    $0x0,%eax
  802f8f:	eb 39                	jmp    802fca <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  802f91:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f94:	8a 00                	mov    (%eax),%al
  802f96:	0f b6 c0             	movzbl %al,%eax
  802f99:	ba 01 00 00 00       	mov    $0x1,%edx
  802f9e:	88 c1                	mov    %al,%cl
  802fa0:	d3 e2                	shl    %cl,%edx
  802fa2:	89 d0                	mov    %edx,%eax
  802fa4:	83 e8 0a             	sub    $0xa,%eax
  802fa7:	83 ec 04             	sub    $0x4,%esp
  802faa:	50                   	push   %eax
  802fab:	ff 75 08             	pushl  0x8(%ebp)
  802fae:	ff 75 e4             	pushl  -0x1c(%ebp)
  802fb1:	e8 6c e0 ff ff       	call   801022 <memcpy>
  802fb6:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  802fb9:	83 ec 0c             	sub    $0xc,%esp
  802fbc:	ff 75 08             	pushl  0x8(%ebp)
  802fbf:	e8 ca fb ff ff       	call   802b8e <free_block>
  802fc4:	83 c4 10             	add    $0x10,%esp
	return newVA;
  802fc7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  802fca:	c9                   	leave  
  802fcb:	c3                   	ret    

00802fcc <__udivdi3>:
  802fcc:	55                   	push   %ebp
  802fcd:	57                   	push   %edi
  802fce:	56                   	push   %esi
  802fcf:	53                   	push   %ebx
  802fd0:	83 ec 1c             	sub    $0x1c,%esp
  802fd3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802fd7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802fdb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802fdf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802fe3:	89 ca                	mov    %ecx,%edx
  802fe5:	89 f8                	mov    %edi,%eax
  802fe7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802feb:	85 f6                	test   %esi,%esi
  802fed:	75 2d                	jne    80301c <__udivdi3+0x50>
  802fef:	39 cf                	cmp    %ecx,%edi
  802ff1:	77 65                	ja     803058 <__udivdi3+0x8c>
  802ff3:	89 fd                	mov    %edi,%ebp
  802ff5:	85 ff                	test   %edi,%edi
  802ff7:	75 0b                	jne    803004 <__udivdi3+0x38>
  802ff9:	b8 01 00 00 00       	mov    $0x1,%eax
  802ffe:	31 d2                	xor    %edx,%edx
  803000:	f7 f7                	div    %edi
  803002:	89 c5                	mov    %eax,%ebp
  803004:	31 d2                	xor    %edx,%edx
  803006:	89 c8                	mov    %ecx,%eax
  803008:	f7 f5                	div    %ebp
  80300a:	89 c1                	mov    %eax,%ecx
  80300c:	89 d8                	mov    %ebx,%eax
  80300e:	f7 f5                	div    %ebp
  803010:	89 cf                	mov    %ecx,%edi
  803012:	89 fa                	mov    %edi,%edx
  803014:	83 c4 1c             	add    $0x1c,%esp
  803017:	5b                   	pop    %ebx
  803018:	5e                   	pop    %esi
  803019:	5f                   	pop    %edi
  80301a:	5d                   	pop    %ebp
  80301b:	c3                   	ret    
  80301c:	39 ce                	cmp    %ecx,%esi
  80301e:	77 28                	ja     803048 <__udivdi3+0x7c>
  803020:	0f bd fe             	bsr    %esi,%edi
  803023:	83 f7 1f             	xor    $0x1f,%edi
  803026:	75 40                	jne    803068 <__udivdi3+0x9c>
  803028:	39 ce                	cmp    %ecx,%esi
  80302a:	72 0a                	jb     803036 <__udivdi3+0x6a>
  80302c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803030:	0f 87 9e 00 00 00    	ja     8030d4 <__udivdi3+0x108>
  803036:	b8 01 00 00 00       	mov    $0x1,%eax
  80303b:	89 fa                	mov    %edi,%edx
  80303d:	83 c4 1c             	add    $0x1c,%esp
  803040:	5b                   	pop    %ebx
  803041:	5e                   	pop    %esi
  803042:	5f                   	pop    %edi
  803043:	5d                   	pop    %ebp
  803044:	c3                   	ret    
  803045:	8d 76 00             	lea    0x0(%esi),%esi
  803048:	31 ff                	xor    %edi,%edi
  80304a:	31 c0                	xor    %eax,%eax
  80304c:	89 fa                	mov    %edi,%edx
  80304e:	83 c4 1c             	add    $0x1c,%esp
  803051:	5b                   	pop    %ebx
  803052:	5e                   	pop    %esi
  803053:	5f                   	pop    %edi
  803054:	5d                   	pop    %ebp
  803055:	c3                   	ret    
  803056:	66 90                	xchg   %ax,%ax
  803058:	89 d8                	mov    %ebx,%eax
  80305a:	f7 f7                	div    %edi
  80305c:	31 ff                	xor    %edi,%edi
  80305e:	89 fa                	mov    %edi,%edx
  803060:	83 c4 1c             	add    $0x1c,%esp
  803063:	5b                   	pop    %ebx
  803064:	5e                   	pop    %esi
  803065:	5f                   	pop    %edi
  803066:	5d                   	pop    %ebp
  803067:	c3                   	ret    
  803068:	bd 20 00 00 00       	mov    $0x20,%ebp
  80306d:	89 eb                	mov    %ebp,%ebx
  80306f:	29 fb                	sub    %edi,%ebx
  803071:	89 f9                	mov    %edi,%ecx
  803073:	d3 e6                	shl    %cl,%esi
  803075:	89 c5                	mov    %eax,%ebp
  803077:	88 d9                	mov    %bl,%cl
  803079:	d3 ed                	shr    %cl,%ebp
  80307b:	89 e9                	mov    %ebp,%ecx
  80307d:	09 f1                	or     %esi,%ecx
  80307f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803083:	89 f9                	mov    %edi,%ecx
  803085:	d3 e0                	shl    %cl,%eax
  803087:	89 c5                	mov    %eax,%ebp
  803089:	89 d6                	mov    %edx,%esi
  80308b:	88 d9                	mov    %bl,%cl
  80308d:	d3 ee                	shr    %cl,%esi
  80308f:	89 f9                	mov    %edi,%ecx
  803091:	d3 e2                	shl    %cl,%edx
  803093:	8b 44 24 08          	mov    0x8(%esp),%eax
  803097:	88 d9                	mov    %bl,%cl
  803099:	d3 e8                	shr    %cl,%eax
  80309b:	09 c2                	or     %eax,%edx
  80309d:	89 d0                	mov    %edx,%eax
  80309f:	89 f2                	mov    %esi,%edx
  8030a1:	f7 74 24 0c          	divl   0xc(%esp)
  8030a5:	89 d6                	mov    %edx,%esi
  8030a7:	89 c3                	mov    %eax,%ebx
  8030a9:	f7 e5                	mul    %ebp
  8030ab:	39 d6                	cmp    %edx,%esi
  8030ad:	72 19                	jb     8030c8 <__udivdi3+0xfc>
  8030af:	74 0b                	je     8030bc <__udivdi3+0xf0>
  8030b1:	89 d8                	mov    %ebx,%eax
  8030b3:	31 ff                	xor    %edi,%edi
  8030b5:	e9 58 ff ff ff       	jmp    803012 <__udivdi3+0x46>
  8030ba:	66 90                	xchg   %ax,%ax
  8030bc:	8b 54 24 08          	mov    0x8(%esp),%edx
  8030c0:	89 f9                	mov    %edi,%ecx
  8030c2:	d3 e2                	shl    %cl,%edx
  8030c4:	39 c2                	cmp    %eax,%edx
  8030c6:	73 e9                	jae    8030b1 <__udivdi3+0xe5>
  8030c8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8030cb:	31 ff                	xor    %edi,%edi
  8030cd:	e9 40 ff ff ff       	jmp    803012 <__udivdi3+0x46>
  8030d2:	66 90                	xchg   %ax,%ax
  8030d4:	31 c0                	xor    %eax,%eax
  8030d6:	e9 37 ff ff ff       	jmp    803012 <__udivdi3+0x46>
  8030db:	90                   	nop

008030dc <__umoddi3>:
  8030dc:	55                   	push   %ebp
  8030dd:	57                   	push   %edi
  8030de:	56                   	push   %esi
  8030df:	53                   	push   %ebx
  8030e0:	83 ec 1c             	sub    $0x1c,%esp
  8030e3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8030e7:	8b 74 24 34          	mov    0x34(%esp),%esi
  8030eb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8030ef:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8030f3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8030f7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8030fb:	89 f3                	mov    %esi,%ebx
  8030fd:	89 fa                	mov    %edi,%edx
  8030ff:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803103:	89 34 24             	mov    %esi,(%esp)
  803106:	85 c0                	test   %eax,%eax
  803108:	75 1a                	jne    803124 <__umoddi3+0x48>
  80310a:	39 f7                	cmp    %esi,%edi
  80310c:	0f 86 a2 00 00 00    	jbe    8031b4 <__umoddi3+0xd8>
  803112:	89 c8                	mov    %ecx,%eax
  803114:	89 f2                	mov    %esi,%edx
  803116:	f7 f7                	div    %edi
  803118:	89 d0                	mov    %edx,%eax
  80311a:	31 d2                	xor    %edx,%edx
  80311c:	83 c4 1c             	add    $0x1c,%esp
  80311f:	5b                   	pop    %ebx
  803120:	5e                   	pop    %esi
  803121:	5f                   	pop    %edi
  803122:	5d                   	pop    %ebp
  803123:	c3                   	ret    
  803124:	39 f0                	cmp    %esi,%eax
  803126:	0f 87 ac 00 00 00    	ja     8031d8 <__umoddi3+0xfc>
  80312c:	0f bd e8             	bsr    %eax,%ebp
  80312f:	83 f5 1f             	xor    $0x1f,%ebp
  803132:	0f 84 ac 00 00 00    	je     8031e4 <__umoddi3+0x108>
  803138:	bf 20 00 00 00       	mov    $0x20,%edi
  80313d:	29 ef                	sub    %ebp,%edi
  80313f:	89 fe                	mov    %edi,%esi
  803141:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803145:	89 e9                	mov    %ebp,%ecx
  803147:	d3 e0                	shl    %cl,%eax
  803149:	89 d7                	mov    %edx,%edi
  80314b:	89 f1                	mov    %esi,%ecx
  80314d:	d3 ef                	shr    %cl,%edi
  80314f:	09 c7                	or     %eax,%edi
  803151:	89 e9                	mov    %ebp,%ecx
  803153:	d3 e2                	shl    %cl,%edx
  803155:	89 14 24             	mov    %edx,(%esp)
  803158:	89 d8                	mov    %ebx,%eax
  80315a:	d3 e0                	shl    %cl,%eax
  80315c:	89 c2                	mov    %eax,%edx
  80315e:	8b 44 24 08          	mov    0x8(%esp),%eax
  803162:	d3 e0                	shl    %cl,%eax
  803164:	89 44 24 04          	mov    %eax,0x4(%esp)
  803168:	8b 44 24 08          	mov    0x8(%esp),%eax
  80316c:	89 f1                	mov    %esi,%ecx
  80316e:	d3 e8                	shr    %cl,%eax
  803170:	09 d0                	or     %edx,%eax
  803172:	d3 eb                	shr    %cl,%ebx
  803174:	89 da                	mov    %ebx,%edx
  803176:	f7 f7                	div    %edi
  803178:	89 d3                	mov    %edx,%ebx
  80317a:	f7 24 24             	mull   (%esp)
  80317d:	89 c6                	mov    %eax,%esi
  80317f:	89 d1                	mov    %edx,%ecx
  803181:	39 d3                	cmp    %edx,%ebx
  803183:	0f 82 87 00 00 00    	jb     803210 <__umoddi3+0x134>
  803189:	0f 84 91 00 00 00    	je     803220 <__umoddi3+0x144>
  80318f:	8b 54 24 04          	mov    0x4(%esp),%edx
  803193:	29 f2                	sub    %esi,%edx
  803195:	19 cb                	sbb    %ecx,%ebx
  803197:	89 d8                	mov    %ebx,%eax
  803199:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80319d:	d3 e0                	shl    %cl,%eax
  80319f:	89 e9                	mov    %ebp,%ecx
  8031a1:	d3 ea                	shr    %cl,%edx
  8031a3:	09 d0                	or     %edx,%eax
  8031a5:	89 e9                	mov    %ebp,%ecx
  8031a7:	d3 eb                	shr    %cl,%ebx
  8031a9:	89 da                	mov    %ebx,%edx
  8031ab:	83 c4 1c             	add    $0x1c,%esp
  8031ae:	5b                   	pop    %ebx
  8031af:	5e                   	pop    %esi
  8031b0:	5f                   	pop    %edi
  8031b1:	5d                   	pop    %ebp
  8031b2:	c3                   	ret    
  8031b3:	90                   	nop
  8031b4:	89 fd                	mov    %edi,%ebp
  8031b6:	85 ff                	test   %edi,%edi
  8031b8:	75 0b                	jne    8031c5 <__umoddi3+0xe9>
  8031ba:	b8 01 00 00 00       	mov    $0x1,%eax
  8031bf:	31 d2                	xor    %edx,%edx
  8031c1:	f7 f7                	div    %edi
  8031c3:	89 c5                	mov    %eax,%ebp
  8031c5:	89 f0                	mov    %esi,%eax
  8031c7:	31 d2                	xor    %edx,%edx
  8031c9:	f7 f5                	div    %ebp
  8031cb:	89 c8                	mov    %ecx,%eax
  8031cd:	f7 f5                	div    %ebp
  8031cf:	89 d0                	mov    %edx,%eax
  8031d1:	e9 44 ff ff ff       	jmp    80311a <__umoddi3+0x3e>
  8031d6:	66 90                	xchg   %ax,%ax
  8031d8:	89 c8                	mov    %ecx,%eax
  8031da:	89 f2                	mov    %esi,%edx
  8031dc:	83 c4 1c             	add    $0x1c,%esp
  8031df:	5b                   	pop    %ebx
  8031e0:	5e                   	pop    %esi
  8031e1:	5f                   	pop    %edi
  8031e2:	5d                   	pop    %ebp
  8031e3:	c3                   	ret    
  8031e4:	3b 04 24             	cmp    (%esp),%eax
  8031e7:	72 06                	jb     8031ef <__umoddi3+0x113>
  8031e9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8031ed:	77 0f                	ja     8031fe <__umoddi3+0x122>
  8031ef:	89 f2                	mov    %esi,%edx
  8031f1:	29 f9                	sub    %edi,%ecx
  8031f3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8031f7:	89 14 24             	mov    %edx,(%esp)
  8031fa:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8031fe:	8b 44 24 04          	mov    0x4(%esp),%eax
  803202:	8b 14 24             	mov    (%esp),%edx
  803205:	83 c4 1c             	add    $0x1c,%esp
  803208:	5b                   	pop    %ebx
  803209:	5e                   	pop    %esi
  80320a:	5f                   	pop    %edi
  80320b:	5d                   	pop    %ebp
  80320c:	c3                   	ret    
  80320d:	8d 76 00             	lea    0x0(%esi),%esi
  803210:	2b 04 24             	sub    (%esp),%eax
  803213:	19 fa                	sbb    %edi,%edx
  803215:	89 d1                	mov    %edx,%ecx
  803217:	89 c6                	mov    %eax,%esi
  803219:	e9 71 ff ff ff       	jmp    80318f <__umoddi3+0xb3>
  80321e:	66 90                	xchg   %ax,%ax
  803220:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803224:	72 ea                	jb     803210 <__umoddi3+0x134>
  803226:	89 d9                	mov    %ebx,%ecx
  803228:	e9 62 ff ff ff       	jmp    80318f <__umoddi3+0xb3>
