
obj/user/fib_loop:     file format elf32-i386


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
  800031:	e8 41 01 00 00       	call   800177 <libmain>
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
	atomic_readline("Please enter Fibonacci index:", buff1);
  800048:	83 ec 08             	sub    $0x8,%esp
  80004b:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  800051:	50                   	push   %eax
  800052:	68 a0 34 80 00       	push   $0x8034a0
  800057:	e8 4f 0c 00 00       	call   800cab <atomic_readline>
  80005c:	83 c4 10             	add    $0x10,%esp
	index = strtol(buff1, NULL, 10);
  80005f:	83 ec 04             	sub    $0x4,%esp
  800062:	6a 0a                	push   $0xa
  800064:	6a 00                	push   $0x0
  800066:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  80006c:	50                   	push   %eax
  80006d:	e8 51 11 00 00       	call   8011c3 <strtol>
  800072:	83 c4 10             	add    $0x10,%esp
  800075:	89 45 f4             	mov    %eax,-0xc(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  800078:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80007b:	40                   	inc    %eax
  80007c:	c1 e0 03             	shl    $0x3,%eax
  80007f:	83 ec 0c             	sub    $0xc,%esp
  800082:	50                   	push   %eax
  800083:	e8 f1 15 00 00       	call   801679 <malloc>
  800088:	83 c4 10             	add    $0x10,%esp
  80008b:	89 45 f0             	mov    %eax,-0x10(%ebp)

	int64 res = fibonacci(index, memo) ;
  80008e:	83 ec 08             	sub    $0x8,%esp
  800091:	ff 75 f0             	pushl  -0x10(%ebp)
  800094:	ff 75 f4             	pushl  -0xc(%ebp)
  800097:	e8 35 00 00 00       	call   8000d1 <fibonacci>
  80009c:	83 c4 10             	add    $0x10,%esp
  80009f:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8000a2:	89 55 ec             	mov    %edx,-0x14(%ebp)

	free(memo);
  8000a5:	83 ec 0c             	sub    $0xc,%esp
  8000a8:	ff 75 f0             	pushl  -0x10(%ebp)
  8000ab:	e8 85 17 00 00       	call   801835 <free>
  8000b0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000b3:	ff 75 ec             	pushl  -0x14(%ebp)
  8000b6:	ff 75 e8             	pushl  -0x18(%ebp)
  8000b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8000bc:	68 be 34 80 00       	push   $0x8034be
  8000c1:	e8 7f 04 00 00       	call   800545 <atomic_cprintf>
  8000c6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000c9:	e8 3e 25 00 00       	call   80260c <inctst>
	return;
  8000ce:	90                   	nop
}
  8000cf:	c9                   	leave  
  8000d0:	c3                   	ret    

008000d1 <fibonacci>:


int64 fibonacci(int n, int64 *memo)
{
  8000d1:	55                   	push   %ebp
  8000d2:	89 e5                	mov    %esp,%ebp
  8000d4:	56                   	push   %esi
  8000d5:	53                   	push   %ebx
  8000d6:	83 ec 10             	sub    $0x10,%esp
	for (int i = 0; i <= n; ++i)
  8000d9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8000e0:	eb 72                	jmp    800154 <fibonacci+0x83>
	{
		if (i <= 1)
  8000e2:	83 7d f4 01          	cmpl   $0x1,-0xc(%ebp)
  8000e6:	7f 1e                	jg     800106 <fibonacci+0x35>
			memo[i] = 1;
  8000e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000eb:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  8000f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000f5:	01 d0                	add    %edx,%eax
  8000f7:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  8000fd:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
  800104:	eb 4b                	jmp    800151 <fibonacci+0x80>
		else
			memo[i] = memo[i-1] + memo[i-2] ;
  800106:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800109:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800110:	8b 45 0c             	mov    0xc(%ebp),%eax
  800113:	8d 34 02             	lea    (%edx,%eax,1),%esi
  800116:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800119:	05 ff ff ff 1f       	add    $0x1fffffff,%eax
  80011e:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800125:	8b 45 0c             	mov    0xc(%ebp),%eax
  800128:	01 d0                	add    %edx,%eax
  80012a:	8b 08                	mov    (%eax),%ecx
  80012c:	8b 58 04             	mov    0x4(%eax),%ebx
  80012f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800132:	05 fe ff ff 1f       	add    $0x1ffffffe,%eax
  800137:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80013e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800141:	01 d0                	add    %edx,%eax
  800143:	8b 50 04             	mov    0x4(%eax),%edx
  800146:	8b 00                	mov    (%eax),%eax
  800148:	01 c8                	add    %ecx,%eax
  80014a:	11 da                	adc    %ebx,%edx
  80014c:	89 06                	mov    %eax,(%esi)
  80014e:	89 56 04             	mov    %edx,0x4(%esi)
}


int64 fibonacci(int n, int64 *memo)
{
	for (int i = 0; i <= n; ++i)
  800151:	ff 45 f4             	incl   -0xc(%ebp)
  800154:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800157:	3b 45 08             	cmp    0x8(%ebp),%eax
  80015a:	7e 86                	jle    8000e2 <fibonacci+0x11>
		if (i <= 1)
			memo[i] = 1;
		else
			memo[i] = memo[i-1] + memo[i-2] ;
	}
	return memo[n];
  80015c:	8b 45 08             	mov    0x8(%ebp),%eax
  80015f:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800166:	8b 45 0c             	mov    0xc(%ebp),%eax
  800169:	01 d0                	add    %edx,%eax
  80016b:	8b 50 04             	mov    0x4(%eax),%edx
  80016e:	8b 00                	mov    (%eax),%eax
}
  800170:	83 c4 10             	add    $0x10,%esp
  800173:	5b                   	pop    %ebx
  800174:	5e                   	pop    %esi
  800175:	5d                   	pop    %ebp
  800176:	c3                   	ret    

00800177 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800177:	55                   	push   %ebp
  800178:	89 e5                	mov    %esp,%ebp
  80017a:	57                   	push   %edi
  80017b:	56                   	push   %esi
  80017c:	53                   	push   %ebx
  80017d:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800183:	e8 7c 23 00 00       	call   802504 <sys_getenvindex>
  800188:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80018b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80018e:	89 d0                	mov    %edx,%eax
  800190:	c1 e0 03             	shl    $0x3,%eax
  800193:	01 d0                	add    %edx,%eax
  800195:	c1 e0 05             	shl    $0x5,%eax
  800198:	01 d0                	add    %edx,%eax
  80019a:	c1 e0 04             	shl    $0x4,%eax
  80019d:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001a2:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ac:	8a 40 10             	mov    0x10(%eax),%al
  8001af:	84 c0                	test   %al,%al
  8001b1:	74 0d                	je     8001c0 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001b3:	a1 20 40 80 00       	mov    0x804020,%eax
  8001b8:	83 c0 10             	add    $0x10,%eax
  8001bb:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001c0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001c4:	7e 0a                	jle    8001d0 <libmain+0x59>
		binaryname = argv[0];
  8001c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001c9:	8b 00                	mov    (%eax),%eax
  8001cb:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8001d0:	83 ec 08             	sub    $0x8,%esp
  8001d3:	ff 75 0c             	pushl  0xc(%ebp)
  8001d6:	ff 75 08             	pushl  0x8(%ebp)
  8001d9:	e8 5a fe ff ff       	call   800038 <_main>
  8001de:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001e1:	a1 00 40 80 00       	mov    0x804000,%eax
  8001e6:	85 c0                	test   %eax,%eax
  8001e8:	0f 84 d3 01 00 00    	je     8003c1 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001ee:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001f4:	bb 4f 36 80 00       	mov    $0x80364f,%ebx
  8001f9:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001fe:	89 c7                	mov    %eax,%edi
  800200:	89 de                	mov    %ebx,%esi
  800202:	89 d1                	mov    %edx,%ecx
  800204:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800206:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80020c:	b9 56 00 00 00       	mov    $0x56,%ecx
  800211:	b0 00                	mov    $0x0,%al
  800213:	89 d7                	mov    %edx,%edi
  800215:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800217:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80021e:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800221:	83 ec 08             	sub    $0x8,%esp
  800224:	50                   	push   %eax
  800225:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80022b:	50                   	push   %eax
  80022c:	e8 d3 24 00 00       	call   802704 <sys_utilities>
  800231:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800234:	e8 53 20 00 00       	call   80228c <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800239:	83 ec 0c             	sub    $0xc,%esp
  80023c:	68 ec 34 80 00       	push   $0x8034ec
  800241:	e8 8d 02 00 00       	call   8004d3 <cprintf>
  800246:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800249:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80024c:	85 c0                	test   %eax,%eax
  80024e:	74 58                	je     8002a8 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800250:	e8 cd 24 00 00       	call   802722 <sys_get_optimal_num_faults>
  800255:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800258:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80025e:	bb b3 36 80 00       	mov    $0x8036b3,%ebx
  800263:	ba 11 00 00 00       	mov    $0x11,%edx
  800268:	89 c7                	mov    %eax,%edi
  80026a:	89 de                	mov    %ebx,%esi
  80026c:	89 d1                	mov    %edx,%ecx
  80026e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800270:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800273:	b9 53 00 00 00       	mov    $0x53,%ecx
  800278:	b0 00                	mov    $0x0,%al
  80027a:	89 d7                	mov    %edx,%edi
  80027c:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80027e:	83 ec 08             	sub    $0x8,%esp
  800281:	ff 75 dc             	pushl  -0x24(%ebp)
  800284:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80028a:	50                   	push   %eax
  80028b:	e8 74 24 00 00       	call   802704 <sys_utilities>
  800290:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800293:	83 ec 08             	sub    $0x8,%esp
  800296:	ff 75 dc             	pushl  -0x24(%ebp)
  800299:	68 14 35 80 00       	push   $0x803514
  80029e:	e8 30 02 00 00       	call   8004d3 <cprintf>
  8002a3:	83 c4 10             	add    $0x10,%esp
  8002a6:	eb 59                	jmp    800301 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002a8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ad:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8002b3:	a1 20 40 80 00       	mov    0x804020,%eax
  8002b8:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002be:	83 ec 04             	sub    $0x4,%esp
  8002c1:	52                   	push   %edx
  8002c2:	50                   	push   %eax
  8002c3:	68 38 35 80 00       	push   $0x803538
  8002c8:	e8 06 02 00 00       	call   8004d3 <cprintf>
  8002cd:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002d0:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d5:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8002db:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e0:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8002e6:	a1 20 40 80 00       	mov    0x804020,%eax
  8002eb:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002f1:	51                   	push   %ecx
  8002f2:	52                   	push   %edx
  8002f3:	50                   	push   %eax
  8002f4:	68 64 35 80 00       	push   $0x803564
  8002f9:	e8 d5 01 00 00       	call   8004d3 <cprintf>
  8002fe:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800301:	a1 20 40 80 00       	mov    0x804020,%eax
  800306:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80030c:	83 ec 08             	sub    $0x8,%esp
  80030f:	50                   	push   %eax
  800310:	68 c1 35 80 00       	push   $0x8035c1
  800315:	e8 b9 01 00 00       	call   8004d3 <cprintf>
  80031a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80031d:	83 ec 0c             	sub    $0xc,%esp
  800320:	68 da 35 80 00       	push   $0x8035da
  800325:	e8 a9 01 00 00       	call   8004d3 <cprintf>
  80032a:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80032d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800334:	eb 28                	jmp    80035e <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800336:	a1 20 40 80 00       	mov    0x804020,%eax
  80033b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80033e:	81 c2 74 04 00 00    	add    $0x474,%edx
  800344:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800347:	83 ec 04             	sub    $0x4,%esp
  80034a:	50                   	push   %eax
  80034b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80034e:	68 f6 35 80 00       	push   $0x8035f6
  800353:	e8 7b 01 00 00       	call   8004d3 <cprintf>
  800358:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80035b:	ff 45 e4             	incl   -0x1c(%ebp)
  80035e:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800362:	7e d2                	jle    800336 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800364:	83 ec 0c             	sub    $0xc,%esp
  800367:	68 05 36 80 00       	push   $0x803605
  80036c:	e8 62 01 00 00       	call   8004d3 <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800374:	a1 20 40 80 00       	mov    0x804020,%eax
  800379:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80037f:	83 ec 08             	sub    $0x8,%esp
  800382:	50                   	push   %eax
  800383:	68 0c 36 80 00       	push   $0x80360c
  800388:	e8 46 01 00 00       	call   8004d3 <cprintf>
  80038d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800390:	a1 20 40 80 00       	mov    0x804020,%eax
  800395:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80039b:	83 ec 08             	sub    $0x8,%esp
  80039e:	50                   	push   %eax
  80039f:	68 2c 36 80 00       	push   $0x80362c
  8003a4:	e8 2a 01 00 00       	call   8004d3 <cprintf>
  8003a9:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003ac:	83 ec 0c             	sub    $0xc,%esp
  8003af:	68 ec 34 80 00       	push   $0x8034ec
  8003b4:	e8 1a 01 00 00       	call   8004d3 <cprintf>
  8003b9:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003bc:	e8 e5 1e 00 00       	call   8022a6 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003c1:	e8 1f 00 00 00       	call   8003e5 <exit>
}
  8003c6:	90                   	nop
  8003c7:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003ca:	5b                   	pop    %ebx
  8003cb:	5e                   	pop    %esi
  8003cc:	5f                   	pop    %edi
  8003cd:	5d                   	pop    %ebp
  8003ce:	c3                   	ret    

008003cf <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003cf:	55                   	push   %ebp
  8003d0:	89 e5                	mov    %esp,%ebp
  8003d2:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003d5:	83 ec 0c             	sub    $0xc,%esp
  8003d8:	6a 00                	push   $0x0
  8003da:	e8 f1 20 00 00       	call   8024d0 <sys_destroy_env>
  8003df:	83 c4 10             	add    $0x10,%esp
}
  8003e2:	90                   	nop
  8003e3:	c9                   	leave  
  8003e4:	c3                   	ret    

008003e5 <exit>:

void
exit(void)
{
  8003e5:	55                   	push   %ebp
  8003e6:	89 e5                	mov    %esp,%ebp
  8003e8:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003eb:	e8 46 21 00 00       	call   802536 <sys_exit_env>
}
  8003f0:	90                   	nop
  8003f1:	c9                   	leave  
  8003f2:	c3                   	ret    

008003f3 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8003f3:	55                   	push   %ebp
  8003f4:	89 e5                	mov    %esp,%ebp
  8003f6:	53                   	push   %ebx
  8003f7:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8003fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003fd:	8b 00                	mov    (%eax),%eax
  8003ff:	8d 48 01             	lea    0x1(%eax),%ecx
  800402:	8b 55 0c             	mov    0xc(%ebp),%edx
  800405:	89 0a                	mov    %ecx,(%edx)
  800407:	8b 55 08             	mov    0x8(%ebp),%edx
  80040a:	88 d1                	mov    %dl,%cl
  80040c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80040f:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800413:	8b 45 0c             	mov    0xc(%ebp),%eax
  800416:	8b 00                	mov    (%eax),%eax
  800418:	3d ff 00 00 00       	cmp    $0xff,%eax
  80041d:	75 30                	jne    80044f <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80041f:	8b 15 28 41 90 00    	mov    0x904128,%edx
  800425:	a0 40 40 90 00       	mov    0x904040,%al
  80042a:	0f b6 c0             	movzbl %al,%eax
  80042d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800430:	8b 09                	mov    (%ecx),%ecx
  800432:	89 cb                	mov    %ecx,%ebx
  800434:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800437:	83 c1 08             	add    $0x8,%ecx
  80043a:	52                   	push   %edx
  80043b:	50                   	push   %eax
  80043c:	53                   	push   %ebx
  80043d:	51                   	push   %ecx
  80043e:	e8 05 1e 00 00       	call   802248 <sys_cputs>
  800443:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800446:	8b 45 0c             	mov    0xc(%ebp),%eax
  800449:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80044f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800452:	8b 40 04             	mov    0x4(%eax),%eax
  800455:	8d 50 01             	lea    0x1(%eax),%edx
  800458:	8b 45 0c             	mov    0xc(%ebp),%eax
  80045b:	89 50 04             	mov    %edx,0x4(%eax)
}
  80045e:	90                   	nop
  80045f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800462:	c9                   	leave  
  800463:	c3                   	ret    

00800464 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800464:	55                   	push   %ebp
  800465:	89 e5                	mov    %esp,%ebp
  800467:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80046d:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800474:	00 00 00 
	b.cnt = 0;
  800477:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80047e:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800481:	ff 75 0c             	pushl  0xc(%ebp)
  800484:	ff 75 08             	pushl  0x8(%ebp)
  800487:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80048d:	50                   	push   %eax
  80048e:	68 f3 03 80 00       	push   $0x8003f3
  800493:	e8 5a 02 00 00       	call   8006f2 <vprintfmt>
  800498:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80049b:	8b 15 28 41 90 00    	mov    0x904128,%edx
  8004a1:	a0 40 40 90 00       	mov    0x904040,%al
  8004a6:	0f b6 c0             	movzbl %al,%eax
  8004a9:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8004af:	52                   	push   %edx
  8004b0:	50                   	push   %eax
  8004b1:	51                   	push   %ecx
  8004b2:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8004b8:	83 c0 08             	add    $0x8,%eax
  8004bb:	50                   	push   %eax
  8004bc:	e8 87 1d 00 00       	call   802248 <sys_cputs>
  8004c1:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8004c4:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
	return b.cnt;
  8004cb:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8004d1:	c9                   	leave  
  8004d2:	c3                   	ret    

008004d3 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8004d3:	55                   	push   %ebp
  8004d4:	89 e5                	mov    %esp,%ebp
  8004d6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8004d9:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	va_start(ap, fmt);
  8004e0:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8004e9:	83 ec 08             	sub    $0x8,%esp
  8004ec:	ff 75 f4             	pushl  -0xc(%ebp)
  8004ef:	50                   	push   %eax
  8004f0:	e8 6f ff ff ff       	call   800464 <vcprintf>
  8004f5:	83 c4 10             	add    $0x10,%esp
  8004f8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8004fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004fe:	c9                   	leave  
  8004ff:	c3                   	ret    

00800500 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800500:	55                   	push   %ebp
  800501:	89 e5                	mov    %esp,%ebp
  800503:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800506:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80050d:	8b 45 08             	mov    0x8(%ebp),%eax
  800510:	c1 e0 08             	shl    $0x8,%eax
  800513:	a3 28 41 90 00       	mov    %eax,0x904128
	va_start(ap, fmt);
  800518:	8d 45 0c             	lea    0xc(%ebp),%eax
  80051b:	83 c0 04             	add    $0x4,%eax
  80051e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800521:	8b 45 0c             	mov    0xc(%ebp),%eax
  800524:	83 ec 08             	sub    $0x8,%esp
  800527:	ff 75 f4             	pushl  -0xc(%ebp)
  80052a:	50                   	push   %eax
  80052b:	e8 34 ff ff ff       	call   800464 <vcprintf>
  800530:	83 c4 10             	add    $0x10,%esp
  800533:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800536:	c7 05 28 41 90 00 00 	movl   $0x700,0x904128
  80053d:	07 00 00 

	return cnt;
  800540:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800543:	c9                   	leave  
  800544:	c3                   	ret    

00800545 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800545:	55                   	push   %ebp
  800546:	89 e5                	mov    %esp,%ebp
  800548:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80054b:	e8 3c 1d 00 00       	call   80228c <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800550:	8d 45 0c             	lea    0xc(%ebp),%eax
  800553:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800556:	8b 45 08             	mov    0x8(%ebp),%eax
  800559:	83 ec 08             	sub    $0x8,%esp
  80055c:	ff 75 f4             	pushl  -0xc(%ebp)
  80055f:	50                   	push   %eax
  800560:	e8 ff fe ff ff       	call   800464 <vcprintf>
  800565:	83 c4 10             	add    $0x10,%esp
  800568:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80056b:	e8 36 1d 00 00       	call   8022a6 <sys_unlock_cons>
	return cnt;
  800570:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800573:	c9                   	leave  
  800574:	c3                   	ret    

00800575 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800575:	55                   	push   %ebp
  800576:	89 e5                	mov    %esp,%ebp
  800578:	53                   	push   %ebx
  800579:	83 ec 14             	sub    $0x14,%esp
  80057c:	8b 45 10             	mov    0x10(%ebp),%eax
  80057f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800582:	8b 45 14             	mov    0x14(%ebp),%eax
  800585:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800588:	8b 45 18             	mov    0x18(%ebp),%eax
  80058b:	ba 00 00 00 00       	mov    $0x0,%edx
  800590:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800593:	77 55                	ja     8005ea <printnum+0x75>
  800595:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800598:	72 05                	jb     80059f <printnum+0x2a>
  80059a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80059d:	77 4b                	ja     8005ea <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80059f:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8005a2:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8005a5:	8b 45 18             	mov    0x18(%ebp),%eax
  8005a8:	ba 00 00 00 00       	mov    $0x0,%edx
  8005ad:	52                   	push   %edx
  8005ae:	50                   	push   %eax
  8005af:	ff 75 f4             	pushl  -0xc(%ebp)
  8005b2:	ff 75 f0             	pushl  -0x10(%ebp)
  8005b5:	e8 66 2c 00 00       	call   803220 <__udivdi3>
  8005ba:	83 c4 10             	add    $0x10,%esp
  8005bd:	83 ec 04             	sub    $0x4,%esp
  8005c0:	ff 75 20             	pushl  0x20(%ebp)
  8005c3:	53                   	push   %ebx
  8005c4:	ff 75 18             	pushl  0x18(%ebp)
  8005c7:	52                   	push   %edx
  8005c8:	50                   	push   %eax
  8005c9:	ff 75 0c             	pushl  0xc(%ebp)
  8005cc:	ff 75 08             	pushl  0x8(%ebp)
  8005cf:	e8 a1 ff ff ff       	call   800575 <printnum>
  8005d4:	83 c4 20             	add    $0x20,%esp
  8005d7:	eb 1a                	jmp    8005f3 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8005d9:	83 ec 08             	sub    $0x8,%esp
  8005dc:	ff 75 0c             	pushl  0xc(%ebp)
  8005df:	ff 75 20             	pushl  0x20(%ebp)
  8005e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e5:	ff d0                	call   *%eax
  8005e7:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8005ea:	ff 4d 1c             	decl   0x1c(%ebp)
  8005ed:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8005f1:	7f e6                	jg     8005d9 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8005f3:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8005f6:	bb 00 00 00 00       	mov    $0x0,%ebx
  8005fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005fe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800601:	53                   	push   %ebx
  800602:	51                   	push   %ecx
  800603:	52                   	push   %edx
  800604:	50                   	push   %eax
  800605:	e8 26 2d 00 00       	call   803330 <__umoddi3>
  80060a:	83 c4 10             	add    $0x10,%esp
  80060d:	05 34 39 80 00       	add    $0x803934,%eax
  800612:	8a 00                	mov    (%eax),%al
  800614:	0f be c0             	movsbl %al,%eax
  800617:	83 ec 08             	sub    $0x8,%esp
  80061a:	ff 75 0c             	pushl  0xc(%ebp)
  80061d:	50                   	push   %eax
  80061e:	8b 45 08             	mov    0x8(%ebp),%eax
  800621:	ff d0                	call   *%eax
  800623:	83 c4 10             	add    $0x10,%esp
}
  800626:	90                   	nop
  800627:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80062a:	c9                   	leave  
  80062b:	c3                   	ret    

0080062c <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80062c:	55                   	push   %ebp
  80062d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80062f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800633:	7e 1c                	jle    800651 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800635:	8b 45 08             	mov    0x8(%ebp),%eax
  800638:	8b 00                	mov    (%eax),%eax
  80063a:	8d 50 08             	lea    0x8(%eax),%edx
  80063d:	8b 45 08             	mov    0x8(%ebp),%eax
  800640:	89 10                	mov    %edx,(%eax)
  800642:	8b 45 08             	mov    0x8(%ebp),%eax
  800645:	8b 00                	mov    (%eax),%eax
  800647:	83 e8 08             	sub    $0x8,%eax
  80064a:	8b 50 04             	mov    0x4(%eax),%edx
  80064d:	8b 00                	mov    (%eax),%eax
  80064f:	eb 40                	jmp    800691 <getuint+0x65>
	else if (lflag)
  800651:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800655:	74 1e                	je     800675 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800657:	8b 45 08             	mov    0x8(%ebp),%eax
  80065a:	8b 00                	mov    (%eax),%eax
  80065c:	8d 50 04             	lea    0x4(%eax),%edx
  80065f:	8b 45 08             	mov    0x8(%ebp),%eax
  800662:	89 10                	mov    %edx,(%eax)
  800664:	8b 45 08             	mov    0x8(%ebp),%eax
  800667:	8b 00                	mov    (%eax),%eax
  800669:	83 e8 04             	sub    $0x4,%eax
  80066c:	8b 00                	mov    (%eax),%eax
  80066e:	ba 00 00 00 00       	mov    $0x0,%edx
  800673:	eb 1c                	jmp    800691 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800675:	8b 45 08             	mov    0x8(%ebp),%eax
  800678:	8b 00                	mov    (%eax),%eax
  80067a:	8d 50 04             	lea    0x4(%eax),%edx
  80067d:	8b 45 08             	mov    0x8(%ebp),%eax
  800680:	89 10                	mov    %edx,(%eax)
  800682:	8b 45 08             	mov    0x8(%ebp),%eax
  800685:	8b 00                	mov    (%eax),%eax
  800687:	83 e8 04             	sub    $0x4,%eax
  80068a:	8b 00                	mov    (%eax),%eax
  80068c:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800691:	5d                   	pop    %ebp
  800692:	c3                   	ret    

00800693 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800693:	55                   	push   %ebp
  800694:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800696:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80069a:	7e 1c                	jle    8006b8 <getint+0x25>
		return va_arg(*ap, long long);
  80069c:	8b 45 08             	mov    0x8(%ebp),%eax
  80069f:	8b 00                	mov    (%eax),%eax
  8006a1:	8d 50 08             	lea    0x8(%eax),%edx
  8006a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a7:	89 10                	mov    %edx,(%eax)
  8006a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ac:	8b 00                	mov    (%eax),%eax
  8006ae:	83 e8 08             	sub    $0x8,%eax
  8006b1:	8b 50 04             	mov    0x4(%eax),%edx
  8006b4:	8b 00                	mov    (%eax),%eax
  8006b6:	eb 38                	jmp    8006f0 <getint+0x5d>
	else if (lflag)
  8006b8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8006bc:	74 1a                	je     8006d8 <getint+0x45>
		return va_arg(*ap, long);
  8006be:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c1:	8b 00                	mov    (%eax),%eax
  8006c3:	8d 50 04             	lea    0x4(%eax),%edx
  8006c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c9:	89 10                	mov    %edx,(%eax)
  8006cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ce:	8b 00                	mov    (%eax),%eax
  8006d0:	83 e8 04             	sub    $0x4,%eax
  8006d3:	8b 00                	mov    (%eax),%eax
  8006d5:	99                   	cltd   
  8006d6:	eb 18                	jmp    8006f0 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8006d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006db:	8b 00                	mov    (%eax),%eax
  8006dd:	8d 50 04             	lea    0x4(%eax),%edx
  8006e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e3:	89 10                	mov    %edx,(%eax)
  8006e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e8:	8b 00                	mov    (%eax),%eax
  8006ea:	83 e8 04             	sub    $0x4,%eax
  8006ed:	8b 00                	mov    (%eax),%eax
  8006ef:	99                   	cltd   
}
  8006f0:	5d                   	pop    %ebp
  8006f1:	c3                   	ret    

