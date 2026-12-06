
obj/user/fib_memomize:     file format elf32-i386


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
  800031:	e8 7f 01 00 00       	call   8001b5 <libmain>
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
	atomic_readline("Please enter Fibonacci index:", buff1);
  800048:	83 ec 08             	sub    $0x8,%esp
  80004b:	8d 85 e0 fe ff ff    	lea    -0x120(%ebp),%eax
  800051:	50                   	push   %eax
  800052:	68 e0 34 80 00       	push   $0x8034e0
  800057:	e8 8d 0c 00 00       	call   800ce9 <atomic_readline>
  80005c:	83 c4 10             	add    $0x10,%esp
	index = strtol(buff1, NULL, 10);
  80005f:	83 ec 04             	sub    $0x4,%esp
  800062:	6a 0a                	push   $0xa
  800064:	6a 00                	push   $0x0
  800066:	8d 85 e0 fe ff ff    	lea    -0x120(%ebp),%eax
  80006c:	50                   	push   %eax
  80006d:	e8 8f 11 00 00       	call   801201 <strtol>
  800072:	83 c4 10             	add    $0x10,%esp
  800075:	89 45 f0             	mov    %eax,-0x10(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  800078:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80007b:	40                   	inc    %eax
  80007c:	c1 e0 03             	shl    $0x3,%eax
  80007f:	83 ec 0c             	sub    $0xc,%esp
  800082:	50                   	push   %eax
  800083:	e8 2f 16 00 00       	call   8016b7 <malloc>
  800088:	83 c4 10             	add    $0x10,%esp
  80008b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	for (int i = 0; i <= index; ++i)
  80008e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800095:	eb 1f                	jmp    8000b6 <_main+0x7e>
	{
		memo[i] = 0;
  800097:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80009a:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  8000a1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000a4:	01 d0                	add    %edx,%eax
  8000a6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8000ac:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
	char buff1[256];
	atomic_readline("Please enter Fibonacci index:", buff1);
	index = strtol(buff1, NULL, 10);

	int64 *memo = malloc((index+1) * sizeof(int64));
	for (int i = 0; i <= index; ++i)
  8000b3:	ff 45 f4             	incl   -0xc(%ebp)
  8000b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000b9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8000bc:	7e d9                	jle    800097 <_main+0x5f>
	{
		memo[i] = 0;
	}
	int64 res = fibonacci(index, memo) ;
  8000be:	83 ec 08             	sub    $0x8,%esp
  8000c1:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c4:	ff 75 f0             	pushl  -0x10(%ebp)
  8000c7:	e8 35 00 00 00       	call   800101 <fibonacci>
  8000cc:	83 c4 10             	add    $0x10,%esp
  8000cf:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8000d2:	89 55 e4             	mov    %edx,-0x1c(%ebp)

	free(memo);
  8000d5:	83 ec 0c             	sub    $0xc,%esp
  8000d8:	ff 75 ec             	pushl  -0x14(%ebp)
  8000db:	e8 93 17 00 00       	call   801873 <free>
  8000e0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000e3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000e6:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e9:	ff 75 f0             	pushl  -0x10(%ebp)
  8000ec:	68 fe 34 80 00       	push   $0x8034fe
  8000f1:	e8 8d 04 00 00       	call   800583 <atomic_cprintf>
  8000f6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000f9:	e8 4c 25 00 00       	call   80264a <inctst>
	return;
  8000fe:	90                   	nop
}
  8000ff:	c9                   	leave  
  800100:	c3                   	ret    

00800101 <fibonacci>:


int64 fibonacci(int n, int64 *memo)
{
  800101:	55                   	push   %ebp
  800102:	89 e5                	mov    %esp,%ebp
  800104:	57                   	push   %edi
  800105:	56                   	push   %esi
  800106:	53                   	push   %ebx
  800107:	83 ec 0c             	sub    $0xc,%esp
	if (memo[n]!=0)	return memo[n];
  80010a:	8b 45 08             	mov    0x8(%ebp),%eax
  80010d:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800114:	8b 45 0c             	mov    0xc(%ebp),%eax
  800117:	01 d0                	add    %edx,%eax
  800119:	8b 50 04             	mov    0x4(%eax),%edx
  80011c:	8b 00                	mov    (%eax),%eax
  80011e:	09 d0                	or     %edx,%eax
  800120:	85 c0                	test   %eax,%eax
  800122:	74 16                	je     80013a <fibonacci+0x39>
  800124:	8b 45 08             	mov    0x8(%ebp),%eax
  800127:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80012e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800131:	01 d0                	add    %edx,%eax
  800133:	8b 50 04             	mov    0x4(%eax),%edx
  800136:	8b 00                	mov    (%eax),%eax
  800138:	eb 73                	jmp    8001ad <fibonacci+0xac>
	if (n <= 1)
  80013a:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  80013e:	7f 23                	jg     800163 <fibonacci+0x62>
		return memo[n] = 1 ;
  800140:	8b 45 08             	mov    0x8(%ebp),%eax
  800143:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80014a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80014d:	01 d0                	add    %edx,%eax
  80014f:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  800155:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
  80015c:	8b 50 04             	mov    0x4(%eax),%edx
  80015f:	8b 00                	mov    (%eax),%eax
  800161:	eb 4a                	jmp    8001ad <fibonacci+0xac>
	return (memo[n] = fibonacci(n-1, memo) + fibonacci(n-2, memo)) ;
  800163:	8b 45 08             	mov    0x8(%ebp),%eax
  800166:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80016d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800170:	8d 3c 02             	lea    (%edx,%eax,1),%edi
  800173:	8b 45 08             	mov    0x8(%ebp),%eax
  800176:	48                   	dec    %eax
  800177:	83 ec 08             	sub    $0x8,%esp
  80017a:	ff 75 0c             	pushl  0xc(%ebp)
  80017d:	50                   	push   %eax
  80017e:	e8 7e ff ff ff       	call   800101 <fibonacci>
  800183:	83 c4 10             	add    $0x10,%esp
  800186:	89 c3                	mov    %eax,%ebx
  800188:	89 d6                	mov    %edx,%esi
  80018a:	8b 45 08             	mov    0x8(%ebp),%eax
  80018d:	83 e8 02             	sub    $0x2,%eax
  800190:	83 ec 08             	sub    $0x8,%esp
  800193:	ff 75 0c             	pushl  0xc(%ebp)
  800196:	50                   	push   %eax
  800197:	e8 65 ff ff ff       	call   800101 <fibonacci>
  80019c:	83 c4 10             	add    $0x10,%esp
  80019f:	01 d8                	add    %ebx,%eax
  8001a1:	11 f2                	adc    %esi,%edx
  8001a3:	89 07                	mov    %eax,(%edi)
  8001a5:	89 57 04             	mov    %edx,0x4(%edi)
  8001a8:	8b 07                	mov    (%edi),%eax
  8001aa:	8b 57 04             	mov    0x4(%edi),%edx
}
  8001ad:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8001b0:	5b                   	pop    %ebx
  8001b1:	5e                   	pop    %esi
  8001b2:	5f                   	pop    %edi
  8001b3:	5d                   	pop    %ebp
  8001b4:	c3                   	ret    

008001b5 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8001b5:	55                   	push   %ebp
  8001b6:	89 e5                	mov    %esp,%ebp
  8001b8:	57                   	push   %edi
  8001b9:	56                   	push   %esi
  8001ba:	53                   	push   %ebx
  8001bb:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8001c1:	e8 7c 23 00 00       	call   802542 <sys_getenvindex>
  8001c6:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8001c9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8001cc:	89 d0                	mov    %edx,%eax
  8001ce:	c1 e0 03             	shl    $0x3,%eax
  8001d1:	01 d0                	add    %edx,%eax
  8001d3:	c1 e0 05             	shl    $0x5,%eax
  8001d6:	01 d0                	add    %edx,%eax
  8001d8:	c1 e0 04             	shl    $0x4,%eax
  8001db:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001e0:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001e5:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ea:	8a 40 10             	mov    0x10(%eax),%al
  8001ed:	84 c0                	test   %al,%al
  8001ef:	74 0d                	je     8001fe <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001f1:	a1 20 40 80 00       	mov    0x804020,%eax
  8001f6:	83 c0 10             	add    $0x10,%eax
  8001f9:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001fe:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800202:	7e 0a                	jle    80020e <libmain+0x59>
		binaryname = argv[0];
  800204:	8b 45 0c             	mov    0xc(%ebp),%eax
  800207:	8b 00                	mov    (%eax),%eax
  800209:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  80020e:	83 ec 08             	sub    $0x8,%esp
  800211:	ff 75 0c             	pushl  0xc(%ebp)
  800214:	ff 75 08             	pushl  0x8(%ebp)
  800217:	e8 1c fe ff ff       	call   800038 <_main>
  80021c:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80021f:	a1 00 40 80 00       	mov    0x804000,%eax
  800224:	85 c0                	test   %eax,%eax
  800226:	0f 84 d3 01 00 00    	je     8003ff <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80022c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800232:	bb 8f 36 80 00       	mov    $0x80368f,%ebx
  800237:	ba 0e 00 00 00       	mov    $0xe,%edx
  80023c:	89 c7                	mov    %eax,%edi
  80023e:	89 de                	mov    %ebx,%esi
  800240:	89 d1                	mov    %edx,%ecx
  800242:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800244:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80024a:	b9 56 00 00 00       	mov    $0x56,%ecx
  80024f:	b0 00                	mov    $0x0,%al
  800251:	89 d7                	mov    %edx,%edi
  800253:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800255:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80025c:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80025f:	83 ec 08             	sub    $0x8,%esp
  800262:	50                   	push   %eax
  800263:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800269:	50                   	push   %eax
  80026a:	e8 d3 24 00 00       	call   802742 <sys_utilities>
  80026f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800272:	e8 53 20 00 00       	call   8022ca <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800277:	83 ec 0c             	sub    $0xc,%esp
  80027a:	68 2c 35 80 00       	push   $0x80352c
  80027f:	e8 8d 02 00 00       	call   800511 <cprintf>
  800284:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800287:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80028a:	85 c0                	test   %eax,%eax
  80028c:	74 58                	je     8002e6 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80028e:	e8 cd 24 00 00       	call   802760 <sys_get_optimal_num_faults>
  800293:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800296:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80029c:	bb f3 36 80 00       	mov    $0x8036f3,%ebx
  8002a1:	ba 11 00 00 00       	mov    $0x11,%edx
  8002a6:	89 c7                	mov    %eax,%edi
  8002a8:	89 de                	mov    %ebx,%esi
  8002aa:	89 d1                	mov    %edx,%ecx
  8002ac:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8002ae:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8002b1:	b9 53 00 00 00       	mov    $0x53,%ecx
  8002b6:	b0 00                	mov    $0x0,%al
  8002b8:	89 d7                	mov    %edx,%edi
  8002ba:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8002bc:	83 ec 08             	sub    $0x8,%esp
  8002bf:	ff 75 dc             	pushl  -0x24(%ebp)
  8002c2:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8002c8:	50                   	push   %eax
  8002c9:	e8 74 24 00 00       	call   802742 <sys_utilities>
  8002ce:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002d1:	83 ec 08             	sub    $0x8,%esp
  8002d4:	ff 75 dc             	pushl  -0x24(%ebp)
  8002d7:	68 54 35 80 00       	push   $0x803554
  8002dc:	e8 30 02 00 00       	call   800511 <cprintf>
  8002e1:	83 c4 10             	add    $0x10,%esp
  8002e4:	eb 59                	jmp    80033f <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002e6:	a1 20 40 80 00       	mov    0x804020,%eax
  8002eb:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8002f1:	a1 20 40 80 00       	mov    0x804020,%eax
  8002f6:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002fc:	83 ec 04             	sub    $0x4,%esp
  8002ff:	52                   	push   %edx
  800300:	50                   	push   %eax
  800301:	68 78 35 80 00       	push   $0x803578
  800306:	e8 06 02 00 00       	call   800511 <cprintf>
  80030b:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80030e:	a1 20 40 80 00       	mov    0x804020,%eax
  800313:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800319:	a1 20 40 80 00       	mov    0x804020,%eax
  80031e:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800324:	a1 20 40 80 00       	mov    0x804020,%eax
  800329:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80032f:	51                   	push   %ecx
  800330:	52                   	push   %edx
  800331:	50                   	push   %eax
  800332:	68 a4 35 80 00       	push   $0x8035a4
  800337:	e8 d5 01 00 00       	call   800511 <cprintf>
  80033c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80033f:	a1 20 40 80 00       	mov    0x804020,%eax
  800344:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80034a:	83 ec 08             	sub    $0x8,%esp
  80034d:	50                   	push   %eax
  80034e:	68 01 36 80 00       	push   $0x803601
  800353:	e8 b9 01 00 00       	call   800511 <cprintf>
  800358:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80035b:	83 ec 0c             	sub    $0xc,%esp
  80035e:	68 1a 36 80 00       	push   $0x80361a
  800363:	e8 a9 01 00 00       	call   800511 <cprintf>
  800368:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80036b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800372:	eb 28                	jmp    80039c <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800374:	a1 20 40 80 00       	mov    0x804020,%eax
  800379:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80037c:	81 c2 74 04 00 00    	add    $0x474,%edx
  800382:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800385:	83 ec 04             	sub    $0x4,%esp
  800388:	50                   	push   %eax
  800389:	ff 75 e4             	pushl  -0x1c(%ebp)
  80038c:	68 36 36 80 00       	push   $0x803636
  800391:	e8 7b 01 00 00       	call   800511 <cprintf>
  800396:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800399:	ff 45 e4             	incl   -0x1c(%ebp)
  80039c:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8003a0:	7e d2                	jle    800374 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8003a2:	83 ec 0c             	sub    $0xc,%esp
  8003a5:	68 45 36 80 00       	push   $0x803645
  8003aa:	e8 62 01 00 00       	call   800511 <cprintf>
  8003af:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8003b2:	a1 20 40 80 00       	mov    0x804020,%eax
  8003b7:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003bd:	83 ec 08             	sub    $0x8,%esp
  8003c0:	50                   	push   %eax
  8003c1:	68 4c 36 80 00       	push   $0x80364c
  8003c6:	e8 46 01 00 00       	call   800511 <cprintf>
  8003cb:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8003ce:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d3:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8003d9:	83 ec 08             	sub    $0x8,%esp
  8003dc:	50                   	push   %eax
  8003dd:	68 6c 36 80 00       	push   $0x80366c
  8003e2:	e8 2a 01 00 00       	call   800511 <cprintf>
  8003e7:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003ea:	83 ec 0c             	sub    $0xc,%esp
  8003ed:	68 2c 35 80 00       	push   $0x80352c
  8003f2:	e8 1a 01 00 00       	call   800511 <cprintf>
  8003f7:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003fa:	e8 e5 1e 00 00       	call   8022e4 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003ff:	e8 1f 00 00 00       	call   800423 <exit>
}
  800404:	90                   	nop
  800405:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800408:	5b                   	pop    %ebx
  800409:	5e                   	pop    %esi
  80040a:	5f                   	pop    %edi
  80040b:	5d                   	pop    %ebp
  80040c:	c3                   	ret    

0080040d <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80040d:	55                   	push   %ebp
  80040e:	89 e5                	mov    %esp,%ebp
  800410:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800413:	83 ec 0c             	sub    $0xc,%esp
  800416:	6a 00                	push   $0x0
  800418:	e8 f1 20 00 00       	call   80250e <sys_destroy_env>
  80041d:	83 c4 10             	add    $0x10,%esp
}
  800420:	90                   	nop
  800421:	c9                   	leave  
  800422:	c3                   	ret    

00800423 <exit>:

void
exit(void)
{
  800423:	55                   	push   %ebp
  800424:	89 e5                	mov    %esp,%ebp
  800426:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800429:	e8 46 21 00 00       	call   802574 <sys_exit_env>
}
  80042e:	90                   	nop
  80042f:	c9                   	leave  
  800430:	c3                   	ret    

00800431 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800431:	55                   	push   %ebp
  800432:	89 e5                	mov    %esp,%ebp
  800434:	53                   	push   %ebx
  800435:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800438:	8b 45 0c             	mov    0xc(%ebp),%eax
  80043b:	8b 00                	mov    (%eax),%eax
  80043d:	8d 48 01             	lea    0x1(%eax),%ecx
  800440:	8b 55 0c             	mov    0xc(%ebp),%edx
  800443:	89 0a                	mov    %ecx,(%edx)
  800445:	8b 55 08             	mov    0x8(%ebp),%edx
  800448:	88 d1                	mov    %dl,%cl
  80044a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80044d:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800451:	8b 45 0c             	mov    0xc(%ebp),%eax
  800454:	8b 00                	mov    (%eax),%eax
  800456:	3d ff 00 00 00       	cmp    $0xff,%eax
  80045b:	75 30                	jne    80048d <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80045d:	8b 15 28 41 90 00    	mov    0x904128,%edx
  800463:	a0 40 40 90 00       	mov    0x904040,%al
  800468:	0f b6 c0             	movzbl %al,%eax
  80046b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80046e:	8b 09                	mov    (%ecx),%ecx
  800470:	89 cb                	mov    %ecx,%ebx
  800472:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800475:	83 c1 08             	add    $0x8,%ecx
  800478:	52                   	push   %edx
  800479:	50                   	push   %eax
  80047a:	53                   	push   %ebx
  80047b:	51                   	push   %ecx
  80047c:	e8 05 1e 00 00       	call   802286 <sys_cputs>
  800481:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800484:	8b 45 0c             	mov    0xc(%ebp),%eax
  800487:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80048d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800490:	8b 40 04             	mov    0x4(%eax),%eax
  800493:	8d 50 01             	lea    0x1(%eax),%edx
  800496:	8b 45 0c             	mov    0xc(%ebp),%eax
  800499:	89 50 04             	mov    %edx,0x4(%eax)
}
  80049c:	90                   	nop
  80049d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004a0:	c9                   	leave  
  8004a1:	c3                   	ret    

008004a2 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8004a2:	55                   	push   %ebp
  8004a3:	89 e5                	mov    %esp,%ebp
  8004a5:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8004ab:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8004b2:	00 00 00 
	b.cnt = 0;
  8004b5:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8004bc:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8004bf:	ff 75 0c             	pushl  0xc(%ebp)
  8004c2:	ff 75 08             	pushl  0x8(%ebp)
  8004c5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8004cb:	50                   	push   %eax
  8004cc:	68 31 04 80 00       	push   $0x800431
  8004d1:	e8 5a 02 00 00       	call   800730 <vprintfmt>
  8004d6:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8004d9:	8b 15 28 41 90 00    	mov    0x904128,%edx
  8004df:	a0 40 40 90 00       	mov    0x904040,%al
  8004e4:	0f b6 c0             	movzbl %al,%eax
  8004e7:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8004ed:	52                   	push   %edx
  8004ee:	50                   	push   %eax
  8004ef:	51                   	push   %ecx
  8004f0:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8004f6:	83 c0 08             	add    $0x8,%eax
  8004f9:	50                   	push   %eax
  8004fa:	e8 87 1d 00 00       	call   802286 <sys_cputs>
  8004ff:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800502:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
	return b.cnt;
  800509:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80050f:	c9                   	leave  
  800510:	c3                   	ret    

00800511 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800511:	55                   	push   %ebp
  800512:	89 e5                	mov    %esp,%ebp
  800514:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800517:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	va_start(ap, fmt);
  80051e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800521:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800524:	8b 45 08             	mov    0x8(%ebp),%eax
  800527:	83 ec 08             	sub    $0x8,%esp
  80052a:	ff 75 f4             	pushl  -0xc(%ebp)
  80052d:	50                   	push   %eax
  80052e:	e8 6f ff ff ff       	call   8004a2 <vcprintf>
  800533:	83 c4 10             	add    $0x10,%esp
  800536:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800539:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80053c:	c9                   	leave  
  80053d:	c3                   	ret    

0080053e <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80053e:	55                   	push   %ebp
  80053f:	89 e5                	mov    %esp,%ebp
  800541:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800544:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80054b:	8b 45 08             	mov    0x8(%ebp),%eax
  80054e:	c1 e0 08             	shl    $0x8,%eax
  800551:	a3 28 41 90 00       	mov    %eax,0x904128
	va_start(ap, fmt);
  800556:	8d 45 0c             	lea    0xc(%ebp),%eax
  800559:	83 c0 04             	add    $0x4,%eax
  80055c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80055f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800562:	83 ec 08             	sub    $0x8,%esp
  800565:	ff 75 f4             	pushl  -0xc(%ebp)
  800568:	50                   	push   %eax
  800569:	e8 34 ff ff ff       	call   8004a2 <vcprintf>
  80056e:	83 c4 10             	add    $0x10,%esp
  800571:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800574:	c7 05 28 41 90 00 00 	movl   $0x700,0x904128
  80057b:	07 00 00 

	return cnt;
  80057e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800581:	c9                   	leave  
  800582:	c3                   	ret    

00800583 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800583:	55                   	push   %ebp
  800584:	89 e5                	mov    %esp,%ebp
  800586:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800589:	e8 3c 1d 00 00       	call   8022ca <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80058e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800591:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800594:	8b 45 08             	mov    0x8(%ebp),%eax
  800597:	83 ec 08             	sub    $0x8,%esp
  80059a:	ff 75 f4             	pushl  -0xc(%ebp)
  80059d:	50                   	push   %eax
  80059e:	e8 ff fe ff ff       	call   8004a2 <vcprintf>
  8005a3:	83 c4 10             	add    $0x10,%esp
  8005a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8005a9:	e8 36 1d 00 00       	call   8022e4 <sys_unlock_cons>
	return cnt;
  8005ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8005b1:	c9                   	leave  
  8005b2:	c3                   	ret    

008005b3 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8005b3:	55                   	push   %ebp
  8005b4:	89 e5                	mov    %esp,%ebp
  8005b6:	53                   	push   %ebx
  8005b7:	83 ec 14             	sub    $0x14,%esp
  8005ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8005bd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8005c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8005c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8005c6:	8b 45 18             	mov    0x18(%ebp),%eax
  8005c9:	ba 00 00 00 00       	mov    $0x0,%edx
  8005ce:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8005d1:	77 55                	ja     800628 <printnum+0x75>
  8005d3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8005d6:	72 05                	jb     8005dd <printnum+0x2a>
  8005d8:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8005db:	77 4b                	ja     800628 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8005dd:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8005e0:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8005e3:	8b 45 18             	mov    0x18(%ebp),%eax
  8005e6:	ba 00 00 00 00       	mov    $0x0,%edx
  8005eb:	52                   	push   %edx
  8005ec:	50                   	push   %eax
  8005ed:	ff 75 f4             	pushl  -0xc(%ebp)
  8005f0:	ff 75 f0             	pushl  -0x10(%ebp)
  8005f3:	e8 68 2c 00 00       	call   803260 <__udivdi3>
  8005f8:	83 c4 10             	add    $0x10,%esp
  8005fb:	83 ec 04             	sub    $0x4,%esp
  8005fe:	ff 75 20             	pushl  0x20(%ebp)
  800601:	53                   	push   %ebx
  800602:	ff 75 18             	pushl  0x18(%ebp)
  800605:	52                   	push   %edx
  800606:	50                   	push   %eax
  800607:	ff 75 0c             	pushl  0xc(%ebp)
  80060a:	ff 75 08             	pushl  0x8(%ebp)
  80060d:	e8 a1 ff ff ff       	call   8005b3 <printnum>
  800612:	83 c4 20             	add    $0x20,%esp
  800615:	eb 1a                	jmp    800631 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800617:	83 ec 08             	sub    $0x8,%esp
  80061a:	ff 75 0c             	pushl  0xc(%ebp)
  80061d:	ff 75 20             	pushl  0x20(%ebp)
  800620:	8b 45 08             	mov    0x8(%ebp),%eax
  800623:	ff d0                	call   *%eax
  800625:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800628:	ff 4d 1c             	decl   0x1c(%ebp)
  80062b:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80062f:	7f e6                	jg     800617 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800631:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800634:	bb 00 00 00 00       	mov    $0x0,%ebx
  800639:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80063c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80063f:	53                   	push   %ebx
  800640:	51                   	push   %ecx
  800641:	52                   	push   %edx
  800642:	50                   	push   %eax
  800643:	e8 28 2d 00 00       	call   803370 <__umoddi3>
  800648:	83 c4 10             	add    $0x10,%esp
  80064b:	05 74 39 80 00       	add    $0x803974,%eax
  800650:	8a 00                	mov    (%eax),%al
  800652:	0f be c0             	movsbl %al,%eax
  800655:	83 ec 08             	sub    $0x8,%esp
  800658:	ff 75 0c             	pushl  0xc(%ebp)
  80065b:	50                   	push   %eax
  80065c:	8b 45 08             	mov    0x8(%ebp),%eax
  80065f:	ff d0                	call   *%eax
  800661:	83 c4 10             	add    $0x10,%esp
}
  800664:	90                   	nop
  800665:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800668:	c9                   	leave  
  800669:	c3                   	ret    

0080066a <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80066a:	55                   	push   %ebp
  80066b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80066d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800671:	7e 1c                	jle    80068f <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800673:	8b 45 08             	mov    0x8(%ebp),%eax
  800676:	8b 00                	mov    (%eax),%eax
  800678:	8d 50 08             	lea    0x8(%eax),%edx
  80067b:	8b 45 08             	mov    0x8(%ebp),%eax
  80067e:	89 10                	mov    %edx,(%eax)
  800680:	8b 45 08             	mov    0x8(%ebp),%eax
  800683:	8b 00                	mov    (%eax),%eax
  800685:	83 e8 08             	sub    $0x8,%eax
  800688:	8b 50 04             	mov    0x4(%eax),%edx
  80068b:	8b 00                	mov    (%eax),%eax
  80068d:	eb 40                	jmp    8006cf <getuint+0x65>
	else if (lflag)
  80068f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800693:	74 1e                	je     8006b3 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800695:	8b 45 08             	mov    0x8(%ebp),%eax
  800698:	8b 00                	mov    (%eax),%eax
  80069a:	8d 50 04             	lea    0x4(%eax),%edx
  80069d:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a0:	89 10                	mov    %edx,(%eax)
  8006a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a5:	8b 00                	mov    (%eax),%eax
  8006a7:	83 e8 04             	sub    $0x4,%eax
  8006aa:	8b 00                	mov    (%eax),%eax
  8006ac:	ba 00 00 00 00       	mov    $0x0,%edx
  8006b1:	eb 1c                	jmp    8006cf <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8006b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006b6:	8b 00                	mov    (%eax),%eax
  8006b8:	8d 50 04             	lea    0x4(%eax),%edx
  8006bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8006be:	89 10                	mov    %edx,(%eax)
  8006c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c3:	8b 00                	mov    (%eax),%eax
  8006c5:	83 e8 04             	sub    $0x4,%eax
  8006c8:	8b 00                	mov    (%eax),%eax
  8006ca:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8006cf:	5d                   	pop    %ebp
  8006d0:	c3                   	ret    

008006d1 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8006d1:	55                   	push   %ebp
  8006d2:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8006d4:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8006d8:	7e 1c                	jle    8006f6 <getint+0x25>
		return va_arg(*ap, long long);
  8006da:	8b 45 08             	mov    0x8(%ebp),%eax
  8006dd:	8b 00                	mov    (%eax),%eax
  8006df:	8d 50 08             	lea    0x8(%eax),%edx
  8006e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e5:	89 10                	mov    %edx,(%eax)
  8006e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ea:	8b 00                	mov    (%eax),%eax
  8006ec:	83 e8 08             	sub    $0x8,%eax
  8006ef:	8b 50 04             	mov    0x4(%eax),%edx
  8006f2:	8b 00                	mov    (%eax),%eax
  8006f4:	eb 38                	jmp    80072e <getint+0x5d>
	else if (lflag)
  8006f6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8006fa:	74 1a                	je     800716 <getint+0x45>
		return va_arg(*ap, long);
  8006fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ff:	8b 00                	mov    (%eax),%eax
  800701:	8d 50 04             	lea    0x4(%eax),%edx
  800704:	8b 45 08             	mov    0x8(%ebp),%eax
  800707:	89 10                	mov    %edx,(%eax)
  800709:	8b 45 08             	mov    0x8(%ebp),%eax
  80070c:	8b 00                	mov    (%eax),%eax
  80070e:	83 e8 04             	sub    $0x4,%eax
  800711:	8b 00                	mov    (%eax),%eax
  800713:	99                   	cltd   
  800714:	eb 18                	jmp    80072e <getint+0x5d>
	else
		return va_arg(*ap, int);
  800716:	8b 45 08             	mov    0x8(%ebp),%eax
  800719:	8b 00                	mov    (%eax),%eax
  80071b:	8d 50 04             	lea    0x4(%eax),%edx
  80071e:	8b 45 08             	mov    0x8(%ebp),%eax
  800721:	89 10                	mov    %edx,(%eax)
  800723:	8b 45 08             	mov    0x8(%ebp),%eax
  800726:	8b 00                	mov    (%eax),%eax
  800728:	83 e8 04             	sub    $0x4,%eax
  80072b:	8b 00                	mov    (%eax),%eax
  80072d:	99                   	cltd   
}
  80072e:	5d                   	pop    %ebp
  80072f:	c3                   	ret    

00800730 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800730:	55                   	push   %ebp
  800731:	89 e5                	mov    %esp,%ebp
  800733:	56                   	push   %esi
  800734:	53                   	push   %ebx
  800735:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800738:	eb 17                	jmp    800751 <vprintfmt+0x21>
			if (ch == '\0')
  80073a:	85 db                	test   %ebx,%ebx
  80073c:	0f 84 c1 03 00 00    	je     800b03 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800742:	83 ec 08             	sub    $0x8,%esp
  800745:	ff 75 0c             	pushl  0xc(%ebp)
  800748:	53                   	push   %ebx
  800749:	8b 45 08             	mov    0x8(%ebp),%eax
  80074c:	ff d0                	call   *%eax
  80074e:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800751:	8b 45 10             	mov    0x10(%ebp),%eax
  800754:	8d 50 01             	lea    0x1(%eax),%edx
  800757:	89 55 10             	mov    %edx,0x10(%ebp)
  80075a:	8a 00                	mov    (%eax),%al
  80075c:	0f b6 d8             	movzbl %al,%ebx
  80075f:	83 fb 25             	cmp    $0x25,%ebx
  800762:	75 d6                	jne    80073a <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800764:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800768:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80076f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800776:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80077d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800784:	8b 45 10             	mov    0x10(%ebp),%eax
  800787:	8d 50 01             	lea    0x1(%eax),%edx
  80078a:	89 55 10             	mov    %edx,0x10(%ebp)
  80078d:	8a 00                	mov    (%eax),%al
  80078f:	0f b6 d8             	movzbl %al,%ebx
  800792:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800795:	83 f8 5b             	cmp    $0x5b,%eax
  800798:	0f 87 3d 03 00 00    	ja     800adb <vprintfmt+0x3ab>
  80079e:	8b 04 85 98 39 80 00 	mov    0x803998(,%eax,4),%eax
  8007a5:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8007a7:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8007ab:	eb d7                	jmp    800784 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8007ad:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8007b1:	eb d1                	jmp    800784 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8007b3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8007ba:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8007bd:	89 d0                	mov    %edx,%eax
  8007bf:	c1 e0 02             	shl    $0x2,%eax
  8007c2:	01 d0                	add    %edx,%eax
  8007c4:	01 c0                	add    %eax,%eax
  8007c6:	01 d8                	add    %ebx,%eax
  8007c8:	83 e8 30             	sub    $0x30,%eax
  8007cb:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8007ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8007d1:	8a 00                	mov    (%eax),%al
  8007d3:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8007d6:	83 fb 2f             	cmp    $0x2f,%ebx
  8007d9:	7e 3e                	jle    800819 <vprintfmt+0xe9>
  8007db:	83 fb 39             	cmp    $0x39,%ebx
  8007de:	7f 39                	jg     800819 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8007e0:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8007e3:	eb d5                	jmp    8007ba <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8007e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8007e8:	83 c0 04             	add    $0x4,%eax
  8007eb:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f1:	83 e8 04             	sub    $0x4,%eax
  8007f4:	8b 00                	mov    (%eax),%eax
  8007f6:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8007f9:	eb 1f                	jmp    80081a <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8007fb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007ff:	79 83                	jns    800784 <vprintfmt+0x54>
				width = 0;
  800801:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800808:	e9 77 ff ff ff       	jmp    800784 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80080d:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800814:	e9 6b ff ff ff       	jmp    800784 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800819:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80081a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80081e:	0f 89 60 ff ff ff    	jns    800784 <vprintfmt+0x54>
				width = precision, precision = -1;
  800824:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800827:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80082a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800831:	e9 4e ff ff ff       	jmp    800784 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800836:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800839:	e9 46 ff ff ff       	jmp    800784 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80083e:	8b 45 14             	mov    0x14(%ebp),%eax
  800841:	83 c0 04             	add    $0x4,%eax
  800844:	89 45 14             	mov    %eax,0x14(%ebp)
  800847:	8b 45 14             	mov    0x14(%ebp),%eax
  80084a:	83 e8 04             	sub    $0x4,%eax
  80084d:	8b 00                	mov    (%eax),%eax
  80084f:	83 ec 08             	sub    $0x8,%esp
  800852:	ff 75 0c             	pushl  0xc(%ebp)
  800855:	50                   	push   %eax
  800856:	8b 45 08             	mov    0x8(%ebp),%eax
  800859:	ff d0                	call   *%eax
  80085b:	83 c4 10             	add    $0x10,%esp
			break;
  80085e:	e9 9b 02 00 00       	jmp    800afe <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800863:	8b 45 14             	mov    0x14(%ebp),%eax
  800866:	83 c0 04             	add    $0x4,%eax
  800869:	89 45 14             	mov    %eax,0x14(%ebp)
  80086c:	8b 45 14             	mov    0x14(%ebp),%eax
  80086f:	83 e8 04             	sub    $0x4,%eax
  800872:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800874:	85 db                	test   %ebx,%ebx
  800876:	79 02                	jns    80087a <vprintfmt+0x14a>
				err = -err;
  800878:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80087a:	83 fb 64             	cmp    $0x64,%ebx
  80087d:	7f 0b                	jg     80088a <vprintfmt+0x15a>
  80087f:	8b 34 9d e0 37 80 00 	mov    0x8037e0(,%ebx,4),%esi
  800886:	85 f6                	test   %esi,%esi
  800888:	75 19                	jne    8008a3 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80088a:	53                   	push   %ebx
  80088b:	68 85 39 80 00       	push   $0x803985
  800890:	ff 75 0c             	pushl  0xc(%ebp)
  800893:	ff 75 08             	pushl  0x8(%ebp)
  800896:	e8 70 02 00 00       	call   800b0b <printfmt>
  80089b:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80089e:	e9 5b 02 00 00       	jmp    800afe <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8008a3:	56                   	push   %esi
  8008a4:	68 8e 39 80 00       	push   $0x80398e
  8008a9:	ff 75 0c             	pushl  0xc(%ebp)
  8008ac:	ff 75 08             	pushl  0x8(%ebp)
  8008af:	e8 57 02 00 00       	call   800b0b <printfmt>
  8008b4:	83 c4 10             	add    $0x10,%esp
			break;
  8008b7:	e9 42 02 00 00       	jmp    800afe <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8008bc:	8b 45 14             	mov    0x14(%ebp),%eax
  8008bf:	83 c0 04             	add    $0x4,%eax
  8008c2:	89 45 14             	mov    %eax,0x14(%ebp)
  8008c5:	8b 45 14             	mov    0x14(%ebp),%eax
  8008c8:	83 e8 04             	sub    $0x4,%eax
  8008cb:	8b 30                	mov    (%eax),%esi
  8008cd:	85 f6                	test   %esi,%esi
  8008cf:	75 05                	jne    8008d6 <vprintfmt+0x1a6>
				p = "(null)";
  8008d1:	be 91 39 80 00       	mov    $0x803991,%esi
			if (width > 0 && padc != '-')
  8008d6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008da:	7e 6d                	jle    800949 <vprintfmt+0x219>
  8008dc:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8008e0:	74 67                	je     800949 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8008e2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008e5:	83 ec 08             	sub    $0x8,%esp
  8008e8:	50                   	push   %eax
  8008e9:	56                   	push   %esi
  8008ea:	e8 26 05 00 00       	call   800e15 <strnlen>
  8008ef:	83 c4 10             	add    $0x10,%esp
  8008f2:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8008f5:	eb 16                	jmp    80090d <vprintfmt+0x1dd>
					putch(padc, putdat);
  8008f7:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8008fb:	83 ec 08             	sub    $0x8,%esp
  8008fe:	ff 75 0c             	pushl  0xc(%ebp)
  800901:	50                   	push   %eax
  800902:	8b 45 08             	mov    0x8(%ebp),%eax
  800905:	ff d0                	call   *%eax
  800907:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80090a:	ff 4d e4             	decl   -0x1c(%ebp)
  80090d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800911:	7f e4                	jg     8008f7 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800913:	eb 34                	jmp    800949 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800915:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800919:	74 1c                	je     800937 <vprintfmt+0x207>
  80091b:	83 fb 1f             	cmp    $0x1f,%ebx
  80091e:	7e 05                	jle    800925 <vprintfmt+0x1f5>
  800920:	83 fb 7e             	cmp    $0x7e,%ebx
  800923:	7e 12                	jle    800937 <vprintfmt+0x207>
					putch('?', putdat);
  800925:	83 ec 08             	sub    $0x8,%esp
  800928:	ff 75 0c             	pushl  0xc(%ebp)
  80092b:	6a 3f                	push   $0x3f
  80092d:	8b 45 08             	mov    0x8(%ebp),%eax
  800930:	ff d0                	call   *%eax
  800932:	83 c4 10             	add    $0x10,%esp
  800935:	eb 0f                	jmp    800946 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800937:	83 ec 08             	sub    $0x8,%esp
  80093a:	ff 75 0c             	pushl  0xc(%ebp)
  80093d:	53                   	push   %ebx
  80093e:	8b 45 08             	mov    0x8(%ebp),%eax
  800941:	ff d0                	call   *%eax
  800943:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800946:	ff 4d e4             	decl   -0x1c(%ebp)
  800949:	89 f0                	mov    %esi,%eax
  80094b:	8d 70 01             	lea    0x1(%eax),%esi
  80094e:	8a 00                	mov    (%eax),%al
  800950:	0f be d8             	movsbl %al,%ebx
  800953:	85 db                	test   %ebx,%ebx
  800955:	74 24                	je     80097b <vprintfmt+0x24b>
  800957:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80095b:	78 b8                	js     800915 <vprintfmt+0x1e5>
  80095d:	ff 4d e0             	decl   -0x20(%ebp)
  800960:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800964:	79 af                	jns    800915 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800966:	eb 13                	jmp    80097b <vprintfmt+0x24b>
				putch(' ', putdat);
  800968:	83 ec 08             	sub    $0x8,%esp
  80096b:	ff 75 0c             	pushl  0xc(%ebp)
  80096e:	6a 20                	push   $0x20
  800970:	8b 45 08             	mov    0x8(%ebp),%eax
  800973:	ff d0                	call   *%eax
  800975:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800978:	ff 4d e4             	decl   -0x1c(%ebp)
  80097b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80097f:	7f e7                	jg     800968 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800981:	e9 78 01 00 00       	jmp    800afe <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800986:	83 ec 08             	sub    $0x8,%esp
  800989:	ff 75 e8             	pushl  -0x18(%ebp)
  80098c:	8d 45 14             	lea    0x14(%ebp),%eax
  80098f:	50                   	push   %eax
  800990:	e8 3c fd ff ff       	call   8006d1 <getint>
  800995:	83 c4 10             	add    $0x10,%esp
  800998:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80099b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80099e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009a1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8009a4:	85 d2                	test   %edx,%edx
  8009a6:	79 23                	jns    8009cb <vprintfmt+0x29b>
				putch('-', putdat);
  8009a8:	83 ec 08             	sub    $0x8,%esp
  8009ab:	ff 75 0c             	pushl  0xc(%ebp)
  8009ae:	6a 2d                	push   $0x2d
  8009b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b3:	ff d0                	call   *%eax
  8009b5:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8009b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009bb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8009be:	f7 d8                	neg    %eax
  8009c0:	83 d2 00             	adc    $0x0,%edx
  8009c3:	f7 da                	neg    %edx
  8009c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009c8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8009cb:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8009d2:	e9 bc 00 00 00       	jmp    800a93 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8009d7:	83 ec 08             	sub    $0x8,%esp
  8009da:	ff 75 e8             	pushl  -0x18(%ebp)
  8009dd:	8d 45 14             	lea    0x14(%ebp),%eax
  8009e0:	50                   	push   %eax
  8009e1:	e8 84 fc ff ff       	call   80066a <getuint>
  8009e6:	83 c4 10             	add    $0x10,%esp
  8009e9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009ec:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8009ef:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8009f6:	e9 98 00 00 00       	jmp    800a93 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8009fb:	83 ec 08             	sub    $0x8,%esp
  8009fe:	ff 75 0c             	pushl  0xc(%ebp)
  800a01:	6a 58                	push   $0x58
  800a03:	8b 45 08             	mov    0x8(%ebp),%eax
  800a06:	ff d0                	call   *%eax
  800a08:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800a0b:	83 ec 08             	sub    $0x8,%esp
  800a0e:	ff 75 0c             	pushl  0xc(%ebp)
  800a11:	6a 58                	push   $0x58
  800a13:	8b 45 08             	mov    0x8(%ebp),%eax
  800a16:	ff d0                	call   *%eax
  800a18:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800a1b:	83 ec 08             	sub    $0x8,%esp
  800a1e:	ff 75 0c             	pushl  0xc(%ebp)
  800a21:	6a 58                	push   $0x58
  800a23:	8b 45 08             	mov    0x8(%ebp),%eax
  800a26:	ff d0                	call   *%eax
  800a28:	83 c4 10             	add    $0x10,%esp
			break;
  800a2b:	e9 ce 00 00 00       	jmp    800afe <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800a30:	83 ec 08             	sub    $0x8,%esp
  800a33:	ff 75 0c             	pushl  0xc(%ebp)
  800a36:	6a 30                	push   $0x30
  800a38:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3b:	ff d0                	call   *%eax
  800a3d:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800a40:	83 ec 08             	sub    $0x8,%esp
  800a43:	ff 75 0c             	pushl  0xc(%ebp)
  800a46:	6a 78                	push   $0x78
  800a48:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4b:	ff d0                	call   *%eax
  800a4d:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800a50:	8b 45 14             	mov    0x14(%ebp),%eax
  800a53:	83 c0 04             	add    $0x4,%eax
  800a56:	89 45 14             	mov    %eax,0x14(%ebp)
  800a59:	8b 45 14             	mov    0x14(%ebp),%eax
  800a5c:	83 e8 04             	sub    $0x4,%eax
  800a5f:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800a61:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a64:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800a6b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800a72:	eb 1f                	jmp    800a93 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800a74:	83 ec 08             	sub    $0x8,%esp
  800a77:	ff 75 e8             	pushl  -0x18(%ebp)
  800a7a:	8d 45 14             	lea    0x14(%ebp),%eax
  800a7d:	50                   	push   %eax
  800a7e:	e8 e7 fb ff ff       	call   80066a <getuint>
  800a83:	83 c4 10             	add    $0x10,%esp
  800a86:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a89:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800a8c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800a93:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800a97:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a9a:	83 ec 04             	sub    $0x4,%esp
  800a9d:	52                   	push   %edx
  800a9e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800aa1:	50                   	push   %eax
  800aa2:	ff 75 f4             	pushl  -0xc(%ebp)
  800aa5:	ff 75 f0             	pushl  -0x10(%ebp)
  800aa8:	ff 75 0c             	pushl  0xc(%ebp)
  800aab:	ff 75 08             	pushl  0x8(%ebp)
  800aae:	e8 00 fb ff ff       	call   8005b3 <printnum>
  800ab3:	83 c4 20             	add    $0x20,%esp
			break;
  800ab6:	eb 46                	jmp    800afe <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800ab8:	83 ec 08             	sub    $0x8,%esp
  800abb:	ff 75 0c             	pushl  0xc(%ebp)
  800abe:	53                   	push   %ebx
  800abf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac2:	ff d0                	call   *%eax
  800ac4:	83 c4 10             	add    $0x10,%esp
			break;
  800ac7:	eb 35                	jmp    800afe <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800ac9:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
			break;
  800ad0:	eb 2c                	jmp    800afe <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800ad2:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
			break;
  800ad9:	eb 23                	jmp    800afe <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800adb:	83 ec 08             	sub    $0x8,%esp
  800ade:	ff 75 0c             	pushl  0xc(%ebp)
  800ae1:	6a 25                	push   $0x25
  800ae3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae6:	ff d0                	call   *%eax
  800ae8:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800aeb:	ff 4d 10             	decl   0x10(%ebp)
  800aee:	eb 03                	jmp    800af3 <vprintfmt+0x3c3>
  800af0:	ff 4d 10             	decl   0x10(%ebp)
  800af3:	8b 45 10             	mov    0x10(%ebp),%eax
  800af6:	48                   	dec    %eax
  800af7:	8a 00                	mov    (%eax),%al
  800af9:	3c 25                	cmp    $0x25,%al
  800afb:	75 f3                	jne    800af0 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800afd:	90                   	nop
		}
	}
  800afe:	e9 35 fc ff ff       	jmp    800738 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800b03:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800b04:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800b07:	5b                   	pop    %ebx
  800b08:	5e                   	pop    %esi
  800b09:	5d                   	pop    %ebp
  800b0a:	c3                   	ret    

00800b0b <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800b0b:	55                   	push   %ebp
  800b0c:	89 e5                	mov    %esp,%ebp
  800b0e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800b11:	8d 45 10             	lea    0x10(%ebp),%eax
  800b14:	83 c0 04             	add    $0x4,%eax
  800b17:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800b1a:	8b 45 10             	mov    0x10(%ebp),%eax
  800b1d:	ff 75 f4             	pushl  -0xc(%ebp)
  800b20:	50                   	push   %eax
  800b21:	ff 75 0c             	pushl  0xc(%ebp)
  800b24:	ff 75 08             	pushl  0x8(%ebp)
  800b27:	e8 04 fc ff ff       	call   800730 <vprintfmt>
  800b2c:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800b2f:	90                   	nop
  800b30:	c9                   	leave  
  800b31:	c3                   	ret    

00800b32 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800b32:	55                   	push   %ebp
  800b33:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800b35:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b38:	8b 40 08             	mov    0x8(%eax),%eax
  800b3b:	8d 50 01             	lea    0x1(%eax),%edx
  800b3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b41:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800b44:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b47:	8b 10                	mov    (%eax),%edx
  800b49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b4c:	8b 40 04             	mov    0x4(%eax),%eax
  800b4f:	39 c2                	cmp    %eax,%edx
  800b51:	73 12                	jae    800b65 <sprintputch+0x33>
		*b->buf++ = ch;
  800b53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b56:	8b 00                	mov    (%eax),%eax
  800b58:	8d 48 01             	lea    0x1(%eax),%ecx
  800b5b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b5e:	89 0a                	mov    %ecx,(%edx)
  800b60:	8b 55 08             	mov    0x8(%ebp),%edx
  800b63:	88 10                	mov    %dl,(%eax)
}
  800b65:	90                   	nop
  800b66:	5d                   	pop    %ebp
  800b67:	c3                   	ret    

00800b68 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800b68:	55                   	push   %ebp
  800b69:	89 e5                	mov    %esp,%ebp
  800b6b:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800b6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b71:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800b74:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b77:	8d 50 ff             	lea    -0x1(%eax),%edx
  800b7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7d:	01 d0                	add    %edx,%eax
  800b7f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b82:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800b89:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b8d:	74 06                	je     800b95 <vsnprintf+0x2d>
  800b8f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b93:	7f 07                	jg     800b9c <vsnprintf+0x34>
		return -E_INVAL;
  800b95:	b8 03 00 00 00       	mov    $0x3,%eax
  800b9a:	eb 20                	jmp    800bbc <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b9c:	ff 75 14             	pushl  0x14(%ebp)
  800b9f:	ff 75 10             	pushl  0x10(%ebp)
  800ba2:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ba5:	50                   	push   %eax
  800ba6:	68 32 0b 80 00       	push   $0x800b32
  800bab:	e8 80 fb ff ff       	call   800730 <vprintfmt>
  800bb0:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800bb3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bb6:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800bb9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800bbc:	c9                   	leave  
  800bbd:	c3                   	ret    

00800bbe <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800bbe:	55                   	push   %ebp
  800bbf:	89 e5                	mov    %esp,%ebp
  800bc1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800bc4:	8d 45 10             	lea    0x10(%ebp),%eax
  800bc7:	83 c0 04             	add    $0x4,%eax
  800bca:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800bcd:	8b 45 10             	mov    0x10(%ebp),%eax
  800bd0:	ff 75 f4             	pushl  -0xc(%ebp)
  800bd3:	50                   	push   %eax
  800bd4:	ff 75 0c             	pushl  0xc(%ebp)
  800bd7:	ff 75 08             	pushl  0x8(%ebp)
  800bda:	e8 89 ff ff ff       	call   800b68 <vsnprintf>
  800bdf:	83 c4 10             	add    $0x10,%esp
  800be2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800be5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800be8:	c9                   	leave  
  800be9:	c3                   	ret    