008006f2 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8006f2:	55                   	push   %ebp
  8006f3:	89 e5                	mov    %esp,%ebp
  8006f5:	56                   	push   %esi
  8006f6:	53                   	push   %ebx
  8006f7:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006fa:	eb 17                	jmp    800713 <vprintfmt+0x21>
			if (ch == '\0')
  8006fc:	85 db                	test   %ebx,%ebx
  8006fe:	0f 84 c1 03 00 00    	je     800ac5 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800704:	83 ec 08             	sub    $0x8,%esp
  800707:	ff 75 0c             	pushl  0xc(%ebp)
  80070a:	53                   	push   %ebx
  80070b:	8b 45 08             	mov    0x8(%ebp),%eax
  80070e:	ff d0                	call   *%eax
  800710:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800713:	8b 45 10             	mov    0x10(%ebp),%eax
  800716:	8d 50 01             	lea    0x1(%eax),%edx
  800719:	89 55 10             	mov    %edx,0x10(%ebp)
  80071c:	8a 00                	mov    (%eax),%al
  80071e:	0f b6 d8             	movzbl %al,%ebx
  800721:	83 fb 25             	cmp    $0x25,%ebx
  800724:	75 d6                	jne    8006fc <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800726:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80072a:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800731:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800738:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80073f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800746:	8b 45 10             	mov    0x10(%ebp),%eax
  800749:	8d 50 01             	lea    0x1(%eax),%edx
  80074c:	89 55 10             	mov    %edx,0x10(%ebp)
  80074f:	8a 00                	mov    (%eax),%al
  800751:	0f b6 d8             	movzbl %al,%ebx
  800754:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800757:	83 f8 5b             	cmp    $0x5b,%eax
  80075a:	0f 87 3d 03 00 00    	ja     800a9d <vprintfmt+0x3ab>
  800760:	8b 04 85 58 39 80 00 	mov    0x803958(,%eax,4),%eax
  800767:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800769:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80076d:	eb d7                	jmp    800746 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80076f:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800773:	eb d1                	jmp    800746 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800775:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80077c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80077f:	89 d0                	mov    %edx,%eax
  800781:	c1 e0 02             	shl    $0x2,%eax
  800784:	01 d0                	add    %edx,%eax
  800786:	01 c0                	add    %eax,%eax
  800788:	01 d8                	add    %ebx,%eax
  80078a:	83 e8 30             	sub    $0x30,%eax
  80078d:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800790:	8b 45 10             	mov    0x10(%ebp),%eax
  800793:	8a 00                	mov    (%eax),%al
  800795:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800798:	83 fb 2f             	cmp    $0x2f,%ebx
  80079b:	7e 3e                	jle    8007db <vprintfmt+0xe9>
  80079d:	83 fb 39             	cmp    $0x39,%ebx
  8007a0:	7f 39                	jg     8007db <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8007a2:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8007a5:	eb d5                	jmp    80077c <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8007a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8007aa:	83 c0 04             	add    $0x4,%eax
  8007ad:	89 45 14             	mov    %eax,0x14(%ebp)
  8007b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8007b3:	83 e8 04             	sub    $0x4,%eax
  8007b6:	8b 00                	mov    (%eax),%eax
  8007b8:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8007bb:	eb 1f                	jmp    8007dc <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8007bd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007c1:	79 83                	jns    800746 <vprintfmt+0x54>
				width = 0;
  8007c3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8007ca:	e9 77 ff ff ff       	jmp    800746 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8007cf:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8007d6:	e9 6b ff ff ff       	jmp    800746 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8007db:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8007dc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007e0:	0f 89 60 ff ff ff    	jns    800746 <vprintfmt+0x54>
				width = precision, precision = -1;
  8007e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007e9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8007ec:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8007f3:	e9 4e ff ff ff       	jmp    800746 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8007f8:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8007fb:	e9 46 ff ff ff       	jmp    800746 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800800:	8b 45 14             	mov    0x14(%ebp),%eax
  800803:	83 c0 04             	add    $0x4,%eax
  800806:	89 45 14             	mov    %eax,0x14(%ebp)
  800809:	8b 45 14             	mov    0x14(%ebp),%eax
  80080c:	83 e8 04             	sub    $0x4,%eax
  80080f:	8b 00                	mov    (%eax),%eax
  800811:	83 ec 08             	sub    $0x8,%esp
  800814:	ff 75 0c             	pushl  0xc(%ebp)
  800817:	50                   	push   %eax
  800818:	8b 45 08             	mov    0x8(%ebp),%eax
  80081b:	ff d0                	call   *%eax
  80081d:	83 c4 10             	add    $0x10,%esp
			break;
  800820:	e9 9b 02 00 00       	jmp    800ac0 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800825:	8b 45 14             	mov    0x14(%ebp),%eax
  800828:	83 c0 04             	add    $0x4,%eax
  80082b:	89 45 14             	mov    %eax,0x14(%ebp)
  80082e:	8b 45 14             	mov    0x14(%ebp),%eax
  800831:	83 e8 04             	sub    $0x4,%eax
  800834:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800836:	85 db                	test   %ebx,%ebx
  800838:	79 02                	jns    80083c <vprintfmt+0x14a>
				err = -err;
  80083a:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80083c:	83 fb 64             	cmp    $0x64,%ebx
  80083f:	7f 0b                	jg     80084c <vprintfmt+0x15a>
  800841:	8b 34 9d a0 37 80 00 	mov    0x8037a0(,%ebx,4),%esi
  800848:	85 f6                	test   %esi,%esi
  80084a:	75 19                	jne    800865 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80084c:	53                   	push   %ebx
  80084d:	68 45 39 80 00       	push   $0x803945
  800852:	ff 75 0c             	pushl  0xc(%ebp)
  800855:	ff 75 08             	pushl  0x8(%ebp)
  800858:	e8 70 02 00 00       	call   800acd <printfmt>
  80085d:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800860:	e9 5b 02 00 00       	jmp    800ac0 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800865:	56                   	push   %esi
  800866:	68 4e 39 80 00       	push   $0x80394e
  80086b:	ff 75 0c             	pushl  0xc(%ebp)
  80086e:	ff 75 08             	pushl  0x8(%ebp)
  800871:	e8 57 02 00 00       	call   800acd <printfmt>
  800876:	83 c4 10             	add    $0x10,%esp
			break;
  800879:	e9 42 02 00 00       	jmp    800ac0 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80087e:	8b 45 14             	mov    0x14(%ebp),%eax
  800881:	83 c0 04             	add    $0x4,%eax
  800884:	89 45 14             	mov    %eax,0x14(%ebp)
  800887:	8b 45 14             	mov    0x14(%ebp),%eax
  80088a:	83 e8 04             	sub    $0x4,%eax
  80088d:	8b 30                	mov    (%eax),%esi
  80088f:	85 f6                	test   %esi,%esi
  800891:	75 05                	jne    800898 <vprintfmt+0x1a6>
				p = "(null)";
  800893:	be 51 39 80 00       	mov    $0x803951,%esi
			if (width > 0 && padc != '-')
  800898:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80089c:	7e 6d                	jle    80090b <vprintfmt+0x219>
  80089e:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8008a2:	74 67                	je     80090b <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8008a4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008a7:	83 ec 08             	sub    $0x8,%esp
  8008aa:	50                   	push   %eax
  8008ab:	56                   	push   %esi
  8008ac:	e8 26 05 00 00       	call   800dd7 <strnlen>
  8008b1:	83 c4 10             	add    $0x10,%esp
  8008b4:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8008b7:	eb 16                	jmp    8008cf <vprintfmt+0x1dd>
					putch(padc, putdat);
  8008b9:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8008bd:	83 ec 08             	sub    $0x8,%esp
  8008c0:	ff 75 0c             	pushl  0xc(%ebp)
  8008c3:	50                   	push   %eax
  8008c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c7:	ff d0                	call   *%eax
  8008c9:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8008cc:	ff 4d e4             	decl   -0x1c(%ebp)
  8008cf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008d3:	7f e4                	jg     8008b9 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8008d5:	eb 34                	jmp    80090b <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8008d7:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8008db:	74 1c                	je     8008f9 <vprintfmt+0x207>
  8008dd:	83 fb 1f             	cmp    $0x1f,%ebx
  8008e0:	7e 05                	jle    8008e7 <vprintfmt+0x1f5>
  8008e2:	83 fb 7e             	cmp    $0x7e,%ebx
  8008e5:	7e 12                	jle    8008f9 <vprintfmt+0x207>
					putch('?', putdat);
  8008e7:	83 ec 08             	sub    $0x8,%esp
  8008ea:	ff 75 0c             	pushl  0xc(%ebp)
  8008ed:	6a 3f                	push   $0x3f
  8008ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f2:	ff d0                	call   *%eax
  8008f4:	83 c4 10             	add    $0x10,%esp
  8008f7:	eb 0f                	jmp    800908 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8008f9:	83 ec 08             	sub    $0x8,%esp
  8008fc:	ff 75 0c             	pushl  0xc(%ebp)
  8008ff:	53                   	push   %ebx
  800900:	8b 45 08             	mov    0x8(%ebp),%eax
  800903:	ff d0                	call   *%eax
  800905:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800908:	ff 4d e4             	decl   -0x1c(%ebp)
  80090b:	89 f0                	mov    %esi,%eax
  80090d:	8d 70 01             	lea    0x1(%eax),%esi
  800910:	8a 00                	mov    (%eax),%al
  800912:	0f be d8             	movsbl %al,%ebx
  800915:	85 db                	test   %ebx,%ebx
  800917:	74 24                	je     80093d <vprintfmt+0x24b>
  800919:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80091d:	78 b8                	js     8008d7 <vprintfmt+0x1e5>
  80091f:	ff 4d e0             	decl   -0x20(%ebp)
  800922:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800926:	79 af                	jns    8008d7 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800928:	eb 13                	jmp    80093d <vprintfmt+0x24b>
				putch(' ', putdat);
  80092a:	83 ec 08             	sub    $0x8,%esp
  80092d:	ff 75 0c             	pushl  0xc(%ebp)
  800930:	6a 20                	push   $0x20
  800932:	8b 45 08             	mov    0x8(%ebp),%eax
  800935:	ff d0                	call   *%eax
  800937:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80093a:	ff 4d e4             	decl   -0x1c(%ebp)
  80093d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800941:	7f e7                	jg     80092a <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800943:	e9 78 01 00 00       	jmp    800ac0 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800948:	83 ec 08             	sub    $0x8,%esp
  80094b:	ff 75 e8             	pushl  -0x18(%ebp)
  80094e:	8d 45 14             	lea    0x14(%ebp),%eax
  800951:	50                   	push   %eax
  800952:	e8 3c fd ff ff       	call   800693 <getint>
  800957:	83 c4 10             	add    $0x10,%esp
  80095a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80095d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800960:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800963:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800966:	85 d2                	test   %edx,%edx
  800968:	79 23                	jns    80098d <vprintfmt+0x29b>
				putch('-', putdat);
  80096a:	83 ec 08             	sub    $0x8,%esp
  80096d:	ff 75 0c             	pushl  0xc(%ebp)
  800970:	6a 2d                	push   $0x2d
  800972:	8b 45 08             	mov    0x8(%ebp),%eax
  800975:	ff d0                	call   *%eax
  800977:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80097a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80097d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800980:	f7 d8                	neg    %eax
  800982:	83 d2 00             	adc    $0x0,%edx
  800985:	f7 da                	neg    %edx
  800987:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80098a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80098d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800994:	e9 bc 00 00 00       	jmp    800a55 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800999:	83 ec 08             	sub    $0x8,%esp
  80099c:	ff 75 e8             	pushl  -0x18(%ebp)
  80099f:	8d 45 14             	lea    0x14(%ebp),%eax
  8009a2:	50                   	push   %eax
  8009a3:	e8 84 fc ff ff       	call   80062c <getuint>
  8009a8:	83 c4 10             	add    $0x10,%esp
  8009ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009ae:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8009b1:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8009b8:	e9 98 00 00 00       	jmp    800a55 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8009bd:	83 ec 08             	sub    $0x8,%esp
  8009c0:	ff 75 0c             	pushl  0xc(%ebp)
  8009c3:	6a 58                	push   $0x58
  8009c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c8:	ff d0                	call   *%eax
  8009ca:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8009cd:	83 ec 08             	sub    $0x8,%esp
  8009d0:	ff 75 0c             	pushl  0xc(%ebp)
  8009d3:	6a 58                	push   $0x58
  8009d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d8:	ff d0                	call   *%eax
  8009da:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8009dd:	83 ec 08             	sub    $0x8,%esp
  8009e0:	ff 75 0c             	pushl  0xc(%ebp)
  8009e3:	6a 58                	push   $0x58
  8009e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e8:	ff d0                	call   *%eax
  8009ea:	83 c4 10             	add    $0x10,%esp
			break;
  8009ed:	e9 ce 00 00 00       	jmp    800ac0 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8009f2:	83 ec 08             	sub    $0x8,%esp
  8009f5:	ff 75 0c             	pushl  0xc(%ebp)
  8009f8:	6a 30                	push   $0x30
  8009fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fd:	ff d0                	call   *%eax
  8009ff:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800a02:	83 ec 08             	sub    $0x8,%esp
  800a05:	ff 75 0c             	pushl  0xc(%ebp)
  800a08:	6a 78                	push   $0x78
  800a0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0d:	ff d0                	call   *%eax
  800a0f:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800a12:	8b 45 14             	mov    0x14(%ebp),%eax
  800a15:	83 c0 04             	add    $0x4,%eax
  800a18:	89 45 14             	mov    %eax,0x14(%ebp)
  800a1b:	8b 45 14             	mov    0x14(%ebp),%eax
  800a1e:	83 e8 04             	sub    $0x4,%eax
  800a21:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800a23:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a26:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800a2d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800a34:	eb 1f                	jmp    800a55 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800a36:	83 ec 08             	sub    $0x8,%esp
  800a39:	ff 75 e8             	pushl  -0x18(%ebp)
  800a3c:	8d 45 14             	lea    0x14(%ebp),%eax
  800a3f:	50                   	push   %eax
  800a40:	e8 e7 fb ff ff       	call   80062c <getuint>
  800a45:	83 c4 10             	add    $0x10,%esp
  800a48:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a4b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800a4e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800a55:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800a59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a5c:	83 ec 04             	sub    $0x4,%esp
  800a5f:	52                   	push   %edx
  800a60:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a63:	50                   	push   %eax
  800a64:	ff 75 f4             	pushl  -0xc(%ebp)
  800a67:	ff 75 f0             	pushl  -0x10(%ebp)
  800a6a:	ff 75 0c             	pushl  0xc(%ebp)
  800a6d:	ff 75 08             	pushl  0x8(%ebp)
  800a70:	e8 00 fb ff ff       	call   800575 <printnum>
  800a75:	83 c4 20             	add    $0x20,%esp
			break;
  800a78:	eb 46                	jmp    800ac0 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800a7a:	83 ec 08             	sub    $0x8,%esp
  800a7d:	ff 75 0c             	pushl  0xc(%ebp)
  800a80:	53                   	push   %ebx
  800a81:	8b 45 08             	mov    0x8(%ebp),%eax
  800a84:	ff d0                	call   *%eax
  800a86:	83 c4 10             	add    $0x10,%esp
			break;
  800a89:	eb 35                	jmp    800ac0 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a8b:	c6 05 40 40 90 00 00 	movb   $0x0,0x904040
			break;
  800a92:	eb 2c                	jmp    800ac0 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a94:	c6 05 40 40 90 00 01 	movb   $0x1,0x904040
			break;
  800a9b:	eb 23                	jmp    800ac0 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a9d:	83 ec 08             	sub    $0x8,%esp
  800aa0:	ff 75 0c             	pushl  0xc(%ebp)
  800aa3:	6a 25                	push   $0x25
  800aa5:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa8:	ff d0                	call   *%eax
  800aaa:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800aad:	ff 4d 10             	decl   0x10(%ebp)
  800ab0:	eb 03                	jmp    800ab5 <vprintfmt+0x3c3>
  800ab2:	ff 4d 10             	decl   0x10(%ebp)
  800ab5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ab8:	48                   	dec    %eax
  800ab9:	8a 00                	mov    (%eax),%al
  800abb:	3c 25                	cmp    $0x25,%al
  800abd:	75 f3                	jne    800ab2 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800abf:	90                   	nop
		}
	}
  800ac0:	e9 35 fc ff ff       	jmp    8006fa <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ac5:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ac6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800ac9:	5b                   	pop    %ebx
  800aca:	5e                   	pop    %esi
  800acb:	5d                   	pop    %ebp
  800acc:	c3                   	ret    

00800acd <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800acd:	55                   	push   %ebp
  800ace:	89 e5                	mov    %esp,%ebp
  800ad0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800ad3:	8d 45 10             	lea    0x10(%ebp),%eax
  800ad6:	83 c0 04             	add    $0x4,%eax
  800ad9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800adc:	8b 45 10             	mov    0x10(%ebp),%eax
  800adf:	ff 75 f4             	pushl  -0xc(%ebp)
  800ae2:	50                   	push   %eax
  800ae3:	ff 75 0c             	pushl  0xc(%ebp)
  800ae6:	ff 75 08             	pushl  0x8(%ebp)
  800ae9:	e8 04 fc ff ff       	call   8006f2 <vprintfmt>
  800aee:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800af1:	90                   	nop
  800af2:	c9                   	leave  
  800af3:	c3                   	ret    

00800af4 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800af4:	55                   	push   %ebp
  800af5:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800af7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800afa:	8b 40 08             	mov    0x8(%eax),%eax
  800afd:	8d 50 01             	lea    0x1(%eax),%edx
  800b00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b03:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800b06:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b09:	8b 10                	mov    (%eax),%edx
  800b0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b0e:	8b 40 04             	mov    0x4(%eax),%eax
  800b11:	39 c2                	cmp    %eax,%edx
  800b13:	73 12                	jae    800b27 <sprintputch+0x33>
		*b->buf++ = ch;
  800b15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b18:	8b 00                	mov    (%eax),%eax
  800b1a:	8d 48 01             	lea    0x1(%eax),%ecx
  800b1d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b20:	89 0a                	mov    %ecx,(%edx)
  800b22:	8b 55 08             	mov    0x8(%ebp),%edx
  800b25:	88 10                	mov    %dl,(%eax)
}
  800b27:	90                   	nop
  800b28:	5d                   	pop    %ebp
  800b29:	c3                   	ret    

00800b2a <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800b2a:	55                   	push   %ebp
  800b2b:	89 e5                	mov    %esp,%ebp
  800b2d:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800b30:	8b 45 08             	mov    0x8(%ebp),%eax
  800b33:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800b36:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b39:	8d 50 ff             	lea    -0x1(%eax),%edx
  800b3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3f:	01 d0                	add    %edx,%eax
  800b41:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b44:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800b4b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b4f:	74 06                	je     800b57 <vsnprintf+0x2d>
  800b51:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b55:	7f 07                	jg     800b5e <vsnprintf+0x34>
		return -E_INVAL;
  800b57:	b8 03 00 00 00       	mov    $0x3,%eax
  800b5c:	eb 20                	jmp    800b7e <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b5e:	ff 75 14             	pushl  0x14(%ebp)
  800b61:	ff 75 10             	pushl  0x10(%ebp)
  800b64:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800b67:	50                   	push   %eax
  800b68:	68 f4 0a 80 00       	push   $0x800af4
  800b6d:	e8 80 fb ff ff       	call   8006f2 <vprintfmt>
  800b72:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800b75:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b78:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800b7b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800b7e:	c9                   	leave  
  800b7f:	c3                   	ret    

00800b80 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800b80:	55                   	push   %ebp
  800b81:	89 e5                	mov    %esp,%ebp
  800b83:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800b86:	8d 45 10             	lea    0x10(%ebp),%eax
  800b89:	83 c0 04             	add    $0x4,%eax
  800b8c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b8f:	8b 45 10             	mov    0x10(%ebp),%eax
  800b92:	ff 75 f4             	pushl  -0xc(%ebp)
  800b95:	50                   	push   %eax
  800b96:	ff 75 0c             	pushl  0xc(%ebp)
  800b99:	ff 75 08             	pushl  0x8(%ebp)
  800b9c:	e8 89 ff ff ff       	call   800b2a <vsnprintf>
  800ba1:	83 c4 10             	add    $0x10,%esp
  800ba4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ba7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800baa:	c9                   	leave  
  800bab:	c3                   	ret    

00800bac <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800bac:	55                   	push   %ebp
  800bad:	89 e5                	mov    %esp,%ebp
  800baf:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800bb2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800bb6:	74 13                	je     800bcb <readline+0x1f>
		cprintf("%s", prompt);
  800bb8:	83 ec 08             	sub    $0x8,%esp
  800bbb:	ff 75 08             	pushl  0x8(%ebp)
  800bbe:	68 c8 3a 80 00       	push   $0x803ac8
  800bc3:	e8 0b f9 ff ff       	call   8004d3 <cprintf>
  800bc8:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800bcb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800bd2:	83 ec 0c             	sub    $0xc,%esp
  800bd5:	6a 00                	push   $0x0
  800bd7:	e8 4b 24 00 00       	call   803027 <iscons>
  800bdc:	83 c4 10             	add    $0x10,%esp
  800bdf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800be2:	e8 27 24 00 00       	call   80300e <getchar>
  800be7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800bea:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800bee:	79 22                	jns    800c12 <readline+0x66>
			if (c != -E_EOF)
  800bf0:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800bf4:	0f 84 ad 00 00 00    	je     800ca7 <readline+0xfb>
				cprintf("read error: %e\n", c);
  800bfa:	83 ec 08             	sub    $0x8,%esp
  800bfd:	ff 75 ec             	pushl  -0x14(%ebp)
  800c00:	68 cb 3a 80 00       	push   $0x803acb
  800c05:	e8 c9 f8 ff ff       	call   8004d3 <cprintf>
  800c0a:	83 c4 10             	add    $0x10,%esp
			break;
  800c0d:	e9 95 00 00 00       	jmp    800ca7 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800c12:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c16:	7e 34                	jle    800c4c <readline+0xa0>
  800c18:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c1f:	7f 2b                	jg     800c4c <readline+0xa0>
			if (echoing)
  800c21:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c25:	74 0e                	je     800c35 <readline+0x89>
				cputchar(c);
  800c27:	83 ec 0c             	sub    $0xc,%esp
  800c2a:	ff 75 ec             	pushl  -0x14(%ebp)
  800c2d:	e8 bd 23 00 00       	call   802fef <cputchar>
  800c32:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800c35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c38:	8d 50 01             	lea    0x1(%eax),%edx
  800c3b:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800c3e:	89 c2                	mov    %eax,%edx
  800c40:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c43:	01 d0                	add    %edx,%eax
  800c45:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800c48:	88 10                	mov    %dl,(%eax)
  800c4a:	eb 56                	jmp    800ca2 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800c4c:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800c50:	75 1f                	jne    800c71 <readline+0xc5>
  800c52:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800c56:	7e 19                	jle    800c71 <readline+0xc5>
			if (echoing)
  800c58:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c5c:	74 0e                	je     800c6c <readline+0xc0>
				cputchar(c);
  800c5e:	83 ec 0c             	sub    $0xc,%esp
  800c61:	ff 75 ec             	pushl  -0x14(%ebp)
  800c64:	e8 86 23 00 00       	call   802fef <cputchar>
  800c69:	83 c4 10             	add    $0x10,%esp

			i--;
  800c6c:	ff 4d f4             	decl   -0xc(%ebp)
  800c6f:	eb 31                	jmp    800ca2 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800c71:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800c75:	74 0a                	je     800c81 <readline+0xd5>
  800c77:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800c7b:	0f 85 61 ff ff ff    	jne    800be2 <readline+0x36>
			if (echoing)
  800c81:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c85:	74 0e                	je     800c95 <readline+0xe9>
				cputchar(c);
  800c87:	83 ec 0c             	sub    $0xc,%esp
  800c8a:	ff 75 ec             	pushl  -0x14(%ebp)
  800c8d:	e8 5d 23 00 00       	call   802fef <cputchar>
  800c92:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800c95:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c98:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9b:	01 d0                	add    %edx,%eax
  800c9d:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800ca0:	eb 06                	jmp    800ca8 <readline+0xfc>
		}
	}
  800ca2:	e9 3b ff ff ff       	jmp    800be2 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800ca7:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800ca8:	90                   	nop
  800ca9:	c9                   	leave  
  800caa:	c3                   	ret    

00800cab <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800cab:	55                   	push   %ebp
  800cac:	89 e5                	mov    %esp,%ebp
  800cae:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800cb1:	e8 d6 15 00 00       	call   80228c <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800cb6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cba:	74 13                	je     800ccf <atomic_readline+0x24>
			cprintf("%s", prompt);
  800cbc:	83 ec 08             	sub    $0x8,%esp
  800cbf:	ff 75 08             	pushl  0x8(%ebp)
  800cc2:	68 c8 3a 80 00       	push   $0x803ac8
  800cc7:	e8 07 f8 ff ff       	call   8004d3 <cprintf>
  800ccc:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800ccf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800cd6:	83 ec 0c             	sub    $0xc,%esp
  800cd9:	6a 00                	push   $0x0
  800cdb:	e8 47 23 00 00       	call   803027 <iscons>
  800ce0:	83 c4 10             	add    $0x10,%esp
  800ce3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800ce6:	e8 23 23 00 00       	call   80300e <getchar>
  800ceb:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800cee:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800cf2:	79 22                	jns    800d16 <atomic_readline+0x6b>
				if (c != -E_EOF)
  800cf4:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800cf8:	0f 84 ad 00 00 00    	je     800dab <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800cfe:	83 ec 08             	sub    $0x8,%esp
  800d01:	ff 75 ec             	pushl  -0x14(%ebp)
  800d04:	68 cb 3a 80 00       	push   $0x803acb
  800d09:	e8 c5 f7 ff ff       	call   8004d3 <cprintf>
  800d0e:	83 c4 10             	add    $0x10,%esp
				break;
  800d11:	e9 95 00 00 00       	jmp    800dab <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800d16:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800d1a:	7e 34                	jle    800d50 <atomic_readline+0xa5>
  800d1c:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800d23:	7f 2b                	jg     800d50 <atomic_readline+0xa5>
				if (echoing)
  800d25:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d29:	74 0e                	je     800d39 <atomic_readline+0x8e>
					cputchar(c);
  800d2b:	83 ec 0c             	sub    $0xc,%esp
  800d2e:	ff 75 ec             	pushl  -0x14(%ebp)
  800d31:	e8 b9 22 00 00       	call   802fef <cputchar>
  800d36:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800d39:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800d3c:	8d 50 01             	lea    0x1(%eax),%edx
  800d3f:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800d42:	89 c2                	mov    %eax,%edx
  800d44:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d47:	01 d0                	add    %edx,%eax
  800d49:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800d4c:	88 10                	mov    %dl,(%eax)
  800d4e:	eb 56                	jmp    800da6 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800d50:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800d54:	75 1f                	jne    800d75 <atomic_readline+0xca>
  800d56:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800d5a:	7e 19                	jle    800d75 <atomic_readline+0xca>
				if (echoing)
  800d5c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d60:	74 0e                	je     800d70 <atomic_readline+0xc5>
					cputchar(c);
  800d62:	83 ec 0c             	sub    $0xc,%esp
  800d65:	ff 75 ec             	pushl  -0x14(%ebp)
  800d68:	e8 82 22 00 00       	call   802fef <cputchar>
  800d6d:	83 c4 10             	add    $0x10,%esp
				i--;
  800d70:	ff 4d f4             	decl   -0xc(%ebp)
  800d73:	eb 31                	jmp    800da6 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800d75:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800d79:	74 0a                	je     800d85 <atomic_readline+0xda>
  800d7b:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800d7f:	0f 85 61 ff ff ff    	jne    800ce6 <atomic_readline+0x3b>
				if (echoing)
  800d85:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d89:	74 0e                	je     800d99 <atomic_readline+0xee>
					cputchar(c);
  800d8b:	83 ec 0c             	sub    $0xc,%esp
  800d8e:	ff 75 ec             	pushl  -0x14(%ebp)
  800d91:	e8 59 22 00 00       	call   802fef <cputchar>
  800d96:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800d99:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9f:	01 d0                	add    %edx,%eax
  800da1:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800da4:	eb 06                	jmp    800dac <atomic_readline+0x101>
			}
		}
  800da6:	e9 3b ff ff ff       	jmp    800ce6 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800dab:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800dac:	e8 f5 14 00 00       	call   8022a6 <sys_unlock_cons>
}
  800db1:	90                   	nop
  800db2:	c9                   	leave  
  800db3:	c3                   	ret    