00800bea <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800bea:	55                   	push   %ebp
  800beb:	89 e5                	mov    %esp,%ebp
  800bed:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800bf0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800bf4:	74 13                	je     800c09 <readline+0x1f>
		cprintf("%s", prompt);
  800bf6:	83 ec 08             	sub    $0x8,%esp
  800bf9:	ff 75 08             	pushl  0x8(%ebp)
  800bfc:	68 08 3b 80 00       	push   $0x803b08
  800c01:	e8 0b f9 ff ff       	call   800511 <cprintf>
  800c06:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800c09:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800c10:	83 ec 0c             	sub    $0xc,%esp
  800c13:	6a 00                	push   $0x0
  800c15:	e8 4b 24 00 00       	call   803065 <iscons>
  800c1a:	83 c4 10             	add    $0x10,%esp
  800c1d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800c20:	e8 27 24 00 00       	call   80304c <getchar>
  800c25:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800c28:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800c2c:	79 22                	jns    800c50 <readline+0x66>
			if (c != -E_EOF)
  800c2e:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800c32:	0f 84 ad 00 00 00    	je     800ce5 <readline+0xfb>
				cprintf("read error: %e\n", c);
  800c38:	83 ec 08             	sub    $0x8,%esp
  800c3b:	ff 75 ec             	pushl  -0x14(%ebp)
  800c3e:	68 0b 3b 80 00       	push   $0x803b0b
  800c43:	e8 c9 f8 ff ff       	call   800511 <cprintf>
  800c48:	83 c4 10             	add    $0x10,%esp
			break;
  800c4b:	e9 95 00 00 00       	jmp    800ce5 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800c50:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c54:	7e 34                	jle    800c8a <readline+0xa0>
  800c56:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c5d:	7f 2b                	jg     800c8a <readline+0xa0>
			if (echoing)
  800c5f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c63:	74 0e                	je     800c73 <readline+0x89>
				cputchar(c);
  800c65:	83 ec 0c             	sub    $0xc,%esp
  800c68:	ff 75 ec             	pushl  -0x14(%ebp)
  800c6b:	e8 bd 23 00 00       	call   80302d <cputchar>
  800c70:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800c73:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c76:	8d 50 01             	lea    0x1(%eax),%edx
  800c79:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800c7c:	89 c2                	mov    %eax,%edx
  800c7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c81:	01 d0                	add    %edx,%eax
  800c83:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800c86:	88 10                	mov    %dl,(%eax)
  800c88:	eb 56                	jmp    800ce0 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800c8a:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800c8e:	75 1f                	jne    800caf <readline+0xc5>
  800c90:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800c94:	7e 19                	jle    800caf <readline+0xc5>
			if (echoing)
  800c96:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c9a:	74 0e                	je     800caa <readline+0xc0>
				cputchar(c);
  800c9c:	83 ec 0c             	sub    $0xc,%esp
  800c9f:	ff 75 ec             	pushl  -0x14(%ebp)
  800ca2:	e8 86 23 00 00       	call   80302d <cputchar>
  800ca7:	83 c4 10             	add    $0x10,%esp

			i--;
  800caa:	ff 4d f4             	decl   -0xc(%ebp)
  800cad:	eb 31                	jmp    800ce0 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800caf:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800cb3:	74 0a                	je     800cbf <readline+0xd5>
  800cb5:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800cb9:	0f 85 61 ff ff ff    	jne    800c20 <readline+0x36>
			if (echoing)
  800cbf:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800cc3:	74 0e                	je     800cd3 <readline+0xe9>
				cputchar(c);
  800cc5:	83 ec 0c             	sub    $0xc,%esp
  800cc8:	ff 75 ec             	pushl  -0x14(%ebp)
  800ccb:	e8 5d 23 00 00       	call   80302d <cputchar>
  800cd0:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800cd3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd9:	01 d0                	add    %edx,%eax
  800cdb:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800cde:	eb 06                	jmp    800ce6 <readline+0xfc>
		}
	}
  800ce0:	e9 3b ff ff ff       	jmp    800c20 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800ce5:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800ce6:	90                   	nop
  800ce7:	c9                   	leave  
  800ce8:	c3                   	ret    

00800ce9 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800ce9:	55                   	push   %ebp
  800cea:	89 e5                	mov    %esp,%ebp
  800cec:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800cef:	e8 d6 15 00 00       	call   8022ca <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800cf4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cf8:	74 13                	je     800d0d <atomic_readline+0x24>
			cprintf("%s", prompt);
  800cfa:	83 ec 08             	sub    $0x8,%esp
  800cfd:	ff 75 08             	pushl  0x8(%ebp)
  800d00:	68 08 3b 80 00       	push   $0x803b08
  800d05:	e8 07 f8 ff ff       	call   800511 <cprintf>
  800d0a:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800d0d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800d14:	83 ec 0c             	sub    $0xc,%esp
  800d17:	6a 00                	push   $0x0
  800d19:	e8 47 23 00 00       	call   803065 <iscons>
  800d1e:	83 c4 10             	add    $0x10,%esp
  800d21:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800d24:	e8 23 23 00 00       	call   80304c <getchar>
  800d29:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800d2c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800d30:	79 22                	jns    800d54 <atomic_readline+0x6b>
				if (c != -E_EOF)
  800d32:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800d36:	0f 84 ad 00 00 00    	je     800de9 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800d3c:	83 ec 08             	sub    $0x8,%esp
  800d3f:	ff 75 ec             	pushl  -0x14(%ebp)
  800d42:	68 0b 3b 80 00       	push   $0x803b0b
  800d47:	e8 c5 f7 ff ff       	call   800511 <cprintf>
  800d4c:	83 c4 10             	add    $0x10,%esp
				break;
  800d4f:	e9 95 00 00 00       	jmp    800de9 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800d54:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800d58:	7e 34                	jle    800d8e <atomic_readline+0xa5>
  800d5a:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800d61:	7f 2b                	jg     800d8e <atomic_readline+0xa5>
				if (echoing)
  800d63:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d67:	74 0e                	je     800d77 <atomic_readline+0x8e>
					cputchar(c);
  800d69:	83 ec 0c             	sub    $0xc,%esp
  800d6c:	ff 75 ec             	pushl  -0x14(%ebp)
  800d6f:	e8 b9 22 00 00       	call   80302d <cputchar>
  800d74:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800d77:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800d7a:	8d 50 01             	lea    0x1(%eax),%edx
  800d7d:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800d80:	89 c2                	mov    %eax,%edx
  800d82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d85:	01 d0                	add    %edx,%eax
  800d87:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800d8a:	88 10                	mov    %dl,(%eax)
  800d8c:	eb 56                	jmp    800de4 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800d8e:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800d92:	75 1f                	jne    800db3 <atomic_readline+0xca>
  800d94:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800d98:	7e 19                	jle    800db3 <atomic_readline+0xca>
				if (echoing)
  800d9a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d9e:	74 0e                	je     800dae <atomic_readline+0xc5>
					cputchar(c);
  800da0:	83 ec 0c             	sub    $0xc,%esp
  800da3:	ff 75 ec             	pushl  -0x14(%ebp)
  800da6:	e8 82 22 00 00       	call   80302d <cputchar>
  800dab:	83 c4 10             	add    $0x10,%esp
				i--;
  800dae:	ff 4d f4             	decl   -0xc(%ebp)
  800db1:	eb 31                	jmp    800de4 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800db3:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800db7:	74 0a                	je     800dc3 <atomic_readline+0xda>
  800db9:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800dbd:	0f 85 61 ff ff ff    	jne    800d24 <atomic_readline+0x3b>
				if (echoing)
  800dc3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800dc7:	74 0e                	je     800dd7 <atomic_readline+0xee>
					cputchar(c);
  800dc9:	83 ec 0c             	sub    $0xc,%esp
  800dcc:	ff 75 ec             	pushl  -0x14(%ebp)
  800dcf:	e8 59 22 00 00       	call   80302d <cputchar>
  800dd4:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800dd7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dda:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ddd:	01 d0                	add    %edx,%eax
  800ddf:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800de2:	eb 06                	jmp    800dea <atomic_readline+0x101>
			}
		}
  800de4:	e9 3b ff ff ff       	jmp    800d24 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800de9:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800dea:	e8 f5 14 00 00       	call   8022e4 <sys_unlock_cons>
}
  800def:	90                   	nop
  800df0:	c9                   	leave  
  800df1:	c3                   	ret    

00800df2 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800df2:	55                   	push   %ebp
  800df3:	89 e5                	mov    %esp,%ebp
  800df5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800df8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dff:	eb 06                	jmp    800e07 <strlen+0x15>
		n++;
  800e01:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e04:	ff 45 08             	incl   0x8(%ebp)
  800e07:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0a:	8a 00                	mov    (%eax),%al
  800e0c:	84 c0                	test   %al,%al
  800e0e:	75 f1                	jne    800e01 <strlen+0xf>
		n++;
	return n;
  800e10:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e13:	c9                   	leave  
  800e14:	c3                   	ret    

00800e15 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e15:	55                   	push   %ebp
  800e16:	89 e5                	mov    %esp,%ebp
  800e18:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e1b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e22:	eb 09                	jmp    800e2d <strnlen+0x18>
		n++;
  800e24:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e27:	ff 45 08             	incl   0x8(%ebp)
  800e2a:	ff 4d 0c             	decl   0xc(%ebp)
  800e2d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e31:	74 09                	je     800e3c <strnlen+0x27>
  800e33:	8b 45 08             	mov    0x8(%ebp),%eax
  800e36:	8a 00                	mov    (%eax),%al
  800e38:	84 c0                	test   %al,%al
  800e3a:	75 e8                	jne    800e24 <strnlen+0xf>
		n++;
	return n;
  800e3c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e3f:	c9                   	leave  
  800e40:	c3                   	ret    

00800e41 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e41:	55                   	push   %ebp
  800e42:	89 e5                	mov    %esp,%ebp
  800e44:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e47:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e4d:	90                   	nop
  800e4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e51:	8d 50 01             	lea    0x1(%eax),%edx
  800e54:	89 55 08             	mov    %edx,0x8(%ebp)
  800e57:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e5a:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e5d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e60:	8a 12                	mov    (%edx),%dl
  800e62:	88 10                	mov    %dl,(%eax)
  800e64:	8a 00                	mov    (%eax),%al
  800e66:	84 c0                	test   %al,%al
  800e68:	75 e4                	jne    800e4e <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e6a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e6d:	c9                   	leave  
  800e6e:	c3                   	ret    

00800e6f <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e6f:	55                   	push   %ebp
  800e70:	89 e5                	mov    %esp,%ebp
  800e72:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e75:	8b 45 08             	mov    0x8(%ebp),%eax
  800e78:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e7b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e82:	eb 1f                	jmp    800ea3 <strncpy+0x34>
		*dst++ = *src;
  800e84:	8b 45 08             	mov    0x8(%ebp),%eax
  800e87:	8d 50 01             	lea    0x1(%eax),%edx
  800e8a:	89 55 08             	mov    %edx,0x8(%ebp)
  800e8d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e90:	8a 12                	mov    (%edx),%dl
  800e92:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e94:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e97:	8a 00                	mov    (%eax),%al
  800e99:	84 c0                	test   %al,%al
  800e9b:	74 03                	je     800ea0 <strncpy+0x31>
			src++;
  800e9d:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800ea0:	ff 45 fc             	incl   -0x4(%ebp)
  800ea3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ea6:	3b 45 10             	cmp    0x10(%ebp),%eax
  800ea9:	72 d9                	jb     800e84 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800eab:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800eae:	c9                   	leave  
  800eaf:	c3                   	ret    

00800eb0 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800eb0:	55                   	push   %ebp
  800eb1:	89 e5                	mov    %esp,%ebp
  800eb3:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800eb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800ebc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ec0:	74 30                	je     800ef2 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800ec2:	eb 16                	jmp    800eda <strlcpy+0x2a>
			*dst++ = *src++;
  800ec4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec7:	8d 50 01             	lea    0x1(%eax),%edx
  800eca:	89 55 08             	mov    %edx,0x8(%ebp)
  800ecd:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ed0:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ed3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ed6:	8a 12                	mov    (%edx),%dl
  800ed8:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800eda:	ff 4d 10             	decl   0x10(%ebp)
  800edd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee1:	74 09                	je     800eec <strlcpy+0x3c>
  800ee3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee6:	8a 00                	mov    (%eax),%al
  800ee8:	84 c0                	test   %al,%al
  800eea:	75 d8                	jne    800ec4 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800eec:	8b 45 08             	mov    0x8(%ebp),%eax
  800eef:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ef2:	8b 55 08             	mov    0x8(%ebp),%edx
  800ef5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ef8:	29 c2                	sub    %eax,%edx
  800efa:	89 d0                	mov    %edx,%eax
}
  800efc:	c9                   	leave  
  800efd:	c3                   	ret    

00800efe <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800efe:	55                   	push   %ebp
  800eff:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f01:	eb 06                	jmp    800f09 <strcmp+0xb>
		p++, q++;
  800f03:	ff 45 08             	incl   0x8(%ebp)
  800f06:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f09:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0c:	8a 00                	mov    (%eax),%al
  800f0e:	84 c0                	test   %al,%al
  800f10:	74 0e                	je     800f20 <strcmp+0x22>
  800f12:	8b 45 08             	mov    0x8(%ebp),%eax
  800f15:	8a 10                	mov    (%eax),%dl
  800f17:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1a:	8a 00                	mov    (%eax),%al
  800f1c:	38 c2                	cmp    %al,%dl
  800f1e:	74 e3                	je     800f03 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f20:	8b 45 08             	mov    0x8(%ebp),%eax
  800f23:	8a 00                	mov    (%eax),%al
  800f25:	0f b6 d0             	movzbl %al,%edx
  800f28:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f2b:	8a 00                	mov    (%eax),%al
  800f2d:	0f b6 c0             	movzbl %al,%eax
  800f30:	29 c2                	sub    %eax,%edx
  800f32:	89 d0                	mov    %edx,%eax
}
  800f34:	5d                   	pop    %ebp
  800f35:	c3                   	ret    

00800f36 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f36:	55                   	push   %ebp
  800f37:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f39:	eb 09                	jmp    800f44 <strncmp+0xe>
		n--, p++, q++;
  800f3b:	ff 4d 10             	decl   0x10(%ebp)
  800f3e:	ff 45 08             	incl   0x8(%ebp)
  800f41:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f44:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f48:	74 17                	je     800f61 <strncmp+0x2b>
  800f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4d:	8a 00                	mov    (%eax),%al
  800f4f:	84 c0                	test   %al,%al
  800f51:	74 0e                	je     800f61 <strncmp+0x2b>
  800f53:	8b 45 08             	mov    0x8(%ebp),%eax
  800f56:	8a 10                	mov    (%eax),%dl
  800f58:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5b:	8a 00                	mov    (%eax),%al
  800f5d:	38 c2                	cmp    %al,%dl
  800f5f:	74 da                	je     800f3b <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f61:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f65:	75 07                	jne    800f6e <strncmp+0x38>
		return 0;
  800f67:	b8 00 00 00 00       	mov    $0x0,%eax
  800f6c:	eb 14                	jmp    800f82 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f71:	8a 00                	mov    (%eax),%al
  800f73:	0f b6 d0             	movzbl %al,%edx
  800f76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f79:	8a 00                	mov    (%eax),%al
  800f7b:	0f b6 c0             	movzbl %al,%eax
  800f7e:	29 c2                	sub    %eax,%edx
  800f80:	89 d0                	mov    %edx,%eax
}
  800f82:	5d                   	pop    %ebp
  800f83:	c3                   	ret    

00800f84 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f84:	55                   	push   %ebp
  800f85:	89 e5                	mov    %esp,%ebp
  800f87:	83 ec 04             	sub    $0x4,%esp
  800f8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f8d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f90:	eb 12                	jmp    800fa4 <strchr+0x20>
		if (*s == c)
  800f92:	8b 45 08             	mov    0x8(%ebp),%eax
  800f95:	8a 00                	mov    (%eax),%al
  800f97:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f9a:	75 05                	jne    800fa1 <strchr+0x1d>
			return (char *) s;
  800f9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9f:	eb 11                	jmp    800fb2 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800fa1:	ff 45 08             	incl   0x8(%ebp)
  800fa4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa7:	8a 00                	mov    (%eax),%al
  800fa9:	84 c0                	test   %al,%al
  800fab:	75 e5                	jne    800f92 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800fad:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800fb2:	c9                   	leave  
  800fb3:	c3                   	ret    

00800fb4 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800fb4:	55                   	push   %ebp
  800fb5:	89 e5                	mov    %esp,%ebp
  800fb7:	83 ec 04             	sub    $0x4,%esp
  800fba:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fbd:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800fc0:	eb 0d                	jmp    800fcf <strfind+0x1b>
		if (*s == c)
  800fc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc5:	8a 00                	mov    (%eax),%al
  800fc7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fca:	74 0e                	je     800fda <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800fcc:	ff 45 08             	incl   0x8(%ebp)
  800fcf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd2:	8a 00                	mov    (%eax),%al
  800fd4:	84 c0                	test   %al,%al
  800fd6:	75 ea                	jne    800fc2 <strfind+0xe>
  800fd8:	eb 01                	jmp    800fdb <strfind+0x27>
		if (*s == c)
			break;
  800fda:	90                   	nop
	return (char *) s;
  800fdb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fde:	c9                   	leave  
  800fdf:	c3                   	ret    

00800fe0 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fe0:	55                   	push   %ebp
  800fe1:	89 e5                	mov    %esp,%ebp
  800fe3:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fe6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800fec:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff0:	76 63                	jbe    801055 <memset+0x75>
		uint64 data_block = c;
  800ff2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff5:	99                   	cltd   
  800ff6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ff9:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ffc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fff:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801002:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801006:	c1 e0 08             	shl    $0x8,%eax
  801009:	09 45 f0             	or     %eax,-0x10(%ebp)
  80100c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80100f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801012:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801015:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801019:	c1 e0 10             	shl    $0x10,%eax
  80101c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80101f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801022:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801025:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801028:	89 c2                	mov    %eax,%edx
  80102a:	b8 00 00 00 00       	mov    $0x0,%eax
  80102f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801032:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801035:	eb 18                	jmp    80104f <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801037:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80103a:	8d 41 08             	lea    0x8(%ecx),%eax
  80103d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801040:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801043:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801046:	89 01                	mov    %eax,(%ecx)
  801048:	89 51 04             	mov    %edx,0x4(%ecx)
  80104b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80104f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801053:	77 e2                	ja     801037 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801055:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801059:	74 23                	je     80107e <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80105b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80105e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801061:	eb 0e                	jmp    801071 <memset+0x91>
			*p8++ = (uint8)c;
  801063:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801066:	8d 50 01             	lea    0x1(%eax),%edx
  801069:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80106c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80106f:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801071:	8b 45 10             	mov    0x10(%ebp),%eax
  801074:	8d 50 ff             	lea    -0x1(%eax),%edx
  801077:	89 55 10             	mov    %edx,0x10(%ebp)
  80107a:	85 c0                	test   %eax,%eax
  80107c:	75 e5                	jne    801063 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80107e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801081:	c9                   	leave  
  801082:	c3                   	ret    

00801083 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801083:	55                   	push   %ebp
  801084:	89 e5                	mov    %esp,%ebp
  801086:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801089:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80108f:	8b 45 08             	mov    0x8(%ebp),%eax
  801092:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801095:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801099:	76 24                	jbe    8010bf <memcpy+0x3c>
		while(n >= 8){
  80109b:	eb 1c                	jmp    8010b9 <memcpy+0x36>
			*d64 = *s64;
  80109d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a0:	8b 50 04             	mov    0x4(%eax),%edx
  8010a3:	8b 00                	mov    (%eax),%eax
  8010a5:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8010a8:	89 01                	mov    %eax,(%ecx)
  8010aa:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8010ad:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8010b1:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8010b5:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8010b9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010bd:	77 de                	ja     80109d <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8010bf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010c3:	74 31                	je     8010f6 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8010c5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8010cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ce:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8010d1:	eb 16                	jmp    8010e9 <memcpy+0x66>
			*d8++ = *s8++;
  8010d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010d6:	8d 50 01             	lea    0x1(%eax),%edx
  8010d9:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8010dc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010df:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010e2:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010e5:	8a 12                	mov    (%edx),%dl
  8010e7:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ec:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010ef:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f2:	85 c0                	test   %eax,%eax
  8010f4:	75 dd                	jne    8010d3 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010f6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010f9:	c9                   	leave  
  8010fa:	c3                   	ret    

008010fb <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010fb:	55                   	push   %ebp
  8010fc:	89 e5                	mov    %esp,%ebp
  8010fe:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801101:	8b 45 0c             	mov    0xc(%ebp),%eax
  801104:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801107:	8b 45 08             	mov    0x8(%ebp),%eax
  80110a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80110d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801110:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801113:	73 50                	jae    801165 <memmove+0x6a>
  801115:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801118:	8b 45 10             	mov    0x10(%ebp),%eax
  80111b:	01 d0                	add    %edx,%eax
  80111d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801120:	76 43                	jbe    801165 <memmove+0x6a>
		s += n;
  801122:	8b 45 10             	mov    0x10(%ebp),%eax
  801125:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801128:	8b 45 10             	mov    0x10(%ebp),%eax
  80112b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80112e:	eb 10                	jmp    801140 <memmove+0x45>
			*--d = *--s;
  801130:	ff 4d f8             	decl   -0x8(%ebp)
  801133:	ff 4d fc             	decl   -0x4(%ebp)
  801136:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801139:	8a 10                	mov    (%eax),%dl
  80113b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113e:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801140:	8b 45 10             	mov    0x10(%ebp),%eax
  801143:	8d 50 ff             	lea    -0x1(%eax),%edx
  801146:	89 55 10             	mov    %edx,0x10(%ebp)
  801149:	85 c0                	test   %eax,%eax
  80114b:	75 e3                	jne    801130 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80114d:	eb 23                	jmp    801172 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80114f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801152:	8d 50 01             	lea    0x1(%eax),%edx
  801155:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801158:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80115b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80115e:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801161:	8a 12                	mov    (%edx),%dl
  801163:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801165:	8b 45 10             	mov    0x10(%ebp),%eax
  801168:	8d 50 ff             	lea    -0x1(%eax),%edx
  80116b:	89 55 10             	mov    %edx,0x10(%ebp)
  80116e:	85 c0                	test   %eax,%eax
  801170:	75 dd                	jne    80114f <memmove+0x54>
			*d++ = *s++;

	return dst;
  801172:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801175:	c9                   	leave  
  801176:	c3                   	ret    

00801177 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801177:	55                   	push   %ebp
  801178:	89 e5                	mov    %esp,%ebp
  80117a:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80117d:	8b 45 08             	mov    0x8(%ebp),%eax
  801180:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801183:	8b 45 0c             	mov    0xc(%ebp),%eax
  801186:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801189:	eb 2a                	jmp    8011b5 <memcmp+0x3e>
		if (*s1 != *s2)
  80118b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80118e:	8a 10                	mov    (%eax),%dl
  801190:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801193:	8a 00                	mov    (%eax),%al
  801195:	38 c2                	cmp    %al,%dl
  801197:	74 16                	je     8011af <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801199:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80119c:	8a 00                	mov    (%eax),%al
  80119e:	0f b6 d0             	movzbl %al,%edx
  8011a1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011a4:	8a 00                	mov    (%eax),%al
  8011a6:	0f b6 c0             	movzbl %al,%eax
  8011a9:	29 c2                	sub    %eax,%edx
  8011ab:	89 d0                	mov    %edx,%eax
  8011ad:	eb 18                	jmp    8011c7 <memcmp+0x50>
		s1++, s2++;
  8011af:	ff 45 fc             	incl   -0x4(%ebp)
  8011b2:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8011b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011bb:	89 55 10             	mov    %edx,0x10(%ebp)
  8011be:	85 c0                	test   %eax,%eax
  8011c0:	75 c9                	jne    80118b <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8011c2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8011c7:	c9                   	leave  
  8011c8:	c3                   	ret    

008011c9 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8011c9:	55                   	push   %ebp
  8011ca:	89 e5                	mov    %esp,%ebp
  8011cc:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8011cf:	8b 55 08             	mov    0x8(%ebp),%edx
  8011d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d5:	01 d0                	add    %edx,%eax
  8011d7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8011da:	eb 15                	jmp    8011f1 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	8a 00                	mov    (%eax),%al
  8011e1:	0f b6 d0             	movzbl %al,%edx
  8011e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011e7:	0f b6 c0             	movzbl %al,%eax
  8011ea:	39 c2                	cmp    %eax,%edx
  8011ec:	74 0d                	je     8011fb <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011ee:	ff 45 08             	incl   0x8(%ebp)
  8011f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f4:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011f7:	72 e3                	jb     8011dc <memfind+0x13>
  8011f9:	eb 01                	jmp    8011fc <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011fb:	90                   	nop
	return (void *) s;
  8011fc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011ff:	c9                   	leave  
  801200:	c3                   	ret    

00801201 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801201:	55                   	push   %ebp
  801202:	89 e5                	mov    %esp,%ebp
  801204:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801207:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80120e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801215:	eb 03                	jmp    80121a <strtol+0x19>
		s++;
  801217:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
  80121d:	8a 00                	mov    (%eax),%al
  80121f:	3c 20                	cmp    $0x20,%al
  801221:	74 f4                	je     801217 <strtol+0x16>
  801223:	8b 45 08             	mov    0x8(%ebp),%eax
  801226:	8a 00                	mov    (%eax),%al
  801228:	3c 09                	cmp    $0x9,%al
  80122a:	74 eb                	je     801217 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80122c:	8b 45 08             	mov    0x8(%ebp),%eax
  80122f:	8a 00                	mov    (%eax),%al
  801231:	3c 2b                	cmp    $0x2b,%al
  801233:	75 05                	jne    80123a <strtol+0x39>
		s++;
  801235:	ff 45 08             	incl   0x8(%ebp)
  801238:	eb 13                	jmp    80124d <strtol+0x4c>
	else if (*s == '-')
  80123a:	8b 45 08             	mov    0x8(%ebp),%eax
  80123d:	8a 00                	mov    (%eax),%al
  80123f:	3c 2d                	cmp    $0x2d,%al
  801241:	75 0a                	jne    80124d <strtol+0x4c>
		s++, neg = 1;
  801243:	ff 45 08             	incl   0x8(%ebp)
  801246:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80124d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801251:	74 06                	je     801259 <strtol+0x58>
  801253:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801257:	75 20                	jne    801279 <strtol+0x78>
  801259:	8b 45 08             	mov    0x8(%ebp),%eax
  80125c:	8a 00                	mov    (%eax),%al
  80125e:	3c 30                	cmp    $0x30,%al
  801260:	75 17                	jne    801279 <strtol+0x78>
  801262:	8b 45 08             	mov    0x8(%ebp),%eax
  801265:	40                   	inc    %eax
  801266:	8a 00                	mov    (%eax),%al
  801268:	3c 78                	cmp    $0x78,%al
  80126a:	75 0d                	jne    801279 <strtol+0x78>
		s += 2, base = 16;
  80126c:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801270:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801277:	eb 28                	jmp    8012a1 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801279:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80127d:	75 15                	jne    801294 <strtol+0x93>
  80127f:	8b 45 08             	mov    0x8(%ebp),%eax
  801282:	8a 00                	mov    (%eax),%al
  801284:	3c 30                	cmp    $0x30,%al
  801286:	75 0c                	jne    801294 <strtol+0x93>
		s++, base = 8;
  801288:	ff 45 08             	incl   0x8(%ebp)
  80128b:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801292:	eb 0d                	jmp    8012a1 <strtol+0xa0>
	else if (base == 0)
  801294:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801298:	75 07                	jne    8012a1 <strtol+0xa0>
		base = 10;
  80129a:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8012a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a4:	8a 00                	mov    (%eax),%al
  8012a6:	3c 2f                	cmp    $0x2f,%al
  8012a8:	7e 19                	jle    8012c3 <strtol+0xc2>
  8012aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ad:	8a 00                	mov    (%eax),%al
  8012af:	3c 39                	cmp    $0x39,%al
  8012b1:	7f 10                	jg     8012c3 <strtol+0xc2>
			dig = *s - '0';
  8012b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b6:	8a 00                	mov    (%eax),%al
  8012b8:	0f be c0             	movsbl %al,%eax
  8012bb:	83 e8 30             	sub    $0x30,%eax
  8012be:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012c1:	eb 42                	jmp    801305 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8012c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c6:	8a 00                	mov    (%eax),%al
  8012c8:	3c 60                	cmp    $0x60,%al
  8012ca:	7e 19                	jle    8012e5 <strtol+0xe4>
  8012cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cf:	8a 00                	mov    (%eax),%al
  8012d1:	3c 7a                	cmp    $0x7a,%al
  8012d3:	7f 10                	jg     8012e5 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8012d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d8:	8a 00                	mov    (%eax),%al
  8012da:	0f be c0             	movsbl %al,%eax
  8012dd:	83 e8 57             	sub    $0x57,%eax
  8012e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012e3:	eb 20                	jmp    801305 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e8:	8a 00                	mov    (%eax),%al
  8012ea:	3c 40                	cmp    $0x40,%al
  8012ec:	7e 39                	jle    801327 <strtol+0x126>
  8012ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f1:	8a 00                	mov    (%eax),%al
  8012f3:	3c 5a                	cmp    $0x5a,%al
  8012f5:	7f 30                	jg     801327 <strtol+0x126>
			dig = *s - 'A' + 10;
  8012f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fa:	8a 00                	mov    (%eax),%al
  8012fc:	0f be c0             	movsbl %al,%eax
  8012ff:	83 e8 37             	sub    $0x37,%eax
  801302:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801305:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801308:	3b 45 10             	cmp    0x10(%ebp),%eax
  80130b:	7d 19                	jge    801326 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80130d:	ff 45 08             	incl   0x8(%ebp)
  801310:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801313:	0f af 45 10          	imul   0x10(%ebp),%eax
  801317:	89 c2                	mov    %eax,%edx
  801319:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80131c:	01 d0                	add    %edx,%eax
  80131e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801321:	e9 7b ff ff ff       	jmp    8012a1 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801326:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801327:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80132b:	74 08                	je     801335 <strtol+0x134>
		*endptr = (char *) s;
  80132d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801330:	8b 55 08             	mov    0x8(%ebp),%edx
  801333:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801335:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801339:	74 07                	je     801342 <strtol+0x141>
  80133b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80133e:	f7 d8                	neg    %eax
  801340:	eb 03                	jmp    801345 <strtol+0x144>
  801342:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801345:	c9                   	leave  
  801346:	c3                   	ret    

00801347 <ltostr>:

void
ltostr(long value, char *str)
{
  801347:	55                   	push   %ebp
  801348:	89 e5                	mov    %esp,%ebp
  80134a:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80134d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801354:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80135b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80135f:	79 13                	jns    801374 <ltostr+0x2d>
	{
		neg = 1;
  801361:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801368:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136b:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80136e:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801371:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801374:	8b 45 08             	mov    0x8(%ebp),%eax
  801377:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80137c:	99                   	cltd   
  80137d:	f7 f9                	idiv   %ecx
  80137f:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801382:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801385:	8d 50 01             	lea    0x1(%eax),%edx
  801388:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80138b:	89 c2                	mov    %eax,%edx
  80138d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801390:	01 d0                	add    %edx,%eax
  801392:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801395:	83 c2 30             	add    $0x30,%edx
  801398:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80139a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80139d:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8013a2:	f7 e9                	imul   %ecx
  8013a4:	c1 fa 02             	sar    $0x2,%edx
  8013a7:	89 c8                	mov    %ecx,%eax
  8013a9:	c1 f8 1f             	sar    $0x1f,%eax
  8013ac:	29 c2                	sub    %eax,%edx
  8013ae:	89 d0                	mov    %edx,%eax
  8013b0:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8013b3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013b7:	75 bb                	jne    801374 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8013b9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8013c0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013c3:	48                   	dec    %eax
  8013c4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8013c7:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013cb:	74 3d                	je     80140a <ltostr+0xc3>
		start = 1 ;
  8013cd:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8013d4:	eb 34                	jmp    80140a <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8013d6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013dc:	01 d0                	add    %edx,%eax
  8013de:	8a 00                	mov    (%eax),%al
  8013e0:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013e3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e9:	01 c2                	add    %eax,%edx
  8013eb:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f1:	01 c8                	add    %ecx,%eax
  8013f3:	8a 00                	mov    (%eax),%al
  8013f5:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013f7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013fd:	01 c2                	add    %eax,%edx
  8013ff:	8a 45 eb             	mov    -0x15(%ebp),%al
  801402:	88 02                	mov    %al,(%edx)
		start++ ;
  801404:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801407:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80140a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80140d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801410:	7c c4                	jl     8013d6 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801412:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801415:	8b 45 0c             	mov    0xc(%ebp),%eax
  801418:	01 d0                	add    %edx,%eax
  80141a:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80141d:	90                   	nop
  80141e:	c9                   	leave  
  80141f:	c3                   	ret    

00801420 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801420:	55                   	push   %ebp
  801421:	89 e5                	mov    %esp,%ebp
  801423:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801426:	ff 75 08             	pushl  0x8(%ebp)
  801429:	e8 c4 f9 ff ff       	call   800df2 <strlen>
  80142e:	83 c4 04             	add    $0x4,%esp
  801431:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801434:	ff 75 0c             	pushl  0xc(%ebp)
  801437:	e8 b6 f9 ff ff       	call   800df2 <strlen>
  80143c:	83 c4 04             	add    $0x4,%esp
  80143f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801442:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801449:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801450:	eb 17                	jmp    801469 <strcconcat+0x49>
		final[s] = str1[s] ;
  801452:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801455:	8b 45 10             	mov    0x10(%ebp),%eax
  801458:	01 c2                	add    %eax,%edx
  80145a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80145d:	8b 45 08             	mov    0x8(%ebp),%eax
  801460:	01 c8                	add    %ecx,%eax
  801462:	8a 00                	mov    (%eax),%al
  801464:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801466:	ff 45 fc             	incl   -0x4(%ebp)
  801469:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80146c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80146f:	7c e1                	jl     801452 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801471:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801478:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80147f:	eb 1f                	jmp    8014a0 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801481:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801484:	8d 50 01             	lea    0x1(%eax),%edx
  801487:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80148a:	89 c2                	mov    %eax,%edx
  80148c:	8b 45 10             	mov    0x10(%ebp),%eax
  80148f:	01 c2                	add    %eax,%edx
  801491:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801494:	8b 45 0c             	mov    0xc(%ebp),%eax
  801497:	01 c8                	add    %ecx,%eax
  801499:	8a 00                	mov    (%eax),%al
  80149b:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80149d:	ff 45 f8             	incl   -0x8(%ebp)
  8014a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014a3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014a6:	7c d9                	jl     801481 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8014a8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ae:	01 d0                	add    %edx,%eax
  8014b0:	c6 00 00             	movb   $0x0,(%eax)
}
  8014b3:	90                   	nop
  8014b4:	c9                   	leave  
  8014b5:	c3                   	ret    

008014b6 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8014b6:	55                   	push   %ebp
  8014b7:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8014b9:	8b 45 14             	mov    0x14(%ebp),%eax
  8014bc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8014c2:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c5:	8b 00                	mov    (%eax),%eax
  8014c7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d1:	01 d0                	add    %edx,%eax
  8014d3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014d9:	eb 0c                	jmp    8014e7 <strsplit+0x31>
			*string++ = 0;
  8014db:	8b 45 08             	mov    0x8(%ebp),%eax
  8014de:	8d 50 01             	lea    0x1(%eax),%edx
  8014e1:	89 55 08             	mov    %edx,0x8(%ebp)
  8014e4:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ea:	8a 00                	mov    (%eax),%al
  8014ec:	84 c0                	test   %al,%al
  8014ee:	74 18                	je     801508 <strsplit+0x52>
  8014f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f3:	8a 00                	mov    (%eax),%al
  8014f5:	0f be c0             	movsbl %al,%eax
  8014f8:	50                   	push   %eax
  8014f9:	ff 75 0c             	pushl  0xc(%ebp)
  8014fc:	e8 83 fa ff ff       	call   800f84 <strchr>
  801501:	83 c4 08             	add    $0x8,%esp
  801504:	85 c0                	test   %eax,%eax
  801506:	75 d3                	jne    8014db <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801508:	8b 45 08             	mov    0x8(%ebp),%eax
  80150b:	8a 00                	mov    (%eax),%al
  80150d:	84 c0                	test   %al,%al
  80150f:	74 5a                	je     80156b <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801511:	8b 45 14             	mov    0x14(%ebp),%eax
  801514:	8b 00                	mov    (%eax),%eax
  801516:	83 f8 0f             	cmp    $0xf,%eax
  801519:	75 07                	jne    801522 <strsplit+0x6c>
		{
			return 0;
  80151b:	b8 00 00 00 00       	mov    $0x0,%eax
  801520:	eb 66                	jmp    801588 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801522:	8b 45 14             	mov    0x14(%ebp),%eax
  801525:	8b 00                	mov    (%eax),%eax
  801527:	8d 48 01             	lea    0x1(%eax),%ecx
  80152a:	8b 55 14             	mov    0x14(%ebp),%edx
  80152d:	89 0a                	mov    %ecx,(%edx)
  80152f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801536:	8b 45 10             	mov    0x10(%ebp),%eax
  801539:	01 c2                	add    %eax,%edx
  80153b:	8b 45 08             	mov    0x8(%ebp),%eax
  80153e:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801540:	eb 03                	jmp    801545 <strsplit+0x8f>
			string++;
  801542:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801545:	8b 45 08             	mov    0x8(%ebp),%eax
  801548:	8a 00                	mov    (%eax),%al
  80154a:	84 c0                	test   %al,%al
  80154c:	74 8b                	je     8014d9 <strsplit+0x23>
  80154e:	8b 45 08             	mov    0x8(%ebp),%eax
  801551:	8a 00                	mov    (%eax),%al
  801553:	0f be c0             	movsbl %al,%eax
  801556:	50                   	push   %eax
  801557:	ff 75 0c             	pushl  0xc(%ebp)
  80155a:	e8 25 fa ff ff       	call   800f84 <strchr>
  80155f:	83 c4 08             	add    $0x8,%esp
  801562:	85 c0                	test   %eax,%eax
  801564:	74 dc                	je     801542 <strsplit+0x8c>
			string++;
	}
  801566:	e9 6e ff ff ff       	jmp    8014d9 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80156b:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80156c:	8b 45 14             	mov    0x14(%ebp),%eax
  80156f:	8b 00                	mov    (%eax),%eax
  801571:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801578:	8b 45 10             	mov    0x10(%ebp),%eax
  80157b:	01 d0                	add    %edx,%eax
  80157d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801583:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801588:	c9                   	leave  
  801589:	c3                   	ret    

0080158a <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80158a:	55                   	push   %ebp
  80158b:	89 e5                	mov    %esp,%ebp
  80158d:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801590:	8b 45 08             	mov    0x8(%ebp),%eax
  801593:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801596:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80159d:	eb 4a                	jmp    8015e9 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80159f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a5:	01 c2                	add    %eax,%edx
  8015a7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ad:	01 c8                	add    %ecx,%eax
  8015af:	8a 00                	mov    (%eax),%al
  8015b1:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8015b3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015b9:	01 d0                	add    %edx,%eax
  8015bb:	8a 00                	mov    (%eax),%al
  8015bd:	3c 40                	cmp    $0x40,%al
  8015bf:	7e 25                	jle    8015e6 <str2lower+0x5c>
  8015c1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015c7:	01 d0                	add    %edx,%eax
  8015c9:	8a 00                	mov    (%eax),%al
  8015cb:	3c 5a                	cmp    $0x5a,%al
  8015cd:	7f 17                	jg     8015e6 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8015cf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d5:	01 d0                	add    %edx,%eax
  8015d7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015da:	8b 55 08             	mov    0x8(%ebp),%edx
  8015dd:	01 ca                	add    %ecx,%edx
  8015df:	8a 12                	mov    (%edx),%dl
  8015e1:	83 c2 20             	add    $0x20,%edx
  8015e4:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015e6:	ff 45 fc             	incl   -0x4(%ebp)
  8015e9:	ff 75 0c             	pushl  0xc(%ebp)
  8015ec:	e8 01 f8 ff ff       	call   800df2 <strlen>
  8015f1:	83 c4 04             	add    $0x4,%esp
  8015f4:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015f7:	7f a6                	jg     80159f <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015f9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015fc:	c9                   	leave  
  8015fd:	c3                   	ret    

008015fe <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015fe:	55                   	push   %ebp
  8015ff:	89 e5                	mov    %esp,%ebp
  801601:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801604:	a1 08 40 80 00       	mov    0x804008,%eax
  801609:	85 c0                	test   %eax,%eax
  80160b:	74 2d                	je     80163a <uheap_init+0x3c>
	{
		buddy_init();
  80160d:	e8 bc 11 00 00       	call   8027ce <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801612:	e8 66 10 00 00       	call   80267d <sys_get_uheap_strategy>
  801617:	a3 48 40 90 00       	mov    %eax,0x904048
		uheapPageAllocStart = USER_HEAP_START;
  80161c:	c7 05 20 41 90 00 00 	movl   $0x80000000,0x904120
  801623:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801626:	c7 05 4c 40 90 00 00 	movl   $0x80000000,0x90404c
  80162d:	00 00 80 
		__firstTimeFlag = 0;
  801630:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801637:	00 00 00 
	}
}
  80163a:	90                   	nop
  80163b:	c9                   	leave  
  80163c:	c3                   	ret    

0080163d <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  80163d:	55                   	push   %ebp
  80163e:	89 e5                	mov    %esp,%ebp
  801640:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801643:	83 ec 0c             	sub    $0xc,%esp
  801646:	68 00 10 00 00       	push   $0x1000
  80164b:	e8 67 00 00 00       	call   8016b7 <malloc>
  801650:	83 c4 10             	add    $0x10,%esp
  801653:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801656:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80165a:	75 07                	jne    801663 <create_buddy_space+0x26>
  80165c:	b8 00 00 00 00       	mov    $0x0,%eax
  801661:	eb 1f                	jmp    801682 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801663:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801666:	05 00 00 00 80       	add    $0x80000000,%eax
  80166b:	c1 e8 0c             	shr    $0xc,%eax
  80166e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801671:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801674:	c7 04 85 40 40 88 00 	movl   $0x3,0x884040(,%eax,4)
  80167b:	03 00 00 00 
	return va;
  80167f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801682:	c9                   	leave  
  801683:	c3                   	ret    

00801684 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801684:	55                   	push   %ebp
  801685:	89 e5                	mov    %esp,%ebp
  801687:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  80168a:	8b 45 08             	mov    0x8(%ebp),%eax
  80168d:	05 00 00 00 80       	add    $0x80000000,%eax
  801692:	c1 e8 0c             	shr    $0xc,%eax
  801695:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  801698:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80169b:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  8016a2:	01 00 00 00 
	free(va);
  8016a6:	83 ec 0c             	sub    $0xc,%esp
  8016a9:	ff 75 08             	pushl  0x8(%ebp)
  8016ac:	e8 c2 01 00 00       	call   801873 <free>
  8016b1:	83 c4 10             	add    $0x10,%esp

}
  8016b4:	90                   	nop
  8016b5:	c9                   	leave  
  8016b6:	c3                   	ret    

008016b7 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  8016b7:	55                   	push   %ebp
  8016b8:	89 e5                	mov    %esp,%ebp
  8016ba:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8016bd:	e8 3c ff ff ff       	call   8015fe <uheap_init>
	if (size == 0) return NULL ;
  8016c2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8016c6:	75 0a                	jne    8016d2 <malloc+0x1b>
  8016c8:	b8 00 00 00 00       	mov    $0x0,%eax
  8016cd:	e9 9f 01 00 00       	jmp    801871 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8016d2:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8016d9:	77 13                	ja     8016ee <malloc+0x37>
  8016db:	83 ec 0c             	sub    $0xc,%esp
  8016de:	ff 75 08             	pushl  0x8(%ebp)
  8016e1:	e8 a3 11 00 00       	call   802889 <alloc_block>
  8016e6:	83 c4 10             	add    $0x10,%esp
  8016e9:	e9 83 01 00 00       	jmp    801871 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  8016ee:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  8016f5:	8b 55 08             	mov    0x8(%ebp),%edx
  8016f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8016fb:	01 d0                	add    %edx,%eax
  8016fd:	48                   	dec    %eax
  8016fe:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801701:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801704:	ba 00 00 00 00       	mov    $0x0,%edx
  801709:	f7 75 e4             	divl   -0x1c(%ebp)
  80170c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80170f:	29 d0                	sub    %edx,%eax
  801711:	c1 e8 0c             	shr    $0xc,%eax
  801714:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  801717:	a1 4c 40 90 00       	mov    0x90404c,%eax
  80171c:	05 00 00 00 80       	add    $0x80000000,%eax
  801721:	c1 e8 0c             	shr    $0xc,%eax
  801724:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  801727:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  80172e:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  801735:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  80173c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801743:	eb 64                	jmp    8017a9 <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801745:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801748:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80174f:	83 f8 02             	cmp    $0x2,%eax
  801752:	75 48                	jne    80179c <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801754:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801757:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80175e:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801761:	75 08                	jne    80176b <malloc+0xb4>
				start=i;
  801763:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801766:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  801769:	eb 46                	jmp    8017b1 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  80176b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80176e:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801775:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801778:	76 22                	jbe    80179c <malloc+0xe5>
  80177a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80177d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801784:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801787:	76 13                	jbe    80179c <malloc+0xe5>
				worstIndex = i;
  801789:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80178c:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  80178f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801792:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801799:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  80179c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80179f:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8017a6:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  8017a9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017ac:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8017af:	72 94                	jb     801745 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  8017b1:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8017b5:	75 36                	jne    8017ed <malloc+0x136>
  8017b7:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  8017bb:	74 30                	je     8017ed <malloc+0x136>
		start = worstIndex;
  8017bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017c0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  8017c3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017c6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017c9:	01 c2                	add    %eax,%edx
  8017cb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017ce:	2b 45 dc             	sub    -0x24(%ebp),%eax
  8017d1:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  8017d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017db:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017de:	01 d0                	add    %edx,%eax
  8017e0:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8017e7:	02 00 00 00 
  8017eb:	eb 43                	jmp    801830 <malloc+0x179>

	else if (start ==NO_AREA){
  8017ed:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8017f1:	75 3d                	jne    801830 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  8017f3:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8017f8:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8017fd:	29 c2                	sub    %eax,%edx
  8017ff:	89 d0                	mov    %edx,%eax
  801801:	c1 e8 0c             	shr    $0xc,%eax
  801804:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  801807:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80180a:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80180d:	76 07                	jbe    801816 <malloc+0x15f>
  80180f:	b8 00 00 00 00       	mov    $0x0,%eax
  801814:	eb 5b                	jmp    801871 <malloc+0x1ba>

		start=usedPages;
  801816:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801819:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  80181c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80181f:	c1 e0 0c             	shl    $0xc,%eax
  801822:	89 c2                	mov    %eax,%edx
  801824:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801829:	01 d0                	add    %edx,%eax
  80182b:	a3 4c 40 90 00       	mov    %eax,0x90404c

	areaSize[start]= needed;
  801830:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801833:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801836:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[start]= AREA_USED;
  80183d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801840:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801847:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  80184b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80184e:	05 00 00 08 00       	add    $0x80000,%eax
  801853:	c1 e0 0c             	shl    $0xc,%eax
  801856:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  801859:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80185c:	c1 e0 0c             	shl    $0xc,%eax
  80185f:	83 ec 08             	sub    $0x8,%esp
  801862:	50                   	push   %eax
  801863:	ff 75 d0             	pushl  -0x30(%ebp)
  801866:	e8 47 0f 00 00       	call   8027b2 <sys_allocate_user_mem>
  80186b:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  80186e:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801871:	c9                   	leave  
  801872:	c3                   	ret    

00801873 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801873:	55                   	push   %ebp
  801874:	89 e5                	mov    %esp,%ebp
  801876:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801879:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80187d:	0f 84 ea 01 00 00    	je     801a6d <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801883:	8b 45 08             	mov    0x8(%ebp),%eax
  801886:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  801889:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80188c:	85 c0                	test   %eax,%eax
  80188e:	79 0a                	jns    80189a <free+0x27>
  801890:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801895:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801898:	72 17                	jb     8018b1 <free+0x3e>
  80189a:	83 ec 04             	sub    $0x4,%esp
  80189d:	68 1b 3b 80 00       	push   $0x803b1b
  8018a2:	68 86 00 00 00       	push   $0x86
  8018a7:	68 32 3b 80 00       	push   $0x803b32
  8018ac:	e8 be 17 00 00       	call   80306f <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  8018b1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018b4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8018b7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018ba:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8018bf:	05 00 00 00 80       	add    $0x80000000,%eax
  8018c4:	c1 e8 0c             	shr    $0xc,%eax
  8018c7:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  8018ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018cd:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8018d4:	83 f8 03             	cmp    $0x3,%eax
  8018d7:	75 13                	jne    8018ec <free+0x79>
		free_block(virtual_address);
  8018d9:	83 ec 0c             	sub    $0xc,%esp
  8018dc:	ff 75 08             	pushl  0x8(%ebp)
  8018df:	e8 0b 13 00 00       	call   802bef <free_block>
  8018e4:	83 c4 10             	add    $0x10,%esp
		return;}
  8018e7:	e9 82 01 00 00       	jmp    801a6e <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  8018ec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018ef:	25 ff 0f 00 00       	and    $0xfff,%eax
  8018f4:	85 c0                	test   %eax,%eax
  8018f6:	75 0f                	jne    801907 <free+0x94>
  8018f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018fb:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801902:	83 f8 01             	cmp    $0x1,%eax
  801905:	74 17                	je     80191e <free+0xab>
  801907:	83 ec 04             	sub    $0x4,%esp
  80190a:	68 1b 3b 80 00       	push   $0x803b1b
  80190f:	68 8e 00 00 00       	push   $0x8e
  801914:	68 32 3b 80 00       	push   $0x803b32
  801919:	e8 51 17 00 00       	call   80306f <_panic>

	uint32 n =areaSize[index];
  80191e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801921:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801928:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  80192b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80192e:	c1 e0 0c             	shl    $0xc,%eax
  801931:	83 ec 08             	sub    $0x8,%esp
  801934:	50                   	push   %eax
  801935:	ff 75 e4             	pushl  -0x1c(%ebp)
  801938:	e8 59 0e 00 00       	call   802796 <sys_free_user_mem>
  80193d:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801940:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801943:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  80194a:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  80194e:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801953:	05 00 00 00 80       	add    $0x80000000,%eax
  801958:	c1 e8 0c             	shr    $0xc,%eax
  80195b:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  80195e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801961:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801964:	01 d0                	add    %edx,%eax
  801966:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  801969:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80196c:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80196f:	73 45                	jae    8019b6 <free+0x143>
  801971:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801974:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80197b:	83 f8 02             	cmp    $0x2,%eax
  80197e:	75 36                	jne    8019b6 <free+0x143>
		n +=areaSize[next];
  801980:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801983:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80198a:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  80198d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801990:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801997:	00 00 00 00 
		areaState[next] =AREA_NONE;
  80199b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80199e:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8019a5:	00 00 00 00 
		areaSize[index] =n;}
  8019a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019ac:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8019af:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)

	uint32 prev =NO_AREA;
  8019b6:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  8019bd:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  8019c4:	eb 13                	jmp    8019d9 <free+0x166>
		prev =i;
  8019c6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019c9:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  8019cc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019cf:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8019d6:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  8019d9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019dc:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019df:	72 e5                	jb     8019c6 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  8019e1:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  8019e5:	74 4b                	je     801a32 <free+0x1bf>
  8019e7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019ea:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8019f1:	83 f8 02             	cmp    $0x2,%eax
  8019f4:	75 3c                	jne    801a32 <free+0x1bf>
		n +=areaSize[prev];
  8019f6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019f9:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801a00:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  801a03:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a06:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801a0d:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801a11:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a14:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801a1b:	00 00 00 00 
		areaSize[prev] =n;
  801a1f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a22:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a25:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		index = prev;}
  801a2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a2f:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  801a32:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a35:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a38:	01 d0                	add    %edx,%eax
  801a3a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a3d:	75 2f                	jne    801a6e <free+0x1fb>
		areaSize[index] =0;
  801a3f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a42:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801a49:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801a4d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a50:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801a57:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  801a5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a5e:	05 00 00 08 00       	add    $0x80000,%eax
  801a63:	c1 e0 0c             	shl    $0xc,%eax
  801a66:	a3 4c 40 90 00       	mov    %eax,0x90404c
  801a6b:	eb 01                	jmp    801a6e <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801a6d:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  801a6e:	c9                   	leave  
  801a6f:	c3                   	ret    