00800db4 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800db4:	55                   	push   %ebp
  800db5:	89 e5                	mov    %esp,%ebp
  800db7:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800dba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dc1:	eb 06                	jmp    800dc9 <strlen+0x15>
		n++;
  800dc3:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800dc6:	ff 45 08             	incl   0x8(%ebp)
  800dc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcc:	8a 00                	mov    (%eax),%al
  800dce:	84 c0                	test   %al,%al
  800dd0:	75 f1                	jne    800dc3 <strlen+0xf>
		n++;
	return n;
  800dd2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dd5:	c9                   	leave  
  800dd6:	c3                   	ret    

00800dd7 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800dd7:	55                   	push   %ebp
  800dd8:	89 e5                	mov    %esp,%ebp
  800dda:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ddd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800de4:	eb 09                	jmp    800def <strnlen+0x18>
		n++;
  800de6:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800de9:	ff 45 08             	incl   0x8(%ebp)
  800dec:	ff 4d 0c             	decl   0xc(%ebp)
  800def:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800df3:	74 09                	je     800dfe <strnlen+0x27>
  800df5:	8b 45 08             	mov    0x8(%ebp),%eax
  800df8:	8a 00                	mov    (%eax),%al
  800dfa:	84 c0                	test   %al,%al
  800dfc:	75 e8                	jne    800de6 <strnlen+0xf>
		n++;
	return n;
  800dfe:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e01:	c9                   	leave  
  800e02:	c3                   	ret    

00800e03 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e03:	55                   	push   %ebp
  800e04:	89 e5                	mov    %esp,%ebp
  800e06:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e09:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e0f:	90                   	nop
  800e10:	8b 45 08             	mov    0x8(%ebp),%eax
  800e13:	8d 50 01             	lea    0x1(%eax),%edx
  800e16:	89 55 08             	mov    %edx,0x8(%ebp)
  800e19:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e1c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e1f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e22:	8a 12                	mov    (%edx),%dl
  800e24:	88 10                	mov    %dl,(%eax)
  800e26:	8a 00                	mov    (%eax),%al
  800e28:	84 c0                	test   %al,%al
  800e2a:	75 e4                	jne    800e10 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e2c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e2f:	c9                   	leave  
  800e30:	c3                   	ret    

00800e31 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e31:	55                   	push   %ebp
  800e32:	89 e5                	mov    %esp,%ebp
  800e34:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e37:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e3d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e44:	eb 1f                	jmp    800e65 <strncpy+0x34>
		*dst++ = *src;
  800e46:	8b 45 08             	mov    0x8(%ebp),%eax
  800e49:	8d 50 01             	lea    0x1(%eax),%edx
  800e4c:	89 55 08             	mov    %edx,0x8(%ebp)
  800e4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e52:	8a 12                	mov    (%edx),%dl
  800e54:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e56:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e59:	8a 00                	mov    (%eax),%al
  800e5b:	84 c0                	test   %al,%al
  800e5d:	74 03                	je     800e62 <strncpy+0x31>
			src++;
  800e5f:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e62:	ff 45 fc             	incl   -0x4(%ebp)
  800e65:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e68:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e6b:	72 d9                	jb     800e46 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e6d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e70:	c9                   	leave  
  800e71:	c3                   	ret    

00800e72 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e72:	55                   	push   %ebp
  800e73:	89 e5                	mov    %esp,%ebp
  800e75:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e7e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e82:	74 30                	je     800eb4 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e84:	eb 16                	jmp    800e9c <strlcpy+0x2a>
			*dst++ = *src++;
  800e86:	8b 45 08             	mov    0x8(%ebp),%eax
  800e89:	8d 50 01             	lea    0x1(%eax),%edx
  800e8c:	89 55 08             	mov    %edx,0x8(%ebp)
  800e8f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e92:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e95:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e98:	8a 12                	mov    (%edx),%dl
  800e9a:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e9c:	ff 4d 10             	decl   0x10(%ebp)
  800e9f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ea3:	74 09                	je     800eae <strlcpy+0x3c>
  800ea5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea8:	8a 00                	mov    (%eax),%al
  800eaa:	84 c0                	test   %al,%al
  800eac:	75 d8                	jne    800e86 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800eae:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb1:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800eb4:	8b 55 08             	mov    0x8(%ebp),%edx
  800eb7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eba:	29 c2                	sub    %eax,%edx
  800ebc:	89 d0                	mov    %edx,%eax
}
  800ebe:	c9                   	leave  
  800ebf:	c3                   	ret    

00800ec0 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800ec0:	55                   	push   %ebp
  800ec1:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ec3:	eb 06                	jmp    800ecb <strcmp+0xb>
		p++, q++;
  800ec5:	ff 45 08             	incl   0x8(%ebp)
  800ec8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ecb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ece:	8a 00                	mov    (%eax),%al
  800ed0:	84 c0                	test   %al,%al
  800ed2:	74 0e                	je     800ee2 <strcmp+0x22>
  800ed4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed7:	8a 10                	mov    (%eax),%dl
  800ed9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edc:	8a 00                	mov    (%eax),%al
  800ede:	38 c2                	cmp    %al,%dl
  800ee0:	74 e3                	je     800ec5 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ee2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee5:	8a 00                	mov    (%eax),%al
  800ee7:	0f b6 d0             	movzbl %al,%edx
  800eea:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eed:	8a 00                	mov    (%eax),%al
  800eef:	0f b6 c0             	movzbl %al,%eax
  800ef2:	29 c2                	sub    %eax,%edx
  800ef4:	89 d0                	mov    %edx,%eax
}
  800ef6:	5d                   	pop    %ebp
  800ef7:	c3                   	ret    

00800ef8 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ef8:	55                   	push   %ebp
  800ef9:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800efb:	eb 09                	jmp    800f06 <strncmp+0xe>
		n--, p++, q++;
  800efd:	ff 4d 10             	decl   0x10(%ebp)
  800f00:	ff 45 08             	incl   0x8(%ebp)
  800f03:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f06:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f0a:	74 17                	je     800f23 <strncmp+0x2b>
  800f0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0f:	8a 00                	mov    (%eax),%al
  800f11:	84 c0                	test   %al,%al
  800f13:	74 0e                	je     800f23 <strncmp+0x2b>
  800f15:	8b 45 08             	mov    0x8(%ebp),%eax
  800f18:	8a 10                	mov    (%eax),%dl
  800f1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1d:	8a 00                	mov    (%eax),%al
  800f1f:	38 c2                	cmp    %al,%dl
  800f21:	74 da                	je     800efd <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f23:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f27:	75 07                	jne    800f30 <strncmp+0x38>
		return 0;
  800f29:	b8 00 00 00 00       	mov    $0x0,%eax
  800f2e:	eb 14                	jmp    800f44 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f30:	8b 45 08             	mov    0x8(%ebp),%eax
  800f33:	8a 00                	mov    (%eax),%al
  800f35:	0f b6 d0             	movzbl %al,%edx
  800f38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3b:	8a 00                	mov    (%eax),%al
  800f3d:	0f b6 c0             	movzbl %al,%eax
  800f40:	29 c2                	sub    %eax,%edx
  800f42:	89 d0                	mov    %edx,%eax
}
  800f44:	5d                   	pop    %ebp
  800f45:	c3                   	ret    

00800f46 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f46:	55                   	push   %ebp
  800f47:	89 e5                	mov    %esp,%ebp
  800f49:	83 ec 04             	sub    $0x4,%esp
  800f4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f52:	eb 12                	jmp    800f66 <strchr+0x20>
		if (*s == c)
  800f54:	8b 45 08             	mov    0x8(%ebp),%eax
  800f57:	8a 00                	mov    (%eax),%al
  800f59:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f5c:	75 05                	jne    800f63 <strchr+0x1d>
			return (char *) s;
  800f5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f61:	eb 11                	jmp    800f74 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f63:	ff 45 08             	incl   0x8(%ebp)
  800f66:	8b 45 08             	mov    0x8(%ebp),%eax
  800f69:	8a 00                	mov    (%eax),%al
  800f6b:	84 c0                	test   %al,%al
  800f6d:	75 e5                	jne    800f54 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f6f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f74:	c9                   	leave  
  800f75:	c3                   	ret    

00800f76 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f76:	55                   	push   %ebp
  800f77:	89 e5                	mov    %esp,%ebp
  800f79:	83 ec 04             	sub    $0x4,%esp
  800f7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f7f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f82:	eb 0d                	jmp    800f91 <strfind+0x1b>
		if (*s == c)
  800f84:	8b 45 08             	mov    0x8(%ebp),%eax
  800f87:	8a 00                	mov    (%eax),%al
  800f89:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f8c:	74 0e                	je     800f9c <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f8e:	ff 45 08             	incl   0x8(%ebp)
  800f91:	8b 45 08             	mov    0x8(%ebp),%eax
  800f94:	8a 00                	mov    (%eax),%al
  800f96:	84 c0                	test   %al,%al
  800f98:	75 ea                	jne    800f84 <strfind+0xe>
  800f9a:	eb 01                	jmp    800f9d <strfind+0x27>
		if (*s == c)
			break;
  800f9c:	90                   	nop
	return (char *) s;
  800f9d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fa0:	c9                   	leave  
  800fa1:	c3                   	ret    

00800fa2 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fa2:	55                   	push   %ebp
  800fa3:	89 e5                	mov    %esp,%ebp
  800fa5:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fab:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800fae:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fb2:	76 63                	jbe    801017 <memset+0x75>
		uint64 data_block = c;
  800fb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb7:	99                   	cltd   
  800fb8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fbb:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800fbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc4:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fc8:	c1 e0 08             	shl    $0x8,%eax
  800fcb:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fce:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fd1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fd4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd7:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fdb:	c1 e0 10             	shl    $0x10,%eax
  800fde:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fe1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fe4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fe7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fea:	89 c2                	mov    %eax,%edx
  800fec:	b8 00 00 00 00       	mov    $0x0,%eax
  800ff1:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ff4:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800ff7:	eb 18                	jmp    801011 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800ff9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800ffc:	8d 41 08             	lea    0x8(%ecx),%eax
  800fff:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801002:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801005:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801008:	89 01                	mov    %eax,(%ecx)
  80100a:	89 51 04             	mov    %edx,0x4(%ecx)
  80100d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801011:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801015:	77 e2                	ja     800ff9 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801017:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101b:	74 23                	je     801040 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80101d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801020:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801023:	eb 0e                	jmp    801033 <memset+0x91>
			*p8++ = (uint8)c;
  801025:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801028:	8d 50 01             	lea    0x1(%eax),%edx
  80102b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80102e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801031:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801033:	8b 45 10             	mov    0x10(%ebp),%eax
  801036:	8d 50 ff             	lea    -0x1(%eax),%edx
  801039:	89 55 10             	mov    %edx,0x10(%ebp)
  80103c:	85 c0                	test   %eax,%eax
  80103e:	75 e5                	jne    801025 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801040:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801043:	c9                   	leave  
  801044:	c3                   	ret    

00801045 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801045:	55                   	push   %ebp
  801046:	89 e5                	mov    %esp,%ebp
  801048:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80104b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801051:	8b 45 08             	mov    0x8(%ebp),%eax
  801054:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801057:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80105b:	76 24                	jbe    801081 <memcpy+0x3c>
		while(n >= 8){
  80105d:	eb 1c                	jmp    80107b <memcpy+0x36>
			*d64 = *s64;
  80105f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801062:	8b 50 04             	mov    0x4(%eax),%edx
  801065:	8b 00                	mov    (%eax),%eax
  801067:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80106a:	89 01                	mov    %eax,(%ecx)
  80106c:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80106f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801073:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801077:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80107b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80107f:	77 de                	ja     80105f <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801081:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801085:	74 31                	je     8010b8 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801087:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80108a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80108d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801090:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801093:	eb 16                	jmp    8010ab <memcpy+0x66>
			*d8++ = *s8++;
  801095:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801098:	8d 50 01             	lea    0x1(%eax),%edx
  80109b:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80109e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010a1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010a4:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010a7:	8a 12                	mov    (%edx),%dl
  8010a9:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ae:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010b1:	89 55 10             	mov    %edx,0x10(%ebp)
  8010b4:	85 c0                	test   %eax,%eax
  8010b6:	75 dd                	jne    801095 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010b8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010bb:	c9                   	leave  
  8010bc:	c3                   	ret    

008010bd <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010bd:	55                   	push   %ebp
  8010be:	89 e5                	mov    %esp,%ebp
  8010c0:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010cf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d2:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010d5:	73 50                	jae    801127 <memmove+0x6a>
  8010d7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010da:	8b 45 10             	mov    0x10(%ebp),%eax
  8010dd:	01 d0                	add    %edx,%eax
  8010df:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010e2:	76 43                	jbe    801127 <memmove+0x6a>
		s += n;
  8010e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8010e7:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ed:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010f0:	eb 10                	jmp    801102 <memmove+0x45>
			*--d = *--s;
  8010f2:	ff 4d f8             	decl   -0x8(%ebp)
  8010f5:	ff 4d fc             	decl   -0x4(%ebp)
  8010f8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010fb:	8a 10                	mov    (%eax),%dl
  8010fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801100:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801102:	8b 45 10             	mov    0x10(%ebp),%eax
  801105:	8d 50 ff             	lea    -0x1(%eax),%edx
  801108:	89 55 10             	mov    %edx,0x10(%ebp)
  80110b:	85 c0                	test   %eax,%eax
  80110d:	75 e3                	jne    8010f2 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80110f:	eb 23                	jmp    801134 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801111:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801114:	8d 50 01             	lea    0x1(%eax),%edx
  801117:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80111a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80111d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801120:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801123:	8a 12                	mov    (%edx),%dl
  801125:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801127:	8b 45 10             	mov    0x10(%ebp),%eax
  80112a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80112d:	89 55 10             	mov    %edx,0x10(%ebp)
  801130:	85 c0                	test   %eax,%eax
  801132:	75 dd                	jne    801111 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801134:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801137:	c9                   	leave  
  801138:	c3                   	ret    

00801139 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801139:	55                   	push   %ebp
  80113a:	89 e5                	mov    %esp,%ebp
  80113c:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80113f:	8b 45 08             	mov    0x8(%ebp),%eax
  801142:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801145:	8b 45 0c             	mov    0xc(%ebp),%eax
  801148:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80114b:	eb 2a                	jmp    801177 <memcmp+0x3e>
		if (*s1 != *s2)
  80114d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801150:	8a 10                	mov    (%eax),%dl
  801152:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801155:	8a 00                	mov    (%eax),%al
  801157:	38 c2                	cmp    %al,%dl
  801159:	74 16                	je     801171 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80115b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80115e:	8a 00                	mov    (%eax),%al
  801160:	0f b6 d0             	movzbl %al,%edx
  801163:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801166:	8a 00                	mov    (%eax),%al
  801168:	0f b6 c0             	movzbl %al,%eax
  80116b:	29 c2                	sub    %eax,%edx
  80116d:	89 d0                	mov    %edx,%eax
  80116f:	eb 18                	jmp    801189 <memcmp+0x50>
		s1++, s2++;
  801171:	ff 45 fc             	incl   -0x4(%ebp)
  801174:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801177:	8b 45 10             	mov    0x10(%ebp),%eax
  80117a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80117d:	89 55 10             	mov    %edx,0x10(%ebp)
  801180:	85 c0                	test   %eax,%eax
  801182:	75 c9                	jne    80114d <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801184:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801189:	c9                   	leave  
  80118a:	c3                   	ret    

0080118b <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80118b:	55                   	push   %ebp
  80118c:	89 e5                	mov    %esp,%ebp
  80118e:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801191:	8b 55 08             	mov    0x8(%ebp),%edx
  801194:	8b 45 10             	mov    0x10(%ebp),%eax
  801197:	01 d0                	add    %edx,%eax
  801199:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80119c:	eb 15                	jmp    8011b3 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80119e:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a1:	8a 00                	mov    (%eax),%al
  8011a3:	0f b6 d0             	movzbl %al,%edx
  8011a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a9:	0f b6 c0             	movzbl %al,%eax
  8011ac:	39 c2                	cmp    %eax,%edx
  8011ae:	74 0d                	je     8011bd <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011b0:	ff 45 08             	incl   0x8(%ebp)
  8011b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011b9:	72 e3                	jb     80119e <memfind+0x13>
  8011bb:	eb 01                	jmp    8011be <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011bd:	90                   	nop
	return (void *) s;
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011c1:	c9                   	leave  
  8011c2:	c3                   	ret    

008011c3 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011c3:	55                   	push   %ebp
  8011c4:	89 e5                	mov    %esp,%ebp
  8011c6:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011c9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011d0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011d7:	eb 03                	jmp    8011dc <strtol+0x19>
		s++;
  8011d9:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	8a 00                	mov    (%eax),%al
  8011e1:	3c 20                	cmp    $0x20,%al
  8011e3:	74 f4                	je     8011d9 <strtol+0x16>
  8011e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e8:	8a 00                	mov    (%eax),%al
  8011ea:	3c 09                	cmp    $0x9,%al
  8011ec:	74 eb                	je     8011d9 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f1:	8a 00                	mov    (%eax),%al
  8011f3:	3c 2b                	cmp    $0x2b,%al
  8011f5:	75 05                	jne    8011fc <strtol+0x39>
		s++;
  8011f7:	ff 45 08             	incl   0x8(%ebp)
  8011fa:	eb 13                	jmp    80120f <strtol+0x4c>
	else if (*s == '-')
  8011fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ff:	8a 00                	mov    (%eax),%al
  801201:	3c 2d                	cmp    $0x2d,%al
  801203:	75 0a                	jne    80120f <strtol+0x4c>
		s++, neg = 1;
  801205:	ff 45 08             	incl   0x8(%ebp)
  801208:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80120f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801213:	74 06                	je     80121b <strtol+0x58>
  801215:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801219:	75 20                	jne    80123b <strtol+0x78>
  80121b:	8b 45 08             	mov    0x8(%ebp),%eax
  80121e:	8a 00                	mov    (%eax),%al
  801220:	3c 30                	cmp    $0x30,%al
  801222:	75 17                	jne    80123b <strtol+0x78>
  801224:	8b 45 08             	mov    0x8(%ebp),%eax
  801227:	40                   	inc    %eax
  801228:	8a 00                	mov    (%eax),%al
  80122a:	3c 78                	cmp    $0x78,%al
  80122c:	75 0d                	jne    80123b <strtol+0x78>
		s += 2, base = 16;
  80122e:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801232:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801239:	eb 28                	jmp    801263 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80123b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80123f:	75 15                	jne    801256 <strtol+0x93>
  801241:	8b 45 08             	mov    0x8(%ebp),%eax
  801244:	8a 00                	mov    (%eax),%al
  801246:	3c 30                	cmp    $0x30,%al
  801248:	75 0c                	jne    801256 <strtol+0x93>
		s++, base = 8;
  80124a:	ff 45 08             	incl   0x8(%ebp)
  80124d:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801254:	eb 0d                	jmp    801263 <strtol+0xa0>
	else if (base == 0)
  801256:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80125a:	75 07                	jne    801263 <strtol+0xa0>
		base = 10;
  80125c:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801263:	8b 45 08             	mov    0x8(%ebp),%eax
  801266:	8a 00                	mov    (%eax),%al
  801268:	3c 2f                	cmp    $0x2f,%al
  80126a:	7e 19                	jle    801285 <strtol+0xc2>
  80126c:	8b 45 08             	mov    0x8(%ebp),%eax
  80126f:	8a 00                	mov    (%eax),%al
  801271:	3c 39                	cmp    $0x39,%al
  801273:	7f 10                	jg     801285 <strtol+0xc2>
			dig = *s - '0';
  801275:	8b 45 08             	mov    0x8(%ebp),%eax
  801278:	8a 00                	mov    (%eax),%al
  80127a:	0f be c0             	movsbl %al,%eax
  80127d:	83 e8 30             	sub    $0x30,%eax
  801280:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801283:	eb 42                	jmp    8012c7 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801285:	8b 45 08             	mov    0x8(%ebp),%eax
  801288:	8a 00                	mov    (%eax),%al
  80128a:	3c 60                	cmp    $0x60,%al
  80128c:	7e 19                	jle    8012a7 <strtol+0xe4>
  80128e:	8b 45 08             	mov    0x8(%ebp),%eax
  801291:	8a 00                	mov    (%eax),%al
  801293:	3c 7a                	cmp    $0x7a,%al
  801295:	7f 10                	jg     8012a7 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801297:	8b 45 08             	mov    0x8(%ebp),%eax
  80129a:	8a 00                	mov    (%eax),%al
  80129c:	0f be c0             	movsbl %al,%eax
  80129f:	83 e8 57             	sub    $0x57,%eax
  8012a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012a5:	eb 20                	jmp    8012c7 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012aa:	8a 00                	mov    (%eax),%al
  8012ac:	3c 40                	cmp    $0x40,%al
  8012ae:	7e 39                	jle    8012e9 <strtol+0x126>
  8012b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b3:	8a 00                	mov    (%eax),%al
  8012b5:	3c 5a                	cmp    $0x5a,%al
  8012b7:	7f 30                	jg     8012e9 <strtol+0x126>
			dig = *s - 'A' + 10;
  8012b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bc:	8a 00                	mov    (%eax),%al
  8012be:	0f be c0             	movsbl %al,%eax
  8012c1:	83 e8 37             	sub    $0x37,%eax
  8012c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012ca:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012cd:	7d 19                	jge    8012e8 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012cf:	ff 45 08             	incl   0x8(%ebp)
  8012d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012d5:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012d9:	89 c2                	mov    %eax,%edx
  8012db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012de:	01 d0                	add    %edx,%eax
  8012e0:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012e3:	e9 7b ff ff ff       	jmp    801263 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012e8:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012e9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012ed:	74 08                	je     8012f7 <strtol+0x134>
		*endptr = (char *) s;
  8012ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f2:	8b 55 08             	mov    0x8(%ebp),%edx
  8012f5:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012f7:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012fb:	74 07                	je     801304 <strtol+0x141>
  8012fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801300:	f7 d8                	neg    %eax
  801302:	eb 03                	jmp    801307 <strtol+0x144>
  801304:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801307:	c9                   	leave  
  801308:	c3                   	ret    

00801309 <ltostr>:

void
ltostr(long value, char *str)
{
  801309:	55                   	push   %ebp
  80130a:	89 e5                	mov    %esp,%ebp
  80130c:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80130f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801316:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80131d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801321:	79 13                	jns    801336 <ltostr+0x2d>
	{
		neg = 1;
  801323:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80132a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132d:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801330:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801333:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801336:	8b 45 08             	mov    0x8(%ebp),%eax
  801339:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80133e:	99                   	cltd   
  80133f:	f7 f9                	idiv   %ecx
  801341:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801344:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801347:	8d 50 01             	lea    0x1(%eax),%edx
  80134a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80134d:	89 c2                	mov    %eax,%edx
  80134f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801352:	01 d0                	add    %edx,%eax
  801354:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801357:	83 c2 30             	add    $0x30,%edx
  80135a:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80135c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80135f:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801364:	f7 e9                	imul   %ecx
  801366:	c1 fa 02             	sar    $0x2,%edx
  801369:	89 c8                	mov    %ecx,%eax
  80136b:	c1 f8 1f             	sar    $0x1f,%eax
  80136e:	29 c2                	sub    %eax,%edx
  801370:	89 d0                	mov    %edx,%eax
  801372:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801375:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801379:	75 bb                	jne    801336 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80137b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801382:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801385:	48                   	dec    %eax
  801386:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801389:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80138d:	74 3d                	je     8013cc <ltostr+0xc3>
		start = 1 ;
  80138f:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801396:	eb 34                	jmp    8013cc <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801398:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80139b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139e:	01 d0                	add    %edx,%eax
  8013a0:	8a 00                	mov    (%eax),%al
  8013a2:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ab:	01 c2                	add    %eax,%edx
  8013ad:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b3:	01 c8                	add    %ecx,%eax
  8013b5:	8a 00                	mov    (%eax),%al
  8013b7:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013b9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013bf:	01 c2                	add    %eax,%edx
  8013c1:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013c4:	88 02                	mov    %al,(%edx)
		start++ ;
  8013c6:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013c9:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013cf:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013d2:	7c c4                	jl     801398 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013d4:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013da:	01 d0                	add    %edx,%eax
  8013dc:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013df:	90                   	nop
  8013e0:	c9                   	leave  
  8013e1:	c3                   	ret    

008013e2 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013e2:	55                   	push   %ebp
  8013e3:	89 e5                	mov    %esp,%ebp
  8013e5:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013e8:	ff 75 08             	pushl  0x8(%ebp)
  8013eb:	e8 c4 f9 ff ff       	call   800db4 <strlen>
  8013f0:	83 c4 04             	add    $0x4,%esp
  8013f3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013f6:	ff 75 0c             	pushl  0xc(%ebp)
  8013f9:	e8 b6 f9 ff ff       	call   800db4 <strlen>
  8013fe:	83 c4 04             	add    $0x4,%esp
  801401:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801404:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80140b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801412:	eb 17                	jmp    80142b <strcconcat+0x49>
		final[s] = str1[s] ;
  801414:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801417:	8b 45 10             	mov    0x10(%ebp),%eax
  80141a:	01 c2                	add    %eax,%edx
  80141c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80141f:	8b 45 08             	mov    0x8(%ebp),%eax
  801422:	01 c8                	add    %ecx,%eax
  801424:	8a 00                	mov    (%eax),%al
  801426:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801428:	ff 45 fc             	incl   -0x4(%ebp)
  80142b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80142e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801431:	7c e1                	jl     801414 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801433:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80143a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801441:	eb 1f                	jmp    801462 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801443:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801446:	8d 50 01             	lea    0x1(%eax),%edx
  801449:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80144c:	89 c2                	mov    %eax,%edx
  80144e:	8b 45 10             	mov    0x10(%ebp),%eax
  801451:	01 c2                	add    %eax,%edx
  801453:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801456:	8b 45 0c             	mov    0xc(%ebp),%eax
  801459:	01 c8                	add    %ecx,%eax
  80145b:	8a 00                	mov    (%eax),%al
  80145d:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80145f:	ff 45 f8             	incl   -0x8(%ebp)
  801462:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801465:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801468:	7c d9                	jl     801443 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80146a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80146d:	8b 45 10             	mov    0x10(%ebp),%eax
  801470:	01 d0                	add    %edx,%eax
  801472:	c6 00 00             	movb   $0x0,(%eax)
}
  801475:	90                   	nop
  801476:	c9                   	leave  
  801477:	c3                   	ret    

00801478 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801478:	55                   	push   %ebp
  801479:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80147b:	8b 45 14             	mov    0x14(%ebp),%eax
  80147e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801484:	8b 45 14             	mov    0x14(%ebp),%eax
  801487:	8b 00                	mov    (%eax),%eax
  801489:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801490:	8b 45 10             	mov    0x10(%ebp),%eax
  801493:	01 d0                	add    %edx,%eax
  801495:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80149b:	eb 0c                	jmp    8014a9 <strsplit+0x31>
			*string++ = 0;
  80149d:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a0:	8d 50 01             	lea    0x1(%eax),%edx
  8014a3:	89 55 08             	mov    %edx,0x8(%ebp)
  8014a6:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ac:	8a 00                	mov    (%eax),%al
  8014ae:	84 c0                	test   %al,%al
  8014b0:	74 18                	je     8014ca <strsplit+0x52>
  8014b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b5:	8a 00                	mov    (%eax),%al
  8014b7:	0f be c0             	movsbl %al,%eax
  8014ba:	50                   	push   %eax
  8014bb:	ff 75 0c             	pushl  0xc(%ebp)
  8014be:	e8 83 fa ff ff       	call   800f46 <strchr>
  8014c3:	83 c4 08             	add    $0x8,%esp
  8014c6:	85 c0                	test   %eax,%eax
  8014c8:	75 d3                	jne    80149d <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cd:	8a 00                	mov    (%eax),%al
  8014cf:	84 c0                	test   %al,%al
  8014d1:	74 5a                	je     80152d <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8014d6:	8b 00                	mov    (%eax),%eax
  8014d8:	83 f8 0f             	cmp    $0xf,%eax
  8014db:	75 07                	jne    8014e4 <strsplit+0x6c>
		{
			return 0;
  8014dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8014e2:	eb 66                	jmp    80154a <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8014e7:	8b 00                	mov    (%eax),%eax
  8014e9:	8d 48 01             	lea    0x1(%eax),%ecx
  8014ec:	8b 55 14             	mov    0x14(%ebp),%edx
  8014ef:	89 0a                	mov    %ecx,(%edx)
  8014f1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8014fb:	01 c2                	add    %eax,%edx
  8014fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801500:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801502:	eb 03                	jmp    801507 <strsplit+0x8f>
			string++;
  801504:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801507:	8b 45 08             	mov    0x8(%ebp),%eax
  80150a:	8a 00                	mov    (%eax),%al
  80150c:	84 c0                	test   %al,%al
  80150e:	74 8b                	je     80149b <strsplit+0x23>
  801510:	8b 45 08             	mov    0x8(%ebp),%eax
  801513:	8a 00                	mov    (%eax),%al
  801515:	0f be c0             	movsbl %al,%eax
  801518:	50                   	push   %eax
  801519:	ff 75 0c             	pushl  0xc(%ebp)
  80151c:	e8 25 fa ff ff       	call   800f46 <strchr>
  801521:	83 c4 08             	add    $0x8,%esp
  801524:	85 c0                	test   %eax,%eax
  801526:	74 dc                	je     801504 <strsplit+0x8c>
			string++;
	}
  801528:	e9 6e ff ff ff       	jmp    80149b <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80152d:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80152e:	8b 45 14             	mov    0x14(%ebp),%eax
  801531:	8b 00                	mov    (%eax),%eax
  801533:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80153a:	8b 45 10             	mov    0x10(%ebp),%eax
  80153d:	01 d0                	add    %edx,%eax
  80153f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801545:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80154a:	c9                   	leave  
  80154b:	c3                   	ret    

0080154c <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80154c:	55                   	push   %ebp
  80154d:	89 e5                	mov    %esp,%ebp
  80154f:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801552:	8b 45 08             	mov    0x8(%ebp),%eax
  801555:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801558:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80155f:	eb 4a                	jmp    8015ab <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801561:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801564:	8b 45 08             	mov    0x8(%ebp),%eax
  801567:	01 c2                	add    %eax,%edx
  801569:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80156c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80156f:	01 c8                	add    %ecx,%eax
  801571:	8a 00                	mov    (%eax),%al
  801573:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801575:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801578:	8b 45 0c             	mov    0xc(%ebp),%eax
  80157b:	01 d0                	add    %edx,%eax
  80157d:	8a 00                	mov    (%eax),%al
  80157f:	3c 40                	cmp    $0x40,%al
  801581:	7e 25                	jle    8015a8 <str2lower+0x5c>
  801583:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801586:	8b 45 0c             	mov    0xc(%ebp),%eax
  801589:	01 d0                	add    %edx,%eax
  80158b:	8a 00                	mov    (%eax),%al
  80158d:	3c 5a                	cmp    $0x5a,%al
  80158f:	7f 17                	jg     8015a8 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801591:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801594:	8b 45 08             	mov    0x8(%ebp),%eax
  801597:	01 d0                	add    %edx,%eax
  801599:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80159c:	8b 55 08             	mov    0x8(%ebp),%edx
  80159f:	01 ca                	add    %ecx,%edx
  8015a1:	8a 12                	mov    (%edx),%dl
  8015a3:	83 c2 20             	add    $0x20,%edx
  8015a6:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015a8:	ff 45 fc             	incl   -0x4(%ebp)
  8015ab:	ff 75 0c             	pushl  0xc(%ebp)
  8015ae:	e8 01 f8 ff ff       	call   800db4 <strlen>
  8015b3:	83 c4 04             	add    $0x4,%esp
  8015b6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015b9:	7f a6                	jg     801561 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015be:	c9                   	leave  
  8015bf:	c3                   	ret    

008015c0 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015c0:	55                   	push   %ebp
  8015c1:	89 e5                	mov    %esp,%ebp
  8015c3:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015c6:	a1 08 40 80 00       	mov    0x804008,%eax
  8015cb:	85 c0                	test   %eax,%eax
  8015cd:	74 2d                	je     8015fc <uheap_init+0x3c>
	{
		buddy_init();
  8015cf:	e8 bc 11 00 00       	call   802790 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015d4:	e8 66 10 00 00       	call   80263f <sys_get_uheap_strategy>
  8015d9:	a3 48 40 90 00       	mov    %eax,0x904048
		uheapPageAllocStart = USER_HEAP_START;
  8015de:	c7 05 20 41 90 00 00 	movl   $0x80000000,0x904120
  8015e5:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015e8:	c7 05 4c 40 90 00 00 	movl   $0x80000000,0x90404c
  8015ef:	00 00 80 
		__firstTimeFlag = 0;
  8015f2:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  8015f9:	00 00 00 
	}
}
  8015fc:	90                   	nop
  8015fd:	c9                   	leave  
  8015fe:	c3                   	ret    

008015ff <create_buddy_space>:
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space() {
  8015ff:	55                   	push   %ebp
  801600:	89 e5                	mov    %esp,%ebp
  801602:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	void* va = malloc(PAGE_SIZE);
  801605:	83 ec 0c             	sub    $0xc,%esp
  801608:	68 00 10 00 00       	push   $0x1000
  80160d:	e8 67 00 00 00       	call   801679 <malloc>
  801612:	83 c4 10             	add    $0x10,%esp
  801615:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va == NULL) return NULL;
  801618:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80161c:	75 07                	jne    801625 <create_buddy_space+0x26>
  80161e:	b8 00 00 00 00       	mov    $0x0,%eax
  801623:	eb 1f                	jmp    801644 <create_buddy_space+0x45>
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  801625:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801628:	05 00 00 00 80       	add    $0x80000000,%eax
  80162d:	c1 e8 0c             	shr    $0xc,%eax
  801630:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[i]=AREA_BUDDY;
  801633:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801636:	c7 04 85 40 40 88 00 	movl   $0x3,0x884040(,%eax,4)
  80163d:	03 00 00 00 
	return va;
  801641:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801644:	c9                   	leave  
  801645:	c3                   	ret    

00801646 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va) {
  801646:	55                   	push   %ebp
  801647:	89 e5                	mov    %esp,%ebp
  801649:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	uint32 i=((uint32)va-USER_HEAP_START)/PAGE_SIZE;
  80164c:	8b 45 08             	mov    0x8(%ebp),%eax
  80164f:	05 00 00 00 80       	add    $0x80000000,%eax
  801654:	c1 e8 0c             	shr    $0xc,%eax
  801657:	89 45 f4             	mov    %eax,-0xc(%ebp)
	areaState[i] = AREA_USED;
  80165a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80165d:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801664:	01 00 00 00 
	free(va);
  801668:	83 ec 0c             	sub    $0xc,%esp
  80166b:	ff 75 08             	pushl  0x8(%ebp)
  80166e:	e8 c2 01 00 00       	call   801835 <free>
  801673:	83 c4 10             	add    $0x10,%esp

}
  801676:	90                   	nop
  801677:	c9                   	leave  
  801678:	c3                   	ret    