00801a70 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  801a70:	55                   	push   %ebp
  801a71:	89 e5                	mov    %esp,%ebp
  801a73:	83 ec 58             	sub    $0x58,%esp
  801a76:	8b 45 10             	mov    0x10(%ebp),%eax
  801a79:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801a7c:	e8 7d fb ff ff       	call   8015fe <uheap_init>
	if (size == 0) return NULL ;
  801a81:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801a85:	75 0a                	jne    801a91 <smalloc+0x21>
  801a87:	b8 00 00 00 00       	mov    $0x0,%eax
  801a8c:	e9 e4 02 00 00       	jmp    801d75 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801a91:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a95:	75 0a                	jne    801aa1 <smalloc+0x31>
  801a97:	b8 00 00 00 00       	mov    $0x0,%eax
  801a9c:	e9 d4 02 00 00       	jmp    801d75 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801aa1:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  801aa8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801aab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801aae:	01 d0                	add    %edx,%eax
  801ab0:	48                   	dec    %eax
  801ab1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  801ab4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ab7:	ba 00 00 00 00       	mov    $0x0,%edx
  801abc:	f7 75 d8             	divl   -0x28(%ebp)
  801abf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ac2:	29 d0                	sub    %edx,%eax
  801ac4:	c1 e8 0c             	shr    $0xc,%eax
  801ac7:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801aca:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801acf:	05 00 00 00 80       	add    $0x80000000,%eax
  801ad4:	c1 e8 0c             	shr    $0xc,%eax
  801ad7:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  801ada:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801ae1:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  801ae8:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801aef:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  801af6:	eb 64                	jmp    801b5c <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  801af8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801afb:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801b02:	83 f8 02             	cmp    $0x2,%eax
  801b05:	75 48                	jne    801b4f <smalloc+0xdf>
		if (areaSize[i] == need){
  801b07:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b0a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b11:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801b14:	75 08                	jne    801b1e <smalloc+0xae>
		 bgin = i;
  801b16:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b19:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  801b1c:	eb 46                	jmp    801b64 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  801b1e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b21:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b28:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801b2b:	76 22                	jbe    801b4f <smalloc+0xdf>
  801b2d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b30:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b37:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801b3a:	76 13                	jbe    801b4f <smalloc+0xdf>
				gindex=i;
  801b3c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b3f:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  801b42:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b45:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b4c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  801b4f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b52:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b59:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  801b5c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b5f:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801b62:	72 94                	jb     801af8 <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  801b64:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801b68:	75 36                	jne    801ba0 <smalloc+0x130>
  801b6a:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801b6e:	74 30                	je     801ba0 <smalloc+0x130>
		bgin = gindex;
  801b70:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b73:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  801b76:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b79:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b7c:	01 c2                	add    %eax,%edx
  801b7e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b81:	2b 45 d0             	sub    -0x30(%ebp),%eax
  801b84:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  801b8b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b8e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b91:	01 d0                	add    %edx,%eax
  801b93:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801b9a:	02 00 00 00 
  801b9e:	eb 46                	jmp    801be6 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  801ba0:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801ba4:	75 40                	jne    801be6 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801ba6:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801bab:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801bb0:	29 c2                	sub    %eax,%edx
  801bb2:	89 d0                	mov    %edx,%eax
  801bb4:	c1 e8 0c             	shr    $0xc,%eax
  801bb7:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  801bba:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801bbd:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801bc0:	76 0a                	jbe    801bcc <smalloc+0x15c>
  801bc2:	b8 00 00 00 00       	mov    $0x0,%eax
  801bc7:	e9 a9 01 00 00       	jmp    801d75 <smalloc+0x305>
	bgin = uPag;
  801bcc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801bcf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  801bd2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801bd5:	c1 e0 0c             	shl    $0xc,%eax
  801bd8:	89 c2                	mov    %eax,%edx
  801bda:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801bdf:	01 d0                	add    %edx,%eax
  801be1:	a3 4c 40 90 00       	mov    %eax,0x90404c
}
	areaSize[bgin]=need;
  801be6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801be9:	8b 55 d0             	mov    -0x30(%ebp),%edx
  801bec:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin]=AREA_USED;
  801bf3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bf6:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801bfd:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  801c01:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c04:	05 00 00 08 00       	add    $0x80000,%eax
  801c09:	c1 e0 0c             	shl    $0xc,%eax
  801c0c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  801c0f:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801c12:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  801c16:	52                   	push   %edx
  801c17:	50                   	push   %eax
  801c18:	ff 75 0c             	pushl  0xc(%ebp)
  801c1b:	ff 75 08             	pushl  0x8(%ebp)
  801c1e:	e8 2f 08 00 00       	call   802452 <sys_create_shared_object>
  801c23:	83 c4 10             	add    $0x10,%esp
  801c26:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  801c29:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  801c2d:	0f 89 3f 01 00 00    	jns    801d72 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  801c33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c36:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c3d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  801c40:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c43:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801c4a:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801c4e:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801c53:	05 00 00 00 80       	add    $0x80000000,%eax
  801c58:	c1 e8 0c             	shr    $0xc,%eax
  801c5b:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  801c5e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c61:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c64:	01 d0                	add    %edx,%eax
  801c66:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  801c69:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c6c:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801c6f:	73 45                	jae    801cb6 <smalloc+0x246>
  801c71:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c74:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801c7b:	83 f8 02             	cmp    $0x2,%eax
  801c7e:	75 36                	jne    801cb6 <smalloc+0x246>
				n +=areaSize[next];
  801c80:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c83:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c8a:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  801c8d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c90:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801c97:	00 00 00 00 
				areaState[next] = AREA_NONE;
  801c9b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c9e:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801ca5:	00 00 00 00 
                areaSize[bgin] = n; }
  801ca9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cac:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801caf:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			    uint32 pre = NO_AREA;
  801cb6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  801cbd:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  801cc4:	eb 13                	jmp    801cd9 <smalloc+0x269>
				pre = scann;
  801cc6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801cc9:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  801ccc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ccf:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801cd6:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  801cd9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801cdc:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801cdf:	72 e5                	jb     801cc6 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  801ce1:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801ce5:	74 4b                	je     801d32 <smalloc+0x2c2>
  801ce7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cea:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801cf1:	83 f8 02             	cmp    $0x2,%eax
  801cf4:	75 3c                	jne    801d32 <smalloc+0x2c2>
				n+=areaSize[pre];
  801cf6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cf9:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801d00:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  801d03:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d06:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801d0d:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801d11:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d14:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801d1b:	00 00 00 00 
				areaSize[pre] = n;
  801d1f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d22:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d25:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
				bgin = pre;
  801d2c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d2f:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  801d32:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d35:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801d38:	01 d0                	add    %edx,%eax
  801d3a:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801d3d:	75 2c                	jne    801d6b <smalloc+0x2fb>
				areaSize[bgin]= 0;
  801d3f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d42:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801d49:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801d4d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d50:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801d57:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801d5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d5e:	05 00 00 08 00       	add    $0x80000,%eax
  801d63:	c1 e0 0c             	shl    $0xc,%eax
  801d66:	a3 4c 40 90 00       	mov    %eax,0x90404c
			return NULL; }
  801d6b:	b8 00 00 00 00       	mov    $0x0,%eax
  801d70:	eb 03                	jmp    801d75 <smalloc+0x305>
	return (void*)address;
  801d72:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  801d75:	c9                   	leave  
  801d76:	c3                   	ret    

00801d77 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  801d77:	55                   	push   %ebp
  801d78:	89 e5                	mov    %esp,%ebp
  801d7a:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d7d:	e8 7c f8 ff ff       	call   8015fe <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801d82:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d86:	75 0a                	jne    801d92 <sget+0x1b>
  801d88:	b8 00 00 00 00       	mov    $0x0,%eax
  801d8d:	e9 08 03 00 00       	jmp    80209a <sget+0x323>
	int size = 0;
  801d92:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d99:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9c:	83 ec 04             	sub    $0x4,%esp
  801d9f:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  801da2:	52                   	push   %edx
  801da3:	ff 75 0c             	pushl  0xc(%ebp)
  801da6:	50                   	push   %eax
  801da7:	e8 d0 06 00 00       	call   80247c <sys_get_share_info>
  801dac:	83 c4 10             	add    $0x10,%esp
  801daf:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  801db2:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  801db6:	78 07                	js     801dbf <sget+0x48>
  801db8:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801dbb:	85 c0                	test   %eax,%eax
  801dbd:	7f 0a                	jg     801dc9 <sget+0x52>
  801dbf:	b8 00 00 00 00       	mov    $0x0,%eax
  801dc4:	e9 d1 02 00 00       	jmp    80209a <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  801dc9:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801dd0:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801dd3:	89 c2                	mov    %eax,%edx
  801dd5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801dd8:	01 d0                	add    %edx,%eax
  801dda:	48                   	dec    %eax
  801ddb:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801dde:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801de1:	ba 00 00 00 00       	mov    $0x0,%edx
  801de6:	f7 75 d4             	divl   -0x2c(%ebp)
  801de9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801dec:	29 d0                	sub    %edx,%eax
  801dee:	c1 e8 0c             	shr    $0xc,%eax
  801df1:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801df4:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801df9:	05 00 00 00 80       	add    $0x80000000,%eax
  801dfe:	c1 e8 0c             	shr    $0xc,%eax
  801e01:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  801e04:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801e0b:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  801e12:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801e19:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  801e20:	eb 64                	jmp    801e86 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  801e22:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e25:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801e2c:	83 f8 02             	cmp    $0x2,%eax
  801e2f:	75 48                	jne    801e79 <sget+0x102>
		if (areaSize[i]==need) {
  801e31:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e34:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e3b:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801e3e:	75 08                	jne    801e48 <sget+0xd1>
			bgin =i;
  801e40:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e43:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  801e46:	eb 46                	jmp    801e8e <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  801e48:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e4b:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e52:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801e55:	76 22                	jbe    801e79 <sget+0x102>
  801e57:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e5a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e61:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801e64:	76 13                	jbe    801e79 <sget+0x102>
			gindex = i;
  801e66:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e69:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  801e6c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e6f:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e76:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  801e79:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e7c:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e83:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  801e86:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e89:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801e8c:	72 94                	jb     801e22 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  801e8e:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801e92:	75 36                	jne    801eca <sget+0x153>
  801e94:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801e98:	74 30                	je     801eca <sget+0x153>
	 bgin = gindex;
  801e9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e9d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  801ea0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ea3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ea6:	01 c2                	add    %eax,%edx
  801ea8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801eab:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801eae:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  801eb5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801eb8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ebb:	01 d0                	add    %edx,%eax
  801ebd:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801ec4:	02 00 00 00 
  801ec8:	eb 46                	jmp    801f10 <sget+0x199>
  801eca:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801ece:	75 40                	jne    801f10 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801ed0:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ed5:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801eda:	29 c2                	sub    %eax,%edx
  801edc:	89 d0                	mov    %edx,%eax
  801ede:	c1 e8 0c             	shr    $0xc,%eax
  801ee1:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  801ee4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ee7:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801eea:	76 0a                	jbe    801ef6 <sget+0x17f>
  801eec:	b8 00 00 00 00       	mov    $0x0,%eax
  801ef1:	e9 a4 01 00 00       	jmp    80209a <sget+0x323>
		bgin = usPag;
  801ef6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801ef9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  801efc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801eff:	c1 e0 0c             	shl    $0xc,%eax
  801f02:	89 c2                	mov    %eax,%edx
  801f04:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801f09:	01 d0                	add    %edx,%eax
  801f0b:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
	areaSize[bgin] = need;
  801f10:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f13:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801f16:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin] = AREA_USED;
  801f1d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f20:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801f27:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  801f2b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f2e:	05 00 00 08 00       	add    $0x80000,%eax
  801f33:	c1 e0 0c             	shl    $0xc,%eax
  801f36:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  801f39:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801f3c:	83 ec 08             	sub    $0x8,%esp
  801f3f:	50                   	push   %eax
  801f40:	ff 75 d8             	pushl  -0x28(%ebp)
  801f43:	e8 52 05 00 00       	call   80249a <sys_get_shared_object>
  801f48:	83 c4 10             	add    $0x10,%esp
  801f4b:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  801f4e:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  801f52:	0f 89 3f 01 00 00    	jns    802097 <sget+0x320>
		uint32 n = areaSize[bgin];
  801f58:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f5b:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f62:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  801f65:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f68:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801f6f:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801f73:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801f78:	05 00 00 00 80       	add    $0x80000000,%eax
  801f7d:	c1 e8 0c             	shr    $0xc,%eax
  801f80:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  801f83:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f86:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f89:	01 d0                	add    %edx,%eax
  801f8b:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  801f8e:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f91:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801f94:	73 45                	jae    801fdb <sget+0x264>
  801f96:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f99:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801fa0:	83 f8 02             	cmp    $0x2,%eax
  801fa3:	75 36                	jne    801fdb <sget+0x264>
		n += areaSize[next];
  801fa5:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801fa8:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801faf:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  801fb2:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801fb5:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801fbc:	00 00 00 00 
			areaState[next] = AREA_NONE;
  801fc0:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801fc3:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801fca:	00 00 00 00 
			areaSize[bgin] = n;}
  801fce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fd1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801fd4:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		uint32 pre = NO_AREA;
  801fdb:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  801fe2:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  801fe9:	eb 13                	jmp    801ffe <sget+0x287>
			 pre=scann;
  801feb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fee:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  801ff1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ff4:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ffb:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  801ffe:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802001:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802004:	72 e5                	jb     801feb <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  802006:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  80200a:	74 4b                	je     802057 <sget+0x2e0>
  80200c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80200f:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  802016:	83 f8 02             	cmp    $0x2,%eax
  802019:	75 3c                	jne    802057 <sget+0x2e0>
			n += areaSize[pre];
  80201b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80201e:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802025:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  802028:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80202b:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802032:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  802036:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802039:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802040:	00 00 00 00 
			areaSize[pre]=n;
  802044:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802047:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80204a:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			bgin = pre;}
  802051:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802054:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  802057:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80205a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80205d:	01 d0                	add    %edx,%eax
  80205f:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802062:	75 2c                	jne    802090 <sget+0x319>
			areaSize[bgin] = 0;
  802064:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802067:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  80206e:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  802072:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802075:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80207c:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  802080:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802083:	05 00 00 08 00       	add    $0x80000,%eax
  802088:	c1 e0 0c             	shl    $0xc,%eax
  80208b:	a3 4c 40 90 00       	mov    %eax,0x90404c
		return NULL;
  802090:	b8 00 00 00 00       	mov    $0x0,%eax
  802095:	eb 03                	jmp    80209a <sget+0x323>
	}
	    return (void*)address;
  802097:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  80209a:	c9                   	leave  
  80209b:	c3                   	ret    

0080209c <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80209c:	55                   	push   %ebp
  80209d:	89 e5                	mov    %esp,%ebp
  80209f:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8020a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  8020a8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8020ab:	85 c0                	test   %eax,%eax
  8020ad:	79 16                	jns    8020c5 <sfree+0x29>
  8020af:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8020b4:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  8020b7:	73 0c                	jae    8020c5 <sfree+0x29>
  8020b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8020bc:	25 ff 0f 00 00       	and    $0xfff,%eax
  8020c1:	85 c0                	test   %eax,%eax
  8020c3:	74 17                	je     8020dc <sfree+0x40>
  8020c5:	83 ec 04             	sub    $0x4,%esp
  8020c8:	68 3e 3b 80 00       	push   $0x803b3e
  8020cd:	68 4e 01 00 00       	push   $0x14e
  8020d2:	68 32 3b 80 00       	push   $0x803b32
  8020d7:	e8 93 0f 00 00       	call   80306f <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  8020dc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8020df:	05 00 00 00 80       	add    $0x80000000,%eax
  8020e4:	c1 e8 0c             	shr    $0xc,%eax
  8020e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  8020ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020ed:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8020f4:	83 f8 01             	cmp    $0x1,%eax
  8020f7:	74 17                	je     802110 <sfree+0x74>
  8020f9:	83 ec 04             	sub    $0x4,%esp
  8020fc:	68 3e 3b 80 00       	push   $0x803b3e
  802101:	68 50 01 00 00       	push   $0x150
  802106:	68 32 3b 80 00       	push   $0x803b32
  80210b:	e8 5f 0f 00 00       	call   80306f <_panic>
	sys_delete_shared_object(0, virtual_address);
  802110:	83 ec 08             	sub    $0x8,%esp
  802113:	ff 75 08             	pushl  0x8(%ebp)
  802116:	6a 00                	push   $0x0
  802118:	e8 9a 03 00 00       	call   8024b7 <sys_delete_shared_object>
  80211d:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  802120:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802123:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80212a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  80212d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802130:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  802137:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  80213b:	a1 4c 40 90 00       	mov    0x90404c,%eax
  802140:	05 00 00 00 80       	add    $0x80000000,%eax
  802145:	c1 e8 0c             	shr    $0xc,%eax
  802148:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  80214b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80214e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802151:	01 d0                	add    %edx,%eax
  802153:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  802156:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802159:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80215c:	73 45                	jae    8021a3 <sfree+0x107>
  80215e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802161:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  802168:	83 f8 02             	cmp    $0x2,%eax
  80216b:	75 36                	jne    8021a3 <sfree+0x107>
			n += areaSize[next];
  80216d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802170:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802177:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  80217a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80217d:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802184:	00 00 00 00 
			areaState[next] = AREA_NONE;
  802188:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80218b:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802192:	00 00 00 00 
			areaSize[start] = n;
  802196:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802199:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80219c:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  8021a3:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  8021aa:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  8021b1:	eb 13                	jmp    8021c6 <sfree+0x12a>
		prev = k;
  8021b3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021b6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  8021b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021bc:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8021c3:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  8021c6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021c9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8021cc:	72 e5                	jb     8021b3 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  8021ce:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  8021d2:	74 4b                	je     80221f <sfree+0x183>
  8021d4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021d7:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8021de:	83 f8 02             	cmp    $0x2,%eax
  8021e1:	75 3c                	jne    80221f <sfree+0x183>
		n += areaSize[prev];
  8021e3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021e6:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8021ed:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  8021f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021f3:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8021fa:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8021fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802201:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802208:	00 00 00 00 
		areaSize[prev] = n;
  80220c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80220f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802212:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		start = prev;
  802219:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80221c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  80221f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802222:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802225:	01 d0                	add    %edx,%eax
  802227:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80222a:	75 2c                	jne    802258 <sfree+0x1bc>
		areaSize[start] = 0;
  80222c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80222f:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802236:	00 00 00 00 
		areaState[start] = AREA_NONE;
  80223a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80223d:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802244:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  802248:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80224b:	05 00 00 08 00       	add    $0x80000,%eax
  802250:	c1 e0 0c             	shl    $0xc,%eax
  802253:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
}
  802258:	90                   	nop
  802259:	c9                   	leave  
  80225a:	c3                   	ret    

0080225b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80225b:	55                   	push   %ebp
  80225c:	89 e5                	mov    %esp,%ebp
  80225e:	57                   	push   %edi
  80225f:	56                   	push   %esi
  802260:	53                   	push   %ebx
  802261:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802264:	8b 45 08             	mov    0x8(%ebp),%eax
  802267:	8b 55 0c             	mov    0xc(%ebp),%edx
  80226a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80226d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802270:	8b 7d 18             	mov    0x18(%ebp),%edi
  802273:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802276:	cd 30                	int    $0x30
  802278:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80227b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80227e:	83 c4 10             	add    $0x10,%esp
  802281:	5b                   	pop    %ebx
  802282:	5e                   	pop    %esi
  802283:	5f                   	pop    %edi
  802284:	5d                   	pop    %ebp
  802285:	c3                   	ret    

00802286 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802286:	55                   	push   %ebp
  802287:	89 e5                	mov    %esp,%ebp
  802289:	83 ec 04             	sub    $0x4,%esp
  80228c:	8b 45 10             	mov    0x10(%ebp),%eax
  80228f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802292:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802295:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802299:	8b 45 08             	mov    0x8(%ebp),%eax
  80229c:	6a 00                	push   $0x0
  80229e:	51                   	push   %ecx
  80229f:	52                   	push   %edx
  8022a0:	ff 75 0c             	pushl  0xc(%ebp)
  8022a3:	50                   	push   %eax
  8022a4:	6a 00                	push   $0x0
  8022a6:	e8 b0 ff ff ff       	call   80225b <syscall>
  8022ab:	83 c4 18             	add    $0x18,%esp
}
  8022ae:	90                   	nop
  8022af:	c9                   	leave  
  8022b0:	c3                   	ret    

008022b1 <sys_cgetc>:

int
sys_cgetc(void)
{
  8022b1:	55                   	push   %ebp
  8022b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8022b4:	6a 00                	push   $0x0
  8022b6:	6a 00                	push   $0x0
  8022b8:	6a 00                	push   $0x0
  8022ba:	6a 00                	push   $0x0
  8022bc:	6a 00                	push   $0x0
  8022be:	6a 02                	push   $0x2
  8022c0:	e8 96 ff ff ff       	call   80225b <syscall>
  8022c5:	83 c4 18             	add    $0x18,%esp
}
  8022c8:	c9                   	leave  
  8022c9:	c3                   	ret    

008022ca <sys_lock_cons>:

void sys_lock_cons(void)
{
  8022ca:	55                   	push   %ebp
  8022cb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8022cd:	6a 00                	push   $0x0
  8022cf:	6a 00                	push   $0x0
  8022d1:	6a 00                	push   $0x0
  8022d3:	6a 00                	push   $0x0
  8022d5:	6a 00                	push   $0x0
  8022d7:	6a 03                	push   $0x3
  8022d9:	e8 7d ff ff ff       	call   80225b <syscall>
  8022de:	83 c4 18             	add    $0x18,%esp
}
  8022e1:	90                   	nop
  8022e2:	c9                   	leave  
  8022e3:	c3                   	ret    

008022e4 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8022e4:	55                   	push   %ebp
  8022e5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8022e7:	6a 00                	push   $0x0
  8022e9:	6a 00                	push   $0x0
  8022eb:	6a 00                	push   $0x0
  8022ed:	6a 00                	push   $0x0
  8022ef:	6a 00                	push   $0x0
  8022f1:	6a 04                	push   $0x4
  8022f3:	e8 63 ff ff ff       	call   80225b <syscall>
  8022f8:	83 c4 18             	add    $0x18,%esp
}
  8022fb:	90                   	nop
  8022fc:	c9                   	leave  
  8022fd:	c3                   	ret    

008022fe <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8022fe:	55                   	push   %ebp
  8022ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802301:	8b 55 0c             	mov    0xc(%ebp),%edx
  802304:	8b 45 08             	mov    0x8(%ebp),%eax
  802307:	6a 00                	push   $0x0
  802309:	6a 00                	push   $0x0
  80230b:	6a 00                	push   $0x0
  80230d:	52                   	push   %edx
  80230e:	50                   	push   %eax
  80230f:	6a 08                	push   $0x8
  802311:	e8 45 ff ff ff       	call   80225b <syscall>
  802316:	83 c4 18             	add    $0x18,%esp
}
  802319:	c9                   	leave  
  80231a:	c3                   	ret    

0080231b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80231b:	55                   	push   %ebp
  80231c:	89 e5                	mov    %esp,%ebp
  80231e:	56                   	push   %esi
  80231f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802320:	8b 75 18             	mov    0x18(%ebp),%esi
  802323:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802326:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802329:	8b 55 0c             	mov    0xc(%ebp),%edx
  80232c:	8b 45 08             	mov    0x8(%ebp),%eax
  80232f:	56                   	push   %esi
  802330:	53                   	push   %ebx
  802331:	51                   	push   %ecx
  802332:	52                   	push   %edx
  802333:	50                   	push   %eax
  802334:	6a 09                	push   $0x9
  802336:	e8 20 ff ff ff       	call   80225b <syscall>
  80233b:	83 c4 18             	add    $0x18,%esp
}
  80233e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802341:	5b                   	pop    %ebx
  802342:	5e                   	pop    %esi
  802343:	5d                   	pop    %ebp
  802344:	c3                   	ret    

00802345 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802345:	55                   	push   %ebp
  802346:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802348:	6a 00                	push   $0x0
  80234a:	6a 00                	push   $0x0
  80234c:	6a 00                	push   $0x0
  80234e:	6a 00                	push   $0x0
  802350:	ff 75 08             	pushl  0x8(%ebp)
  802353:	6a 0a                	push   $0xa
  802355:	e8 01 ff ff ff       	call   80225b <syscall>
  80235a:	83 c4 18             	add    $0x18,%esp
}
  80235d:	c9                   	leave  
  80235e:	c3                   	ret    

0080235f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80235f:	55                   	push   %ebp
  802360:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802362:	6a 00                	push   $0x0
  802364:	6a 00                	push   $0x0
  802366:	6a 00                	push   $0x0
  802368:	ff 75 0c             	pushl  0xc(%ebp)
  80236b:	ff 75 08             	pushl  0x8(%ebp)
  80236e:	6a 0b                	push   $0xb
  802370:	e8 e6 fe ff ff       	call   80225b <syscall>
  802375:	83 c4 18             	add    $0x18,%esp
}
  802378:	c9                   	leave  
  802379:	c3                   	ret    

0080237a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80237a:	55                   	push   %ebp
  80237b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80237d:	6a 00                	push   $0x0
  80237f:	6a 00                	push   $0x0
  802381:	6a 00                	push   $0x0
  802383:	6a 00                	push   $0x0
  802385:	6a 00                	push   $0x0
  802387:	6a 0c                	push   $0xc
  802389:	e8 cd fe ff ff       	call   80225b <syscall>
  80238e:	83 c4 18             	add    $0x18,%esp
}
  802391:	c9                   	leave  
  802392:	c3                   	ret    

00802393 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802393:	55                   	push   %ebp
  802394:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802396:	6a 00                	push   $0x0
  802398:	6a 00                	push   $0x0
  80239a:	6a 00                	push   $0x0
  80239c:	6a 00                	push   $0x0
  80239e:	6a 00                	push   $0x0
  8023a0:	6a 0d                	push   $0xd
  8023a2:	e8 b4 fe ff ff       	call   80225b <syscall>
  8023a7:	83 c4 18             	add    $0x18,%esp
}
  8023aa:	c9                   	leave  
  8023ab:	c3                   	ret    

008023ac <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8023ac:	55                   	push   %ebp
  8023ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8023af:	6a 00                	push   $0x0
  8023b1:	6a 00                	push   $0x0
  8023b3:	6a 00                	push   $0x0
  8023b5:	6a 00                	push   $0x0
  8023b7:	6a 00                	push   $0x0
  8023b9:	6a 0e                	push   $0xe
  8023bb:	e8 9b fe ff ff       	call   80225b <syscall>
  8023c0:	83 c4 18             	add    $0x18,%esp
}
  8023c3:	c9                   	leave  
  8023c4:	c3                   	ret    

008023c5 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8023c5:	55                   	push   %ebp
  8023c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8023c8:	6a 00                	push   $0x0
  8023ca:	6a 00                	push   $0x0
  8023cc:	6a 00                	push   $0x0
  8023ce:	6a 00                	push   $0x0
  8023d0:	6a 00                	push   $0x0
  8023d2:	6a 0f                	push   $0xf
  8023d4:	e8 82 fe ff ff       	call   80225b <syscall>
  8023d9:	83 c4 18             	add    $0x18,%esp
}
  8023dc:	c9                   	leave  
  8023dd:	c3                   	ret    

008023de <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8023de:	55                   	push   %ebp
  8023df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8023e1:	6a 00                	push   $0x0
  8023e3:	6a 00                	push   $0x0
  8023e5:	6a 00                	push   $0x0
  8023e7:	6a 00                	push   $0x0
  8023e9:	ff 75 08             	pushl  0x8(%ebp)
  8023ec:	6a 10                	push   $0x10
  8023ee:	e8 68 fe ff ff       	call   80225b <syscall>
  8023f3:	83 c4 18             	add    $0x18,%esp
}
  8023f6:	c9                   	leave  
  8023f7:	c3                   	ret    

008023f8 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8023f8:	55                   	push   %ebp
  8023f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8023fb:	6a 00                	push   $0x0
  8023fd:	6a 00                	push   $0x0
  8023ff:	6a 00                	push   $0x0
  802401:	6a 00                	push   $0x0
  802403:	6a 00                	push   $0x0
  802405:	6a 11                	push   $0x11
  802407:	e8 4f fe ff ff       	call   80225b <syscall>
  80240c:	83 c4 18             	add    $0x18,%esp
}
  80240f:	90                   	nop
  802410:	c9                   	leave  
  802411:	c3                   	ret    

00802412 <sys_cputc>:

void
sys_cputc(const char c)
{
  802412:	55                   	push   %ebp
  802413:	89 e5                	mov    %esp,%ebp
  802415:	83 ec 04             	sub    $0x4,%esp
  802418:	8b 45 08             	mov    0x8(%ebp),%eax
  80241b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80241e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802422:	6a 00                	push   $0x0
  802424:	6a 00                	push   $0x0
  802426:	6a 00                	push   $0x0
  802428:	6a 00                	push   $0x0
  80242a:	50                   	push   %eax
  80242b:	6a 01                	push   $0x1
  80242d:	e8 29 fe ff ff       	call   80225b <syscall>
  802432:	83 c4 18             	add    $0x18,%esp
}
  802435:	90                   	nop
  802436:	c9                   	leave  
  802437:	c3                   	ret    

00802438 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802438:	55                   	push   %ebp
  802439:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80243b:	6a 00                	push   $0x0
  80243d:	6a 00                	push   $0x0
  80243f:	6a 00                	push   $0x0
  802441:	6a 00                	push   $0x0
  802443:	6a 00                	push   $0x0
  802445:	6a 14                	push   $0x14
  802447:	e8 0f fe ff ff       	call   80225b <syscall>
  80244c:	83 c4 18             	add    $0x18,%esp
}
  80244f:	90                   	nop
  802450:	c9                   	leave  
  802451:	c3                   	ret    

00802452 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802452:	55                   	push   %ebp
  802453:	89 e5                	mov    %esp,%ebp
  802455:	83 ec 04             	sub    $0x4,%esp
  802458:	8b 45 10             	mov    0x10(%ebp),%eax
  80245b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80245e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802461:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802465:	8b 45 08             	mov    0x8(%ebp),%eax
  802468:	6a 00                	push   $0x0
  80246a:	51                   	push   %ecx
  80246b:	52                   	push   %edx
  80246c:	ff 75 0c             	pushl  0xc(%ebp)
  80246f:	50                   	push   %eax
  802470:	6a 15                	push   $0x15
  802472:	e8 e4 fd ff ff       	call   80225b <syscall>
  802477:	83 c4 18             	add    $0x18,%esp
}
  80247a:	c9                   	leave  
  80247b:	c3                   	ret    

0080247c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80247c:	55                   	push   %ebp
  80247d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80247f:	8b 55 10             	mov    0x10(%ebp),%edx
  802482:	8b 45 0c             	mov    0xc(%ebp),%eax
  802485:	6a 00                	push   $0x0
  802487:	6a 00                	push   $0x0
  802489:	52                   	push   %edx
  80248a:	50                   	push   %eax
  80248b:	ff 75 08             	pushl  0x8(%ebp)
  80248e:	6a 16                	push   $0x16
  802490:	e8 c6 fd ff ff       	call   80225b <syscall>
  802495:	83 c4 18             	add    $0x18,%esp
}
  802498:	c9                   	leave  
  802499:	c3                   	ret    

0080249a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80249a:	55                   	push   %ebp
  80249b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80249d:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a3:	6a 00                	push   $0x0
  8024a5:	6a 00                	push   $0x0
  8024a7:	6a 00                	push   $0x0
  8024a9:	52                   	push   %edx
  8024aa:	50                   	push   %eax
  8024ab:	6a 17                	push   $0x17
  8024ad:	e8 a9 fd ff ff       	call   80225b <syscall>
  8024b2:	83 c4 18             	add    $0x18,%esp
}
  8024b5:	c9                   	leave  
  8024b6:	c3                   	ret    

008024b7 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8024b7:	55                   	push   %ebp
  8024b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8024ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c0:	6a 00                	push   $0x0
  8024c2:	6a 00                	push   $0x0
  8024c4:	6a 00                	push   $0x0
  8024c6:	52                   	push   %edx
  8024c7:	50                   	push   %eax
  8024c8:	6a 18                	push   $0x18
  8024ca:	e8 8c fd ff ff       	call   80225b <syscall>
  8024cf:	83 c4 18             	add    $0x18,%esp
}
  8024d2:	c9                   	leave  
  8024d3:	c3                   	ret    

008024d4 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8024d4:	55                   	push   %ebp
  8024d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8024d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8024da:	6a 00                	push   $0x0
  8024dc:	ff 75 14             	pushl  0x14(%ebp)
  8024df:	ff 75 10             	pushl  0x10(%ebp)
  8024e2:	ff 75 0c             	pushl  0xc(%ebp)
  8024e5:	50                   	push   %eax
  8024e6:	6a 19                	push   $0x19
  8024e8:	e8 6e fd ff ff       	call   80225b <syscall>
  8024ed:	83 c4 18             	add    $0x18,%esp
}
  8024f0:	c9                   	leave  
  8024f1:	c3                   	ret    

008024f2 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8024f2:	55                   	push   %ebp
  8024f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8024f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8024f8:	6a 00                	push   $0x0
  8024fa:	6a 00                	push   $0x0
  8024fc:	6a 00                	push   $0x0
  8024fe:	6a 00                	push   $0x0
  802500:	50                   	push   %eax
  802501:	6a 1a                	push   $0x1a
  802503:	e8 53 fd ff ff       	call   80225b <syscall>
  802508:	83 c4 18             	add    $0x18,%esp
}
  80250b:	90                   	nop
  80250c:	c9                   	leave  
  80250d:	c3                   	ret    

0080250e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80250e:	55                   	push   %ebp
  80250f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802511:	8b 45 08             	mov    0x8(%ebp),%eax
  802514:	6a 00                	push   $0x0
  802516:	6a 00                	push   $0x0
  802518:	6a 00                	push   $0x0
  80251a:	6a 00                	push   $0x0
  80251c:	50                   	push   %eax
  80251d:	6a 1b                	push   $0x1b
  80251f:	e8 37 fd ff ff       	call   80225b <syscall>
  802524:	83 c4 18             	add    $0x18,%esp
}
  802527:	c9                   	leave  
  802528:	c3                   	ret    

00802529 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802529:	55                   	push   %ebp
  80252a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80252c:	6a 00                	push   $0x0
  80252e:	6a 00                	push   $0x0
  802530:	6a 00                	push   $0x0
  802532:	6a 00                	push   $0x0
  802534:	6a 00                	push   $0x0
  802536:	6a 05                	push   $0x5
  802538:	e8 1e fd ff ff       	call   80225b <syscall>
  80253d:	83 c4 18             	add    $0x18,%esp
}
  802540:	c9                   	leave  
  802541:	c3                   	ret    

00802542 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802542:	55                   	push   %ebp
  802543:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802545:	6a 00                	push   $0x0
  802547:	6a 00                	push   $0x0
  802549:	6a 00                	push   $0x0
  80254b:	6a 00                	push   $0x0
  80254d:	6a 00                	push   $0x0
  80254f:	6a 06                	push   $0x6
  802551:	e8 05 fd ff ff       	call   80225b <syscall>
  802556:	83 c4 18             	add    $0x18,%esp
}
  802559:	c9                   	leave  
  80255a:	c3                   	ret    

0080255b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80255b:	55                   	push   %ebp
  80255c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80255e:	6a 00                	push   $0x0
  802560:	6a 00                	push   $0x0
  802562:	6a 00                	push   $0x0
  802564:	6a 00                	push   $0x0
  802566:	6a 00                	push   $0x0
  802568:	6a 07                	push   $0x7
  80256a:	e8 ec fc ff ff       	call   80225b <syscall>
  80256f:	83 c4 18             	add    $0x18,%esp
}
  802572:	c9                   	leave  
  802573:	c3                   	ret    

00802574 <sys_exit_env>:


void sys_exit_env(void)
{
  802574:	55                   	push   %ebp
  802575:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802577:	6a 00                	push   $0x0
  802579:	6a 00                	push   $0x0
  80257b:	6a 00                	push   $0x0
  80257d:	6a 00                	push   $0x0
  80257f:	6a 00                	push   $0x0
  802581:	6a 1c                	push   $0x1c
  802583:	e8 d3 fc ff ff       	call   80225b <syscall>
  802588:	83 c4 18             	add    $0x18,%esp
}
  80258b:	90                   	nop
  80258c:	c9                   	leave  
  80258d:	c3                   	ret    

0080258e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80258e:	55                   	push   %ebp
  80258f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802591:	6a 00                	push   $0x0
  802593:	6a 00                	push   $0x0
  802595:	ff 75 10             	pushl  0x10(%ebp)
  802598:	ff 75 0c             	pushl  0xc(%ebp)
  80259b:	ff 75 08             	pushl  0x8(%ebp)
  80259e:	6a 13                	push   $0x13
  8025a0:	e8 b6 fc ff ff       	call   80225b <syscall>
  8025a5:	83 c4 18             	add    $0x18,%esp
	return ;
  8025a8:	90                   	nop
}
  8025a9:	c9                   	leave  
  8025aa:	c3                   	ret    

008025ab <sys_rcr2>:
uint32 sys_rcr2()
{
  8025ab:	55                   	push   %ebp
  8025ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8025ae:	6a 00                	push   $0x0
  8025b0:	6a 00                	push   $0x0
  8025b2:	6a 00                	push   $0x0
  8025b4:	6a 00                	push   $0x0
  8025b6:	6a 00                	push   $0x0
  8025b8:	6a 1e                	push   $0x1e
  8025ba:	e8 9c fc ff ff       	call   80225b <syscall>
  8025bf:	83 c4 18             	add    $0x18,%esp
}
  8025c2:	c9                   	leave  
  8025c3:	c3                   	ret    

008025c4 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8025c4:	55                   	push   %ebp
  8025c5:	89 e5                	mov    %esp,%ebp
  8025c7:	83 ec 04             	sub    $0x4,%esp
  8025ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8025cd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8025d0:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8025d4:	6a 00                	push   $0x0
  8025d6:	6a 00                	push   $0x0
  8025d8:	6a 00                	push   $0x0
  8025da:	6a 00                	push   $0x0
  8025dc:	50                   	push   %eax
  8025dd:	6a 1f                	push   $0x1f
  8025df:	e8 77 fc ff ff       	call   80225b <syscall>
  8025e4:	83 c4 18             	add    $0x18,%esp
	return ;
  8025e7:	90                   	nop
}
  8025e8:	c9                   	leave  
  8025e9:	c3                   	ret    

008025ea <rsttst>:
void rsttst()
{
  8025ea:	55                   	push   %ebp
  8025eb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8025ed:	6a 00                	push   $0x0
  8025ef:	6a 00                	push   $0x0
  8025f1:	6a 00                	push   $0x0
  8025f3:	6a 00                	push   $0x0
  8025f5:	6a 00                	push   $0x0
  8025f7:	6a 21                	push   $0x21
  8025f9:	e8 5d fc ff ff       	call   80225b <syscall>
  8025fe:	83 c4 18             	add    $0x18,%esp
	return ;
  802601:	90                   	nop
}
  802602:	c9                   	leave  
  802603:	c3                   	ret    

00802604 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802604:	55                   	push   %ebp
  802605:	89 e5                	mov    %esp,%ebp
  802607:	83 ec 04             	sub    $0x4,%esp
  80260a:	8b 45 14             	mov    0x14(%ebp),%eax
  80260d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802610:	8b 55 18             	mov    0x18(%ebp),%edx
  802613:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802617:	52                   	push   %edx
  802618:	50                   	push   %eax
  802619:	ff 75 10             	pushl  0x10(%ebp)
  80261c:	ff 75 0c             	pushl  0xc(%ebp)
  80261f:	ff 75 08             	pushl  0x8(%ebp)
  802622:	6a 20                	push   $0x20
  802624:	e8 32 fc ff ff       	call   80225b <syscall>
  802629:	83 c4 18             	add    $0x18,%esp
	return ;
  80262c:	90                   	nop
}
  80262d:	c9                   	leave  
  80262e:	c3                   	ret    

0080262f <chktst>:
void chktst(uint32 n)
{
  80262f:	55                   	push   %ebp
  802630:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802632:	6a 00                	push   $0x0
  802634:	6a 00                	push   $0x0
  802636:	6a 00                	push   $0x0
  802638:	6a 00                	push   $0x0
  80263a:	ff 75 08             	pushl  0x8(%ebp)
  80263d:	6a 22                	push   $0x22
  80263f:	e8 17 fc ff ff       	call   80225b <syscall>
  802644:	83 c4 18             	add    $0x18,%esp
	return ;
  802647:	90                   	nop
}
  802648:	c9                   	leave  
  802649:	c3                   	ret    

0080264a <inctst>:

void inctst()
{
  80264a:	55                   	push   %ebp
  80264b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80264d:	6a 00                	push   $0x0
  80264f:	6a 00                	push   $0x0
  802651:	6a 00                	push   $0x0
  802653:	6a 00                	push   $0x0
  802655:	6a 00                	push   $0x0
  802657:	6a 23                	push   $0x23
  802659:	e8 fd fb ff ff       	call   80225b <syscall>
  80265e:	83 c4 18             	add    $0x18,%esp
	return ;
  802661:	90                   	nop
}
  802662:	c9                   	leave  
  802663:	c3                   	ret    

00802664 <gettst>:
uint32 gettst()
{
  802664:	55                   	push   %ebp
  802665:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802667:	6a 00                	push   $0x0
  802669:	6a 00                	push   $0x0
  80266b:	6a 00                	push   $0x0
  80266d:	6a 00                	push   $0x0
  80266f:	6a 00                	push   $0x0
  802671:	6a 24                	push   $0x24
  802673:	e8 e3 fb ff ff       	call   80225b <syscall>
  802678:	83 c4 18             	add    $0x18,%esp
}
  80267b:	c9                   	leave  
  80267c:	c3                   	ret    

0080267d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80267d:	55                   	push   %ebp
  80267e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802680:	6a 00                	push   $0x0
  802682:	6a 00                	push   $0x0
  802684:	6a 00                	push   $0x0
  802686:	6a 00                	push   $0x0
  802688:	6a 00                	push   $0x0
  80268a:	6a 25                	push   $0x25
  80268c:	e8 ca fb ff ff       	call   80225b <syscall>
  802691:	83 c4 18             	add    $0x18,%esp
  802694:	a3 48 40 90 00       	mov    %eax,0x904048
	return uheapPlaceStrategy ;
  802699:	a1 48 40 90 00       	mov    0x904048,%eax
}
  80269e:	c9                   	leave  
  80269f:	c3                   	ret    

008026a0 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8026a0:	55                   	push   %ebp
  8026a1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8026a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a6:	a3 48 40 90 00       	mov    %eax,0x904048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8026ab:	6a 00                	push   $0x0
  8026ad:	6a 00                	push   $0x0
  8026af:	6a 00                	push   $0x0
  8026b1:	6a 00                	push   $0x0
  8026b3:	ff 75 08             	pushl  0x8(%ebp)
  8026b6:	6a 26                	push   $0x26
  8026b8:	e8 9e fb ff ff       	call   80225b <syscall>
  8026bd:	83 c4 18             	add    $0x18,%esp
	return ;
  8026c0:	90                   	nop
}
  8026c1:	c9                   	leave  
  8026c2:	c3                   	ret    

008026c3 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8026c3:	55                   	push   %ebp
  8026c4:	89 e5                	mov    %esp,%ebp
  8026c6:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8026c7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8026ca:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8026cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d3:	6a 00                	push   $0x0
  8026d5:	53                   	push   %ebx
  8026d6:	51                   	push   %ecx
  8026d7:	52                   	push   %edx
  8026d8:	50                   	push   %eax
  8026d9:	6a 27                	push   $0x27
  8026db:	e8 7b fb ff ff       	call   80225b <syscall>
  8026e0:	83 c4 18             	add    $0x18,%esp
}
  8026e3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8026e6:	c9                   	leave  
  8026e7:	c3                   	ret    

008026e8 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8026e8:	55                   	push   %ebp
  8026e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8026eb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f1:	6a 00                	push   $0x0
  8026f3:	6a 00                	push   $0x0
  8026f5:	6a 00                	push   $0x0
  8026f7:	52                   	push   %edx
  8026f8:	50                   	push   %eax
  8026f9:	6a 28                	push   $0x28
  8026fb:	e8 5b fb ff ff       	call   80225b <syscall>
  802700:	83 c4 18             	add    $0x18,%esp
}
  802703:	c9                   	leave  
  802704:	c3                   	ret    

00802705 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802705:	55                   	push   %ebp
  802706:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802708:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80270b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80270e:	8b 45 08             	mov    0x8(%ebp),%eax
  802711:	6a 00                	push   $0x0
  802713:	51                   	push   %ecx
  802714:	ff 75 10             	pushl  0x10(%ebp)
  802717:	52                   	push   %edx
  802718:	50                   	push   %eax
  802719:	6a 29                	push   $0x29
  80271b:	e8 3b fb ff ff       	call   80225b <syscall>
  802720:	83 c4 18             	add    $0x18,%esp
}
  802723:	c9                   	leave  
  802724:	c3                   	ret    

00802725 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802725:	55                   	push   %ebp
  802726:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802728:	6a 00                	push   $0x0
  80272a:	6a 00                	push   $0x0
  80272c:	ff 75 10             	pushl  0x10(%ebp)
  80272f:	ff 75 0c             	pushl  0xc(%ebp)
  802732:	ff 75 08             	pushl  0x8(%ebp)
  802735:	6a 12                	push   $0x12
  802737:	e8 1f fb ff ff       	call   80225b <syscall>
  80273c:	83 c4 18             	add    $0x18,%esp
	return ;
  80273f:	90                   	nop
}
  802740:	c9                   	leave  
  802741:	c3                   	ret    

00802742 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802742:	55                   	push   %ebp
  802743:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802745:	8b 55 0c             	mov    0xc(%ebp),%edx
  802748:	8b 45 08             	mov    0x8(%ebp),%eax
  80274b:	6a 00                	push   $0x0
  80274d:	6a 00                	push   $0x0
  80274f:	6a 00                	push   $0x0
  802751:	52                   	push   %edx
  802752:	50                   	push   %eax
  802753:	6a 2a                	push   $0x2a
  802755:	e8 01 fb ff ff       	call   80225b <syscall>
  80275a:	83 c4 18             	add    $0x18,%esp
	return;
  80275d:	90                   	nop
}
  80275e:	c9                   	leave  
  80275f:	c3                   	ret    

00802760 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802760:	55                   	push   %ebp
  802761:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802763:	6a 00                	push   $0x0
  802765:	6a 00                	push   $0x0
  802767:	6a 00                	push   $0x0
  802769:	6a 00                	push   $0x0
  80276b:	6a 00                	push   $0x0
  80276d:	6a 2b                	push   $0x2b
  80276f:	e8 e7 fa ff ff       	call   80225b <syscall>
  802774:	83 c4 18             	add    $0x18,%esp
}
  802777:	c9                   	leave  
  802778:	c3                   	ret    

00802779 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802779:	55                   	push   %ebp
  80277a:	89 e5                	mov    %esp,%ebp
  80277c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80277f:	83 ec 04             	sub    $0x4,%esp
  802782:	68 56 3b 80 00       	push   $0x803b56
  802787:	68 0a 01 00 00       	push   $0x10a
  80278c:	68 66 3b 80 00       	push   $0x803b66
  802791:	e8 d9 08 00 00       	call   80306f <_panic>

00802796 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802796:	55                   	push   %ebp
  802797:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802799:	6a 00                	push   $0x0
  80279b:	6a 00                	push   $0x0
  80279d:	6a 00                	push   $0x0
  80279f:	ff 75 0c             	pushl  0xc(%ebp)
  8027a2:	ff 75 08             	pushl  0x8(%ebp)
  8027a5:	6a 33                	push   $0x33
  8027a7:	e8 af fa ff ff       	call   80225b <syscall>
  8027ac:	83 c4 18             	add    $0x18,%esp
	return;
  8027af:	90                   	nop
}
  8027b0:	c9                   	leave  
  8027b1:	c3                   	ret    

008027b2 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8027b2:	55                   	push   %ebp
  8027b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8027b5:	6a 00                	push   $0x0
  8027b7:	6a 00                	push   $0x0
  8027b9:	6a 00                	push   $0x0
  8027bb:	ff 75 0c             	pushl  0xc(%ebp)
  8027be:	ff 75 08             	pushl  0x8(%ebp)
  8027c1:	6a 34                	push   $0x34
  8027c3:	e8 93 fa ff ff       	call   80225b <syscall>
  8027c8:	83 c4 18             	add    $0x18,%esp
	return ;
  8027cb:	90                   	nop
}
  8027cc:	c9                   	leave  
  8027cd:	c3                   	ret    

008027ce <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8027ce:	55                   	push   %ebp
  8027cf:	89 e5                	mov    %esp,%ebp
  8027d1:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8027d4:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8027db:	eb 36                	jmp    802813 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8027dd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027e0:	c1 e0 04             	shl    $0x4,%eax
  8027e3:	05 60 40 90 00       	add    $0x904060,%eax
  8027e8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8027ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027f1:	c1 e0 04             	shl    $0x4,%eax
  8027f4:	05 64 40 90 00       	add    $0x904064,%eax
  8027f9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8027ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802802:	c1 e0 04             	shl    $0x4,%eax
  802805:	05 6c 40 90 00       	add    $0x90406c,%eax
  80280a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802810:	ff 45 fc             	incl   -0x4(%ebp)
  802813:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802817:	7e c4                	jle    8027dd <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802819:	90                   	nop
  80281a:	c9                   	leave  
  80281b:	c3                   	ret    

0080281c <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80281c:	55                   	push   %ebp
  80281d:	89 e5                	mov    %esp,%ebp
  80281f:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802822:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802829:	eb 24                	jmp    80284f <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80282b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80282e:	c1 e0 04             	shl    $0x4,%eax
  802831:	05 6c 40 90 00       	add    $0x90406c,%eax
  802836:	8b 00                	mov    (%eax),%eax
  802838:	83 ec 04             	sub    $0x4,%esp
  80283b:	50                   	push   %eax
  80283c:	ff 75 f4             	pushl  -0xc(%ebp)
  80283f:	68 74 3b 80 00       	push   $0x803b74
  802844:	e8 c8 dc ff ff       	call   800511 <cprintf>
  802849:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80284c:	ff 45 f4             	incl   -0xc(%ebp)
  80284f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802853:	7e d6                	jle    80282b <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802855:	90                   	nop
  802856:	c9                   	leave  
  802857:	c3                   	ret    