00801679 <malloc>:
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size) {
  801679:	55                   	push   %ebp
  80167a:	89 e5                	mov    %esp,%ebp
  80167c:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80167f:	e8 3c ff ff ff       	call   8015c0 <uheap_init>
	if (size == 0) return NULL ;
  801684:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801688:	75 0a                	jne    801694 <malloc+0x1b>
  80168a:	b8 00 00 00 00       	mov    $0x0,%eax
  80168f:	e9 9f 01 00 00       	jmp    801833 <malloc+0x1ba>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if (size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801694:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80169b:	77 13                	ja     8016b0 <malloc+0x37>
  80169d:	83 ec 0c             	sub    $0xc,%esp
  8016a0:	ff 75 08             	pushl  0x8(%ebp)
  8016a3:	e8 a3 11 00 00       	call   80284b <alloc_block>
  8016a8:	83 c4 10             	add    $0x10,%esp
  8016ab:	e9 83 01 00 00       	jmp    801833 <malloc+0x1ba>
	uint32 needed=ROUNDUP(size,PAGE_SIZE)/PAGE_SIZE;
  8016b0:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  8016b7:	8b 55 08             	mov    0x8(%ebp),%edx
  8016ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8016bd:	01 d0                	add    %edx,%eax
  8016bf:	48                   	dec    %eax
  8016c0:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8016c3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8016c6:	ba 00 00 00 00       	mov    $0x0,%edx
  8016cb:	f7 75 e4             	divl   -0x1c(%ebp)
  8016ce:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8016d1:	29 d0                	sub    %edx,%eax
  8016d3:	c1 e8 0c             	shr    $0xc,%eax
  8016d6:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
  8016d9:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8016de:	05 00 00 00 80       	add    $0x80000000,%eax
  8016e3:	c1 e8 0c             	shr    $0xc,%eax
  8016e6:	89 45 d8             	mov    %eax,-0x28(%ebp)
	uint32 start =NO_AREA;
  8016e9:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 worstIndex =NO_AREA;
  8016f0:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 worstSize =0;
  8016f7:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i =0;
  8016fe:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <usedPages) {
  801705:	eb 64                	jmp    80176b <malloc+0xf2>
		if (areaState[i] ==AREA_FREE) {
  801707:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80170a:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801711:	83 f8 02             	cmp    $0x2,%eax
  801714:	75 48                	jne    80175e <malloc+0xe5>
			if (areaSize[i] ==needed) {
  801716:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801719:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801720:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801723:	75 08                	jne    80172d <malloc+0xb4>
				start=i;
  801725:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801728:	89 45 f4             	mov    %eax,-0xc(%ebp)
				break;}
  80172b:	eb 46                	jmp    801773 <malloc+0xfa>

			if (areaSize[i] > needed && areaSize[i] > worstSize){
  80172d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801730:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801737:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80173a:	76 22                	jbe    80175e <malloc+0xe5>
  80173c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80173f:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801746:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801749:	76 13                	jbe    80175e <malloc+0xe5>
				worstIndex = i;
  80174b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80174e:	89 45 f0             	mov    %eax,-0x10(%ebp)
				worstSize = areaSize[i];}
  801751:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801754:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80175b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		}

		i += areaSize[i];}
  80175e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801761:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801768:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usedPages=(uheapPageAllocBreak-USER_HEAP_START)/PAGE_SIZE;
	uint32 start =NO_AREA;
	uint32 worstIndex =NO_AREA;
	uint32 worstSize =0;
	uint32 i =0;
	while (i <usedPages) {
  80176b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80176e:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801771:	72 94                	jb     801707 <malloc+0x8e>
				worstSize = areaSize[i];}
		}

		i += areaSize[i];}

	if (start == NO_AREA && worstIndex != NO_AREA){
  801773:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801777:	75 36                	jne    8017af <malloc+0x136>
  801779:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  80177d:	74 30                	je     8017af <malloc+0x136>
		start = worstIndex;
  80177f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801782:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[start+needed]=worstSize-needed;
  801785:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801788:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80178b:	01 c2                	add    %eax,%edx
  80178d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801790:	2b 45 dc             	sub    -0x24(%ebp),%eax
  801793:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[start+needed]=AREA_FREE;}
  80179a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80179d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017a0:	01 d0                	add    %edx,%eax
  8017a2:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8017a9:	02 00 00 00 
  8017ad:	eb 43                	jmp    8017f2 <malloc+0x179>

	else if (start ==NO_AREA){
  8017af:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8017b3:	75 3d                	jne    8017f2 <malloc+0x179>
		uint32 pagesLeft=(USER_HEAP_MAX -uheapPageAllocBreak)/PAGE_SIZE;
  8017b5:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8017ba:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8017bf:	29 c2                	sub    %eax,%edx
  8017c1:	89 d0                	mov    %edx,%eax
  8017c3:	c1 e8 0c             	shr    $0xc,%eax
  8017c6:	89 45 d4             	mov    %eax,-0x2c(%ebp)

		if (needed >pagesLeft)return NULL;
  8017c9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017cc:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  8017cf:	76 07                	jbe    8017d8 <malloc+0x15f>
  8017d1:	b8 00 00 00 00       	mov    $0x0,%eax
  8017d6:	eb 5b                	jmp    801833 <malloc+0x1ba>

		start=usedPages;
  8017d8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017db:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak +=(needed * PAGE_SIZE);}
  8017de:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017e1:	c1 e0 0c             	shl    $0xc,%eax
  8017e4:	89 c2                	mov    %eax,%edx
  8017e6:	a1 4c 40 90 00       	mov    0x90404c,%eax
  8017eb:	01 d0                	add    %edx,%eax
  8017ed:	a3 4c 40 90 00       	mov    %eax,0x90404c

	areaSize[start]= needed;
  8017f2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017f5:	8b 55 dc             	mov    -0x24(%ebp),%edx
  8017f8:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[start]= AREA_USED;
  8017ff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801802:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801809:	01 00 00 00 
	uint32 va= USER_HEAP_START+start*PAGE_SIZE;
  80180d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801810:	05 00 00 08 00       	add    $0x80000,%eax
  801815:	c1 e0 0c             	shl    $0xc,%eax
  801818:	89 45 d0             	mov    %eax,-0x30(%ebp)
	sys_allocate_user_mem(va, needed * PAGE_SIZE);
  80181b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80181e:	c1 e0 0c             	shl    $0xc,%eax
  801821:	83 ec 08             	sub    $0x8,%esp
  801824:	50                   	push   %eax
  801825:	ff 75 d0             	pushl  -0x30(%ebp)
  801828:	e8 47 0f 00 00       	call   802774 <sys_allocate_user_mem>
  80182d:	83 c4 10             	add    $0x10,%esp
	return (void*)va;
  801830:	8b 45 d0             	mov    -0x30(%ebp),%eax
}
  801833:	c9                   	leave  
  801834:	c3                   	ret    

00801835 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address) {
  801835:	55                   	push   %ebp
  801836:	89 e5                	mov    %esp,%ebp
  801838:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  80183b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80183f:	0f 84 ea 01 00 00    	je     801a2f <free+0x1fa>

	uint32 va=(uint32)virtual_address;
  801845:	8b 45 08             	mov    0x8(%ebp),%eax
  801848:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va< USER_HEAP_START || va>=uheapPageAllocBreak) panic("free = invalid address");
  80184b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80184e:	85 c0                	test   %eax,%eax
  801850:	79 0a                	jns    80185c <free+0x27>
  801852:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801857:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  80185a:	72 17                	jb     801873 <free+0x3e>
  80185c:	83 ec 04             	sub    $0x4,%esp
  80185f:	68 db 3a 80 00       	push   $0x803adb
  801864:	68 86 00 00 00       	push   $0x86
  801869:	68 f2 3a 80 00       	push   $0x803af2
  80186e:	e8 be 17 00 00       	call   803031 <_panic>

	uint32 index = (ROUNDDOWN(va,PAGE_SIZE) -USER_HEAP_START)/PAGE_SIZE;
  801873:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801876:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801879:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80187c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801881:	05 00 00 00 80       	add    $0x80000000,%eax
  801886:	c1 e8 0c             	shr    $0xc,%eax
  801889:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (areaState[index] == AREA_BUDDY){
  80188c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80188f:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801896:	83 f8 03             	cmp    $0x3,%eax
  801899:	75 13                	jne    8018ae <free+0x79>
		free_block(virtual_address);
  80189b:	83 ec 0c             	sub    $0xc,%esp
  80189e:	ff 75 08             	pushl  0x8(%ebp)
  8018a1:	e8 0b 13 00 00       	call   802bb1 <free_block>
  8018a6:	83 c4 10             	add    $0x10,%esp
		return;}
  8018a9:	e9 82 01 00 00       	jmp    801a30 <free+0x1fb>

	if (va % PAGE_SIZE != 0 || areaState[index] !=AREA_USED) panic("free = invalid address");
  8018ae:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018b1:	25 ff 0f 00 00       	and    $0xfff,%eax
  8018b6:	85 c0                	test   %eax,%eax
  8018b8:	75 0f                	jne    8018c9 <free+0x94>
  8018ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018bd:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8018c4:	83 f8 01             	cmp    $0x1,%eax
  8018c7:	74 17                	je     8018e0 <free+0xab>
  8018c9:	83 ec 04             	sub    $0x4,%esp
  8018cc:	68 db 3a 80 00       	push   $0x803adb
  8018d1:	68 8e 00 00 00       	push   $0x8e
  8018d6:	68 f2 3a 80 00       	push   $0x803af2
  8018db:	e8 51 17 00 00       	call   803031 <_panic>

	uint32 n =areaSize[index];
  8018e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018e3:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8018ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
	sys_free_user_mem(va,n * PAGE_SIZE);
  8018ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f0:	c1 e0 0c             	shl    $0xc,%eax
  8018f3:	83 ec 08             	sub    $0x8,%esp
  8018f6:	50                   	push   %eax
  8018f7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8018fa:	e8 59 0e 00 00       	call   802758 <sys_free_user_mem>
  8018ff:	83 c4 10             	add    $0x10,%esp
	areaState[index]= AREA_FREE;
  801902:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801905:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  80190c:	02 00 00 00 
	uint32 usedPages= (uheapPageAllocBreak -USER_HEAP_START)/PAGE_SIZE;
  801910:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801915:	05 00 00 00 80       	add    $0x80000000,%eax
  80191a:	c1 e8 0c             	shr    $0xc,%eax
  80191d:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 next =index+n;
  801920:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801923:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801926:	01 d0                	add    %edx,%eax
  801928:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if (next<usedPages && areaState[next]==AREA_FREE){
  80192b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80192e:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801931:	73 45                	jae    801978 <free+0x143>
  801933:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801936:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80193d:	83 f8 02             	cmp    $0x2,%eax
  801940:	75 36                	jne    801978 <free+0x143>
		n +=areaSize[next];
  801942:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801945:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  80194c:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[next] =0;
  80194f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801952:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801959:	00 00 00 00 
		areaState[next] =AREA_NONE;
  80195d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801960:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801967:	00 00 00 00 
		areaSize[index] =n;}
  80196b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80196e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801971:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)

	uint32 prev =NO_AREA;
  801978:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 i =0;
  80197f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i <index){
  801986:	eb 13                	jmp    80199b <free+0x166>
		prev =i;
  801988:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80198b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i +=areaSize[i];
  80198e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801991:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801998:	01 45 e8             	add    %eax,-0x18(%ebp)
		areaState[next] =AREA_NONE;
		areaSize[index] =n;}

	uint32 prev =NO_AREA;
	uint32 i =0;
	while (i <index){
  80199b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80199e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019a1:	72 e5                	jb     801988 <free+0x153>
		prev =i;
		i +=areaSize[i];
	}
	if (prev!= NO_AREA && areaState[prev]==AREA_FREE){
  8019a3:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  8019a7:	74 4b                	je     8019f4 <free+0x1bf>
  8019a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019ac:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8019b3:	83 f8 02             	cmp    $0x2,%eax
  8019b6:	75 3c                	jne    8019f4 <free+0x1bf>
		n +=areaSize[prev];
  8019b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019bb:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8019c2:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[index] =0;
  8019c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019c8:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8019cf:	00 00 00 00 
		areaState[index] =AREA_NONE;
  8019d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019d6:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8019dd:	00 00 00 00 
		areaSize[prev] =n;
  8019e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019e4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8019e7:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		index = prev;}
  8019ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019f1:	89 45 f4             	mov    %eax,-0xc(%ebp)

	if (index +n == usedPages) {
  8019f4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8019f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019fa:	01 d0                	add    %edx,%eax
  8019fc:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8019ff:	75 2f                	jne    801a30 <free+0x1fb>
		areaSize[index] =0;
  801a01:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a04:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801a0b:	00 00 00 00 
		areaState[index] =AREA_NONE;
  801a0f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a12:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801a19:	00 00 00 00 
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}
  801a1d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a20:	05 00 00 08 00       	add    $0x80000,%eax
  801a25:	c1 e0 0c             	shl    $0xc,%eax
  801a28:	a3 4c 40 90 00       	mov    %eax,0x90404c
  801a2d:	eb 01                	jmp    801a30 <free+0x1fb>
void free(void* virtual_address) {
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	if (virtual_address ==NULL) return;
  801a2f:	90                   	nop
	if (index +n == usedPages) {
		areaSize[index] =0;
		areaState[index] =AREA_NONE;
		uheapPageAllocBreak =USER_HEAP_START +index *PAGE_SIZE;}

}
  801a30:	c9                   	leave  
  801a31:	c3                   	ret    

00801a32 <smalloc>:
//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable) {
  801a32:	55                   	push   %ebp
  801a33:	89 e5                	mov    %esp,%ebp
  801a35:	83 ec 58             	sub    $0x58,%esp
  801a38:	8b 45 10             	mov    0x10(%ebp),%eax
  801a3b:	88 45 b4             	mov    %al,-0x4c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801a3e:	e8 7d fb ff ff       	call   8015c0 <uheap_init>
	if (size == 0) return NULL ;
  801a43:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801a47:	75 0a                	jne    801a53 <smalloc+0x21>
  801a49:	b8 00 00 00 00       	mov    $0x0,%eax
  801a4e:	e9 e4 02 00 00       	jmp    801d37 <smalloc+0x305>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	//panic("smalloc() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801a53:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a57:	75 0a                	jne    801a63 <smalloc+0x31>
  801a59:	b8 00 00 00 00       	mov    $0x0,%eax
  801a5e:	e9 d4 02 00 00       	jmp    801d37 <smalloc+0x305>
	uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801a63:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  801a6a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a6d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a70:	01 d0                	add    %edx,%eax
  801a72:	48                   	dec    %eax
  801a73:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  801a76:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a79:	ba 00 00 00 00       	mov    $0x0,%edx
  801a7e:	f7 75 d8             	divl   -0x28(%ebp)
  801a81:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801a84:	29 d0                	sub    %edx,%eax
  801a86:	c1 e8 0c             	shr    $0xc,%eax
  801a89:	89 45 d0             	mov    %eax,-0x30(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801a8c:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801a91:	05 00 00 00 80       	add    $0x80000000,%eax
  801a96:	c1 e8 0c             	shr    $0xc,%eax
  801a99:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 bgin = NO_AREA;
  801a9c:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801aa3:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gSize = 0;
  801aaa:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801ab1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < uPag) {
  801ab8:	eb 64                	jmp    801b1e <smalloc+0xec>
		if (areaState[i] == AREA_FREE) {
  801aba:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801abd:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801ac4:	83 f8 02             	cmp    $0x2,%eax
  801ac7:	75 48                	jne    801b11 <smalloc+0xdf>
		if (areaSize[i] == need){
  801ac9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801acc:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801ad3:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801ad6:	75 08                	jne    801ae0 <smalloc+0xae>
		 bgin = i;
  801ad8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801adb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		 break;}
  801ade:	eb 46                	jmp    801b26 <smalloc+0xf4>
		if (areaSize[i] > need&&areaSize[i]> gSize){
  801ae0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ae3:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801aea:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801aed:	76 22                	jbe    801b11 <smalloc+0xdf>
  801aef:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801af2:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801af9:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801afc:	76 13                	jbe    801b11 <smalloc+0xdf>
				gindex=i;
  801afe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b01:	89 45 f0             	mov    %eax,-0x10(%ebp)
				gSize=areaSize[i];}  }
  801b04:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b07:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b0e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i];}
  801b11:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b14:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801b1b:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gSize = 0;
	uint32 i = 0;
	while (i < uPag) {
  801b1e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b21:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801b24:	72 94                	jb     801aba <smalloc+0x88>
		 break;}
		if (areaSize[i] > need&&areaSize[i]> gSize){
				gindex=i;
				gSize=areaSize[i];}  }
		i += areaSize[i];}
	if(bgin == NO_AREA && gindex != NO_AREA) {
  801b26:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801b2a:	75 36                	jne    801b62 <smalloc+0x130>
  801b2c:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801b30:	74 30                	je     801b62 <smalloc+0x130>
		bgin = gindex;
  801b32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b35:	89 45 f4             	mov    %eax,-0xc(%ebp)
		areaSize[bgin + need] = gSize - need;
  801b38:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b3b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b3e:	01 c2                	add    %eax,%edx
  801b40:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b43:	2b 45 d0             	sub    -0x30(%ebp),%eax
  801b46:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
		areaState[bgin + need] = AREA_FREE; }
  801b4d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b50:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b53:	01 d0                	add    %edx,%eax
  801b55:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801b5c:	02 00 00 00 
  801b60:	eb 46                	jmp    801ba8 <smalloc+0x176>
	else if (bgin==NO_AREA) {
  801b62:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801b66:	75 40                	jne    801ba8 <smalloc+0x176>
	uint32 pagl = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801b68:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801b6d:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801b72:	29 c2                	sub    %eax,%edx
  801b74:	89 d0                	mov    %edx,%eax
  801b76:	c1 e8 0c             	shr    $0xc,%eax
  801b79:	89 45 c8             	mov    %eax,-0x38(%ebp)
	if (need> pagl)return NULL;
  801b7c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b7f:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801b82:	76 0a                	jbe    801b8e <smalloc+0x15c>
  801b84:	b8 00 00 00 00       	mov    $0x0,%eax
  801b89:	e9 a9 01 00 00       	jmp    801d37 <smalloc+0x305>
	bgin = uPag;
  801b8e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801b91:	89 45 f4             	mov    %eax,-0xc(%ebp)
	uheapPageAllocBreak +=need * PAGE_SIZE;
  801b94:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b97:	c1 e0 0c             	shl    $0xc,%eax
  801b9a:	89 c2                	mov    %eax,%edx
  801b9c:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ba1:	01 d0                	add    %edx,%eax
  801ba3:	a3 4c 40 90 00       	mov    %eax,0x90404c
}
	areaSize[bgin]=need;
  801ba8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bab:	8b 55 d0             	mov    -0x30(%ebp),%edx
  801bae:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin]=AREA_USED;
  801bb5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bb8:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801bbf:	01 00 00 00 
	uint32 address=USER_HEAP_START + bgin * PAGE_SIZE;
  801bc3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bc6:	05 00 00 08 00       	add    $0x80000,%eax
  801bcb:	c1 e0 0c             	shl    $0xc,%eax
  801bce:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	int32 id=sys_create_shared_object(sharedVarName, size, isWritable, (void*)address);
  801bd1:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801bd4:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
  801bd8:	52                   	push   %edx
  801bd9:	50                   	push   %eax
  801bda:	ff 75 0c             	pushl  0xc(%ebp)
  801bdd:	ff 75 08             	pushl  0x8(%ebp)
  801be0:	e8 2f 08 00 00       	call   802414 <sys_create_shared_object>
  801be5:	83 c4 10             	add    $0x10,%esp
  801be8:	89 45 c0             	mov    %eax,-0x40(%ebp)
	if (id < 0){
  801beb:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  801bef:	0f 89 3f 01 00 00    	jns    801d34 <smalloc+0x302>
		 uint32 n= areaSize[bgin];
  801bf5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bf8:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801bff:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		 areaState[bgin] = AREA_FREE;
  801c02:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c05:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801c0c:	02 00 00 00 
		 uPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801c10:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801c15:	05 00 00 00 80       	add    $0x80000000,%eax
  801c1a:	c1 e8 0c             	shr    $0xc,%eax
  801c1d:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 next = bgin + n;
  801c20:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c23:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801c26:	01 d0                	add    %edx,%eax
  801c28:	89 45 bc             	mov    %eax,-0x44(%ebp)
			if(next < uPag && areaState[next] == AREA_FREE) {
  801c2b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c2e:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801c31:	73 45                	jae    801c78 <smalloc+0x246>
  801c33:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c36:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801c3d:	83 f8 02             	cmp    $0x2,%eax
  801c40:	75 36                	jne    801c78 <smalloc+0x246>
				n +=areaSize[next];
  801c42:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c45:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c4c:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[next] = 0;
  801c4f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c52:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801c59:	00 00 00 00 
				areaState[next] = AREA_NONE;
  801c5d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c60:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801c67:	00 00 00 00 
                areaSize[bgin] = n; }
  801c6b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c6e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c71:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			    uint32 pre = NO_AREA;
  801c78:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			    uint32 scann = 0;
  801c7f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
			 while (scann < bgin)  {
  801c86:	eb 13                	jmp    801c9b <smalloc+0x269>
				pre = scann;
  801c88:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c8b:	89 45 e0             	mov    %eax,-0x20(%ebp)
				scann +=areaSize[scann];}
  801c8e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c91:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801c98:	01 45 dc             	add    %eax,-0x24(%ebp)
				areaSize[next] = 0;
				areaState[next] = AREA_NONE;
                areaSize[bgin] = n; }
			    uint32 pre = NO_AREA;
			    uint32 scann = 0;
			 while (scann < bgin)  {
  801c9b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c9e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801ca1:	72 e5                	jb     801c88 <smalloc+0x256>
				pre = scann;
				scann +=areaSize[scann];}
			if (pre!=NO_AREA && areaState[pre]==AREA_FREE){
  801ca3:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801ca7:	74 4b                	je     801cf4 <smalloc+0x2c2>
  801ca9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cac:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801cb3:	83 f8 02             	cmp    $0x2,%eax
  801cb6:	75 3c                	jne    801cf4 <smalloc+0x2c2>
				n+=areaSize[pre];
  801cb8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cbb:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801cc2:	01 45 e4             	add    %eax,-0x1c(%ebp)
				areaSize[bgin] = 0;
  801cc5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cc8:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801ccf:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801cd3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd6:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801cdd:	00 00 00 00 
				areaSize[pre] = n;
  801ce1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ce4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801ce7:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
				bgin = pre;
  801cee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cf1:	89 45 f4             	mov    %eax,-0xc(%ebp)
			}
		if(bgin+n==uPag){
  801cf4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801cf7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801cfa:	01 d0                	add    %edx,%eax
  801cfc:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801cff:	75 2c                	jne    801d2d <smalloc+0x2fb>
				areaSize[bgin]= 0;
  801d01:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d04:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801d0b:	00 00 00 00 
				areaState[bgin] = AREA_NONE;
  801d0f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d12:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801d19:	00 00 00 00 
				uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  801d1d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d20:	05 00 00 08 00       	add    $0x80000,%eax
  801d25:	c1 e0 0c             	shl    $0xc,%eax
  801d28:	a3 4c 40 90 00       	mov    %eax,0x90404c
			return NULL; }
  801d2d:	b8 00 00 00 00       	mov    $0x0,%eax
  801d32:	eb 03                	jmp    801d37 <smalloc+0x305>
	return (void*)address;
  801d34:	8b 45 c4             	mov    -0x3c(%ebp),%eax
 }
  801d37:	c9                   	leave  
  801d38:	c3                   	ret    