00802858 <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  802858:	55                   	push   %ebp
  802859:	89 e5                	mov    %esp,%ebp
  80285b:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  80285e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802862:	75 07                	jne    80286b <get_block_size+0x13>
  802864:	b8 00 00 00 00       	mov    $0x0,%eax
  802869:	eb 1c                	jmp    802887 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  80286b:	8b 45 08             	mov    0x8(%ebp),%eax
  80286e:	83 e8 0a             	sub    $0xa,%eax
  802871:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802874:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802877:	8a 00                	mov    (%eax),%al
  802879:	0f b6 c0             	movzbl %al,%eax
  80287c:	ba 01 00 00 00       	mov    $0x1,%edx
  802881:	88 c1                	mov    %al,%cl
  802883:	d3 e2                	shl    %cl,%edx
  802885:	89 d0                	mov    %edx,%eax
}
  802887:	c9                   	leave  
  802888:	c3                   	ret    

00802889 <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  802889:	55                   	push   %ebp
  80288a:	89 e5                	mov    %esp,%ebp
  80288c:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  80288f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802893:	74 09                	je     80289e <alloc_block+0x15>
  802895:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  80289c:	76 0a                	jbe    8028a8 <alloc_block+0x1f>
  80289e:	b8 00 00 00 00       	mov    $0x0,%eax
  8028a3:	e9 45 03 00 00       	jmp    802bed <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  8028a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ab:	83 c0 0a             	add    $0xa,%eax
  8028ae:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  8028b1:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  8028b5:	eb 1b                	jmp    8028d2 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  8028b7:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  8028bb:	ba 01 00 00 00       	mov    $0x1,%edx
  8028c0:	88 c1                	mov    %al,%cl
  8028c2:	d3 e2                	shl    %cl,%edx
  8028c4:	89 d0                	mov    %edx,%eax
  8028c6:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8028c9:	73 0f                	jae    8028da <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  8028cb:	8a 45 f7             	mov    -0x9(%ebp),%al
  8028ce:	40                   	inc    %eax
  8028cf:	88 45 f7             	mov    %al,-0x9(%ebp)
  8028d2:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8028d6:	76 df                	jbe    8028b7 <alloc_block+0x2e>
  8028d8:	eb 01                	jmp    8028db <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  8028da:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  8028db:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8028df:	76 0a                	jbe    8028eb <alloc_block+0x62>
  8028e1:	b8 00 00 00 00       	mov    $0x0,%eax
  8028e6:	e9 02 03 00 00       	jmp    802bed <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8028eb:	8a 45 f7             	mov    -0x9(%ebp),%al
  8028ee:	88 45 f6             	mov    %al,-0xa(%ebp)
  8028f1:	eb 19                	jmp    80290c <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8028f3:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8028f7:	c1 e0 04             	shl    $0x4,%eax
  8028fa:	05 60 40 90 00       	add    $0x904060,%eax
  8028ff:	8b 00                	mov    (%eax),%eax
  802901:	85 c0                	test   %eax,%eax
  802903:	75 0f                	jne    802914 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  802905:	8a 45 f6             	mov    -0xa(%ebp),%al
  802908:	40                   	inc    %eax
  802909:	88 45 f6             	mov    %al,-0xa(%ebp)
  80290c:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802910:	76 e1                	jbe    8028f3 <alloc_block+0x6a>
  802912:	eb 01                	jmp    802915 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  802914:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  802915:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  802919:	0f 86 0b 01 00 00    	jbe    802a2a <alloc_block+0x1a1>
		void *page =create_buddy_space();
  80291f:	e8 19 ed ff ff       	call   80163d <create_buddy_space>
  802924:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  802927:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80292b:	75 0a                	jne    802937 <alloc_block+0xae>
  80292d:	b8 00 00 00 00       	mov    $0x0,%eax
  802932:	e9 b6 02 00 00       	jmp    802bed <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  802937:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80293a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  80293d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802940:	05 00 08 00 00       	add    $0x800,%eax
  802945:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  802948:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294b:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  80294e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802951:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  802955:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802958:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  80295b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80295e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802962:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802966:	75 14                	jne    80297c <alloc_block+0xf3>
  802968:	83 ec 04             	sub    $0x4,%esp
  80296b:	68 84 3b 80 00       	push   $0x803b84
  802970:	6a 55                	push   $0x55
  802972:	68 a7 3b 80 00       	push   $0x803ba7
  802977:	e8 f3 06 00 00       	call   80306f <_panic>
  80297c:	8b 15 10 41 90 00    	mov    0x904110,%edx
  802982:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802985:	89 50 02             	mov    %edx,0x2(%eax)
  802988:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80298b:	8b 40 02             	mov    0x2(%eax),%eax
  80298e:	85 c0                	test   %eax,%eax
  802990:	74 0d                	je     80299f <alloc_block+0x116>
  802992:	a1 10 41 90 00       	mov    0x904110,%eax
  802997:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80299a:	89 50 06             	mov    %edx,0x6(%eax)
  80299d:	eb 08                	jmp    8029a7 <alloc_block+0x11e>
  80299f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a2:	a3 14 41 90 00       	mov    %eax,0x904114
  8029a7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029aa:	a3 10 41 90 00       	mov    %eax,0x904110
  8029af:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029b2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029b9:	a1 1c 41 90 00       	mov    0x90411c,%eax
  8029be:	40                   	inc    %eax
  8029bf:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  8029c4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8029c8:	75 14                	jne    8029de <alloc_block+0x155>
  8029ca:	83 ec 04             	sub    $0x4,%esp
  8029cd:	68 84 3b 80 00       	push   $0x803b84
  8029d2:	6a 56                	push   $0x56
  8029d4:	68 a7 3b 80 00       	push   $0x803ba7
  8029d9:	e8 91 06 00 00       	call   80306f <_panic>
  8029de:	8b 15 10 41 90 00    	mov    0x904110,%edx
  8029e4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029e7:	89 50 02             	mov    %edx,0x2(%eax)
  8029ea:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029ed:	8b 40 02             	mov    0x2(%eax),%eax
  8029f0:	85 c0                	test   %eax,%eax
  8029f2:	74 0d                	je     802a01 <alloc_block+0x178>
  8029f4:	a1 10 41 90 00       	mov    0x904110,%eax
  8029f9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8029fc:	89 50 06             	mov    %edx,0x6(%eax)
  8029ff:	eb 08                	jmp    802a09 <alloc_block+0x180>
  802a01:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a04:	a3 14 41 90 00       	mov    %eax,0x904114
  802a09:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a0c:	a3 10 41 90 00       	mov    %eax,0x904110
  802a11:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a14:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a1b:	a1 1c 41 90 00       	mov    0x90411c,%eax
  802a20:	40                   	inc    %eax
  802a21:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  802a26:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  802a2a:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a2e:	c1 e0 04             	shl    $0x4,%eax
  802a31:	05 60 40 90 00       	add    $0x904060,%eax
  802a36:	8b 00                	mov    (%eax),%eax
  802a38:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  802a3b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a3f:	75 14                	jne    802a55 <alloc_block+0x1cc>
  802a41:	83 ec 04             	sub    $0x4,%esp
  802a44:	68 bf 3b 80 00       	push   $0x803bbf
  802a49:	6a 5a                	push   $0x5a
  802a4b:	68 a7 3b 80 00       	push   $0x803ba7
  802a50:	e8 1a 06 00 00       	call   80306f <_panic>
  802a55:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a58:	8b 40 02             	mov    0x2(%eax),%eax
  802a5b:	85 c0                	test   %eax,%eax
  802a5d:	74 11                	je     802a70 <alloc_block+0x1e7>
  802a5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a62:	8b 40 02             	mov    0x2(%eax),%eax
  802a65:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a68:	8b 52 06             	mov    0x6(%edx),%edx
  802a6b:	89 50 06             	mov    %edx,0x6(%eax)
  802a6e:	eb 15                	jmp    802a85 <alloc_block+0x1fc>
  802a70:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802a74:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a77:	8b 40 06             	mov    0x6(%eax),%eax
  802a7a:	c1 e2 04             	shl    $0x4,%edx
  802a7d:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802a83:	89 02                	mov    %eax,(%edx)
  802a85:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a88:	8b 40 06             	mov    0x6(%eax),%eax
  802a8b:	85 c0                	test   %eax,%eax
  802a8d:	74 11                	je     802aa0 <alloc_block+0x217>
  802a8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a92:	8b 40 06             	mov    0x6(%eax),%eax
  802a95:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a98:	8b 52 02             	mov    0x2(%edx),%edx
  802a9b:	89 50 02             	mov    %edx,0x2(%eax)
  802a9e:	eb 15                	jmp    802ab5 <alloc_block+0x22c>
  802aa0:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802aa4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aa7:	8b 40 02             	mov    0x2(%eax),%eax
  802aaa:	c1 e2 04             	shl    $0x4,%edx
  802aad:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802ab3:	89 02                	mov    %eax,(%edx)
  802ab5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ab8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802abf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ac9:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802acd:	89 c2                	mov    %eax,%edx
  802acf:	c1 e2 04             	shl    $0x4,%edx
  802ad2:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802ad8:	8b 12                	mov    (%edx),%edx
  802ada:	4a                   	dec    %edx
  802adb:	c1 e0 04             	shl    $0x4,%eax
  802ade:	05 6c 40 90 00       	add    $0x90406c,%eax
  802ae3:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  802ae5:	e9 e2 00 00 00       	jmp    802bcc <alloc_block+0x343>
		foundLevel--;
  802aea:	8a 45 f6             	mov    -0xa(%ebp),%al
  802aed:	48                   	dec    %eax
  802aee:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  802af1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af4:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  802af7:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802afb:	ba 01 00 00 00       	mov    $0x1,%edx
  802b00:	88 c1                	mov    %al,%cl
  802b02:	d3 e2                	shl    %cl,%edx
  802b04:	89 d0                	mov    %edx,%eax
  802b06:	89 c2                	mov    %eax,%edx
  802b08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b0b:	01 d0                	add    %edx,%eax
  802b0d:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  802b10:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b13:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802b16:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  802b18:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b1b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  802b1f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b22:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802b25:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  802b27:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b2a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  802b2e:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802b32:	75 14                	jne    802b48 <alloc_block+0x2bf>
  802b34:	83 ec 04             	sub    $0x4,%esp
  802b37:	68 84 3b 80 00       	push   $0x803b84
  802b3c:	6a 63                	push   $0x63
  802b3e:	68 a7 3b 80 00       	push   $0x803ba7
  802b43:	e8 27 05 00 00       	call   80306f <_panic>
  802b48:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b4c:	c1 e0 04             	shl    $0x4,%eax
  802b4f:	05 60 40 90 00       	add    $0x904060,%eax
  802b54:	8b 10                	mov    (%eax),%edx
  802b56:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b59:	89 50 02             	mov    %edx,0x2(%eax)
  802b5c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b5f:	8b 40 02             	mov    0x2(%eax),%eax
  802b62:	85 c0                	test   %eax,%eax
  802b64:	74 16                	je     802b7c <alloc_block+0x2f3>
  802b66:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b6a:	c1 e0 04             	shl    $0x4,%eax
  802b6d:	05 60 40 90 00       	add    $0x904060,%eax
  802b72:	8b 00                	mov    (%eax),%eax
  802b74:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802b77:	89 50 06             	mov    %edx,0x6(%eax)
  802b7a:	eb 12                	jmp    802b8e <alloc_block+0x305>
  802b7c:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b80:	c1 e0 04             	shl    $0x4,%eax
  802b83:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802b89:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b8c:	89 02                	mov    %eax,(%edx)
  802b8e:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b92:	c1 e0 04             	shl    $0x4,%eax
  802b95:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802b9b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b9e:	89 02                	mov    %eax,(%edx)
  802ba0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ba3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802baa:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802bae:	89 c2                	mov    %eax,%edx
  802bb0:	c1 e2 04             	shl    $0x4,%edx
  802bb3:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802bb9:	8b 12                	mov    (%edx),%edx
  802bbb:	42                   	inc    %edx
  802bbc:	c1 e0 04             	shl    $0x4,%eax
  802bbf:	05 6c 40 90 00       	add    $0x90406c,%eax
  802bc4:	89 10                	mov    %edx,(%eax)
	    block =left;
  802bc6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802bc9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  802bcc:	8a 45 f6             	mov    -0xa(%ebp),%al
  802bcf:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802bd2:	0f 87 12 ff ff ff    	ja     802aea <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  802bd8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bdb:	8a 55 f7             	mov    -0x9(%ebp),%dl
  802bde:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  802be0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802be3:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  802be7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bea:	83 c0 0a             	add    $0xa,%eax
}
  802bed:	c9                   	leave  
  802bee:	c3                   	ret    

00802bef <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  802bef:	55                   	push   %ebp
  802bf0:	89 e5                	mov    %esp,%ebp
  802bf2:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802bf5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bf9:	0f 84 3c 02 00 00    	je     802e3b <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  802bff:	8b 45 08             	mov    0x8(%ebp),%eax
  802c02:	83 e8 0a             	sub    $0xa,%eax
  802c05:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  802c08:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c0b:	8a 40 01             	mov    0x1(%eax),%al
  802c0e:	3c 01                	cmp    $0x1,%al
  802c10:	0f 84 28 02 00 00    	je     802e3e <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  802c16:	e9 5b 01 00 00       	jmp    802d76 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  802c1b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c1e:	8a 00                	mov    (%eax),%al
  802c20:	0f b6 c0             	movzbl %al,%eax
  802c23:	ba 01 00 00 00       	mov    $0x1,%edx
  802c28:	88 c1                	mov    %al,%cl
  802c2a:	d3 e2                	shl    %cl,%edx
  802c2c:	89 d0                	mov    %edx,%eax
  802c2e:	89 c2                	mov    %eax,%edx
  802c30:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c33:	31 d0                	xor    %edx,%eax
  802c35:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  802c38:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c3b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  802c3e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c41:	8a 40 01             	mov    0x1(%eax),%al
  802c44:	84 c0                	test   %al,%al
  802c46:	0f 84 37 01 00 00    	je     802d83 <free_block+0x194>
  802c4c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c4f:	8a 10                	mov    (%eax),%dl
  802c51:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c54:	8a 00                	mov    (%eax),%al
  802c56:	38 c2                	cmp    %al,%dl
  802c58:	0f 85 25 01 00 00    	jne    802d83 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  802c5e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802c62:	75 14                	jne    802c78 <free_block+0x89>
  802c64:	83 ec 04             	sub    $0x4,%esp
  802c67:	68 bf 3b 80 00       	push   $0x803bbf
  802c6c:	6a 7a                	push   $0x7a
  802c6e:	68 a7 3b 80 00       	push   $0x803ba7
  802c73:	e8 f7 03 00 00       	call   80306f <_panic>
  802c78:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c7b:	8b 40 02             	mov    0x2(%eax),%eax
  802c7e:	85 c0                	test   %eax,%eax
  802c80:	74 11                	je     802c93 <free_block+0xa4>
  802c82:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c85:	8b 40 02             	mov    0x2(%eax),%eax
  802c88:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c8b:	8b 52 06             	mov    0x6(%edx),%edx
  802c8e:	89 50 06             	mov    %edx,0x6(%eax)
  802c91:	eb 19                	jmp    802cac <free_block+0xbd>
  802c93:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c96:	8a 00                	mov    (%eax),%al
  802c98:	0f b6 d0             	movzbl %al,%edx
  802c9b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c9e:	8b 40 06             	mov    0x6(%eax),%eax
  802ca1:	c1 e2 04             	shl    $0x4,%edx
  802ca4:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802caa:	89 02                	mov    %eax,(%edx)
  802cac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802caf:	8b 40 06             	mov    0x6(%eax),%eax
  802cb2:	85 c0                	test   %eax,%eax
  802cb4:	74 11                	je     802cc7 <free_block+0xd8>
  802cb6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cb9:	8b 40 06             	mov    0x6(%eax),%eax
  802cbc:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802cbf:	8b 52 02             	mov    0x2(%edx),%edx
  802cc2:	89 50 02             	mov    %edx,0x2(%eax)
  802cc5:	eb 19                	jmp    802ce0 <free_block+0xf1>
  802cc7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cca:	8a 00                	mov    (%eax),%al
  802ccc:	0f b6 d0             	movzbl %al,%edx
  802ccf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd2:	8b 40 02             	mov    0x2(%eax),%eax
  802cd5:	c1 e2 04             	shl    $0x4,%edx
  802cd8:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802cde:	89 02                	mov    %eax,(%edx)
  802ce0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ce3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802cea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ced:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802cf4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cf7:	8a 00                	mov    (%eax),%al
  802cf9:	0f b6 c0             	movzbl %al,%eax
  802cfc:	89 c2                	mov    %eax,%edx
  802cfe:	c1 e2 04             	shl    $0x4,%edx
  802d01:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802d07:	8b 12                	mov    (%edx),%edx
  802d09:	4a                   	dec    %edx
  802d0a:	c1 e0 04             	shl    $0x4,%eax
  802d0d:	05 6c 40 90 00       	add    $0x90406c,%eax
  802d12:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  802d14:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d17:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d1a:	39 c2                	cmp    %eax,%edx
  802d1c:	73 15                	jae    802d33 <free_block+0x144>
			block->level =0;
  802d1e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d21:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802d24:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d27:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  802d2b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d2e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802d31:	eb 0d                	jmp    802d40 <free_block+0x151>
		} else {
			buddy->level =0;
  802d33:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d36:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  802d39:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d3c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  802d40:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d43:	8a 00                	mov    (%eax),%al
  802d45:	3c 0b                	cmp    $0xb,%al
  802d47:	75 20                	jne    802d69 <free_block+0x17a>
			block->level =0;
  802d49:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d4c:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802d4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d52:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  802d56:	83 ec 0c             	sub    $0xc,%esp
  802d59:	ff 75 f4             	pushl  -0xc(%ebp)
  802d5c:	e8 23 e9 ff ff       	call   801684 <delete_buddy_space>
  802d61:	83 c4 10             	add    $0x10,%esp
			return;
  802d64:	e9 d6 00 00 00       	jmp    802e3f <free_block+0x250>
		}
		block->level++;
  802d69:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d6c:	8a 00                	mov    (%eax),%al
  802d6e:	8d 50 01             	lea    0x1(%eax),%edx
  802d71:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d74:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  802d76:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d79:	8a 00                	mov    (%eax),%al
  802d7b:	3c 0b                	cmp    $0xb,%al
  802d7d:	0f 86 98 fe ff ff    	jbe    802c1b <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  802d83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d86:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  802d8a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802d8e:	75 17                	jne    802da7 <free_block+0x1b8>
  802d90:	83 ec 04             	sub    $0x4,%esp
  802d93:	68 e0 3b 80 00       	push   $0x803be0
  802d98:	68 8c 00 00 00       	push   $0x8c
  802d9d:	68 a7 3b 80 00       	push   $0x803ba7
  802da2:	e8 c8 02 00 00       	call   80306f <_panic>
  802da7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802daa:	8a 00                	mov    (%eax),%al
  802dac:	0f b6 c0             	movzbl %al,%eax
  802daf:	c1 e0 04             	shl    $0x4,%eax
  802db2:	05 64 40 90 00       	add    $0x904064,%eax
  802db7:	8b 10                	mov    (%eax),%edx
  802db9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dbc:	89 50 06             	mov    %edx,0x6(%eax)
  802dbf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dc2:	8b 40 06             	mov    0x6(%eax),%eax
  802dc5:	85 c0                	test   %eax,%eax
  802dc7:	74 1a                	je     802de3 <free_block+0x1f4>
  802dc9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dcc:	8a 00                	mov    (%eax),%al
  802dce:	0f b6 c0             	movzbl %al,%eax
  802dd1:	c1 e0 04             	shl    $0x4,%eax
  802dd4:	05 64 40 90 00       	add    $0x904064,%eax
  802dd9:	8b 00                	mov    (%eax),%eax
  802ddb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dde:	89 50 02             	mov    %edx,0x2(%eax)
  802de1:	eb 16                	jmp    802df9 <free_block+0x20a>
  802de3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802de6:	8a 00                	mov    (%eax),%al
  802de8:	0f b6 c0             	movzbl %al,%eax
  802deb:	c1 e0 04             	shl    $0x4,%eax
  802dee:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802df4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802df7:	89 02                	mov    %eax,(%edx)
  802df9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dfc:	8a 00                	mov    (%eax),%al
  802dfe:	0f b6 c0             	movzbl %al,%eax
  802e01:	c1 e0 04             	shl    $0x4,%eax
  802e04:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802e0a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e0d:	89 02                	mov    %eax,(%edx)
  802e0f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e12:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e19:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e1c:	8a 00                	mov    (%eax),%al
  802e1e:	0f b6 c0             	movzbl %al,%eax
  802e21:	89 c2                	mov    %eax,%edx
  802e23:	c1 e2 04             	shl    $0x4,%edx
  802e26:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802e2c:	8b 12                	mov    (%edx),%edx
  802e2e:	42                   	inc    %edx
  802e2f:	c1 e0 04             	shl    $0x4,%eax
  802e32:	05 6c 40 90 00       	add    $0x90406c,%eax
  802e37:	89 10                	mov    %edx,(%eax)
  802e39:	eb 04                	jmp    802e3f <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802e3b:	90                   	nop
  802e3c:	eb 01                	jmp    802e3f <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  802e3e:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  802e3f:	c9                   	leave  
  802e40:	c3                   	ret    

00802e41 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  802e41:	55                   	push   %ebp
  802e42:	89 e5                	mov    %esp,%ebp
  802e44:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  802e47:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e4b:	75 13                	jne    802e60 <realloc_block+0x1f>
  802e4d:	83 ec 0c             	sub    $0xc,%esp
  802e50:	ff 75 0c             	pushl  0xc(%ebp)
  802e53:	e8 31 fa ff ff       	call   802889 <alloc_block>
  802e58:	83 c4 10             	add    $0x10,%esp
  802e5b:	e9 cb 01 00 00       	jmp    80302b <realloc_block+0x1ea>
	if (newSize == 0) {
  802e60:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802e64:	75 18                	jne    802e7e <realloc_block+0x3d>
		free_block(va);
  802e66:	83 ec 0c             	sub    $0xc,%esp
  802e69:	ff 75 08             	pushl  0x8(%ebp)
  802e6c:	e8 7e fd ff ff       	call   802bef <free_block>
  802e71:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802e74:	b8 00 00 00 00       	mov    $0x0,%eax
  802e79:	e9 ad 01 00 00       	jmp    80302b <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  802e7e:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  802e85:	76 0a                	jbe    802e91 <realloc_block+0x50>
  802e87:	b8 00 00 00 00       	mov    $0x0,%eax
  802e8c:	e9 9a 01 00 00       	jmp    80302b <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802e91:	8b 45 08             	mov    0x8(%ebp),%eax
  802e94:	83 e8 0a             	sub    $0xa,%eax
  802e97:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  802e9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e9d:	83 c0 0a             	add    $0xa,%eax
  802ea0:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  802ea3:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  802ea7:	eb 07                	jmp    802eb0 <realloc_block+0x6f>
  802ea9:	8a 45 f7             	mov    -0x9(%ebp),%al
  802eac:	40                   	inc    %eax
  802ead:	88 45 f7             	mov    %al,-0x9(%ebp)
  802eb0:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802eb4:	ba 01 00 00 00       	mov    $0x1,%edx
  802eb9:	88 c1                	mov    %al,%cl
  802ebb:	d3 e2                	shl    %cl,%edx
  802ebd:	89 d0                	mov    %edx,%eax
  802ebf:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802ec2:	72 e5                	jb     802ea9 <realloc_block+0x68>
	if (newLevel <= block->level) {
  802ec4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ec7:	8a 00                	mov    (%eax),%al
  802ec9:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802ecc:	0f 82 02 01 00 00    	jb     802fd4 <realloc_block+0x193>
		while (block->level > newLevel) {
  802ed2:	e9 ea 00 00 00       	jmp    802fc1 <realloc_block+0x180>
			block->level--;
  802ed7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eda:	8a 00                	mov    (%eax),%al
  802edc:	8d 50 ff             	lea    -0x1(%eax),%edx
  802edf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ee2:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  802ee4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ee7:	8a 00                	mov    (%eax),%al
  802ee9:	0f b6 c0             	movzbl %al,%eax
  802eec:	ba 01 00 00 00       	mov    $0x1,%edx
  802ef1:	88 c1                	mov    %al,%cl
  802ef3:	d3 e2                	shl    %cl,%edx
  802ef5:	89 d0                	mov    %edx,%eax
  802ef7:	89 c2                	mov    %eax,%edx
  802ef9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802efc:	01 d0                	add    %edx,%eax
  802efe:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  802f01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f04:	8a 10                	mov    (%eax),%dl
  802f06:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f09:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  802f0b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f0e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  802f12:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802f16:	75 17                	jne    802f2f <realloc_block+0xee>
  802f18:	83 ec 04             	sub    $0x4,%esp
  802f1b:	68 84 3b 80 00       	push   $0x803b84
  802f20:	68 ab 00 00 00       	push   $0xab
  802f25:	68 a7 3b 80 00       	push   $0x803ba7
  802f2a:	e8 40 01 00 00       	call   80306f <_panic>
  802f2f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f32:	8a 00                	mov    (%eax),%al
  802f34:	0f b6 c0             	movzbl %al,%eax
  802f37:	c1 e0 04             	shl    $0x4,%eax
  802f3a:	05 60 40 90 00       	add    $0x904060,%eax
  802f3f:	8b 10                	mov    (%eax),%edx
  802f41:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f44:	89 50 02             	mov    %edx,0x2(%eax)
  802f47:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f4a:	8b 40 02             	mov    0x2(%eax),%eax
  802f4d:	85 c0                	test   %eax,%eax
  802f4f:	74 1a                	je     802f6b <realloc_block+0x12a>
  802f51:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f54:	8a 00                	mov    (%eax),%al
  802f56:	0f b6 c0             	movzbl %al,%eax
  802f59:	c1 e0 04             	shl    $0x4,%eax
  802f5c:	05 60 40 90 00       	add    $0x904060,%eax
  802f61:	8b 00                	mov    (%eax),%eax
  802f63:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802f66:	89 50 06             	mov    %edx,0x6(%eax)
  802f69:	eb 16                	jmp    802f81 <realloc_block+0x140>
  802f6b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f6e:	8a 00                	mov    (%eax),%al
  802f70:	0f b6 c0             	movzbl %al,%eax
  802f73:	c1 e0 04             	shl    $0x4,%eax
  802f76:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802f7c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f7f:	89 02                	mov    %eax,(%edx)
  802f81:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f84:	8a 00                	mov    (%eax),%al
  802f86:	0f b6 c0             	movzbl %al,%eax
  802f89:	c1 e0 04             	shl    $0x4,%eax
  802f8c:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802f92:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f95:	89 02                	mov    %eax,(%edx)
  802f97:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f9a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fa1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fa4:	8a 00                	mov    (%eax),%al
  802fa6:	0f b6 c0             	movzbl %al,%eax
  802fa9:	89 c2                	mov    %eax,%edx
  802fab:	c1 e2 04             	shl    $0x4,%edx
  802fae:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802fb4:	8b 12                	mov    (%edx),%edx
  802fb6:	42                   	inc    %edx
  802fb7:	c1 e0 04             	shl    $0x4,%eax
  802fba:	05 6c 40 90 00       	add    $0x90406c,%eax
  802fbf:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  802fc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc4:	8a 00                	mov    (%eax),%al
  802fc6:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802fc9:	0f 87 08 ff ff ff    	ja     802ed7 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  802fcf:	8b 45 08             	mov    0x8(%ebp),%eax
  802fd2:	eb 57                	jmp    80302b <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  802fd4:	83 ec 0c             	sub    $0xc,%esp
  802fd7:	ff 75 0c             	pushl  0xc(%ebp)
  802fda:	e8 aa f8 ff ff       	call   802889 <alloc_block>
  802fdf:	83 c4 10             	add    $0x10,%esp
  802fe2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  802fe5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802fe9:	75 07                	jne    802ff2 <realloc_block+0x1b1>
  802feb:	b8 00 00 00 00       	mov    $0x0,%eax
  802ff0:	eb 39                	jmp    80302b <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  802ff2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff5:	8a 00                	mov    (%eax),%al
  802ff7:	0f b6 c0             	movzbl %al,%eax
  802ffa:	ba 01 00 00 00       	mov    $0x1,%edx
  802fff:	88 c1                	mov    %al,%cl
  803001:	d3 e2                	shl    %cl,%edx
  803003:	89 d0                	mov    %edx,%eax
  803005:	83 e8 0a             	sub    $0xa,%eax
  803008:	83 ec 04             	sub    $0x4,%esp
  80300b:	50                   	push   %eax
  80300c:	ff 75 08             	pushl  0x8(%ebp)
  80300f:	ff 75 e4             	pushl  -0x1c(%ebp)
  803012:	e8 6c e0 ff ff       	call   801083 <memcpy>
  803017:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  80301a:	83 ec 0c             	sub    $0xc,%esp
  80301d:	ff 75 08             	pushl  0x8(%ebp)
  803020:	e8 ca fb ff ff       	call   802bef <free_block>
  803025:	83 c4 10             	add    $0x10,%esp
	return newVA;
  803028:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  80302b:	c9                   	leave  
  80302c:	c3                   	ret    

0080302d <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  80302d:	55                   	push   %ebp
  80302e:	89 e5                	mov    %esp,%ebp
  803030:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  803033:	8b 45 08             	mov    0x8(%ebp),%eax
  803036:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  803039:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80303d:	83 ec 0c             	sub    $0xc,%esp
  803040:	50                   	push   %eax
  803041:	e8 cc f3 ff ff       	call   802412 <sys_cputc>
  803046:	83 c4 10             	add    $0x10,%esp
}
  803049:	90                   	nop
  80304a:	c9                   	leave  
  80304b:	c3                   	ret    

0080304c <getchar>:


int
getchar(void)
{
  80304c:	55                   	push   %ebp
  80304d:	89 e5                	mov    %esp,%ebp
  80304f:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  803052:	e8 5a f2 ff ff       	call   8022b1 <sys_cgetc>
  803057:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80305a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80305e:	74 f2                	je     803052 <getchar+0x6>
	return c;
  803060:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803063:	c9                   	leave  
  803064:	c3                   	ret    

00803065 <iscons>:

int iscons(int fdnum)
{
  803065:	55                   	push   %ebp
  803066:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  803068:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80306d:	5d                   	pop    %ebp
  80306e:	c3                   	ret    

0080306f <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80306f:	55                   	push   %ebp
  803070:	89 e5                	mov    %esp,%ebp
  803072:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  803075:	8d 45 10             	lea    0x10(%ebp),%eax
  803078:	83 c0 04             	add    $0x4,%eax
  80307b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80307e:	a1 2c 41 90 00       	mov    0x90412c,%eax
  803083:	85 c0                	test   %eax,%eax
  803085:	74 16                	je     80309d <_panic+0x2e>
		cprintf("%s: ", argv0);
  803087:	a1 2c 41 90 00       	mov    0x90412c,%eax
  80308c:	83 ec 08             	sub    $0x8,%esp
  80308f:	50                   	push   %eax
  803090:	68 04 3c 80 00       	push   $0x803c04
  803095:	e8 77 d4 ff ff       	call   800511 <cprintf>
  80309a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80309d:	a1 04 40 80 00       	mov    0x804004,%eax
  8030a2:	83 ec 0c             	sub    $0xc,%esp
  8030a5:	ff 75 0c             	pushl  0xc(%ebp)
  8030a8:	ff 75 08             	pushl  0x8(%ebp)
  8030ab:	50                   	push   %eax
  8030ac:	68 0c 3c 80 00       	push   $0x803c0c
  8030b1:	6a 74                	push   $0x74
  8030b3:	e8 86 d4 ff ff       	call   80053e <cprintf_colored>
  8030b8:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8030bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8030be:	83 ec 08             	sub    $0x8,%esp
  8030c1:	ff 75 f4             	pushl  -0xc(%ebp)
  8030c4:	50                   	push   %eax
  8030c5:	e8 d8 d3 ff ff       	call   8004a2 <vcprintf>
  8030ca:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8030cd:	83 ec 08             	sub    $0x8,%esp
  8030d0:	6a 00                	push   $0x0
  8030d2:	68 34 3c 80 00       	push   $0x803c34
  8030d7:	e8 c6 d3 ff ff       	call   8004a2 <vcprintf>
  8030dc:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8030df:	e8 3f d3 ff ff       	call   800423 <exit>

	// should not return here
	while (1) ;
  8030e4:	eb fe                	jmp    8030e4 <_panic+0x75>

008030e6 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8030e6:	55                   	push   %ebp
  8030e7:	89 e5                	mov    %esp,%ebp
  8030e9:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8030ec:	a1 20 40 80 00       	mov    0x804020,%eax
  8030f1:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8030f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030fa:	39 c2                	cmp    %eax,%edx
  8030fc:	74 14                	je     803112 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8030fe:	83 ec 04             	sub    $0x4,%esp
  803101:	68 38 3c 80 00       	push   $0x803c38
  803106:	6a 26                	push   $0x26
  803108:	68 84 3c 80 00       	push   $0x803c84
  80310d:	e8 5d ff ff ff       	call   80306f <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  803112:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  803119:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  803120:	e9 c5 00 00 00       	jmp    8031ea <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  803125:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803128:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80312f:	8b 45 08             	mov    0x8(%ebp),%eax
  803132:	01 d0                	add    %edx,%eax
  803134:	8b 00                	mov    (%eax),%eax
  803136:	85 c0                	test   %eax,%eax
  803138:	75 08                	jne    803142 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80313a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80313d:	e9 a5 00 00 00       	jmp    8031e7 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  803142:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803149:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803150:	eb 69                	jmp    8031bb <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  803152:	a1 20 40 80 00       	mov    0x804020,%eax
  803157:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80315d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803160:	89 d0                	mov    %edx,%eax
  803162:	01 c0                	add    %eax,%eax
  803164:	01 d0                	add    %edx,%eax
  803166:	c1 e0 03             	shl    $0x3,%eax
  803169:	01 c8                	add    %ecx,%eax
  80316b:	8a 40 04             	mov    0x4(%eax),%al
  80316e:	84 c0                	test   %al,%al
  803170:	75 46                	jne    8031b8 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803172:	a1 20 40 80 00       	mov    0x804020,%eax
  803177:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80317d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803180:	89 d0                	mov    %edx,%eax
  803182:	01 c0                	add    %eax,%eax
  803184:	01 d0                	add    %edx,%eax
  803186:	c1 e0 03             	shl    $0x3,%eax
  803189:	01 c8                	add    %ecx,%eax
  80318b:	8b 00                	mov    (%eax),%eax
  80318d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  803190:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803193:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803198:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80319a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80319d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8031a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8031a7:	01 c8                	add    %ecx,%eax
  8031a9:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8031ab:	39 c2                	cmp    %eax,%edx
  8031ad:	75 09                	jne    8031b8 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8031af:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8031b6:	eb 15                	jmp    8031cd <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8031b8:	ff 45 e8             	incl   -0x18(%ebp)
  8031bb:	a1 20 40 80 00       	mov    0x804020,%eax
  8031c0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8031c6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031c9:	39 c2                	cmp    %eax,%edx
  8031cb:	77 85                	ja     803152 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8031cd:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8031d1:	75 14                	jne    8031e7 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8031d3:	83 ec 04             	sub    $0x4,%esp
  8031d6:	68 90 3c 80 00       	push   $0x803c90
  8031db:	6a 3a                	push   $0x3a
  8031dd:	68 84 3c 80 00       	push   $0x803c84
  8031e2:	e8 88 fe ff ff       	call   80306f <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8031e7:	ff 45 f0             	incl   -0x10(%ebp)
  8031ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031ed:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8031f0:	0f 8c 2f ff ff ff    	jl     803125 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8031f6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8031fd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  803204:	eb 26                	jmp    80322c <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  803206:	a1 20 40 80 00       	mov    0x804020,%eax
  80320b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  803211:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803214:	89 d0                	mov    %edx,%eax
  803216:	01 c0                	add    %eax,%eax
  803218:	01 d0                	add    %edx,%eax
  80321a:	c1 e0 03             	shl    $0x3,%eax
  80321d:	01 c8                	add    %ecx,%eax
  80321f:	8a 40 04             	mov    0x4(%eax),%al
  803222:	3c 01                	cmp    $0x1,%al
  803224:	75 03                	jne    803229 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  803226:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803229:	ff 45 e0             	incl   -0x20(%ebp)
  80322c:	a1 20 40 80 00       	mov    0x804020,%eax
  803231:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  803237:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80323a:	39 c2                	cmp    %eax,%edx
  80323c:	77 c8                	ja     803206 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80323e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803241:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  803244:	74 14                	je     80325a <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  803246:	83 ec 04             	sub    $0x4,%esp
  803249:	68 e4 3c 80 00       	push   $0x803ce4
  80324e:	6a 44                	push   $0x44
  803250:	68 84 3c 80 00       	push   $0x803c84
  803255:	e8 15 fe ff ff       	call   80306f <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80325a:	90                   	nop
  80325b:	c9                   	leave  
  80325c:	c3                   	ret    
  80325d:	66 90                	xchg   %ax,%ax
  80325f:	90                   	nop

00803260 <__udivdi3>:
  803260:	55                   	push   %ebp
  803261:	57                   	push   %edi
  803262:	56                   	push   %esi
  803263:	53                   	push   %ebx
  803264:	83 ec 1c             	sub    $0x1c,%esp
  803267:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80326b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80326f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803273:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803277:	89 ca                	mov    %ecx,%edx
  803279:	89 f8                	mov    %edi,%eax
  80327b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80327f:	85 f6                	test   %esi,%esi
  803281:	75 2d                	jne    8032b0 <__udivdi3+0x50>
  803283:	39 cf                	cmp    %ecx,%edi
  803285:	77 65                	ja     8032ec <__udivdi3+0x8c>
  803287:	89 fd                	mov    %edi,%ebp
  803289:	85 ff                	test   %edi,%edi
  80328b:	75 0b                	jne    803298 <__udivdi3+0x38>
  80328d:	b8 01 00 00 00       	mov    $0x1,%eax
  803292:	31 d2                	xor    %edx,%edx
  803294:	f7 f7                	div    %edi
  803296:	89 c5                	mov    %eax,%ebp
  803298:	31 d2                	xor    %edx,%edx
  80329a:	89 c8                	mov    %ecx,%eax
  80329c:	f7 f5                	div    %ebp
  80329e:	89 c1                	mov    %eax,%ecx
  8032a0:	89 d8                	mov    %ebx,%eax
  8032a2:	f7 f5                	div    %ebp
  8032a4:	89 cf                	mov    %ecx,%edi
  8032a6:	89 fa                	mov    %edi,%edx
  8032a8:	83 c4 1c             	add    $0x1c,%esp
  8032ab:	5b                   	pop    %ebx
  8032ac:	5e                   	pop    %esi
  8032ad:	5f                   	pop    %edi
  8032ae:	5d                   	pop    %ebp
  8032af:	c3                   	ret    
  8032b0:	39 ce                	cmp    %ecx,%esi
  8032b2:	77 28                	ja     8032dc <__udivdi3+0x7c>
  8032b4:	0f bd fe             	bsr    %esi,%edi
  8032b7:	83 f7 1f             	xor    $0x1f,%edi
  8032ba:	75 40                	jne    8032fc <__udivdi3+0x9c>
  8032bc:	39 ce                	cmp    %ecx,%esi
  8032be:	72 0a                	jb     8032ca <__udivdi3+0x6a>
  8032c0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8032c4:	0f 87 9e 00 00 00    	ja     803368 <__udivdi3+0x108>
  8032ca:	b8 01 00 00 00       	mov    $0x1,%eax
  8032cf:	89 fa                	mov    %edi,%edx
  8032d1:	83 c4 1c             	add    $0x1c,%esp
  8032d4:	5b                   	pop    %ebx
  8032d5:	5e                   	pop    %esi
  8032d6:	5f                   	pop    %edi
  8032d7:	5d                   	pop    %ebp
  8032d8:	c3                   	ret    
  8032d9:	8d 76 00             	lea    0x0(%esi),%esi
  8032dc:	31 ff                	xor    %edi,%edi
  8032de:	31 c0                	xor    %eax,%eax
  8032e0:	89 fa                	mov    %edi,%edx
  8032e2:	83 c4 1c             	add    $0x1c,%esp
  8032e5:	5b                   	pop    %ebx
  8032e6:	5e                   	pop    %esi
  8032e7:	5f                   	pop    %edi
  8032e8:	5d                   	pop    %ebp
  8032e9:	c3                   	ret    
  8032ea:	66 90                	xchg   %ax,%ax
  8032ec:	89 d8                	mov    %ebx,%eax
  8032ee:	f7 f7                	div    %edi
  8032f0:	31 ff                	xor    %edi,%edi
  8032f2:	89 fa                	mov    %edi,%edx
  8032f4:	83 c4 1c             	add    $0x1c,%esp
  8032f7:	5b                   	pop    %ebx
  8032f8:	5e                   	pop    %esi
  8032f9:	5f                   	pop    %edi
  8032fa:	5d                   	pop    %ebp
  8032fb:	c3                   	ret    
  8032fc:	bd 20 00 00 00       	mov    $0x20,%ebp
  803301:	89 eb                	mov    %ebp,%ebx
  803303:	29 fb                	sub    %edi,%ebx
  803305:	89 f9                	mov    %edi,%ecx
  803307:	d3 e6                	shl    %cl,%esi
  803309:	89 c5                	mov    %eax,%ebp
  80330b:	88 d9                	mov    %bl,%cl
  80330d:	d3 ed                	shr    %cl,%ebp
  80330f:	89 e9                	mov    %ebp,%ecx
  803311:	09 f1                	or     %esi,%ecx
  803313:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803317:	89 f9                	mov    %edi,%ecx
  803319:	d3 e0                	shl    %cl,%eax
  80331b:	89 c5                	mov    %eax,%ebp
  80331d:	89 d6                	mov    %edx,%esi
  80331f:	88 d9                	mov    %bl,%cl
  803321:	d3 ee                	shr    %cl,%esi
  803323:	89 f9                	mov    %edi,%ecx
  803325:	d3 e2                	shl    %cl,%edx
  803327:	8b 44 24 08          	mov    0x8(%esp),%eax
  80332b:	88 d9                	mov    %bl,%cl
  80332d:	d3 e8                	shr    %cl,%eax
  80332f:	09 c2                	or     %eax,%edx
  803331:	89 d0                	mov    %edx,%eax
  803333:	89 f2                	mov    %esi,%edx
  803335:	f7 74 24 0c          	divl   0xc(%esp)
  803339:	89 d6                	mov    %edx,%esi
  80333b:	89 c3                	mov    %eax,%ebx
  80333d:	f7 e5                	mul    %ebp
  80333f:	39 d6                	cmp    %edx,%esi
  803341:	72 19                	jb     80335c <__udivdi3+0xfc>
  803343:	74 0b                	je     803350 <__udivdi3+0xf0>
  803345:	89 d8                	mov    %ebx,%eax
  803347:	31 ff                	xor    %edi,%edi
  803349:	e9 58 ff ff ff       	jmp    8032a6 <__udivdi3+0x46>
  80334e:	66 90                	xchg   %ax,%ax
  803350:	8b 54 24 08          	mov    0x8(%esp),%edx
  803354:	89 f9                	mov    %edi,%ecx
  803356:	d3 e2                	shl    %cl,%edx
  803358:	39 c2                	cmp    %eax,%edx
  80335a:	73 e9                	jae    803345 <__udivdi3+0xe5>
  80335c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80335f:	31 ff                	xor    %edi,%edi
  803361:	e9 40 ff ff ff       	jmp    8032a6 <__udivdi3+0x46>
  803366:	66 90                	xchg   %ax,%ax
  803368:	31 c0                	xor    %eax,%eax
  80336a:	e9 37 ff ff ff       	jmp    8032a6 <__udivdi3+0x46>
  80336f:	90                   	nop

00803370 <__umoddi3>:
  803370:	55                   	push   %ebp
  803371:	57                   	push   %edi
  803372:	56                   	push   %esi
  803373:	53                   	push   %ebx
  803374:	83 ec 1c             	sub    $0x1c,%esp
  803377:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80337b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80337f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803383:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803387:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80338b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80338f:	89 f3                	mov    %esi,%ebx
  803391:	89 fa                	mov    %edi,%edx
  803393:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803397:	89 34 24             	mov    %esi,(%esp)
  80339a:	85 c0                	test   %eax,%eax
  80339c:	75 1a                	jne    8033b8 <__umoddi3+0x48>
  80339e:	39 f7                	cmp    %esi,%edi
  8033a0:	0f 86 a2 00 00 00    	jbe    803448 <__umoddi3+0xd8>
  8033a6:	89 c8                	mov    %ecx,%eax
  8033a8:	89 f2                	mov    %esi,%edx
  8033aa:	f7 f7                	div    %edi
  8033ac:	89 d0                	mov    %edx,%eax
  8033ae:	31 d2                	xor    %edx,%edx
  8033b0:	83 c4 1c             	add    $0x1c,%esp
  8033b3:	5b                   	pop    %ebx
  8033b4:	5e                   	pop    %esi
  8033b5:	5f                   	pop    %edi
  8033b6:	5d                   	pop    %ebp
  8033b7:	c3                   	ret    
  8033b8:	39 f0                	cmp    %esi,%eax
  8033ba:	0f 87 ac 00 00 00    	ja     80346c <__umoddi3+0xfc>
  8033c0:	0f bd e8             	bsr    %eax,%ebp
  8033c3:	83 f5 1f             	xor    $0x1f,%ebp
  8033c6:	0f 84 ac 00 00 00    	je     803478 <__umoddi3+0x108>
  8033cc:	bf 20 00 00 00       	mov    $0x20,%edi
  8033d1:	29 ef                	sub    %ebp,%edi
  8033d3:	89 fe                	mov    %edi,%esi
  8033d5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8033d9:	89 e9                	mov    %ebp,%ecx
  8033db:	d3 e0                	shl    %cl,%eax
  8033dd:	89 d7                	mov    %edx,%edi
  8033df:	89 f1                	mov    %esi,%ecx
  8033e1:	d3 ef                	shr    %cl,%edi
  8033e3:	09 c7                	or     %eax,%edi
  8033e5:	89 e9                	mov    %ebp,%ecx
  8033e7:	d3 e2                	shl    %cl,%edx
  8033e9:	89 14 24             	mov    %edx,(%esp)
  8033ec:	89 d8                	mov    %ebx,%eax
  8033ee:	d3 e0                	shl    %cl,%eax
  8033f0:	89 c2                	mov    %eax,%edx
  8033f2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033f6:	d3 e0                	shl    %cl,%eax
  8033f8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8033fc:	8b 44 24 08          	mov    0x8(%esp),%eax
  803400:	89 f1                	mov    %esi,%ecx
  803402:	d3 e8                	shr    %cl,%eax
  803404:	09 d0                	or     %edx,%eax
  803406:	d3 eb                	shr    %cl,%ebx
  803408:	89 da                	mov    %ebx,%edx
  80340a:	f7 f7                	div    %edi
  80340c:	89 d3                	mov    %edx,%ebx
  80340e:	f7 24 24             	mull   (%esp)
  803411:	89 c6                	mov    %eax,%esi
  803413:	89 d1                	mov    %edx,%ecx
  803415:	39 d3                	cmp    %edx,%ebx
  803417:	0f 82 87 00 00 00    	jb     8034a4 <__umoddi3+0x134>
  80341d:	0f 84 91 00 00 00    	je     8034b4 <__umoddi3+0x144>
  803423:	8b 54 24 04          	mov    0x4(%esp),%edx
  803427:	29 f2                	sub    %esi,%edx
  803429:	19 cb                	sbb    %ecx,%ebx
  80342b:	89 d8                	mov    %ebx,%eax
  80342d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803431:	d3 e0                	shl    %cl,%eax
  803433:	89 e9                	mov    %ebp,%ecx
  803435:	d3 ea                	shr    %cl,%edx
  803437:	09 d0                	or     %edx,%eax
  803439:	89 e9                	mov    %ebp,%ecx
  80343b:	d3 eb                	shr    %cl,%ebx
  80343d:	89 da                	mov    %ebx,%edx
  80343f:	83 c4 1c             	add    $0x1c,%esp
  803442:	5b                   	pop    %ebx
  803443:	5e                   	pop    %esi
  803444:	5f                   	pop    %edi
  803445:	5d                   	pop    %ebp
  803446:	c3                   	ret    
  803447:	90                   	nop
  803448:	89 fd                	mov    %edi,%ebp
  80344a:	85 ff                	test   %edi,%edi
  80344c:	75 0b                	jne    803459 <__umoddi3+0xe9>
  80344e:	b8 01 00 00 00       	mov    $0x1,%eax
  803453:	31 d2                	xor    %edx,%edx
  803455:	f7 f7                	div    %edi
  803457:	89 c5                	mov    %eax,%ebp
  803459:	89 f0                	mov    %esi,%eax
  80345b:	31 d2                	xor    %edx,%edx
  80345d:	f7 f5                	div    %ebp
  80345f:	89 c8                	mov    %ecx,%eax
  803461:	f7 f5                	div    %ebp
  803463:	89 d0                	mov    %edx,%eax
  803465:	e9 44 ff ff ff       	jmp    8033ae <__umoddi3+0x3e>
  80346a:	66 90                	xchg   %ax,%ax
  80346c:	89 c8                	mov    %ecx,%eax
  80346e:	89 f2                	mov    %esi,%edx
  803470:	83 c4 1c             	add    $0x1c,%esp
  803473:	5b                   	pop    %ebx
  803474:	5e                   	pop    %esi
  803475:	5f                   	pop    %edi
  803476:	5d                   	pop    %ebp
  803477:	c3                   	ret    
  803478:	3b 04 24             	cmp    (%esp),%eax
  80347b:	72 06                	jb     803483 <__umoddi3+0x113>
  80347d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803481:	77 0f                	ja     803492 <__umoddi3+0x122>
  803483:	89 f2                	mov    %esi,%edx
  803485:	29 f9                	sub    %edi,%ecx
  803487:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80348b:	89 14 24             	mov    %edx,(%esp)
  80348e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803492:	8b 44 24 04          	mov    0x4(%esp),%eax
  803496:	8b 14 24             	mov    (%esp),%edx
  803499:	83 c4 1c             	add    $0x1c,%esp
  80349c:	5b                   	pop    %ebx
  80349d:	5e                   	pop    %esi
  80349e:	5f                   	pop    %edi
  80349f:	5d                   	pop    %ebp
  8034a0:	c3                   	ret    
  8034a1:	8d 76 00             	lea    0x0(%esi),%esi
  8034a4:	2b 04 24             	sub    (%esp),%eax
  8034a7:	19 fa                	sbb    %edi,%edx
  8034a9:	89 d1                	mov    %edx,%ecx
  8034ab:	89 c6                	mov    %eax,%esi
  8034ad:	e9 71 ff ff ff       	jmp    803423 <__umoddi3+0xb3>
  8034b2:	66 90                	xchg   %ax,%ax
  8034b4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8034b8:	72 ea                	jb     8034a4 <__umoddi3+0x134>
  8034ba:	89 d9                	mov    %ebx,%ecx
  8034bc:	e9 62 ff ff ff       	jmp    803423 <__umoddi3+0xb3>