00801d39 <sget>:
//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName) {
  801d39:	55                   	push   %ebp
  801d3a:	89 e5                	mov    %esp,%ebp
  801d3c:	83 ec 58             	sub    $0x58,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d3f:	e8 7c f8 ff ff       	call   8015c0 <uheap_init>
	//==============================================================
	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	//panic("sget() is not implemented yet...!!");
	if (sharedVarName == NULL) return NULL;
  801d44:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d48:	75 0a                	jne    801d54 <sget+0x1b>
  801d4a:	b8 00 00 00 00       	mov    $0x0,%eax
  801d4f:	e9 08 03 00 00       	jmp    80205c <sget+0x323>
	int size = 0;
  801d54:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%ebp)
	int32 objid = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d5b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d5e:	83 ec 04             	sub    $0x4,%esp
  801d61:	8d 55 b4             	lea    -0x4c(%ebp),%edx
  801d64:	52                   	push   %edx
  801d65:	ff 75 0c             	pushl  0xc(%ebp)
  801d68:	50                   	push   %eax
  801d69:	e8 d0 06 00 00       	call   80243e <sys_get_share_info>
  801d6e:	83 c4 10             	add    $0x10,%esp
  801d71:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(objid < 0 || size <= 0) return NULL;
  801d74:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  801d78:	78 07                	js     801d81 <sget+0x48>
  801d7a:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801d7d:	85 c0                	test   %eax,%eax
  801d7f:	7f 0a                	jg     801d8b <sget+0x52>
  801d81:	b8 00 00 00 00       	mov    $0x0,%eax
  801d86:	e9 d1 02 00 00       	jmp    80205c <sget+0x323>
	uint32 need = ROUNDUP((uint32)size, PAGE_SIZE) / PAGE_SIZE;
  801d8b:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801d92:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  801d95:	89 c2                	mov    %eax,%edx
  801d97:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d9a:	01 d0                	add    %edx,%eax
  801d9c:	48                   	dec    %eax
  801d9d:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801da0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801da3:	ba 00 00 00 00       	mov    $0x0,%edx
  801da8:	f7 75 d4             	divl   -0x2c(%ebp)
  801dab:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801dae:	29 d0                	sub    %edx,%eax
  801db0:	c1 e8 0c             	shr    $0xc,%eax
  801db3:	89 45 cc             	mov    %eax,-0x34(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801db6:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801dbb:	05 00 00 00 80       	add    $0x80000000,%eax
  801dc0:	c1 e8 0c             	shr    $0xc,%eax
  801dc3:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 bgin = NO_AREA;
  801dc6:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	uint32 gindex = NO_AREA;
  801dcd:	c7 45 f0 ff ff ff ff 	movl   $0xffffffff,-0x10(%ebp)
	uint32 gsize = 0;
  801dd4:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	uint32 i = 0;
  801ddb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (i < usPag) {
  801de2:	eb 64                	jmp    801e48 <sget+0x10f>
		if (areaState[i]==AREA_FREE) {
  801de4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de7:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801dee:	83 f8 02             	cmp    $0x2,%eax
  801df1:	75 48                	jne    801e3b <sget+0x102>
		if (areaSize[i]==need) {
  801df3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801df6:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801dfd:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801e00:	75 08                	jne    801e0a <sget+0xd1>
			bgin =i;
  801e02:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e05:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;}
  801e08:	eb 46                	jmp    801e50 <sget+0x117>
		if(areaSize[i] > need && areaSize[i] > gsize)  {
  801e0a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e0d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e14:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801e17:	76 22                	jbe    801e3b <sget+0x102>
  801e19:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e1c:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e23:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  801e26:	76 13                	jbe    801e3b <sget+0x102>
			gindex = i;
  801e28:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e2b:	89 45 f0             	mov    %eax,-0x10(%ebp)
			gsize = areaSize[i];}  }
  801e2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e31:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e38:	89 45 ec             	mov    %eax,-0x14(%ebp)
		i += areaSize[i]; }
  801e3b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e3e:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801e45:	01 45 e8             	add    %eax,-0x18(%ebp)
	uint32 usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
	uint32 bgin = NO_AREA;
	uint32 gindex = NO_AREA;
	uint32 gsize = 0;
	uint32 i = 0;
	while (i < usPag) {
  801e48:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e4b:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801e4e:	72 94                	jb     801de4 <sget+0xab>
			break;}
		if(areaSize[i] > need && areaSize[i] > gsize)  {
			gindex = i;
			gsize = areaSize[i];}  }
		i += areaSize[i]; }
	if (bgin == NO_AREA && gindex != NO_AREA) {
  801e50:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801e54:	75 36                	jne    801e8c <sget+0x153>
  801e56:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
  801e5a:	74 30                	je     801e8c <sget+0x153>
	 bgin = gindex;
  801e5c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e5f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	 areaSize[bgin + need] = gsize - need;
  801e62:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e65:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e68:	01 c2                	add    %eax,%edx
  801e6a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e6d:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801e70:	89 04 95 40 40 80 00 	mov    %eax,0x804040(,%edx,4)
	 areaState[bgin + need] = AREA_FREE;} else if(bgin== NO_AREA) {
  801e77:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801e7a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801e7d:	01 d0                	add    %edx,%eax
  801e7f:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801e86:	02 00 00 00 
  801e8a:	eb 46                	jmp    801ed2 <sget+0x199>
  801e8c:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  801e90:	75 40                	jne    801ed2 <sget+0x199>
		uint32 pagL = (USER_HEAP_MAX - uheapPageAllocBreak) / PAGE_SIZE;
  801e92:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801e97:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801e9c:	29 c2                	sub    %eax,%edx
  801e9e:	89 d0                	mov    %edx,%eax
  801ea0:	c1 e8 0c             	shr    $0xc,%eax
  801ea3:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (need > pagL)return NULL;
  801ea6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ea9:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801eac:	76 0a                	jbe    801eb8 <sget+0x17f>
  801eae:	b8 00 00 00 00       	mov    $0x0,%eax
  801eb3:	e9 a4 01 00 00       	jmp    80205c <sget+0x323>
		bgin = usPag;
  801eb8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801ebb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uheapPageAllocBreak += need * PAGE_SIZE;
  801ebe:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ec1:	c1 e0 0c             	shl    $0xc,%eax
  801ec4:	89 c2                	mov    %eax,%edx
  801ec6:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801ecb:	01 d0                	add    %edx,%eax
  801ecd:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
	areaSize[bgin] = need;
  801ed2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ed5:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801ed8:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	areaState[bgin] = AREA_USED;
  801edf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ee2:	c7 04 85 40 40 88 00 	movl   $0x1,0x884040(,%eax,4)
  801ee9:	01 00 00 00 
	uint32 address = USER_HEAP_START + bgin * PAGE_SIZE;
  801eed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef0:	05 00 00 08 00       	add    $0x80000,%eax
  801ef5:	c1 e0 0c             	shl    $0xc,%eax
  801ef8:	89 45 c0             	mov    %eax,-0x40(%ebp)
	int stat = sys_get_shared_object(objid, (void*)address);
  801efb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801efe:	83 ec 08             	sub    $0x8,%esp
  801f01:	50                   	push   %eax
  801f02:	ff 75 d8             	pushl  -0x28(%ebp)
  801f05:	e8 52 05 00 00       	call   80245c <sys_get_shared_object>
  801f0a:	83 c4 10             	add    $0x10,%esp
  801f0d:	89 45 bc             	mov    %eax,-0x44(%ebp)
	if(stat< 0){
  801f10:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  801f14:	0f 89 3f 01 00 00    	jns    802059 <sget+0x320>
		uint32 n = areaSize[bgin];
  801f1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f1d:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f24:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		areaState[bgin]=AREA_FREE;
  801f27:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f2a:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  801f31:	02 00 00 00 
		usPag = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  801f35:	a1 4c 40 90 00       	mov    0x90404c,%eax
  801f3a:	05 00 00 00 80       	add    $0x80000000,%eax
  801f3f:	c1 e8 0c             	shr    $0xc,%eax
  801f42:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 next = bgin+ n;
  801f45:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801f48:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f4b:	01 d0                	add    %edx,%eax
  801f4d:	89 45 b8             	mov    %eax,-0x48(%ebp)
		if (next < usPag && areaState[next] == AREA_FREE) {
  801f50:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f53:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801f56:	73 45                	jae    801f9d <sget+0x264>
  801f58:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f5b:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801f62:	83 f8 02             	cmp    $0x2,%eax
  801f65:	75 36                	jne    801f9d <sget+0x264>
		n += areaSize[next];
  801f67:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f6a:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801f71:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[next] = 0;
  801f74:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f77:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801f7e:	00 00 00 00 
			areaState[next] = AREA_NONE;
  801f82:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801f85:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  801f8c:	00 00 00 00 
			areaSize[bgin] = n;}
  801f90:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f93:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f96:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		uint32 pre = NO_AREA;
  801f9d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		uint32 scann = 0;
  801fa4:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
		while (scann < bgin){
  801fab:	eb 13                	jmp    801fc0 <sget+0x287>
			 pre=scann;
  801fad:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fb0:	89 45 e0             	mov    %eax,-0x20(%ebp)
			scann+=areaSize[scann];
  801fb3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fb6:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801fbd:	01 45 dc             	add    %eax,-0x24(%ebp)
			areaSize[next] = 0;
			areaState[next] = AREA_NONE;
			areaSize[bgin] = n;}
		uint32 pre = NO_AREA;
		uint32 scann = 0;
		while (scann < bgin){
  801fc0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fc3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801fc6:	72 e5                	jb     801fad <sget+0x274>
			 pre=scann;
			scann+=areaSize[scann];
		}
		if (pre != NO_AREA && areaState[pre] == AREA_FREE) {
  801fc8:	83 7d e0 ff          	cmpl   $0xffffffff,-0x20(%ebp)
  801fcc:	74 4b                	je     802019 <sget+0x2e0>
  801fce:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fd1:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  801fd8:	83 f8 02             	cmp    $0x2,%eax
  801fdb:	75 3c                	jne    802019 <sget+0x2e0>
			n += areaSize[pre];
  801fdd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fe0:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  801fe7:	01 45 e4             	add    %eax,-0x1c(%ebp)
			areaSize[bgin]=0;
  801fea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fed:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  801ff4:	00 00 00 00 
			areaState[bgin]= AREA_NONE;
  801ff8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ffb:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802002:	00 00 00 00 
			areaSize[pre]=n;
  802006:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802009:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80200c:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
			bgin = pre;}
  802013:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802016:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if(bgin + n==usPag) {
  802019:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80201c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80201f:	01 d0                	add    %edx,%eax
  802021:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802024:	75 2c                	jne    802052 <sget+0x319>
			areaSize[bgin] = 0;
  802026:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802029:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802030:	00 00 00 00 
			areaState[bgin] = AREA_NONE;
  802034:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802037:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  80203e:	00 00 00 00 
			uheapPageAllocBreak = USER_HEAP_START + bgin * PAGE_SIZE;}
  802042:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802045:	05 00 00 08 00       	add    $0x80000,%eax
  80204a:	c1 e0 0c             	shl    $0xc,%eax
  80204d:	a3 4c 40 90 00       	mov    %eax,0x90404c
		return NULL;
  802052:	b8 00 00 00 00       	mov    $0x0,%eax
  802057:	eb 03                	jmp    80205c <sget+0x323>
	}
	    return (void*)address;
  802059:	8b 45 c0             	mov    -0x40(%ebp),%eax
}
  80205c:	c9                   	leave  
  80205d:	c3                   	ret    

0080205e <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80205e:	55                   	push   %ebp
  80205f:	89 e5                	mov    %esp,%ebp
  802061:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802064:	8b 45 08             	mov    0x8(%ebp),%eax
  802067:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (va < USER_HEAP_START || va >= uheapPageAllocBreak || va % PAGE_SIZE != 0) panic("sfree = invalid address");
  80206a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80206d:	85 c0                	test   %eax,%eax
  80206f:	79 16                	jns    802087 <sfree+0x29>
  802071:	a1 4c 40 90 00       	mov    0x90404c,%eax
  802076:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  802079:	73 0c                	jae    802087 <sfree+0x29>
  80207b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80207e:	25 ff 0f 00 00       	and    $0xfff,%eax
  802083:	85 c0                	test   %eax,%eax
  802085:	74 17                	je     80209e <sfree+0x40>
  802087:	83 ec 04             	sub    $0x4,%esp
  80208a:	68 fe 3a 80 00       	push   $0x803afe
  80208f:	68 4e 01 00 00       	push   $0x14e
  802094:	68 f2 3a 80 00       	push   $0x803af2
  802099:	e8 93 0f 00 00       	call   803031 <_panic>
	uint32 start = (va - USER_HEAP_START) / PAGE_SIZE;
  80209e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8020a1:	05 00 00 00 80       	add    $0x80000000,%eax
  8020a6:	c1 e8 0c             	shr    $0xc,%eax
  8020a9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (areaState[start] != AREA_USED) panic("sfree = invalid address");
  8020ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020af:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8020b6:	83 f8 01             	cmp    $0x1,%eax
  8020b9:	74 17                	je     8020d2 <sfree+0x74>
  8020bb:	83 ec 04             	sub    $0x4,%esp
  8020be:	68 fe 3a 80 00       	push   $0x803afe
  8020c3:	68 50 01 00 00       	push   $0x150
  8020c8:	68 f2 3a 80 00       	push   $0x803af2
  8020cd:	e8 5f 0f 00 00       	call   803031 <_panic>
	sys_delete_shared_object(0, virtual_address);
  8020d2:	83 ec 08             	sub    $0x8,%esp
  8020d5:	ff 75 08             	pushl  0x8(%ebp)
  8020d8:	6a 00                	push   $0x0
  8020da:	e8 9a 03 00 00       	call   802479 <sys_delete_shared_object>
  8020df:	83 c4 10             	add    $0x10,%esp
	uint32 n = areaSize[start];
  8020e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020e5:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8020ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
	areaState[start] = AREA_FREE;
  8020ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020f2:	c7 04 85 40 40 88 00 	movl   $0x2,0x884040(,%eax,4)
  8020f9:	02 00 00 00 
	uint32 usedPages = (uheapPageAllocBreak - USER_HEAP_START) / PAGE_SIZE;
  8020fd:	a1 4c 40 90 00       	mov    0x90404c,%eax
  802102:	05 00 00 00 80       	add    $0x80000000,%eax
  802107:	c1 e8 0c             	shr    $0xc,%eax
  80210a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 next = start + n;
  80210d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802110:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802113:	01 d0                	add    %edx,%eax
  802115:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (next < usedPages && areaState[next] == AREA_FREE) {
  802118:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80211b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80211e:	73 45                	jae    802165 <sfree+0x107>
  802120:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802123:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  80212a:	83 f8 02             	cmp    $0x2,%eax
  80212d:	75 36                	jne    802165 <sfree+0x107>
			n += areaSize[next];
  80212f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802132:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802139:	01 45 f0             	add    %eax,-0x10(%ebp)
			areaSize[next] = 0;
  80213c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80213f:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  802146:	00 00 00 00 
			areaState[next] = AREA_NONE;
  80214a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80214d:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802154:	00 00 00 00 
			areaSize[start] = n;
  802158:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80215b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80215e:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
	}
	uint32 prev = NO_AREA;
  802165:	c7 45 ec ff ff ff ff 	movl   $0xffffffff,-0x14(%ebp)
	uint32 k = 0;
  80216c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	while (k < start) {
  802173:	eb 13                	jmp    802188 <sfree+0x12a>
		prev = k;
  802175:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802178:	89 45 ec             	mov    %eax,-0x14(%ebp)
		k += areaSize[k];
  80217b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80217e:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  802185:	01 45 e8             	add    %eax,-0x18(%ebp)
			areaState[next] = AREA_NONE;
			areaSize[start] = n;
	}
	uint32 prev = NO_AREA;
	uint32 k = 0;
	while (k < start) {
  802188:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80218b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80218e:	72 e5                	jb     802175 <sfree+0x117>
		prev = k;
		k += areaSize[k];
	}
	if (prev != NO_AREA && areaState[prev] == AREA_FREE) {
  802190:	83 7d ec ff          	cmpl   $0xffffffff,-0x14(%ebp)
  802194:	74 4b                	je     8021e1 <sfree+0x183>
  802196:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802199:	8b 04 85 40 40 88 00 	mov    0x884040(,%eax,4),%eax
  8021a0:	83 f8 02             	cmp    $0x2,%eax
  8021a3:	75 3c                	jne    8021e1 <sfree+0x183>
		n += areaSize[prev];
  8021a5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021a8:	8b 04 85 40 40 80 00 	mov    0x804040(,%eax,4),%eax
  8021af:	01 45 f0             	add    %eax,-0x10(%ebp)
		areaSize[start] = 0;
  8021b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021b5:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8021bc:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8021c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021c3:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  8021ca:	00 00 00 00 
		areaSize[prev] = n;
  8021ce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021d1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8021d4:	89 14 85 40 40 80 00 	mov    %edx,0x804040(,%eax,4)
		start = prev;
  8021db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021de:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (start + n == usedPages) {
  8021e1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8021e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021e7:	01 d0                	add    %edx,%eax
  8021e9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8021ec:	75 2c                	jne    80221a <sfree+0x1bc>
		areaSize[start] = 0;
  8021ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021f1:	c7 04 85 40 40 80 00 	movl   $0x0,0x804040(,%eax,4)
  8021f8:	00 00 00 00 
		areaState[start] = AREA_NONE;
  8021fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021ff:	c7 04 85 40 40 88 00 	movl   $0x0,0x884040(,%eax,4)
  802206:	00 00 00 00 
		uheapPageAllocBreak = USER_HEAP_START + start * PAGE_SIZE;
  80220a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80220d:	05 00 00 08 00       	add    $0x80000,%eax
  802212:	c1 e0 0c             	shl    $0xc,%eax
  802215:	a3 4c 40 90 00       	mov    %eax,0x90404c
	}
}
  80221a:	90                   	nop
  80221b:	c9                   	leave  
  80221c:	c3                   	ret    

0080221d <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80221d:	55                   	push   %ebp
  80221e:	89 e5                	mov    %esp,%ebp
  802220:	57                   	push   %edi
  802221:	56                   	push   %esi
  802222:	53                   	push   %ebx
  802223:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802226:	8b 45 08             	mov    0x8(%ebp),%eax
  802229:	8b 55 0c             	mov    0xc(%ebp),%edx
  80222c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80222f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802232:	8b 7d 18             	mov    0x18(%ebp),%edi
  802235:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802238:	cd 30                	int    $0x30
  80223a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80223d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802240:	83 c4 10             	add    $0x10,%esp
  802243:	5b                   	pop    %ebx
  802244:	5e                   	pop    %esi
  802245:	5f                   	pop    %edi
  802246:	5d                   	pop    %ebp
  802247:	c3                   	ret    

00802248 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802248:	55                   	push   %ebp
  802249:	89 e5                	mov    %esp,%ebp
  80224b:	83 ec 04             	sub    $0x4,%esp
  80224e:	8b 45 10             	mov    0x10(%ebp),%eax
  802251:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802254:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802257:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80225b:	8b 45 08             	mov    0x8(%ebp),%eax
  80225e:	6a 00                	push   $0x0
  802260:	51                   	push   %ecx
  802261:	52                   	push   %edx
  802262:	ff 75 0c             	pushl  0xc(%ebp)
  802265:	50                   	push   %eax
  802266:	6a 00                	push   $0x0
  802268:	e8 b0 ff ff ff       	call   80221d <syscall>
  80226d:	83 c4 18             	add    $0x18,%esp
}
  802270:	90                   	nop
  802271:	c9                   	leave  
  802272:	c3                   	ret    

00802273 <sys_cgetc>:

int
sys_cgetc(void)
{
  802273:	55                   	push   %ebp
  802274:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802276:	6a 00                	push   $0x0
  802278:	6a 00                	push   $0x0
  80227a:	6a 00                	push   $0x0
  80227c:	6a 00                	push   $0x0
  80227e:	6a 00                	push   $0x0
  802280:	6a 02                	push   $0x2
  802282:	e8 96 ff ff ff       	call   80221d <syscall>
  802287:	83 c4 18             	add    $0x18,%esp
}
  80228a:	c9                   	leave  
  80228b:	c3                   	ret    

0080228c <sys_lock_cons>:

void sys_lock_cons(void)
{
  80228c:	55                   	push   %ebp
  80228d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80228f:	6a 00                	push   $0x0
  802291:	6a 00                	push   $0x0
  802293:	6a 00                	push   $0x0
  802295:	6a 00                	push   $0x0
  802297:	6a 00                	push   $0x0
  802299:	6a 03                	push   $0x3
  80229b:	e8 7d ff ff ff       	call   80221d <syscall>
  8022a0:	83 c4 18             	add    $0x18,%esp
}
  8022a3:	90                   	nop
  8022a4:	c9                   	leave  
  8022a5:	c3                   	ret    

008022a6 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8022a6:	55                   	push   %ebp
  8022a7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8022a9:	6a 00                	push   $0x0
  8022ab:	6a 00                	push   $0x0
  8022ad:	6a 00                	push   $0x0
  8022af:	6a 00                	push   $0x0
  8022b1:	6a 00                	push   $0x0
  8022b3:	6a 04                	push   $0x4
  8022b5:	e8 63 ff ff ff       	call   80221d <syscall>
  8022ba:	83 c4 18             	add    $0x18,%esp
}
  8022bd:	90                   	nop
  8022be:	c9                   	leave  
  8022bf:	c3                   	ret    

008022c0 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8022c0:	55                   	push   %ebp
  8022c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8022c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c9:	6a 00                	push   $0x0
  8022cb:	6a 00                	push   $0x0
  8022cd:	6a 00                	push   $0x0
  8022cf:	52                   	push   %edx
  8022d0:	50                   	push   %eax
  8022d1:	6a 08                	push   $0x8
  8022d3:	e8 45 ff ff ff       	call   80221d <syscall>
  8022d8:	83 c4 18             	add    $0x18,%esp
}
  8022db:	c9                   	leave  
  8022dc:	c3                   	ret    

008022dd <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8022dd:	55                   	push   %ebp
  8022de:	89 e5                	mov    %esp,%ebp
  8022e0:	56                   	push   %esi
  8022e1:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8022e2:	8b 75 18             	mov    0x18(%ebp),%esi
  8022e5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022e8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022eb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f1:	56                   	push   %esi
  8022f2:	53                   	push   %ebx
  8022f3:	51                   	push   %ecx
  8022f4:	52                   	push   %edx
  8022f5:	50                   	push   %eax
  8022f6:	6a 09                	push   $0x9
  8022f8:	e8 20 ff ff ff       	call   80221d <syscall>
  8022fd:	83 c4 18             	add    $0x18,%esp
}
  802300:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802303:	5b                   	pop    %ebx
  802304:	5e                   	pop    %esi
  802305:	5d                   	pop    %ebp
  802306:	c3                   	ret    

00802307 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802307:	55                   	push   %ebp
  802308:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80230a:	6a 00                	push   $0x0
  80230c:	6a 00                	push   $0x0
  80230e:	6a 00                	push   $0x0
  802310:	6a 00                	push   $0x0
  802312:	ff 75 08             	pushl  0x8(%ebp)
  802315:	6a 0a                	push   $0xa
  802317:	e8 01 ff ff ff       	call   80221d <syscall>
  80231c:	83 c4 18             	add    $0x18,%esp
}
  80231f:	c9                   	leave  
  802320:	c3                   	ret    

00802321 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802321:	55                   	push   %ebp
  802322:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802324:	6a 00                	push   $0x0
  802326:	6a 00                	push   $0x0
  802328:	6a 00                	push   $0x0
  80232a:	ff 75 0c             	pushl  0xc(%ebp)
  80232d:	ff 75 08             	pushl  0x8(%ebp)
  802330:	6a 0b                	push   $0xb
  802332:	e8 e6 fe ff ff       	call   80221d <syscall>
  802337:	83 c4 18             	add    $0x18,%esp
}
  80233a:	c9                   	leave  
  80233b:	c3                   	ret    

0080233c <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80233c:	55                   	push   %ebp
  80233d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80233f:	6a 00                	push   $0x0
  802341:	6a 00                	push   $0x0
  802343:	6a 00                	push   $0x0
  802345:	6a 00                	push   $0x0
  802347:	6a 00                	push   $0x0
  802349:	6a 0c                	push   $0xc
  80234b:	e8 cd fe ff ff       	call   80221d <syscall>
  802350:	83 c4 18             	add    $0x18,%esp
}
  802353:	c9                   	leave  
  802354:	c3                   	ret    

00802355 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802355:	55                   	push   %ebp
  802356:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802358:	6a 00                	push   $0x0
  80235a:	6a 00                	push   $0x0
  80235c:	6a 00                	push   $0x0
  80235e:	6a 00                	push   $0x0
  802360:	6a 00                	push   $0x0
  802362:	6a 0d                	push   $0xd
  802364:	e8 b4 fe ff ff       	call   80221d <syscall>
  802369:	83 c4 18             	add    $0x18,%esp
}
  80236c:	c9                   	leave  
  80236d:	c3                   	ret    

0080236e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80236e:	55                   	push   %ebp
  80236f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802371:	6a 00                	push   $0x0
  802373:	6a 00                	push   $0x0
  802375:	6a 00                	push   $0x0
  802377:	6a 00                	push   $0x0
  802379:	6a 00                	push   $0x0
  80237b:	6a 0e                	push   $0xe
  80237d:	e8 9b fe ff ff       	call   80221d <syscall>
  802382:	83 c4 18             	add    $0x18,%esp
}
  802385:	c9                   	leave  
  802386:	c3                   	ret    

00802387 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802387:	55                   	push   %ebp
  802388:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80238a:	6a 00                	push   $0x0
  80238c:	6a 00                	push   $0x0
  80238e:	6a 00                	push   $0x0
  802390:	6a 00                	push   $0x0
  802392:	6a 00                	push   $0x0
  802394:	6a 0f                	push   $0xf
  802396:	e8 82 fe ff ff       	call   80221d <syscall>
  80239b:	83 c4 18             	add    $0x18,%esp
}
  80239e:	c9                   	leave  
  80239f:	c3                   	ret    

008023a0 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8023a0:	55                   	push   %ebp
  8023a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8023a3:	6a 00                	push   $0x0
  8023a5:	6a 00                	push   $0x0
  8023a7:	6a 00                	push   $0x0
  8023a9:	6a 00                	push   $0x0
  8023ab:	ff 75 08             	pushl  0x8(%ebp)
  8023ae:	6a 10                	push   $0x10
  8023b0:	e8 68 fe ff ff       	call   80221d <syscall>
  8023b5:	83 c4 18             	add    $0x18,%esp
}
  8023b8:	c9                   	leave  
  8023b9:	c3                   	ret    

008023ba <sys_scarce_memory>:

void sys_scarce_memory()
{
  8023ba:	55                   	push   %ebp
  8023bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8023bd:	6a 00                	push   $0x0
  8023bf:	6a 00                	push   $0x0
  8023c1:	6a 00                	push   $0x0
  8023c3:	6a 00                	push   $0x0
  8023c5:	6a 00                	push   $0x0
  8023c7:	6a 11                	push   $0x11
  8023c9:	e8 4f fe ff ff       	call   80221d <syscall>
  8023ce:	83 c4 18             	add    $0x18,%esp
}
  8023d1:	90                   	nop
  8023d2:	c9                   	leave  
  8023d3:	c3                   	ret    

008023d4 <sys_cputc>:

void
sys_cputc(const char c)
{
  8023d4:	55                   	push   %ebp
  8023d5:	89 e5                	mov    %esp,%ebp
  8023d7:	83 ec 04             	sub    $0x4,%esp
  8023da:	8b 45 08             	mov    0x8(%ebp),%eax
  8023dd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8023e0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8023e4:	6a 00                	push   $0x0
  8023e6:	6a 00                	push   $0x0
  8023e8:	6a 00                	push   $0x0
  8023ea:	6a 00                	push   $0x0
  8023ec:	50                   	push   %eax
  8023ed:	6a 01                	push   $0x1
  8023ef:	e8 29 fe ff ff       	call   80221d <syscall>
  8023f4:	83 c4 18             	add    $0x18,%esp
}
  8023f7:	90                   	nop
  8023f8:	c9                   	leave  
  8023f9:	c3                   	ret    

008023fa <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8023fa:	55                   	push   %ebp
  8023fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8023fd:	6a 00                	push   $0x0
  8023ff:	6a 00                	push   $0x0
  802401:	6a 00                	push   $0x0
  802403:	6a 00                	push   $0x0
  802405:	6a 00                	push   $0x0
  802407:	6a 14                	push   $0x14
  802409:	e8 0f fe ff ff       	call   80221d <syscall>
  80240e:	83 c4 18             	add    $0x18,%esp
}
  802411:	90                   	nop
  802412:	c9                   	leave  
  802413:	c3                   	ret    

00802414 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802414:	55                   	push   %ebp
  802415:	89 e5                	mov    %esp,%ebp
  802417:	83 ec 04             	sub    $0x4,%esp
  80241a:	8b 45 10             	mov    0x10(%ebp),%eax
  80241d:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802420:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802423:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802427:	8b 45 08             	mov    0x8(%ebp),%eax
  80242a:	6a 00                	push   $0x0
  80242c:	51                   	push   %ecx
  80242d:	52                   	push   %edx
  80242e:	ff 75 0c             	pushl  0xc(%ebp)
  802431:	50                   	push   %eax
  802432:	6a 15                	push   $0x15
  802434:	e8 e4 fd ff ff       	call   80221d <syscall>
  802439:	83 c4 18             	add    $0x18,%esp
}
  80243c:	c9                   	leave  
  80243d:	c3                   	ret    

0080243e <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80243e:	55                   	push   %ebp
  80243f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802441:	8b 55 10             	mov    0x10(%ebp),%edx
  802444:	8b 45 0c             	mov    0xc(%ebp),%eax
  802447:	6a 00                	push   $0x0
  802449:	6a 00                	push   $0x0
  80244b:	52                   	push   %edx
  80244c:	50                   	push   %eax
  80244d:	ff 75 08             	pushl  0x8(%ebp)
  802450:	6a 16                	push   $0x16
  802452:	e8 c6 fd ff ff       	call   80221d <syscall>
  802457:	83 c4 18             	add    $0x18,%esp
}
  80245a:	c9                   	leave  
  80245b:	c3                   	ret    

0080245c <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80245c:	55                   	push   %ebp
  80245d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80245f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802462:	8b 45 08             	mov    0x8(%ebp),%eax
  802465:	6a 00                	push   $0x0
  802467:	6a 00                	push   $0x0
  802469:	6a 00                	push   $0x0
  80246b:	52                   	push   %edx
  80246c:	50                   	push   %eax
  80246d:	6a 17                	push   $0x17
  80246f:	e8 a9 fd ff ff       	call   80221d <syscall>
  802474:	83 c4 18             	add    $0x18,%esp
}
  802477:	c9                   	leave  
  802478:	c3                   	ret    

00802479 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802479:	55                   	push   %ebp
  80247a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80247c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80247f:	8b 45 08             	mov    0x8(%ebp),%eax
  802482:	6a 00                	push   $0x0
  802484:	6a 00                	push   $0x0
  802486:	6a 00                	push   $0x0
  802488:	52                   	push   %edx
  802489:	50                   	push   %eax
  80248a:	6a 18                	push   $0x18
  80248c:	e8 8c fd ff ff       	call   80221d <syscall>
  802491:	83 c4 18             	add    $0x18,%esp
}
  802494:	c9                   	leave  
  802495:	c3                   	ret    

00802496 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802496:	55                   	push   %ebp
  802497:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802499:	8b 45 08             	mov    0x8(%ebp),%eax
  80249c:	6a 00                	push   $0x0
  80249e:	ff 75 14             	pushl  0x14(%ebp)
  8024a1:	ff 75 10             	pushl  0x10(%ebp)
  8024a4:	ff 75 0c             	pushl  0xc(%ebp)
  8024a7:	50                   	push   %eax
  8024a8:	6a 19                	push   $0x19
  8024aa:	e8 6e fd ff ff       	call   80221d <syscall>
  8024af:	83 c4 18             	add    $0x18,%esp
}
  8024b2:	c9                   	leave  
  8024b3:	c3                   	ret    

008024b4 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8024b4:	55                   	push   %ebp
  8024b5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8024b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ba:	6a 00                	push   $0x0
  8024bc:	6a 00                	push   $0x0
  8024be:	6a 00                	push   $0x0
  8024c0:	6a 00                	push   $0x0
  8024c2:	50                   	push   %eax
  8024c3:	6a 1a                	push   $0x1a
  8024c5:	e8 53 fd ff ff       	call   80221d <syscall>
  8024ca:	83 c4 18             	add    $0x18,%esp
}
  8024cd:	90                   	nop
  8024ce:	c9                   	leave  
  8024cf:	c3                   	ret    

008024d0 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8024d0:	55                   	push   %ebp
  8024d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8024d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8024d6:	6a 00                	push   $0x0
  8024d8:	6a 00                	push   $0x0
  8024da:	6a 00                	push   $0x0
  8024dc:	6a 00                	push   $0x0
  8024de:	50                   	push   %eax
  8024df:	6a 1b                	push   $0x1b
  8024e1:	e8 37 fd ff ff       	call   80221d <syscall>
  8024e6:	83 c4 18             	add    $0x18,%esp
}
  8024e9:	c9                   	leave  
  8024ea:	c3                   	ret    

008024eb <sys_getenvid>:

int32 sys_getenvid(void)
{
  8024eb:	55                   	push   %ebp
  8024ec:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8024ee:	6a 00                	push   $0x0
  8024f0:	6a 00                	push   $0x0
  8024f2:	6a 00                	push   $0x0
  8024f4:	6a 00                	push   $0x0
  8024f6:	6a 00                	push   $0x0
  8024f8:	6a 05                	push   $0x5
  8024fa:	e8 1e fd ff ff       	call   80221d <syscall>
  8024ff:	83 c4 18             	add    $0x18,%esp
}
  802502:	c9                   	leave  
  802503:	c3                   	ret    

00802504 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802504:	55                   	push   %ebp
  802505:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802507:	6a 00                	push   $0x0
  802509:	6a 00                	push   $0x0
  80250b:	6a 00                	push   $0x0
  80250d:	6a 00                	push   $0x0
  80250f:	6a 00                	push   $0x0
  802511:	6a 06                	push   $0x6
  802513:	e8 05 fd ff ff       	call   80221d <syscall>
  802518:	83 c4 18             	add    $0x18,%esp
}
  80251b:	c9                   	leave  
  80251c:	c3                   	ret    

0080251d <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80251d:	55                   	push   %ebp
  80251e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802520:	6a 00                	push   $0x0
  802522:	6a 00                	push   $0x0
  802524:	6a 00                	push   $0x0
  802526:	6a 00                	push   $0x0
  802528:	6a 00                	push   $0x0
  80252a:	6a 07                	push   $0x7
  80252c:	e8 ec fc ff ff       	call   80221d <syscall>
  802531:	83 c4 18             	add    $0x18,%esp
}
  802534:	c9                   	leave  
  802535:	c3                   	ret    

00802536 <sys_exit_env>:


void sys_exit_env(void)
{
  802536:	55                   	push   %ebp
  802537:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802539:	6a 00                	push   $0x0
  80253b:	6a 00                	push   $0x0
  80253d:	6a 00                	push   $0x0
  80253f:	6a 00                	push   $0x0
  802541:	6a 00                	push   $0x0
  802543:	6a 1c                	push   $0x1c
  802545:	e8 d3 fc ff ff       	call   80221d <syscall>
  80254a:	83 c4 18             	add    $0x18,%esp
}
  80254d:	90                   	nop
  80254e:	c9                   	leave  
  80254f:	c3                   	ret    

00802550 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802550:	55                   	push   %ebp
  802551:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802553:	6a 00                	push   $0x0
  802555:	6a 00                	push   $0x0
  802557:	ff 75 10             	pushl  0x10(%ebp)
  80255a:	ff 75 0c             	pushl  0xc(%ebp)
  80255d:	ff 75 08             	pushl  0x8(%ebp)
  802560:	6a 13                	push   $0x13
  802562:	e8 b6 fc ff ff       	call   80221d <syscall>
  802567:	83 c4 18             	add    $0x18,%esp
	return ;
  80256a:	90                   	nop
}
  80256b:	c9                   	leave  
  80256c:	c3                   	ret    

0080256d <sys_rcr2>:
uint32 sys_rcr2()
{
  80256d:	55                   	push   %ebp
  80256e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802570:	6a 00                	push   $0x0
  802572:	6a 00                	push   $0x0
  802574:	6a 00                	push   $0x0
  802576:	6a 00                	push   $0x0
  802578:	6a 00                	push   $0x0
  80257a:	6a 1e                	push   $0x1e
  80257c:	e8 9c fc ff ff       	call   80221d <syscall>
  802581:	83 c4 18             	add    $0x18,%esp
}
  802584:	c9                   	leave  
  802585:	c3                   	ret    

00802586 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802586:	55                   	push   %ebp
  802587:	89 e5                	mov    %esp,%ebp
  802589:	83 ec 04             	sub    $0x4,%esp
  80258c:	8b 45 08             	mov    0x8(%ebp),%eax
  80258f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802592:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802596:	6a 00                	push   $0x0
  802598:	6a 00                	push   $0x0
  80259a:	6a 00                	push   $0x0
  80259c:	6a 00                	push   $0x0
  80259e:	50                   	push   %eax
  80259f:	6a 1f                	push   $0x1f
  8025a1:	e8 77 fc ff ff       	call   80221d <syscall>
  8025a6:	83 c4 18             	add    $0x18,%esp
	return ;
  8025a9:	90                   	nop
}
  8025aa:	c9                   	leave  
  8025ab:	c3                   	ret    

008025ac <rsttst>:
void rsttst()
{
  8025ac:	55                   	push   %ebp
  8025ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8025af:	6a 00                	push   $0x0
  8025b1:	6a 00                	push   $0x0
  8025b3:	6a 00                	push   $0x0
  8025b5:	6a 00                	push   $0x0
  8025b7:	6a 00                	push   $0x0
  8025b9:	6a 21                	push   $0x21
  8025bb:	e8 5d fc ff ff       	call   80221d <syscall>
  8025c0:	83 c4 18             	add    $0x18,%esp
	return ;
  8025c3:	90                   	nop
}
  8025c4:	c9                   	leave  
  8025c5:	c3                   	ret    

008025c6 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8025c6:	55                   	push   %ebp
  8025c7:	89 e5                	mov    %esp,%ebp
  8025c9:	83 ec 04             	sub    $0x4,%esp
  8025cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8025cf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8025d2:	8b 55 18             	mov    0x18(%ebp),%edx
  8025d5:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025d9:	52                   	push   %edx
  8025da:	50                   	push   %eax
  8025db:	ff 75 10             	pushl  0x10(%ebp)
  8025de:	ff 75 0c             	pushl  0xc(%ebp)
  8025e1:	ff 75 08             	pushl  0x8(%ebp)
  8025e4:	6a 20                	push   $0x20
  8025e6:	e8 32 fc ff ff       	call   80221d <syscall>
  8025eb:	83 c4 18             	add    $0x18,%esp
	return ;
  8025ee:	90                   	nop
}
  8025ef:	c9                   	leave  
  8025f0:	c3                   	ret    

008025f1 <chktst>:
void chktst(uint32 n)
{
  8025f1:	55                   	push   %ebp
  8025f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8025f4:	6a 00                	push   $0x0
  8025f6:	6a 00                	push   $0x0
  8025f8:	6a 00                	push   $0x0
  8025fa:	6a 00                	push   $0x0
  8025fc:	ff 75 08             	pushl  0x8(%ebp)
  8025ff:	6a 22                	push   $0x22
  802601:	e8 17 fc ff ff       	call   80221d <syscall>
  802606:	83 c4 18             	add    $0x18,%esp
	return ;
  802609:	90                   	nop
}
  80260a:	c9                   	leave  
  80260b:	c3                   	ret    

0080260c <inctst>:

void inctst()
{
  80260c:	55                   	push   %ebp
  80260d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80260f:	6a 00                	push   $0x0
  802611:	6a 00                	push   $0x0
  802613:	6a 00                	push   $0x0
  802615:	6a 00                	push   $0x0
  802617:	6a 00                	push   $0x0
  802619:	6a 23                	push   $0x23
  80261b:	e8 fd fb ff ff       	call   80221d <syscall>
  802620:	83 c4 18             	add    $0x18,%esp
	return ;
  802623:	90                   	nop
}
  802624:	c9                   	leave  
  802625:	c3                   	ret    

00802626 <gettst>:
uint32 gettst()
{
  802626:	55                   	push   %ebp
  802627:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802629:	6a 00                	push   $0x0
  80262b:	6a 00                	push   $0x0
  80262d:	6a 00                	push   $0x0
  80262f:	6a 00                	push   $0x0
  802631:	6a 00                	push   $0x0
  802633:	6a 24                	push   $0x24
  802635:	e8 e3 fb ff ff       	call   80221d <syscall>
  80263a:	83 c4 18             	add    $0x18,%esp
}
  80263d:	c9                   	leave  
  80263e:	c3                   	ret    

0080263f <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80263f:	55                   	push   %ebp
  802640:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802642:	6a 00                	push   $0x0
  802644:	6a 00                	push   $0x0
  802646:	6a 00                	push   $0x0
  802648:	6a 00                	push   $0x0
  80264a:	6a 00                	push   $0x0
  80264c:	6a 25                	push   $0x25
  80264e:	e8 ca fb ff ff       	call   80221d <syscall>
  802653:	83 c4 18             	add    $0x18,%esp
  802656:	a3 48 40 90 00       	mov    %eax,0x904048
	return uheapPlaceStrategy ;
  80265b:	a1 48 40 90 00       	mov    0x904048,%eax
}
  802660:	c9                   	leave  
  802661:	c3                   	ret    

00802662 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802662:	55                   	push   %ebp
  802663:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802665:	8b 45 08             	mov    0x8(%ebp),%eax
  802668:	a3 48 40 90 00       	mov    %eax,0x904048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80266d:	6a 00                	push   $0x0
  80266f:	6a 00                	push   $0x0
  802671:	6a 00                	push   $0x0
  802673:	6a 00                	push   $0x0
  802675:	ff 75 08             	pushl  0x8(%ebp)
  802678:	6a 26                	push   $0x26
  80267a:	e8 9e fb ff ff       	call   80221d <syscall>
  80267f:	83 c4 18             	add    $0x18,%esp
	return ;
  802682:	90                   	nop
}
  802683:	c9                   	leave  
  802684:	c3                   	ret    

00802685 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802685:	55                   	push   %ebp
  802686:	89 e5                	mov    %esp,%ebp
  802688:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802689:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80268c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80268f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802692:	8b 45 08             	mov    0x8(%ebp),%eax
  802695:	6a 00                	push   $0x0
  802697:	53                   	push   %ebx
  802698:	51                   	push   %ecx
  802699:	52                   	push   %edx
  80269a:	50                   	push   %eax
  80269b:	6a 27                	push   $0x27
  80269d:	e8 7b fb ff ff       	call   80221d <syscall>
  8026a2:	83 c4 18             	add    $0x18,%esp
}
  8026a5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8026a8:	c9                   	leave  
  8026a9:	c3                   	ret    

008026aa <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8026aa:	55                   	push   %ebp
  8026ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8026ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b3:	6a 00                	push   $0x0
  8026b5:	6a 00                	push   $0x0
  8026b7:	6a 00                	push   $0x0
  8026b9:	52                   	push   %edx
  8026ba:	50                   	push   %eax
  8026bb:	6a 28                	push   $0x28
  8026bd:	e8 5b fb ff ff       	call   80221d <syscall>
  8026c2:	83 c4 18             	add    $0x18,%esp
}
  8026c5:	c9                   	leave  
  8026c6:	c3                   	ret    

008026c7 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8026c7:	55                   	push   %ebp
  8026c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8026ca:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8026cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d3:	6a 00                	push   $0x0
  8026d5:	51                   	push   %ecx
  8026d6:	ff 75 10             	pushl  0x10(%ebp)
  8026d9:	52                   	push   %edx
  8026da:	50                   	push   %eax
  8026db:	6a 29                	push   $0x29
  8026dd:	e8 3b fb ff ff       	call   80221d <syscall>
  8026e2:	83 c4 18             	add    $0x18,%esp
}
  8026e5:	c9                   	leave  
  8026e6:	c3                   	ret    

008026e7 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8026e7:	55                   	push   %ebp
  8026e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8026ea:	6a 00                	push   $0x0
  8026ec:	6a 00                	push   $0x0
  8026ee:	ff 75 10             	pushl  0x10(%ebp)
  8026f1:	ff 75 0c             	pushl  0xc(%ebp)
  8026f4:	ff 75 08             	pushl  0x8(%ebp)
  8026f7:	6a 12                	push   $0x12
  8026f9:	e8 1f fb ff ff       	call   80221d <syscall>
  8026fe:	83 c4 18             	add    $0x18,%esp
	return ;
  802701:	90                   	nop
}
  802702:	c9                   	leave  
  802703:	c3                   	ret    

00802704 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802704:	55                   	push   %ebp
  802705:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802707:	8b 55 0c             	mov    0xc(%ebp),%edx
  80270a:	8b 45 08             	mov    0x8(%ebp),%eax
  80270d:	6a 00                	push   $0x0
  80270f:	6a 00                	push   $0x0
  802711:	6a 00                	push   $0x0
  802713:	52                   	push   %edx
  802714:	50                   	push   %eax
  802715:	6a 2a                	push   $0x2a
  802717:	e8 01 fb ff ff       	call   80221d <syscall>
  80271c:	83 c4 18             	add    $0x18,%esp
	return;
  80271f:	90                   	nop
}
  802720:	c9                   	leave  
  802721:	c3                   	ret    

00802722 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802722:	55                   	push   %ebp
  802723:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802725:	6a 00                	push   $0x0
  802727:	6a 00                	push   $0x0
  802729:	6a 00                	push   $0x0
  80272b:	6a 00                	push   $0x0
  80272d:	6a 00                	push   $0x0
  80272f:	6a 2b                	push   $0x2b
  802731:	e8 e7 fa ff ff       	call   80221d <syscall>
  802736:	83 c4 18             	add    $0x18,%esp
}
  802739:	c9                   	leave  
  80273a:	c3                   	ret    

0080273b <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80273b:	55                   	push   %ebp
  80273c:	89 e5                	mov    %esp,%ebp
  80273e:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802741:	83 ec 04             	sub    $0x4,%esp
  802744:	68 16 3b 80 00       	push   $0x803b16
  802749:	68 0a 01 00 00       	push   $0x10a
  80274e:	68 26 3b 80 00       	push   $0x803b26
  802753:	e8 d9 08 00 00       	call   803031 <_panic>

00802758 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802758:	55                   	push   %ebp
  802759:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80275b:	6a 00                	push   $0x0
  80275d:	6a 00                	push   $0x0
  80275f:	6a 00                	push   $0x0
  802761:	ff 75 0c             	pushl  0xc(%ebp)
  802764:	ff 75 08             	pushl  0x8(%ebp)
  802767:	6a 33                	push   $0x33
  802769:	e8 af fa ff ff       	call   80221d <syscall>
  80276e:	83 c4 18             	add    $0x18,%esp
	return;
  802771:	90                   	nop
}
  802772:	c9                   	leave  
  802773:	c3                   	ret    

00802774 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802774:	55                   	push   %ebp
  802775:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802777:	6a 00                	push   $0x0
  802779:	6a 00                	push   $0x0
  80277b:	6a 00                	push   $0x0
  80277d:	ff 75 0c             	pushl  0xc(%ebp)
  802780:	ff 75 08             	pushl  0x8(%ebp)
  802783:	6a 34                	push   $0x34
  802785:	e8 93 fa ff ff       	call   80221d <syscall>
  80278a:	83 c4 18             	add    $0x18,%esp
	return ;
  80278d:	90                   	nop
}
  80278e:	c9                   	leave  
  80278f:	c3                   	ret    

00802790 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802790:	55                   	push   %ebp
  802791:	89 e5                	mov    %esp,%ebp
  802793:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802796:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80279d:	eb 36                	jmp    8027d5 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80279f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027a2:	c1 e0 04             	shl    $0x4,%eax
  8027a5:	05 60 40 90 00       	add    $0x904060,%eax
  8027aa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8027b0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027b3:	c1 e0 04             	shl    $0x4,%eax
  8027b6:	05 64 40 90 00       	add    $0x904064,%eax
  8027bb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8027c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027c4:	c1 e0 04             	shl    $0x4,%eax
  8027c7:	05 6c 40 90 00       	add    $0x90406c,%eax
  8027cc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8027d2:	ff 45 fc             	incl   -0x4(%ebp)
  8027d5:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8027d9:	7e c4                	jle    80279f <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8027db:	90                   	nop
  8027dc:	c9                   	leave  
  8027dd:	c3                   	ret    

008027de <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8027de:	55                   	push   %ebp
  8027df:	89 e5                	mov    %esp,%ebp
  8027e1:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027e4:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8027eb:	eb 24                	jmp    802811 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8027ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027f0:	c1 e0 04             	shl    $0x4,%eax
  8027f3:	05 6c 40 90 00       	add    $0x90406c,%eax
  8027f8:	8b 00                	mov    (%eax),%eax
  8027fa:	83 ec 04             	sub    $0x4,%esp
  8027fd:	50                   	push   %eax
  8027fe:	ff 75 f4             	pushl  -0xc(%ebp)
  802801:	68 34 3b 80 00       	push   $0x803b34
  802806:	e8 c8 dc ff ff       	call   8004d3 <cprintf>
  80280b:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80280e:	ff 45 f4             	incl   -0xc(%ebp)
  802811:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802815:	7e d6                	jle    8027ed <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802817:	90                   	nop
  802818:	c9                   	leave  
  802819:	c3                   	ret    

0080281a <get_block_size>:
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va) {
  80281a:	55                   	push   %ebp
  80281b:	89 e5                	mov    %esp,%ebp
  80281d:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	//panic("get_block_size() not implemented");
    if (va == NULL) return 0;
  802820:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802824:	75 07                	jne    80282d <get_block_size+0x13>
  802826:	b8 00 00 00 00       	mov    $0x0,%eax
  80282b:	eb 1c                	jmp    802849 <get_block_size+0x2f>
    struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  80282d:	8b 45 08             	mov    0x8(%ebp),%eax
  802830:	83 e8 0a             	sub    $0xa,%eax
  802833:	89 45 fc             	mov    %eax,-0x4(%ebp)
    return BLOCK_SIZE(block->level);
  802836:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802839:	8a 00                	mov    (%eax),%al
  80283b:	0f b6 c0             	movzbl %al,%eax
  80283e:	ba 01 00 00 00       	mov    $0x1,%edx
  802843:	88 c1                	mov    %al,%cl
  802845:	d3 e2                	shl    %cl,%edx
  802847:	89 d0                	mov    %edx,%eax
}
  802849:	c9                   	leave  
  80284a:	c3                   	ret    

0080284b <alloc_block>:

//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize) {
  80284b:	55                   	push   %ebp
  80284c:	89 e5                	mov    %esp,%ebp
  80284e:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
  802851:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802855:	74 09                	je     802860 <alloc_block+0x15>
  802857:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  80285e:	76 0a                	jbe    80286a <alloc_block+0x1f>
  802860:	b8 00 00 00 00       	mov    $0x0,%eax
  802865:	e9 45 03 00 00       	jmp    802baf <alloc_block+0x364>
	uint32 totalSize =requiredSize +META_DATA_SIZE;
  80286a:	8b 45 08             	mov    0x8(%ebp),%eax
  80286d:	83 c0 0a             	add    $0xa,%eax
  802870:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  802873:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
  802877:	eb 1b                	jmp    802894 <alloc_block+0x49>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  802879:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  80287d:	ba 01 00 00 00       	mov    $0x1,%edx
  802882:	88 c1                	mov    %al,%cl
  802884:	d3 e2                	shl    %cl,%edx
  802886:	89 d0                	mov    %edx,%eax
  802888:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80288b:	73 0f                	jae    80289c <alloc_block+0x51>
	//Comment the following line
	//panic("alloc_block() not implemented");
	if (requiredSize==0|| requiredSize> DYN_ALLOC_MAX_BLOCK_SIZE -META_DATA_SIZE)return NULL;
	uint32 totalSize =requiredSize +META_DATA_SIZE;
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
  80288d:	8a 45 f7             	mov    -0x9(%ebp),%al
  802890:	40                   	inc    %eax
  802891:	88 45 f7             	mov    %al,-0x9(%ebp)
  802894:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  802898:	76 df                	jbe    802879 <alloc_block+0x2e>
  80289a:	eb 01                	jmp    80289d <alloc_block+0x52>
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
  80289c:	90                   	nop
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
  80289d:	80 7d f7 0b          	cmpb   $0xb,-0x9(%ebp)
  8028a1:	76 0a                	jbe    8028ad <alloc_block+0x62>
  8028a3:	b8 00 00 00 00       	mov    $0x0,%eax
  8028a8:	e9 02 03 00 00       	jmp    802baf <alloc_block+0x364>
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8028ad:	8a 45 f7             	mov    -0x9(%ebp),%al
  8028b0:	88 45 f6             	mov    %al,-0xa(%ebp)
  8028b3:	eb 19                	jmp    8028ce <alloc_block+0x83>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8028b5:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8028b9:	c1 e0 04             	shl    $0x4,%eax
  8028bc:	05 60 40 90 00       	add    $0x904060,%eax
  8028c1:	8b 00                	mov    (%eax),%eax
  8028c3:	85 c0                	test   %eax,%eax
  8028c5:	75 0f                	jne    8028d6 <alloc_block+0x8b>
	uint8 wanted_level;
	for (wanted_level =BUDDY_LOWER_LEVEL;wanted_level<=BUDDY_UPPER_LEVEL;wanted_level++) {
		if (BLOCK_SIZE(wanted_level) >=totalSize) break;}
	if (wanted_level >BUDDY_UPPER_LEVEL) return NULL;
	uint8 foundLevel;
	for (foundLevel =wanted_level;foundLevel <=BUDDY_UPPER_LEVEL;foundLevel++) {
  8028c7:	8a 45 f6             	mov    -0xa(%ebp),%al
  8028ca:	40                   	inc    %eax
  8028cb:	88 45 f6             	mov    %al,-0xa(%ebp)
  8028ce:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8028d2:	76 e1                	jbe    8028b5 <alloc_block+0x6a>
  8028d4:	eb 01                	jmp    8028d7 <alloc_block+0x8c>
	        if (!LIST_EMPTY(&freeBlockLists[foundLevel])) break;}
  8028d6:	90                   	nop

	if (foundLevel >BUDDY_UPPER_LEVEL) {
  8028d7:	80 7d f6 0b          	cmpb   $0xb,-0xa(%ebp)
  8028db:	0f 86 0b 01 00 00    	jbe    8029ec <alloc_block+0x1a1>
		void *page =create_buddy_space();
  8028e1:	e8 19 ed ff ff       	call   8015ff <create_buddy_space>
  8028e6:	89 45 e8             	mov    %eax,-0x18(%ebp)

	    if (page ==NULL) return NULL;
  8028e9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8028ed:	75 0a                	jne    8028f9 <alloc_block+0xae>
  8028ef:	b8 00 00 00 00       	mov    $0x0,%eax
  8028f4:	e9 b6 02 00 00       	jmp    802baf <alloc_block+0x364>

	    struct BlockMetaData *left =(struct BlockMetaData *)page;
  8028f9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028fc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8*)page+BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  8028ff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802902:	05 00 08 00 00       	add    $0x800,%eax
  802907:	89 45 e0             	mov    %eax,-0x20(%ebp)
	    left->level =BUDDY_UPPER_LEVEL;
  80290a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80290d:	c6 00 0b             	movb   $0xb,(%eax)
	    left->is_free =1;
  802910:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802913:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =BUDDY_UPPER_LEVEL;
  802917:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80291a:	c6 00 0b             	movb   $0xb,(%eax)
	    right->is_free =1;
  80291d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802920:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],left);
  802924:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802928:	75 14                	jne    80293e <alloc_block+0xf3>
  80292a:	83 ec 04             	sub    $0x4,%esp
  80292d:	68 44 3b 80 00       	push   $0x803b44
  802932:	6a 55                	push   $0x55
  802934:	68 67 3b 80 00       	push   $0x803b67
  802939:	e8 f3 06 00 00       	call   803031 <_panic>
  80293e:	8b 15 10 41 90 00    	mov    0x904110,%edx
  802944:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802947:	89 50 02             	mov    %edx,0x2(%eax)
  80294a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294d:	8b 40 02             	mov    0x2(%eax),%eax
  802950:	85 c0                	test   %eax,%eax
  802952:	74 0d                	je     802961 <alloc_block+0x116>
  802954:	a1 10 41 90 00       	mov    0x904110,%eax
  802959:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80295c:	89 50 06             	mov    %edx,0x6(%eax)
  80295f:	eb 08                	jmp    802969 <alloc_block+0x11e>
  802961:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802964:	a3 14 41 90 00       	mov    %eax,0x904114
  802969:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80296c:	a3 10 41 90 00       	mov    %eax,0x904110
  802971:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802974:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80297b:	a1 1c 41 90 00       	mov    0x90411c,%eax
  802980:	40                   	inc    %eax
  802981:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
  802986:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80298a:	75 14                	jne    8029a0 <alloc_block+0x155>
  80298c:	83 ec 04             	sub    $0x4,%esp
  80298f:	68 44 3b 80 00       	push   $0x803b44
  802994:	6a 56                	push   $0x56
  802996:	68 67 3b 80 00       	push   $0x803b67
  80299b:	e8 91 06 00 00       	call   803031 <_panic>
  8029a0:	8b 15 10 41 90 00    	mov    0x904110,%edx
  8029a6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029a9:	89 50 02             	mov    %edx,0x2(%eax)
  8029ac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029af:	8b 40 02             	mov    0x2(%eax),%eax
  8029b2:	85 c0                	test   %eax,%eax
  8029b4:	74 0d                	je     8029c3 <alloc_block+0x178>
  8029b6:	a1 10 41 90 00       	mov    0x904110,%eax
  8029bb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8029be:	89 50 06             	mov    %edx,0x6(%eax)
  8029c1:	eb 08                	jmp    8029cb <alloc_block+0x180>
  8029c3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029c6:	a3 14 41 90 00       	mov    %eax,0x904114
  8029cb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029ce:	a3 10 41 90 00       	mov    %eax,0x904110
  8029d3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029d6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029dd:	a1 1c 41 90 00       	mov    0x90411c,%eax
  8029e2:	40                   	inc    %eax
  8029e3:	a3 1c 41 90 00       	mov    %eax,0x90411c
	    foundLevel =BUDDY_UPPER_LEVEL;}
  8029e8:	c6 45 f6 0b          	movb   $0xb,-0xa(%ebp)

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
  8029ec:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  8029f0:	c1 e0 04             	shl    $0x4,%eax
  8029f3:	05 60 40 90 00       	add    $0x904060,%eax
  8029f8:	8b 00                	mov    (%eax),%eax
  8029fa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
  8029fd:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a01:	75 14                	jne    802a17 <alloc_block+0x1cc>
  802a03:	83 ec 04             	sub    $0x4,%esp
  802a06:	68 7f 3b 80 00       	push   $0x803b7f
  802a0b:	6a 5a                	push   $0x5a
  802a0d:	68 67 3b 80 00       	push   $0x803b67
  802a12:	e8 1a 06 00 00       	call   803031 <_panic>
  802a17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a1a:	8b 40 02             	mov    0x2(%eax),%eax
  802a1d:	85 c0                	test   %eax,%eax
  802a1f:	74 11                	je     802a32 <alloc_block+0x1e7>
  802a21:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a24:	8b 40 02             	mov    0x2(%eax),%eax
  802a27:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a2a:	8b 52 06             	mov    0x6(%edx),%edx
  802a2d:	89 50 06             	mov    %edx,0x6(%eax)
  802a30:	eb 15                	jmp    802a47 <alloc_block+0x1fc>
  802a32:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802a36:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a39:	8b 40 06             	mov    0x6(%eax),%eax
  802a3c:	c1 e2 04             	shl    $0x4,%edx
  802a3f:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802a45:	89 02                	mov    %eax,(%edx)
  802a47:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a4a:	8b 40 06             	mov    0x6(%eax),%eax
  802a4d:	85 c0                	test   %eax,%eax
  802a4f:	74 11                	je     802a62 <alloc_block+0x217>
  802a51:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a54:	8b 40 06             	mov    0x6(%eax),%eax
  802a57:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a5a:	8b 52 02             	mov    0x2(%edx),%edx
  802a5d:	89 50 02             	mov    %edx,0x2(%eax)
  802a60:	eb 15                	jmp    802a77 <alloc_block+0x22c>
  802a62:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
  802a66:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a69:	8b 40 02             	mov    0x2(%eax),%eax
  802a6c:	c1 e2 04             	shl    $0x4,%edx
  802a6f:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802a75:	89 02                	mov    %eax,(%edx)
  802a77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a7a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a84:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a8b:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802a8f:	89 c2                	mov    %eax,%edx
  802a91:	c1 e2 04             	shl    $0x4,%edx
  802a94:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802a9a:	8b 12                	mov    (%edx),%edx
  802a9c:	4a                   	dec    %edx
  802a9d:	c1 e0 04             	shl    $0x4,%eax
  802aa0:	05 6c 40 90 00       	add    $0x90406c,%eax
  802aa5:	89 10                	mov    %edx,(%eax)
	while (foundLevel > wanted_level) {
  802aa7:	e9 e2 00 00 00       	jmp    802b8e <alloc_block+0x343>
		foundLevel--;
  802aac:	8a 45 f6             	mov    -0xa(%ebp),%al
  802aaf:	48                   	dec    %eax
  802ab0:	88 45 f6             	mov    %al,-0xa(%ebp)
	    struct BlockMetaData *left = block;
  802ab3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ab6:	89 45 dc             	mov    %eax,-0x24(%ebp)
	    struct BlockMetaData *right =(struct BlockMetaData *)((uint8 *)block +BLOCK_SIZE(foundLevel));
  802ab9:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802abd:	ba 01 00 00 00       	mov    $0x1,%edx
  802ac2:	88 c1                	mov    %al,%cl
  802ac4:	d3 e2                	shl    %cl,%edx
  802ac6:	89 d0                	mov    %edx,%eax
  802ac8:	89 c2                	mov    %eax,%edx
  802aca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802acd:	01 d0                	add    %edx,%eax
  802acf:	89 45 d8             	mov    %eax,-0x28(%ebp)
	    left->level =foundLevel;
  802ad2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ad5:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802ad8:	88 10                	mov    %dl,(%eax)
	    left->is_free=1;
  802ada:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802add:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    right->level =foundLevel;
  802ae1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ae4:	8a 55 f6             	mov    -0xa(%ebp),%dl
  802ae7:	88 10                	mov    %dl,(%eax)
	    right->is_free =1;
  802ae9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802aec:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
  802af0:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  802af4:	75 14                	jne    802b0a <alloc_block+0x2bf>
  802af6:	83 ec 04             	sub    $0x4,%esp
  802af9:	68 44 3b 80 00       	push   $0x803b44
  802afe:	6a 63                	push   $0x63
  802b00:	68 67 3b 80 00       	push   $0x803b67
  802b05:	e8 27 05 00 00       	call   803031 <_panic>
  802b0a:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b0e:	c1 e0 04             	shl    $0x4,%eax
  802b11:	05 60 40 90 00       	add    $0x904060,%eax
  802b16:	8b 10                	mov    (%eax),%edx
  802b18:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b1b:	89 50 02             	mov    %edx,0x2(%eax)
  802b1e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b21:	8b 40 02             	mov    0x2(%eax),%eax
  802b24:	85 c0                	test   %eax,%eax
  802b26:	74 16                	je     802b3e <alloc_block+0x2f3>
  802b28:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b2c:	c1 e0 04             	shl    $0x4,%eax
  802b2f:	05 60 40 90 00       	add    $0x904060,%eax
  802b34:	8b 00                	mov    (%eax),%eax
  802b36:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802b39:	89 50 06             	mov    %edx,0x6(%eax)
  802b3c:	eb 12                	jmp    802b50 <alloc_block+0x305>
  802b3e:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b42:	c1 e0 04             	shl    $0x4,%eax
  802b45:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802b4b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b4e:	89 02                	mov    %eax,(%edx)
  802b50:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b54:	c1 e0 04             	shl    $0x4,%eax
  802b57:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802b5d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b60:	89 02                	mov    %eax,(%edx)
  802b62:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b65:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b6c:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
  802b70:	89 c2                	mov    %eax,%edx
  802b72:	c1 e2 04             	shl    $0x4,%edx
  802b75:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802b7b:	8b 12                	mov    (%edx),%edx
  802b7d:	42                   	inc    %edx
  802b7e:	c1 e0 04             	shl    $0x4,%eax
  802b81:	05 6c 40 90 00       	add    $0x90406c,%eax
  802b86:	89 10                	mov    %edx,(%eax)
	    block =left;
  802b88:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b8b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	    LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],right);
	    foundLevel =BUDDY_UPPER_LEVEL;}

	struct BlockMetaData *block =LIST_FIRST(&freeBlockLists[foundLevel]);
	LIST_REMOVE(&freeBlockLists[foundLevel], block);
	while (foundLevel > wanted_level) {
  802b8e:	8a 45 f6             	mov    -0xa(%ebp),%al
  802b91:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802b94:	0f 87 12 ff ff ff    	ja     802aac <alloc_block+0x261>
	    right->level =foundLevel;
	    right->is_free =1;
	    LIST_INSERT_HEAD(&freeBlockLists[foundLevel],right);
	    block =left;
	}
	block->level =wanted_level;
  802b9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b9d:	8a 55 f7             	mov    -0x9(%ebp),%dl
  802ba0:	88 10                	mov    %dl,(%eax)
	block->is_free =0;
  802ba2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ba5:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	return (void*)((uint8*)block +META_DATA_SIZE);
  802ba9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bac:	83 c0 0a             	add    $0xa,%eax
}
  802baf:	c9                   	leave  
  802bb0:	c3                   	ret    

00802bb1 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va) {
  802bb1:	55                   	push   %ebp
  802bb2:	89 e5                	mov    %esp,%ebp
  802bb4:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802bb7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bbb:	0f 84 3c 02 00 00    	je     802dfd <free_block+0x24c>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
  802bc1:	8b 45 08             	mov    0x8(%ebp),%eax
  802bc4:	83 e8 0a             	sub    $0xa,%eax
  802bc7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(block->is_free ==1) return;
  802bca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bcd:	8a 40 01             	mov    0x1(%eax),%al
  802bd0:	3c 01                	cmp    $0x1,%al
  802bd2:	0f 84 28 02 00 00    	je     802e00 <free_block+0x24f>
	while(block->level <=BUDDY_UPPER_LEVEL){
  802bd8:	e9 5b 01 00 00       	jmp    802d38 <free_block+0x187>
		uint32 buddy_addr=(uint32)block ^BLOCK_SIZE(block->level);
  802bdd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802be0:	8a 00                	mov    (%eax),%al
  802be2:	0f b6 c0             	movzbl %al,%eax
  802be5:	ba 01 00 00 00       	mov    $0x1,%edx
  802bea:	88 c1                	mov    %al,%cl
  802bec:	d3 e2                	shl    %cl,%edx
  802bee:	89 d0                	mov    %edx,%eax
  802bf0:	89 c2                	mov    %eax,%edx
  802bf2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bf5:	31 d0                	xor    %edx,%eax
  802bf7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_addr;
  802bfa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bfd:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if(!buddy->is_free || buddy->level !=block->level) break;
  802c00:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c03:	8a 40 01             	mov    0x1(%eax),%al
  802c06:	84 c0                	test   %al,%al
  802c08:	0f 84 37 01 00 00    	je     802d45 <free_block+0x194>
  802c0e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c11:	8a 10                	mov    (%eax),%dl
  802c13:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c16:	8a 00                	mov    (%eax),%al
  802c18:	38 c2                	cmp    %al,%dl
  802c1a:	0f 85 25 01 00 00    	jne    802d45 <free_block+0x194>
		LIST_REMOVE(&(freeBlockLists[buddy->level]),buddy);
  802c20:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802c24:	75 14                	jne    802c3a <free_block+0x89>
  802c26:	83 ec 04             	sub    $0x4,%esp
  802c29:	68 7f 3b 80 00       	push   $0x803b7f
  802c2e:	6a 7a                	push   $0x7a
  802c30:	68 67 3b 80 00       	push   $0x803b67
  802c35:	e8 f7 03 00 00       	call   803031 <_panic>
  802c3a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c3d:	8b 40 02             	mov    0x2(%eax),%eax
  802c40:	85 c0                	test   %eax,%eax
  802c42:	74 11                	je     802c55 <free_block+0xa4>
  802c44:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c47:	8b 40 02             	mov    0x2(%eax),%eax
  802c4a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c4d:	8b 52 06             	mov    0x6(%edx),%edx
  802c50:	89 50 06             	mov    %edx,0x6(%eax)
  802c53:	eb 19                	jmp    802c6e <free_block+0xbd>
  802c55:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c58:	8a 00                	mov    (%eax),%al
  802c5a:	0f b6 d0             	movzbl %al,%edx
  802c5d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c60:	8b 40 06             	mov    0x6(%eax),%eax
  802c63:	c1 e2 04             	shl    $0x4,%edx
  802c66:	81 c2 64 40 90 00    	add    $0x904064,%edx
  802c6c:	89 02                	mov    %eax,(%edx)
  802c6e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c71:	8b 40 06             	mov    0x6(%eax),%eax
  802c74:	85 c0                	test   %eax,%eax
  802c76:	74 11                	je     802c89 <free_block+0xd8>
  802c78:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c7b:	8b 40 06             	mov    0x6(%eax),%eax
  802c7e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c81:	8b 52 02             	mov    0x2(%edx),%edx
  802c84:	89 50 02             	mov    %edx,0x2(%eax)
  802c87:	eb 19                	jmp    802ca2 <free_block+0xf1>
  802c89:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c8c:	8a 00                	mov    (%eax),%al
  802c8e:	0f b6 d0             	movzbl %al,%edx
  802c91:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c94:	8b 40 02             	mov    0x2(%eax),%eax
  802c97:	c1 e2 04             	shl    $0x4,%edx
  802c9a:	81 c2 60 40 90 00    	add    $0x904060,%edx
  802ca0:	89 02                	mov    %eax,(%edx)
  802ca2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ca5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802cac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802caf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802cb6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cb9:	8a 00                	mov    (%eax),%al
  802cbb:	0f b6 c0             	movzbl %al,%eax
  802cbe:	89 c2                	mov    %eax,%edx
  802cc0:	c1 e2 04             	shl    $0x4,%edx
  802cc3:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802cc9:	8b 12                	mov    (%edx),%edx
  802ccb:	4a                   	dec    %edx
  802ccc:	c1 e0 04             	shl    $0x4,%eax
  802ccf:	05 6c 40 90 00       	add    $0x90406c,%eax
  802cd4:	89 10                	mov    %edx,(%eax)
		if ((uint32)buddy <(uint32)block){
  802cd6:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802cd9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cdc:	39 c2                	cmp    %eax,%edx
  802cde:	73 15                	jae    802cf5 <free_block+0x144>
			block->level =0;
  802ce0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ce3:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802ce6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ce9:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			block =buddy;
  802ced:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cf0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802cf3:	eb 0d                	jmp    802d02 <free_block+0x151>
		} else {
			buddy->level =0;
  802cf5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cf8:	c6 00 00             	movb   $0x0,(%eax)
			buddy->is_free =0;
  802cfb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cfe:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		}
		if (block->level ==BUDDY_UPPER_LEVEL){
  802d02:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d05:	8a 00                	mov    (%eax),%al
  802d07:	3c 0b                	cmp    $0xb,%al
  802d09:	75 20                	jne    802d2b <free_block+0x17a>
			block->level =0;
  802d0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d0e:	c6 00 00             	movb   $0x0,(%eax)
			block->is_free =0;
  802d11:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d14:	c6 40 01 00          	movb   $0x0,0x1(%eax)
			delete_buddy_space((void*)block);
  802d18:	83 ec 0c             	sub    $0xc,%esp
  802d1b:	ff 75 f4             	pushl  -0xc(%ebp)
  802d1e:	e8 23 e9 ff ff       	call   801646 <delete_buddy_space>
  802d23:	83 c4 10             	add    $0x10,%esp
			return;
  802d26:	e9 d6 00 00 00       	jmp    802e01 <free_block+0x250>
		}
		block->level++;
  802d2b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d2e:	8a 00                	mov    (%eax),%al
  802d30:	8d 50 01             	lea    0x1(%eax),%edx
  802d33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d36:	88 10                	mov    %dl,(%eax)
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
	while(block->level <=BUDDY_UPPER_LEVEL){
  802d38:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d3b:	8a 00                	mov    (%eax),%al
  802d3d:	3c 0b                	cmp    $0xb,%al
  802d3f:	0f 86 98 fe ff ff    	jbe    802bdd <free_block+0x2c>
			delete_buddy_space((void*)block);
			return;
		}
		block->level++;
	}
	block->is_free =1;
  802d45:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d48:	c6 40 01 01          	movb   $0x1,0x1(%eax)
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
  802d4c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802d50:	75 17                	jne    802d69 <free_block+0x1b8>
  802d52:	83 ec 04             	sub    $0x4,%esp
  802d55:	68 a0 3b 80 00       	push   $0x803ba0
  802d5a:	68 8c 00 00 00       	push   $0x8c
  802d5f:	68 67 3b 80 00       	push   $0x803b67
  802d64:	e8 c8 02 00 00       	call   803031 <_panic>
  802d69:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d6c:	8a 00                	mov    (%eax),%al
  802d6e:	0f b6 c0             	movzbl %al,%eax
  802d71:	c1 e0 04             	shl    $0x4,%eax
  802d74:	05 64 40 90 00       	add    $0x904064,%eax
  802d79:	8b 10                	mov    (%eax),%edx
  802d7b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d7e:	89 50 06             	mov    %edx,0x6(%eax)
  802d81:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d84:	8b 40 06             	mov    0x6(%eax),%eax
  802d87:	85 c0                	test   %eax,%eax
  802d89:	74 1a                	je     802da5 <free_block+0x1f4>
  802d8b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d8e:	8a 00                	mov    (%eax),%al
  802d90:	0f b6 c0             	movzbl %al,%eax
  802d93:	c1 e0 04             	shl    $0x4,%eax
  802d96:	05 64 40 90 00       	add    $0x904064,%eax
  802d9b:	8b 00                	mov    (%eax),%eax
  802d9d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802da0:	89 50 02             	mov    %edx,0x2(%eax)
  802da3:	eb 16                	jmp    802dbb <free_block+0x20a>
  802da5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802da8:	8a 00                	mov    (%eax),%al
  802daa:	0f b6 c0             	movzbl %al,%eax
  802dad:	c1 e0 04             	shl    $0x4,%eax
  802db0:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802db6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802db9:	89 02                	mov    %eax,(%edx)
  802dbb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dbe:	8a 00                	mov    (%eax),%al
  802dc0:	0f b6 c0             	movzbl %al,%eax
  802dc3:	c1 e0 04             	shl    $0x4,%eax
  802dc6:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802dcc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dcf:	89 02                	mov    %eax,(%edx)
  802dd1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dd4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ddb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dde:	8a 00                	mov    (%eax),%al
  802de0:	0f b6 c0             	movzbl %al,%eax
  802de3:	89 c2                	mov    %eax,%edx
  802de5:	c1 e2 04             	shl    $0x4,%edx
  802de8:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802dee:	8b 12                	mov    (%edx),%edx
  802df0:	42                   	inc    %edx
  802df1:	c1 e0 04             	shl    $0x4,%eax
  802df4:	05 6c 40 90 00       	add    $0x90406c,%eax
  802df9:	89 10                	mov    %edx,(%eax)
  802dfb:	eb 04                	jmp    802e01 <free_block+0x250>
void free_block(void *va) {
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	//panic("free_block() not implemented");
	if(va == NULL) return;
  802dfd:	90                   	nop
  802dfe:	eb 01                	jmp    802e01 <free_block+0x250>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint32)va - META_DATA_SIZE);
	if(block->is_free ==1) return;
  802e00:	90                   	nop
		}
		block->level++;
	}
	block->is_free =1;
	LIST_INSERT_TAIL(&(freeBlockLists[block->level]), block);
}
  802e01:	c9                   	leave  
  802e02:	c3                   	ret    

00802e03 <realloc_block>:
//=================================================================================//

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize) {
  802e03:	55                   	push   %ebp
  802e04:	89 e5                	mov    %esp,%ebp
  802e06:	83 ec 28             	sub    $0x28,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if (va == NULL) return alloc_block(newSize);
  802e09:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e0d:	75 13                	jne    802e22 <realloc_block+0x1f>
  802e0f:	83 ec 0c             	sub    $0xc,%esp
  802e12:	ff 75 0c             	pushl  0xc(%ebp)
  802e15:	e8 31 fa ff ff       	call   80284b <alloc_block>
  802e1a:	83 c4 10             	add    $0x10,%esp
  802e1d:	e9 cb 01 00 00       	jmp    802fed <realloc_block+0x1ea>
	if (newSize == 0) {
  802e22:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802e26:	75 18                	jne    802e40 <realloc_block+0x3d>
		free_block(va);
  802e28:	83 ec 0c             	sub    $0xc,%esp
  802e2b:	ff 75 08             	pushl  0x8(%ebp)
  802e2e:	e8 7e fd ff ff       	call   802bb1 <free_block>
  802e33:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802e36:	b8 00 00 00 00       	mov    $0x0,%eax
  802e3b:	e9 ad 01 00 00       	jmp    802fed <realloc_block+0x1ea>
	}
	if (newSize > DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE) return NULL;
  802e40:	81 7d 0c f6 07 00 00 	cmpl   $0x7f6,0xc(%ebp)
  802e47:	76 0a                	jbe    802e53 <realloc_block+0x50>
  802e49:	b8 00 00 00 00       	mov    $0x0,%eax
  802e4e:	e9 9a 01 00 00       	jmp    802fed <realloc_block+0x1ea>
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
  802e53:	8b 45 08             	mov    0x8(%ebp),%eax
  802e56:	83 e8 0a             	sub    $0xa,%eax
  802e59:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 totalSize = newSize + META_DATA_SIZE;
  802e5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e5f:	83 c0 0a             	add    $0xa,%eax
  802e62:	89 45 ec             	mov    %eax,-0x14(%ebp)
	uint8 newLevel = BUDDY_LOWER_LEVEL;
  802e65:	c6 45 f7 04          	movb   $0x4,-0x9(%ebp)
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
  802e69:	eb 07                	jmp    802e72 <realloc_block+0x6f>
  802e6b:	8a 45 f7             	mov    -0x9(%ebp),%al
  802e6e:	40                   	inc    %eax
  802e6f:	88 45 f7             	mov    %al,-0x9(%ebp)
  802e72:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
  802e76:	ba 01 00 00 00       	mov    $0x1,%edx
  802e7b:	88 c1                	mov    %al,%cl
  802e7d:	d3 e2                	shl    %cl,%edx
  802e7f:	89 d0                	mov    %edx,%eax
  802e81:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e84:	72 e5                	jb     802e6b <realloc_block+0x68>
	if (newLevel <= block->level) {
  802e86:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e89:	8a 00                	mov    (%eax),%al
  802e8b:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802e8e:	0f 82 02 01 00 00    	jb     802f96 <realloc_block+0x193>
		while (block->level > newLevel) {
  802e94:	e9 ea 00 00 00       	jmp    802f83 <realloc_block+0x180>
			block->level--;
  802e99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e9c:	8a 00                	mov    (%eax),%al
  802e9e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ea1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea4:	88 10                	mov    %dl,(%eax)
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
  802ea6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea9:	8a 00                	mov    (%eax),%al
  802eab:	0f b6 c0             	movzbl %al,%eax
  802eae:	ba 01 00 00 00       	mov    $0x1,%edx
  802eb3:	88 c1                	mov    %al,%cl
  802eb5:	d3 e2                	shl    %cl,%edx
  802eb7:	89 d0                	mov    %edx,%eax
  802eb9:	89 c2                	mov    %eax,%edx
  802ebb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ebe:	01 d0                	add    %edx,%eax
  802ec0:	89 45 e8             	mov    %eax,-0x18(%ebp)
			right->level = block->level;
  802ec3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ec6:	8a 10                	mov    (%eax),%dl
  802ec8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ecb:	88 10                	mov    %dl,(%eax)
			right->is_free = 1;
  802ecd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ed0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
  802ed4:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802ed8:	75 17                	jne    802ef1 <realloc_block+0xee>
  802eda:	83 ec 04             	sub    $0x4,%esp
  802edd:	68 44 3b 80 00       	push   $0x803b44
  802ee2:	68 ab 00 00 00       	push   $0xab
  802ee7:	68 67 3b 80 00       	push   $0x803b67
  802eec:	e8 40 01 00 00       	call   803031 <_panic>
  802ef1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ef4:	8a 00                	mov    (%eax),%al
  802ef6:	0f b6 c0             	movzbl %al,%eax
  802ef9:	c1 e0 04             	shl    $0x4,%eax
  802efc:	05 60 40 90 00       	add    $0x904060,%eax
  802f01:	8b 10                	mov    (%eax),%edx
  802f03:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f06:	89 50 02             	mov    %edx,0x2(%eax)
  802f09:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f0c:	8b 40 02             	mov    0x2(%eax),%eax
  802f0f:	85 c0                	test   %eax,%eax
  802f11:	74 1a                	je     802f2d <realloc_block+0x12a>
  802f13:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f16:	8a 00                	mov    (%eax),%al
  802f18:	0f b6 c0             	movzbl %al,%eax
  802f1b:	c1 e0 04             	shl    $0x4,%eax
  802f1e:	05 60 40 90 00       	add    $0x904060,%eax
  802f23:	8b 00                	mov    (%eax),%eax
  802f25:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802f28:	89 50 06             	mov    %edx,0x6(%eax)
  802f2b:	eb 16                	jmp    802f43 <realloc_block+0x140>
  802f2d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f30:	8a 00                	mov    (%eax),%al
  802f32:	0f b6 c0             	movzbl %al,%eax
  802f35:	c1 e0 04             	shl    $0x4,%eax
  802f38:	8d 90 64 40 90 00    	lea    0x904064(%eax),%edx
  802f3e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f41:	89 02                	mov    %eax,(%edx)
  802f43:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f46:	8a 00                	mov    (%eax),%al
  802f48:	0f b6 c0             	movzbl %al,%eax
  802f4b:	c1 e0 04             	shl    $0x4,%eax
  802f4e:	8d 90 60 40 90 00    	lea    0x904060(%eax),%edx
  802f54:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f57:	89 02                	mov    %eax,(%edx)
  802f59:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f5c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f63:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f66:	8a 00                	mov    (%eax),%al
  802f68:	0f b6 c0             	movzbl %al,%eax
  802f6b:	89 c2                	mov    %eax,%edx
  802f6d:	c1 e2 04             	shl    $0x4,%edx
  802f70:	81 c2 6c 40 90 00    	add    $0x90406c,%edx
  802f76:	8b 12                	mov    (%edx),%edx
  802f78:	42                   	inc    %edx
  802f79:	c1 e0 04             	shl    $0x4,%eax
  802f7c:	05 6c 40 90 00       	add    $0x90406c,%eax
  802f81:	89 10                	mov    %edx,(%eax)
	struct BlockMetaData *block = (struct BlockMetaData *)((uint8 *)va - META_DATA_SIZE);
	uint32 totalSize = newSize + META_DATA_SIZE;
	uint8 newLevel = BUDDY_LOWER_LEVEL;
	while (BLOCK_SIZE(newLevel) < totalSize) newLevel++;
	if (newLevel <= block->level) {
		while (block->level > newLevel) {
  802f83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f86:	8a 00                	mov    (%eax),%al
  802f88:	3a 45 f7             	cmp    -0x9(%ebp),%al
  802f8b:	0f 87 08 ff ff ff    	ja     802e99 <realloc_block+0x96>
			struct BlockMetaData *right = (struct BlockMetaData *)((uint8 *)block + BLOCK_SIZE(block->level));
			right->level = block->level;
			right->is_free = 1;
			LIST_INSERT_HEAD(&freeBlockLists[right->level], right);
		}
		return va;
  802f91:	8b 45 08             	mov    0x8(%ebp),%eax
  802f94:	eb 57                	jmp    802fed <realloc_block+0x1ea>
	}
	void *newVA = alloc_block(newSize);
  802f96:	83 ec 0c             	sub    $0xc,%esp
  802f99:	ff 75 0c             	pushl  0xc(%ebp)
  802f9c:	e8 aa f8 ff ff       	call   80284b <alloc_block>
  802fa1:	83 c4 10             	add    $0x10,%esp
  802fa4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if (newVA == NULL) return NULL;
  802fa7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802fab:	75 07                	jne    802fb4 <realloc_block+0x1b1>
  802fad:	b8 00 00 00 00       	mov    $0x0,%eax
  802fb2:	eb 39                	jmp    802fed <realloc_block+0x1ea>
	memcpy(newVA, va, BLOCK_SIZE(block->level) - META_DATA_SIZE);
  802fb4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fb7:	8a 00                	mov    (%eax),%al
  802fb9:	0f b6 c0             	movzbl %al,%eax
  802fbc:	ba 01 00 00 00       	mov    $0x1,%edx
  802fc1:	88 c1                	mov    %al,%cl
  802fc3:	d3 e2                	shl    %cl,%edx
  802fc5:	89 d0                	mov    %edx,%eax
  802fc7:	83 e8 0a             	sub    $0xa,%eax
  802fca:	83 ec 04             	sub    $0x4,%esp
  802fcd:	50                   	push   %eax
  802fce:	ff 75 08             	pushl  0x8(%ebp)
  802fd1:	ff 75 e4             	pushl  -0x1c(%ebp)
  802fd4:	e8 6c e0 ff ff       	call   801045 <memcpy>
  802fd9:	83 c4 10             	add    $0x10,%esp
	free_block(va);
  802fdc:	83 ec 0c             	sub    $0xc,%esp
  802fdf:	ff 75 08             	pushl  0x8(%ebp)
  802fe2:	e8 ca fb ff ff       	call   802bb1 <free_block>
  802fe7:	83 c4 10             	add    $0x10,%esp
	return newVA;
  802fea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
}
  802fed:	c9                   	leave  
  802fee:	c3                   	ret    

00802fef <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  802fef:	55                   	push   %ebp
  802ff0:	89 e5                	mov    %esp,%ebp
  802ff2:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  802ff5:	8b 45 08             	mov    0x8(%ebp),%eax
  802ff8:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  802ffb:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  802fff:	83 ec 0c             	sub    $0xc,%esp
  803002:	50                   	push   %eax
  803003:	e8 cc f3 ff ff       	call   8023d4 <sys_cputc>
  803008:	83 c4 10             	add    $0x10,%esp
}
  80300b:	90                   	nop
  80300c:	c9                   	leave  
  80300d:	c3                   	ret    

0080300e <getchar>:


int
getchar(void)
{
  80300e:	55                   	push   %ebp
  80300f:	89 e5                	mov    %esp,%ebp
  803011:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  803014:	e8 5a f2 ff ff       	call   802273 <sys_cgetc>
  803019:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80301c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803020:	74 f2                	je     803014 <getchar+0x6>
	return c;
  803022:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803025:	c9                   	leave  
  803026:	c3                   	ret    

00803027 <iscons>:

int iscons(int fdnum)
{
  803027:	55                   	push   %ebp
  803028:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80302a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80302f:	5d                   	pop    %ebp
  803030:	c3                   	ret    

00803031 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  803031:	55                   	push   %ebp
  803032:	89 e5                	mov    %esp,%ebp
  803034:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  803037:	8d 45 10             	lea    0x10(%ebp),%eax
  80303a:	83 c0 04             	add    $0x4,%eax
  80303d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  803040:	a1 2c 41 90 00       	mov    0x90412c,%eax
  803045:	85 c0                	test   %eax,%eax
  803047:	74 16                	je     80305f <_panic+0x2e>
		cprintf("%s: ", argv0);
  803049:	a1 2c 41 90 00       	mov    0x90412c,%eax
  80304e:	83 ec 08             	sub    $0x8,%esp
  803051:	50                   	push   %eax
  803052:	68 c4 3b 80 00       	push   $0x803bc4
  803057:	e8 77 d4 ff ff       	call   8004d3 <cprintf>
  80305c:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80305f:	a1 04 40 80 00       	mov    0x804004,%eax
  803064:	83 ec 0c             	sub    $0xc,%esp
  803067:	ff 75 0c             	pushl  0xc(%ebp)
  80306a:	ff 75 08             	pushl  0x8(%ebp)
  80306d:	50                   	push   %eax
  80306e:	68 cc 3b 80 00       	push   $0x803bcc
  803073:	6a 74                	push   $0x74
  803075:	e8 86 d4 ff ff       	call   800500 <cprintf_colored>
  80307a:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80307d:	8b 45 10             	mov    0x10(%ebp),%eax
  803080:	83 ec 08             	sub    $0x8,%esp
  803083:	ff 75 f4             	pushl  -0xc(%ebp)
  803086:	50                   	push   %eax
  803087:	e8 d8 d3 ff ff       	call   800464 <vcprintf>
  80308c:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80308f:	83 ec 08             	sub    $0x8,%esp
  803092:	6a 00                	push   $0x0
  803094:	68 f4 3b 80 00       	push   $0x803bf4
  803099:	e8 c6 d3 ff ff       	call   800464 <vcprintf>
  80309e:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8030a1:	e8 3f d3 ff ff       	call   8003e5 <exit>

	// should not return here
	while (1) ;
  8030a6:	eb fe                	jmp    8030a6 <_panic+0x75>

008030a8 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8030a8:	55                   	push   %ebp
  8030a9:	89 e5                	mov    %esp,%ebp
  8030ab:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8030ae:	a1 20 40 80 00       	mov    0x804020,%eax
  8030b3:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8030b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030bc:	39 c2                	cmp    %eax,%edx
  8030be:	74 14                	je     8030d4 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8030c0:	83 ec 04             	sub    $0x4,%esp
  8030c3:	68 f8 3b 80 00       	push   $0x803bf8
  8030c8:	6a 26                	push   $0x26
  8030ca:	68 44 3c 80 00       	push   $0x803c44
  8030cf:	e8 5d ff ff ff       	call   803031 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8030d4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8030db:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8030e2:	e9 c5 00 00 00       	jmp    8031ac <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8030e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ea:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8030f4:	01 d0                	add    %edx,%eax
  8030f6:	8b 00                	mov    (%eax),%eax
  8030f8:	85 c0                	test   %eax,%eax
  8030fa:	75 08                	jne    803104 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8030fc:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8030ff:	e9 a5 00 00 00       	jmp    8031a9 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  803104:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80310b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803112:	eb 69                	jmp    80317d <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  803114:	a1 20 40 80 00       	mov    0x804020,%eax
  803119:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80311f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803122:	89 d0                	mov    %edx,%eax
  803124:	01 c0                	add    %eax,%eax
  803126:	01 d0                	add    %edx,%eax
  803128:	c1 e0 03             	shl    $0x3,%eax
  80312b:	01 c8                	add    %ecx,%eax
  80312d:	8a 40 04             	mov    0x4(%eax),%al
  803130:	84 c0                	test   %al,%al
  803132:	75 46                	jne    80317a <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803134:	a1 20 40 80 00       	mov    0x804020,%eax
  803139:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80313f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803142:	89 d0                	mov    %edx,%eax
  803144:	01 c0                	add    %eax,%eax
  803146:	01 d0                	add    %edx,%eax
  803148:	c1 e0 03             	shl    $0x3,%eax
  80314b:	01 c8                	add    %ecx,%eax
  80314d:	8b 00                	mov    (%eax),%eax
  80314f:	89 45 dc             	mov    %eax,-0x24(%ebp)
  803152:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803155:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80315a:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80315c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80315f:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  803166:	8b 45 08             	mov    0x8(%ebp),%eax
  803169:	01 c8                	add    %ecx,%eax
  80316b:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80316d:	39 c2                	cmp    %eax,%edx
  80316f:	75 09                	jne    80317a <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  803171:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  803178:	eb 15                	jmp    80318f <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80317a:	ff 45 e8             	incl   -0x18(%ebp)
  80317d:	a1 20 40 80 00       	mov    0x804020,%eax
  803182:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  803188:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80318b:	39 c2                	cmp    %eax,%edx
  80318d:	77 85                	ja     803114 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80318f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803193:	75 14                	jne    8031a9 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  803195:	83 ec 04             	sub    $0x4,%esp
  803198:	68 50 3c 80 00       	push   $0x803c50
  80319d:	6a 3a                	push   $0x3a
  80319f:	68 44 3c 80 00       	push   $0x803c44
  8031a4:	e8 88 fe ff ff       	call   803031 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8031a9:	ff 45 f0             	incl   -0x10(%ebp)
  8031ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031af:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8031b2:	0f 8c 2f ff ff ff    	jl     8030e7 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8031b8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8031bf:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8031c6:	eb 26                	jmp    8031ee <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8031c8:	a1 20 40 80 00       	mov    0x804020,%eax
  8031cd:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8031d3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8031d6:	89 d0                	mov    %edx,%eax
  8031d8:	01 c0                	add    %eax,%eax
  8031da:	01 d0                	add    %edx,%eax
  8031dc:	c1 e0 03             	shl    $0x3,%eax
  8031df:	01 c8                	add    %ecx,%eax
  8031e1:	8a 40 04             	mov    0x4(%eax),%al
  8031e4:	3c 01                	cmp    $0x1,%al
  8031e6:	75 03                	jne    8031eb <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8031e8:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8031eb:	ff 45 e0             	incl   -0x20(%ebp)
  8031ee:	a1 20 40 80 00       	mov    0x804020,%eax
  8031f3:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8031f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031fc:	39 c2                	cmp    %eax,%edx
  8031fe:	77 c8                	ja     8031c8 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803200:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803203:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  803206:	74 14                	je     80321c <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  803208:	83 ec 04             	sub    $0x4,%esp
  80320b:	68 a4 3c 80 00       	push   $0x803ca4
  803210:	6a 44                	push   $0x44
  803212:	68 44 3c 80 00       	push   $0x803c44
  803217:	e8 15 fe ff ff       	call   803031 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80321c:	90                   	nop
  80321d:	c9                   	leave  
  80321e:	c3                   	ret    
  80321f:	90                   	nop

00803220 <__udivdi3>:
  803220:	55                   	push   %ebp
  803221:	57                   	push   %edi
  803222:	56                   	push   %esi
  803223:	53                   	push   %ebx
  803224:	83 ec 1c             	sub    $0x1c,%esp
  803227:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80322b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80322f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803233:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803237:	89 ca                	mov    %ecx,%edx
  803239:	89 f8                	mov    %edi,%eax
  80323b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80323f:	85 f6                	test   %esi,%esi
  803241:	75 2d                	jne    803270 <__udivdi3+0x50>
  803243:	39 cf                	cmp    %ecx,%edi
  803245:	77 65                	ja     8032ac <__udivdi3+0x8c>
  803247:	89 fd                	mov    %edi,%ebp
  803249:	85 ff                	test   %edi,%edi
  80324b:	75 0b                	jne    803258 <__udivdi3+0x38>
  80324d:	b8 01 00 00 00       	mov    $0x1,%eax
  803252:	31 d2                	xor    %edx,%edx
  803254:	f7 f7                	div    %edi
  803256:	89 c5                	mov    %eax,%ebp
  803258:	31 d2                	xor    %edx,%edx
  80325a:	89 c8                	mov    %ecx,%eax
  80325c:	f7 f5                	div    %ebp
  80325e:	89 c1                	mov    %eax,%ecx
  803260:	89 d8                	mov    %ebx,%eax
  803262:	f7 f5                	div    %ebp
  803264:	89 cf                	mov    %ecx,%edi
  803266:	89 fa                	mov    %edi,%edx
  803268:	83 c4 1c             	add    $0x1c,%esp
  80326b:	5b                   	pop    %ebx
  80326c:	5e                   	pop    %esi
  80326d:	5f                   	pop    %edi
  80326e:	5d                   	pop    %ebp
  80326f:	c3                   	ret    
  803270:	39 ce                	cmp    %ecx,%esi
  803272:	77 28                	ja     80329c <__udivdi3+0x7c>
  803274:	0f bd fe             	bsr    %esi,%edi
  803277:	83 f7 1f             	xor    $0x1f,%edi
  80327a:	75 40                	jne    8032bc <__udivdi3+0x9c>
  80327c:	39 ce                	cmp    %ecx,%esi
  80327e:	72 0a                	jb     80328a <__udivdi3+0x6a>
  803280:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803284:	0f 87 9e 00 00 00    	ja     803328 <__udivdi3+0x108>
  80328a:	b8 01 00 00 00       	mov    $0x1,%eax
  80328f:	89 fa                	mov    %edi,%edx
  803291:	83 c4 1c             	add    $0x1c,%esp
  803294:	5b                   	pop    %ebx
  803295:	5e                   	pop    %esi
  803296:	5f                   	pop    %edi
  803297:	5d                   	pop    %ebp
  803298:	c3                   	ret    
  803299:	8d 76 00             	lea    0x0(%esi),%esi
  80329c:	31 ff                	xor    %edi,%edi
  80329e:	31 c0                	xor    %eax,%eax
  8032a0:	89 fa                	mov    %edi,%edx
  8032a2:	83 c4 1c             	add    $0x1c,%esp
  8032a5:	5b                   	pop    %ebx
  8032a6:	5e                   	pop    %esi
  8032a7:	5f                   	pop    %edi
  8032a8:	5d                   	pop    %ebp
  8032a9:	c3                   	ret    
  8032aa:	66 90                	xchg   %ax,%ax
  8032ac:	89 d8                	mov    %ebx,%eax
  8032ae:	f7 f7                	div    %edi
  8032b0:	31 ff                	xor    %edi,%edi
  8032b2:	89 fa                	mov    %edi,%edx
  8032b4:	83 c4 1c             	add    $0x1c,%esp
  8032b7:	5b                   	pop    %ebx
  8032b8:	5e                   	pop    %esi
  8032b9:	5f                   	pop    %edi
  8032ba:	5d                   	pop    %ebp
  8032bb:	c3                   	ret    
  8032bc:	bd 20 00 00 00       	mov    $0x20,%ebp
  8032c1:	89 eb                	mov    %ebp,%ebx
  8032c3:	29 fb                	sub    %edi,%ebx
  8032c5:	89 f9                	mov    %edi,%ecx
  8032c7:	d3 e6                	shl    %cl,%esi
  8032c9:	89 c5                	mov    %eax,%ebp
  8032cb:	88 d9                	mov    %bl,%cl
  8032cd:	d3 ed                	shr    %cl,%ebp
  8032cf:	89 e9                	mov    %ebp,%ecx
  8032d1:	09 f1                	or     %esi,%ecx
  8032d3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8032d7:	89 f9                	mov    %edi,%ecx
  8032d9:	d3 e0                	shl    %cl,%eax
  8032db:	89 c5                	mov    %eax,%ebp
  8032dd:	89 d6                	mov    %edx,%esi
  8032df:	88 d9                	mov    %bl,%cl
  8032e1:	d3 ee                	shr    %cl,%esi
  8032e3:	89 f9                	mov    %edi,%ecx
  8032e5:	d3 e2                	shl    %cl,%edx
  8032e7:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032eb:	88 d9                	mov    %bl,%cl
  8032ed:	d3 e8                	shr    %cl,%eax
  8032ef:	09 c2                	or     %eax,%edx
  8032f1:	89 d0                	mov    %edx,%eax
  8032f3:	89 f2                	mov    %esi,%edx
  8032f5:	f7 74 24 0c          	divl   0xc(%esp)
  8032f9:	89 d6                	mov    %edx,%esi
  8032fb:	89 c3                	mov    %eax,%ebx
  8032fd:	f7 e5                	mul    %ebp
  8032ff:	39 d6                	cmp    %edx,%esi
  803301:	72 19                	jb     80331c <__udivdi3+0xfc>
  803303:	74 0b                	je     803310 <__udivdi3+0xf0>
  803305:	89 d8                	mov    %ebx,%eax
  803307:	31 ff                	xor    %edi,%edi
  803309:	e9 58 ff ff ff       	jmp    803266 <__udivdi3+0x46>
  80330e:	66 90                	xchg   %ax,%ax
  803310:	8b 54 24 08          	mov    0x8(%esp),%edx
  803314:	89 f9                	mov    %edi,%ecx
  803316:	d3 e2                	shl    %cl,%edx
  803318:	39 c2                	cmp    %eax,%edx
  80331a:	73 e9                	jae    803305 <__udivdi3+0xe5>
  80331c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80331f:	31 ff                	xor    %edi,%edi
  803321:	e9 40 ff ff ff       	jmp    803266 <__udivdi3+0x46>
  803326:	66 90                	xchg   %ax,%ax
  803328:	31 c0                	xor    %eax,%eax
  80332a:	e9 37 ff ff ff       	jmp    803266 <__udivdi3+0x46>
  80332f:	90                   	nop

00803330 <__umoddi3>:
  803330:	55                   	push   %ebp
  803331:	57                   	push   %edi
  803332:	56                   	push   %esi
  803333:	53                   	push   %ebx
  803334:	83 ec 1c             	sub    $0x1c,%esp
  803337:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80333b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80333f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803343:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803347:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80334b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80334f:	89 f3                	mov    %esi,%ebx
  803351:	89 fa                	mov    %edi,%edx
  803353:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803357:	89 34 24             	mov    %esi,(%esp)
  80335a:	85 c0                	test   %eax,%eax
  80335c:	75 1a                	jne    803378 <__umoddi3+0x48>
  80335e:	39 f7                	cmp    %esi,%edi
  803360:	0f 86 a2 00 00 00    	jbe    803408 <__umoddi3+0xd8>
  803366:	89 c8                	mov    %ecx,%eax
  803368:	89 f2                	mov    %esi,%edx
  80336a:	f7 f7                	div    %edi
  80336c:	89 d0                	mov    %edx,%eax
  80336e:	31 d2                	xor    %edx,%edx
  803370:	83 c4 1c             	add    $0x1c,%esp
  803373:	5b                   	pop    %ebx
  803374:	5e                   	pop    %esi
  803375:	5f                   	pop    %edi
  803376:	5d                   	pop    %ebp
  803377:	c3                   	ret    
  803378:	39 f0                	cmp    %esi,%eax
  80337a:	0f 87 ac 00 00 00    	ja     80342c <__umoddi3+0xfc>
  803380:	0f bd e8             	bsr    %eax,%ebp
  803383:	83 f5 1f             	xor    $0x1f,%ebp
  803386:	0f 84 ac 00 00 00    	je     803438 <__umoddi3+0x108>
  80338c:	bf 20 00 00 00       	mov    $0x20,%edi
  803391:	29 ef                	sub    %ebp,%edi
  803393:	89 fe                	mov    %edi,%esi
  803395:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803399:	89 e9                	mov    %ebp,%ecx
  80339b:	d3 e0                	shl    %cl,%eax
  80339d:	89 d7                	mov    %edx,%edi
  80339f:	89 f1                	mov    %esi,%ecx
  8033a1:	d3 ef                	shr    %cl,%edi
  8033a3:	09 c7                	or     %eax,%edi
  8033a5:	89 e9                	mov    %ebp,%ecx
  8033a7:	d3 e2                	shl    %cl,%edx
  8033a9:	89 14 24             	mov    %edx,(%esp)
  8033ac:	89 d8                	mov    %ebx,%eax
  8033ae:	d3 e0                	shl    %cl,%eax
  8033b0:	89 c2                	mov    %eax,%edx
  8033b2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033b6:	d3 e0                	shl    %cl,%eax
  8033b8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8033bc:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033c0:	89 f1                	mov    %esi,%ecx
  8033c2:	d3 e8                	shr    %cl,%eax
  8033c4:	09 d0                	or     %edx,%eax
  8033c6:	d3 eb                	shr    %cl,%ebx
  8033c8:	89 da                	mov    %ebx,%edx
  8033ca:	f7 f7                	div    %edi
  8033cc:	89 d3                	mov    %edx,%ebx
  8033ce:	f7 24 24             	mull   (%esp)
  8033d1:	89 c6                	mov    %eax,%esi
  8033d3:	89 d1                	mov    %edx,%ecx
  8033d5:	39 d3                	cmp    %edx,%ebx
  8033d7:	0f 82 87 00 00 00    	jb     803464 <__umoddi3+0x134>
  8033dd:	0f 84 91 00 00 00    	je     803474 <__umoddi3+0x144>
  8033e3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8033e7:	29 f2                	sub    %esi,%edx
  8033e9:	19 cb                	sbb    %ecx,%ebx
  8033eb:	89 d8                	mov    %ebx,%eax
  8033ed:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8033f1:	d3 e0                	shl    %cl,%eax
  8033f3:	89 e9                	mov    %ebp,%ecx
  8033f5:	d3 ea                	shr    %cl,%edx
  8033f7:	09 d0                	or     %edx,%eax
  8033f9:	89 e9                	mov    %ebp,%ecx
  8033fb:	d3 eb                	shr    %cl,%ebx
  8033fd:	89 da                	mov    %ebx,%edx
  8033ff:	83 c4 1c             	add    $0x1c,%esp
  803402:	5b                   	pop    %ebx
  803403:	5e                   	pop    %esi
  803404:	5f                   	pop    %edi
  803405:	5d                   	pop    %ebp
  803406:	c3                   	ret    
  803407:	90                   	nop
  803408:	89 fd                	mov    %edi,%ebp
  80340a:	85 ff                	test   %edi,%edi
  80340c:	75 0b                	jne    803419 <__umoddi3+0xe9>
  80340e:	b8 01 00 00 00       	mov    $0x1,%eax
  803413:	31 d2                	xor    %edx,%edx
  803415:	f7 f7                	div    %edi
  803417:	89 c5                	mov    %eax,%ebp
  803419:	89 f0                	mov    %esi,%eax
  80341b:	31 d2                	xor    %edx,%edx
  80341d:	f7 f5                	div    %ebp
  80341f:	89 c8                	mov    %ecx,%eax
  803421:	f7 f5                	div    %ebp
  803423:	89 d0                	mov    %edx,%eax
  803425:	e9 44 ff ff ff       	jmp    80336e <__umoddi3+0x3e>
  80342a:	66 90                	xchg   %ax,%ax
  80342c:	89 c8                	mov    %ecx,%eax
  80342e:	89 f2                	mov    %esi,%edx
  803430:	83 c4 1c             	add    $0x1c,%esp
  803433:	5b                   	pop    %ebx
  803434:	5e                   	pop    %esi
  803435:	5f                   	pop    %edi
  803436:	5d                   	pop    %ebp
  803437:	c3                   	ret    
  803438:	3b 04 24             	cmp    (%esp),%eax
  80343b:	72 06                	jb     803443 <__umoddi3+0x113>
  80343d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803441:	77 0f                	ja     803452 <__umoddi3+0x122>
  803443:	89 f2                	mov    %esi,%edx
  803445:	29 f9                	sub    %edi,%ecx
  803447:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80344b:	89 14 24             	mov    %edx,(%esp)
  80344e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803452:	8b 44 24 04          	mov    0x4(%esp),%eax
  803456:	8b 14 24             	mov    (%esp),%edx
  803459:	83 c4 1c             	add    $0x1c,%esp
  80345c:	5b                   	pop    %ebx
  80345d:	5e                   	pop    %esi
  80345e:	5f                   	pop    %edi
  80345f:	5d                   	pop    %ebp
  803460:	c3                   	ret    
  803461:	8d 76 00             	lea    0x0(%esi),%esi
  803464:	2b 04 24             	sub    (%esp),%eax
  803467:	19 fa                	sbb    %edi,%edx
  803469:	89 d1                	mov    %edx,%ecx
  80346b:	89 c6                	mov    %eax,%esi
  80346d:	e9 71 ff ff ff       	jmp    8033e3 <__umoddi3+0xb3>
  803472:	66 90                	xchg   %ax,%ax
  803474:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803478:	72 ea                	jb     803464 <__umoddi3+0x134>
  80347a:	89 d9                	mov    %ebx,%ecx
  80347c:	e9 62 ff ff ff       	jmp    8033e3 <__umoddi3+0xb3>
