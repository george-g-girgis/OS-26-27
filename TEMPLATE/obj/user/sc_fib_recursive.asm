
obj/user/sc_fib_recursive:     file format elf32-i386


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
  800031:	e8 93 00 00 00       	call   8000c9 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

int64 fibonacci(int n);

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
//	i1 = strtol(buff1, NULL, 10);

	index = 30;
  800048:	c7 45 f4 1e 00 00 00 	movl   $0x1e,-0xc(%ebp)

	int64 res = fibonacci(index) ;
  80004f:	83 ec 0c             	sub    $0xc,%esp
  800052:	ff 75 f4             	pushl  -0xc(%ebp)
  800055:	e8 27 00 00 00       	call   800081 <fibonacci>
  80005a:	83 c4 10             	add    $0x10,%esp
  80005d:	89 45 e8             	mov    %eax,-0x18(%ebp)
  800060:	89 55 ec             	mov    %edx,-0x14(%ebp)

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  800063:	ff 75 ec             	pushl  -0x14(%ebp)
  800066:	ff 75 e8             	pushl  -0x18(%ebp)
  800069:	ff 75 f4             	pushl  -0xc(%ebp)
  80006c:	68 e0 1c 80 00       	push   $0x801ce0
  800071:	e8 21 04 00 00       	call   800497 <atomic_cprintf>
  800076:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  800079:	e8 7b 16 00 00       	call   8016f9 <inctst>
	return;
  80007e:	90                   	nop
}
  80007f:	c9                   	leave  
  800080:	c3                   	ret    

00800081 <fibonacci>:


int64 fibonacci(int n)
{
  800081:	55                   	push   %ebp
  800082:	89 e5                	mov    %esp,%ebp
  800084:	56                   	push   %esi
  800085:	53                   	push   %ebx
	if (n <= 1)
  800086:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  80008a:	7f 0c                	jg     800098 <fibonacci+0x17>
		return 1 ;
  80008c:	b8 01 00 00 00       	mov    $0x1,%eax
  800091:	ba 00 00 00 00       	mov    $0x0,%edx
  800096:	eb 2a                	jmp    8000c2 <fibonacci+0x41>
	return fibonacci(n-1) + fibonacci(n-2) ;
  800098:	8b 45 08             	mov    0x8(%ebp),%eax
  80009b:	48                   	dec    %eax
  80009c:	83 ec 0c             	sub    $0xc,%esp
  80009f:	50                   	push   %eax
  8000a0:	e8 dc ff ff ff       	call   800081 <fibonacci>
  8000a5:	83 c4 10             	add    $0x10,%esp
  8000a8:	89 c3                	mov    %eax,%ebx
  8000aa:	89 d6                	mov    %edx,%esi
  8000ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8000af:	83 e8 02             	sub    $0x2,%eax
  8000b2:	83 ec 0c             	sub    $0xc,%esp
  8000b5:	50                   	push   %eax
  8000b6:	e8 c6 ff ff ff       	call   800081 <fibonacci>
  8000bb:	83 c4 10             	add    $0x10,%esp
  8000be:	01 d8                	add    %ebx,%eax
  8000c0:	11 f2                	adc    %esi,%edx
}
  8000c2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8000c5:	5b                   	pop    %ebx
  8000c6:	5e                   	pop    %esi
  8000c7:	5d                   	pop    %ebp
  8000c8:	c3                   	ret    

008000c9 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000c9:	55                   	push   %ebp
  8000ca:	89 e5                	mov    %esp,%ebp
  8000cc:	57                   	push   %edi
  8000cd:	56                   	push   %esi
  8000ce:	53                   	push   %ebx
  8000cf:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000d5:	e8 17 15 00 00       	call   8015f1 <sys_getenvindex>
  8000da:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000dd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000e0:	89 d0                	mov    %edx,%eax
  8000e2:	c1 e0 03             	shl    $0x3,%eax
  8000e5:	01 d0                	add    %edx,%eax
  8000e7:	c1 e0 05             	shl    $0x5,%eax
  8000ea:	01 d0                	add    %edx,%eax
  8000ec:	c1 e0 04             	shl    $0x4,%eax
  8000ef:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000f4:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8000f9:	a1 20 30 80 00       	mov    0x803020,%eax
  8000fe:	8a 40 10             	mov    0x10(%eax),%al
  800101:	84 c0                	test   %al,%al
  800103:	74 0d                	je     800112 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800105:	a1 20 30 80 00       	mov    0x803020,%eax
  80010a:	83 c0 10             	add    $0x10,%eax
  80010d:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800112:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800116:	7e 0a                	jle    800122 <libmain+0x59>
		binaryname = argv[0];
  800118:	8b 45 0c             	mov    0xc(%ebp),%eax
  80011b:	8b 00                	mov    (%eax),%eax
  80011d:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800122:	83 ec 08             	sub    $0x8,%esp
  800125:	ff 75 0c             	pushl  0xc(%ebp)
  800128:	ff 75 08             	pushl  0x8(%ebp)
  80012b:	e8 08 ff ff ff       	call   800038 <_main>
  800130:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800133:	a1 00 30 80 00       	mov    0x803000,%eax
  800138:	85 c0                	test   %eax,%eax
  80013a:	0f 84 d3 01 00 00    	je     800313 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800140:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800146:	bb 73 1e 80 00       	mov    $0x801e73,%ebx
  80014b:	ba 0e 00 00 00       	mov    $0xe,%edx
  800150:	89 c7                	mov    %eax,%edi
  800152:	89 de                	mov    %ebx,%esi
  800154:	89 d1                	mov    %edx,%ecx
  800156:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800158:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80015e:	b9 56 00 00 00       	mov    $0x56,%ecx
  800163:	b0 00                	mov    $0x0,%al
  800165:	89 d7                	mov    %edx,%edi
  800167:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800169:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800170:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800173:	83 ec 08             	sub    $0x8,%esp
  800176:	50                   	push   %eax
  800177:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80017d:	50                   	push   %eax
  80017e:	e8 6e 16 00 00       	call   8017f1 <sys_utilities>
  800183:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800186:	e8 ee 11 00 00       	call   801379 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80018b:	83 ec 0c             	sub    $0xc,%esp
  80018e:	68 10 1d 80 00       	push   $0x801d10
  800193:	e8 8d 02 00 00       	call   800425 <cprintf>
  800198:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80019b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80019e:	85 c0                	test   %eax,%eax
  8001a0:	74 58                	je     8001fa <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001a2:	e8 68 16 00 00       	call   80180f <sys_get_optimal_num_faults>
  8001a7:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001aa:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001b0:	bb d7 1e 80 00       	mov    $0x801ed7,%ebx
  8001b5:	ba 11 00 00 00       	mov    $0x11,%edx
  8001ba:	89 c7                	mov    %eax,%edi
  8001bc:	89 de                	mov    %ebx,%esi
  8001be:	89 d1                	mov    %edx,%ecx
  8001c0:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001c2:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001c5:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001ca:	b0 00                	mov    $0x0,%al
  8001cc:	89 d7                	mov    %edx,%edi
  8001ce:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001d0:	83 ec 08             	sub    $0x8,%esp
  8001d3:	ff 75 dc             	pushl  -0x24(%ebp)
  8001d6:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001dc:	50                   	push   %eax
  8001dd:	e8 0f 16 00 00       	call   8017f1 <sys_utilities>
  8001e2:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001e5:	83 ec 08             	sub    $0x8,%esp
  8001e8:	ff 75 dc             	pushl  -0x24(%ebp)
  8001eb:	68 38 1d 80 00       	push   $0x801d38
  8001f0:	e8 30 02 00 00       	call   800425 <cprintf>
  8001f5:	83 c4 10             	add    $0x10,%esp
  8001f8:	eb 59                	jmp    800253 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001fa:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ff:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800205:	a1 20 30 80 00       	mov    0x803020,%eax
  80020a:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800210:	83 ec 04             	sub    $0x4,%esp
  800213:	52                   	push   %edx
  800214:	50                   	push   %eax
  800215:	68 5c 1d 80 00       	push   $0x801d5c
  80021a:	e8 06 02 00 00       	call   800425 <cprintf>
  80021f:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800222:	a1 20 30 80 00       	mov    0x803020,%eax
  800227:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  80022d:	a1 20 30 80 00       	mov    0x803020,%eax
  800232:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800238:	a1 20 30 80 00       	mov    0x803020,%eax
  80023d:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800243:	51                   	push   %ecx
  800244:	52                   	push   %edx
  800245:	50                   	push   %eax
  800246:	68 88 1d 80 00       	push   $0x801d88
  80024b:	e8 d5 01 00 00       	call   800425 <cprintf>
  800250:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800253:	a1 20 30 80 00       	mov    0x803020,%eax
  800258:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80025e:	83 ec 08             	sub    $0x8,%esp
  800261:	50                   	push   %eax
  800262:	68 e5 1d 80 00       	push   $0x801de5
  800267:	e8 b9 01 00 00       	call   800425 <cprintf>
  80026c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80026f:	83 ec 0c             	sub    $0xc,%esp
  800272:	68 fe 1d 80 00       	push   $0x801dfe
  800277:	e8 a9 01 00 00       	call   800425 <cprintf>
  80027c:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80027f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800286:	eb 28                	jmp    8002b0 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800288:	a1 20 30 80 00       	mov    0x803020,%eax
  80028d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800290:	81 c2 74 04 00 00    	add    $0x474,%edx
  800296:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800299:	83 ec 04             	sub    $0x4,%esp
  80029c:	50                   	push   %eax
  80029d:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002a0:	68 1a 1e 80 00       	push   $0x801e1a
  8002a5:	e8 7b 01 00 00       	call   800425 <cprintf>
  8002aa:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002ad:	ff 45 e4             	incl   -0x1c(%ebp)
  8002b0:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002b4:	7e d2                	jle    800288 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002b6:	83 ec 0c             	sub    $0xc,%esp
  8002b9:	68 29 1e 80 00       	push   $0x801e29
  8002be:	e8 62 01 00 00       	call   800425 <cprintf>
  8002c3:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002c6:	a1 20 30 80 00       	mov    0x803020,%eax
  8002cb:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002d1:	83 ec 08             	sub    $0x8,%esp
  8002d4:	50                   	push   %eax
  8002d5:	68 30 1e 80 00       	push   $0x801e30
  8002da:	e8 46 01 00 00       	call   800425 <cprintf>
  8002df:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002e2:	a1 20 30 80 00       	mov    0x803020,%eax
  8002e7:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8002ed:	83 ec 08             	sub    $0x8,%esp
  8002f0:	50                   	push   %eax
  8002f1:	68 50 1e 80 00       	push   $0x801e50
  8002f6:	e8 2a 01 00 00       	call   800425 <cprintf>
  8002fb:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002fe:	83 ec 0c             	sub    $0xc,%esp
  800301:	68 10 1d 80 00       	push   $0x801d10
  800306:	e8 1a 01 00 00       	call   800425 <cprintf>
  80030b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80030e:	e8 80 10 00 00       	call   801393 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800313:	e8 1f 00 00 00       	call   800337 <exit>
}
  800318:	90                   	nop
  800319:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80031c:	5b                   	pop    %ebx
  80031d:	5e                   	pop    %esi
  80031e:	5f                   	pop    %edi
  80031f:	5d                   	pop    %ebp
  800320:	c3                   	ret    

00800321 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800321:	55                   	push   %ebp
  800322:	89 e5                	mov    %esp,%ebp
  800324:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800327:	83 ec 0c             	sub    $0xc,%esp
  80032a:	6a 00                	push   $0x0
  80032c:	e8 8c 12 00 00       	call   8015bd <sys_destroy_env>
  800331:	83 c4 10             	add    $0x10,%esp
}
  800334:	90                   	nop
  800335:	c9                   	leave  
  800336:	c3                   	ret    

00800337 <exit>:

void
exit(void)
{
  800337:	55                   	push   %ebp
  800338:	89 e5                	mov    %esp,%ebp
  80033a:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80033d:	e8 e1 12 00 00       	call   801623 <sys_exit_env>
}
  800342:	90                   	nop
  800343:	c9                   	leave  
  800344:	c3                   	ret    

00800345 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800345:	55                   	push   %ebp
  800346:	89 e5                	mov    %esp,%ebp
  800348:	53                   	push   %ebx
  800349:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80034c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80034f:	8b 00                	mov    (%eax),%eax
  800351:	8d 48 01             	lea    0x1(%eax),%ecx
  800354:	8b 55 0c             	mov    0xc(%ebp),%edx
  800357:	89 0a                	mov    %ecx,(%edx)
  800359:	8b 55 08             	mov    0x8(%ebp),%edx
  80035c:	88 d1                	mov    %dl,%cl
  80035e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800361:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800365:	8b 45 0c             	mov    0xc(%ebp),%eax
  800368:	8b 00                	mov    (%eax),%eax
  80036a:	3d ff 00 00 00       	cmp    $0xff,%eax
  80036f:	75 30                	jne    8003a1 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800371:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800377:	a0 40 30 80 00       	mov    0x803040,%al
  80037c:	0f b6 c0             	movzbl %al,%eax
  80037f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800382:	8b 09                	mov    (%ecx),%ecx
  800384:	89 cb                	mov    %ecx,%ebx
  800386:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800389:	83 c1 08             	add    $0x8,%ecx
  80038c:	52                   	push   %edx
  80038d:	50                   	push   %eax
  80038e:	53                   	push   %ebx
  80038f:	51                   	push   %ecx
  800390:	e8 a0 0f 00 00       	call   801335 <sys_cputs>
  800395:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800398:	8b 45 0c             	mov    0xc(%ebp),%eax
  80039b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a4:	8b 40 04             	mov    0x4(%eax),%eax
  8003a7:	8d 50 01             	lea    0x1(%eax),%edx
  8003aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ad:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003b0:	90                   	nop
  8003b1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003b4:	c9                   	leave  
  8003b5:	c3                   	ret    

008003b6 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003b6:	55                   	push   %ebp
  8003b7:	89 e5                	mov    %esp,%ebp
  8003b9:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003bf:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003c6:	00 00 00 
	b.cnt = 0;
  8003c9:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003d0:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003d3:	ff 75 0c             	pushl  0xc(%ebp)
  8003d6:	ff 75 08             	pushl  0x8(%ebp)
  8003d9:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003df:	50                   	push   %eax
  8003e0:	68 45 03 80 00       	push   $0x800345
  8003e5:	e8 5a 02 00 00       	call   800644 <vprintfmt>
  8003ea:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003ed:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8003f3:	a0 40 30 80 00       	mov    0x803040,%al
  8003f8:	0f b6 c0             	movzbl %al,%eax
  8003fb:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800401:	52                   	push   %edx
  800402:	50                   	push   %eax
  800403:	51                   	push   %ecx
  800404:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80040a:	83 c0 08             	add    $0x8,%eax
  80040d:	50                   	push   %eax
  80040e:	e8 22 0f 00 00       	call   801335 <sys_cputs>
  800413:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800416:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80041d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800423:	c9                   	leave  
  800424:	c3                   	ret    

00800425 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800425:	55                   	push   %ebp
  800426:	89 e5                	mov    %esp,%ebp
  800428:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80042b:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800432:	8d 45 0c             	lea    0xc(%ebp),%eax
  800435:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800438:	8b 45 08             	mov    0x8(%ebp),%eax
  80043b:	83 ec 08             	sub    $0x8,%esp
  80043e:	ff 75 f4             	pushl  -0xc(%ebp)
  800441:	50                   	push   %eax
  800442:	e8 6f ff ff ff       	call   8003b6 <vcprintf>
  800447:	83 c4 10             	add    $0x10,%esp
  80044a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80044d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800450:	c9                   	leave  
  800451:	c3                   	ret    

00800452 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800452:	55                   	push   %ebp
  800453:	89 e5                	mov    %esp,%ebp
  800455:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800458:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80045f:	8b 45 08             	mov    0x8(%ebp),%eax
  800462:	c1 e0 08             	shl    $0x8,%eax
  800465:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80046a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80046d:	83 c0 04             	add    $0x4,%eax
  800470:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800473:	8b 45 0c             	mov    0xc(%ebp),%eax
  800476:	83 ec 08             	sub    $0x8,%esp
  800479:	ff 75 f4             	pushl  -0xc(%ebp)
  80047c:	50                   	push   %eax
  80047d:	e8 34 ff ff ff       	call   8003b6 <vcprintf>
  800482:	83 c4 10             	add    $0x10,%esp
  800485:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800488:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  80048f:	07 00 00 

	return cnt;
  800492:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800495:	c9                   	leave  
  800496:	c3                   	ret    

00800497 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800497:	55                   	push   %ebp
  800498:	89 e5                	mov    %esp,%ebp
  80049a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80049d:	e8 d7 0e 00 00       	call   801379 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004a2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	ff 75 f4             	pushl  -0xc(%ebp)
  8004b1:	50                   	push   %eax
  8004b2:	e8 ff fe ff ff       	call   8003b6 <vcprintf>
  8004b7:	83 c4 10             	add    $0x10,%esp
  8004ba:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004bd:	e8 d1 0e 00 00       	call   801393 <sys_unlock_cons>
	return cnt;
  8004c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004c5:	c9                   	leave  
  8004c6:	c3                   	ret    

008004c7 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004c7:	55                   	push   %ebp
  8004c8:	89 e5                	mov    %esp,%ebp
  8004ca:	53                   	push   %ebx
  8004cb:	83 ec 14             	sub    $0x14,%esp
  8004ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8004d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8004d7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004da:	8b 45 18             	mov    0x18(%ebp),%eax
  8004dd:	ba 00 00 00 00       	mov    $0x0,%edx
  8004e2:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004e5:	77 55                	ja     80053c <printnum+0x75>
  8004e7:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004ea:	72 05                	jb     8004f1 <printnum+0x2a>
  8004ec:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004ef:	77 4b                	ja     80053c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004f1:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004f4:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004f7:	8b 45 18             	mov    0x18(%ebp),%eax
  8004fa:	ba 00 00 00 00       	mov    $0x0,%edx
  8004ff:	52                   	push   %edx
  800500:	50                   	push   %eax
  800501:	ff 75 f4             	pushl  -0xc(%ebp)
  800504:	ff 75 f0             	pushl  -0x10(%ebp)
  800507:	e8 60 15 00 00       	call   801a6c <__udivdi3>
  80050c:	83 c4 10             	add    $0x10,%esp
  80050f:	83 ec 04             	sub    $0x4,%esp
  800512:	ff 75 20             	pushl  0x20(%ebp)
  800515:	53                   	push   %ebx
  800516:	ff 75 18             	pushl  0x18(%ebp)
  800519:	52                   	push   %edx
  80051a:	50                   	push   %eax
  80051b:	ff 75 0c             	pushl  0xc(%ebp)
  80051e:	ff 75 08             	pushl  0x8(%ebp)
  800521:	e8 a1 ff ff ff       	call   8004c7 <printnum>
  800526:	83 c4 20             	add    $0x20,%esp
  800529:	eb 1a                	jmp    800545 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80052b:	83 ec 08             	sub    $0x8,%esp
  80052e:	ff 75 0c             	pushl  0xc(%ebp)
  800531:	ff 75 20             	pushl  0x20(%ebp)
  800534:	8b 45 08             	mov    0x8(%ebp),%eax
  800537:	ff d0                	call   *%eax
  800539:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80053c:	ff 4d 1c             	decl   0x1c(%ebp)
  80053f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800543:	7f e6                	jg     80052b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800545:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800548:	bb 00 00 00 00       	mov    $0x0,%ebx
  80054d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800550:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800553:	53                   	push   %ebx
  800554:	51                   	push   %ecx
  800555:	52                   	push   %edx
  800556:	50                   	push   %eax
  800557:	e8 20 16 00 00       	call   801b7c <__umoddi3>
  80055c:	83 c4 10             	add    $0x10,%esp
  80055f:	05 54 21 80 00       	add    $0x802154,%eax
  800564:	8a 00                	mov    (%eax),%al
  800566:	0f be c0             	movsbl %al,%eax
  800569:	83 ec 08             	sub    $0x8,%esp
  80056c:	ff 75 0c             	pushl  0xc(%ebp)
  80056f:	50                   	push   %eax
  800570:	8b 45 08             	mov    0x8(%ebp),%eax
  800573:	ff d0                	call   *%eax
  800575:	83 c4 10             	add    $0x10,%esp
}
  800578:	90                   	nop
  800579:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80057c:	c9                   	leave  
  80057d:	c3                   	ret    

0080057e <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80057e:	55                   	push   %ebp
  80057f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800581:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800585:	7e 1c                	jle    8005a3 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800587:	8b 45 08             	mov    0x8(%ebp),%eax
  80058a:	8b 00                	mov    (%eax),%eax
  80058c:	8d 50 08             	lea    0x8(%eax),%edx
  80058f:	8b 45 08             	mov    0x8(%ebp),%eax
  800592:	89 10                	mov    %edx,(%eax)
  800594:	8b 45 08             	mov    0x8(%ebp),%eax
  800597:	8b 00                	mov    (%eax),%eax
  800599:	83 e8 08             	sub    $0x8,%eax
  80059c:	8b 50 04             	mov    0x4(%eax),%edx
  80059f:	8b 00                	mov    (%eax),%eax
  8005a1:	eb 40                	jmp    8005e3 <getuint+0x65>
	else if (lflag)
  8005a3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005a7:	74 1e                	je     8005c7 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ac:	8b 00                	mov    (%eax),%eax
  8005ae:	8d 50 04             	lea    0x4(%eax),%edx
  8005b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b4:	89 10                	mov    %edx,(%eax)
  8005b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b9:	8b 00                	mov    (%eax),%eax
  8005bb:	83 e8 04             	sub    $0x4,%eax
  8005be:	8b 00                	mov    (%eax),%eax
  8005c0:	ba 00 00 00 00       	mov    $0x0,%edx
  8005c5:	eb 1c                	jmp    8005e3 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ca:	8b 00                	mov    (%eax),%eax
  8005cc:	8d 50 04             	lea    0x4(%eax),%edx
  8005cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d2:	89 10                	mov    %edx,(%eax)
  8005d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d7:	8b 00                	mov    (%eax),%eax
  8005d9:	83 e8 04             	sub    $0x4,%eax
  8005dc:	8b 00                	mov    (%eax),%eax
  8005de:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005e3:	5d                   	pop    %ebp
  8005e4:	c3                   	ret    

008005e5 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005e5:	55                   	push   %ebp
  8005e6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005e8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005ec:	7e 1c                	jle    80060a <getint+0x25>
		return va_arg(*ap, long long);
  8005ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f1:	8b 00                	mov    (%eax),%eax
  8005f3:	8d 50 08             	lea    0x8(%eax),%edx
  8005f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f9:	89 10                	mov    %edx,(%eax)
  8005fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fe:	8b 00                	mov    (%eax),%eax
  800600:	83 e8 08             	sub    $0x8,%eax
  800603:	8b 50 04             	mov    0x4(%eax),%edx
  800606:	8b 00                	mov    (%eax),%eax
  800608:	eb 38                	jmp    800642 <getint+0x5d>
	else if (lflag)
  80060a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80060e:	74 1a                	je     80062a <getint+0x45>
		return va_arg(*ap, long);
  800610:	8b 45 08             	mov    0x8(%ebp),%eax
  800613:	8b 00                	mov    (%eax),%eax
  800615:	8d 50 04             	lea    0x4(%eax),%edx
  800618:	8b 45 08             	mov    0x8(%ebp),%eax
  80061b:	89 10                	mov    %edx,(%eax)
  80061d:	8b 45 08             	mov    0x8(%ebp),%eax
  800620:	8b 00                	mov    (%eax),%eax
  800622:	83 e8 04             	sub    $0x4,%eax
  800625:	8b 00                	mov    (%eax),%eax
  800627:	99                   	cltd   
  800628:	eb 18                	jmp    800642 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80062a:	8b 45 08             	mov    0x8(%ebp),%eax
  80062d:	8b 00                	mov    (%eax),%eax
  80062f:	8d 50 04             	lea    0x4(%eax),%edx
  800632:	8b 45 08             	mov    0x8(%ebp),%eax
  800635:	89 10                	mov    %edx,(%eax)
  800637:	8b 45 08             	mov    0x8(%ebp),%eax
  80063a:	8b 00                	mov    (%eax),%eax
  80063c:	83 e8 04             	sub    $0x4,%eax
  80063f:	8b 00                	mov    (%eax),%eax
  800641:	99                   	cltd   
}
  800642:	5d                   	pop    %ebp
  800643:	c3                   	ret    

00800644 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800644:	55                   	push   %ebp
  800645:	89 e5                	mov    %esp,%ebp
  800647:	56                   	push   %esi
  800648:	53                   	push   %ebx
  800649:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80064c:	eb 17                	jmp    800665 <vprintfmt+0x21>
			if (ch == '\0')
  80064e:	85 db                	test   %ebx,%ebx
  800650:	0f 84 c1 03 00 00    	je     800a17 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800656:	83 ec 08             	sub    $0x8,%esp
  800659:	ff 75 0c             	pushl  0xc(%ebp)
  80065c:	53                   	push   %ebx
  80065d:	8b 45 08             	mov    0x8(%ebp),%eax
  800660:	ff d0                	call   *%eax
  800662:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800665:	8b 45 10             	mov    0x10(%ebp),%eax
  800668:	8d 50 01             	lea    0x1(%eax),%edx
  80066b:	89 55 10             	mov    %edx,0x10(%ebp)
  80066e:	8a 00                	mov    (%eax),%al
  800670:	0f b6 d8             	movzbl %al,%ebx
  800673:	83 fb 25             	cmp    $0x25,%ebx
  800676:	75 d6                	jne    80064e <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800678:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80067c:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800683:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80068a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800691:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800698:	8b 45 10             	mov    0x10(%ebp),%eax
  80069b:	8d 50 01             	lea    0x1(%eax),%edx
  80069e:	89 55 10             	mov    %edx,0x10(%ebp)
  8006a1:	8a 00                	mov    (%eax),%al
  8006a3:	0f b6 d8             	movzbl %al,%ebx
  8006a6:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006a9:	83 f8 5b             	cmp    $0x5b,%eax
  8006ac:	0f 87 3d 03 00 00    	ja     8009ef <vprintfmt+0x3ab>
  8006b2:	8b 04 85 78 21 80 00 	mov    0x802178(,%eax,4),%eax
  8006b9:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006bb:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006bf:	eb d7                	jmp    800698 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006c1:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006c5:	eb d1                	jmp    800698 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006c7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006ce:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006d1:	89 d0                	mov    %edx,%eax
  8006d3:	c1 e0 02             	shl    $0x2,%eax
  8006d6:	01 d0                	add    %edx,%eax
  8006d8:	01 c0                	add    %eax,%eax
  8006da:	01 d8                	add    %ebx,%eax
  8006dc:	83 e8 30             	sub    $0x30,%eax
  8006df:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006e2:	8b 45 10             	mov    0x10(%ebp),%eax
  8006e5:	8a 00                	mov    (%eax),%al
  8006e7:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006ea:	83 fb 2f             	cmp    $0x2f,%ebx
  8006ed:	7e 3e                	jle    80072d <vprintfmt+0xe9>
  8006ef:	83 fb 39             	cmp    $0x39,%ebx
  8006f2:	7f 39                	jg     80072d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006f4:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006f7:	eb d5                	jmp    8006ce <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8006fc:	83 c0 04             	add    $0x4,%eax
  8006ff:	89 45 14             	mov    %eax,0x14(%ebp)
  800702:	8b 45 14             	mov    0x14(%ebp),%eax
  800705:	83 e8 04             	sub    $0x4,%eax
  800708:	8b 00                	mov    (%eax),%eax
  80070a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80070d:	eb 1f                	jmp    80072e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80070f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800713:	79 83                	jns    800698 <vprintfmt+0x54>
				width = 0;
  800715:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80071c:	e9 77 ff ff ff       	jmp    800698 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800721:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800728:	e9 6b ff ff ff       	jmp    800698 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80072d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80072e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800732:	0f 89 60 ff ff ff    	jns    800698 <vprintfmt+0x54>
				width = precision, precision = -1;
  800738:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80073b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80073e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800745:	e9 4e ff ff ff       	jmp    800698 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80074a:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80074d:	e9 46 ff ff ff       	jmp    800698 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800752:	8b 45 14             	mov    0x14(%ebp),%eax
  800755:	83 c0 04             	add    $0x4,%eax
  800758:	89 45 14             	mov    %eax,0x14(%ebp)
  80075b:	8b 45 14             	mov    0x14(%ebp),%eax
  80075e:	83 e8 04             	sub    $0x4,%eax
  800761:	8b 00                	mov    (%eax),%eax
  800763:	83 ec 08             	sub    $0x8,%esp
  800766:	ff 75 0c             	pushl  0xc(%ebp)
  800769:	50                   	push   %eax
  80076a:	8b 45 08             	mov    0x8(%ebp),%eax
  80076d:	ff d0                	call   *%eax
  80076f:	83 c4 10             	add    $0x10,%esp
			break;
  800772:	e9 9b 02 00 00       	jmp    800a12 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800777:	8b 45 14             	mov    0x14(%ebp),%eax
  80077a:	83 c0 04             	add    $0x4,%eax
  80077d:	89 45 14             	mov    %eax,0x14(%ebp)
  800780:	8b 45 14             	mov    0x14(%ebp),%eax
  800783:	83 e8 04             	sub    $0x4,%eax
  800786:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800788:	85 db                	test   %ebx,%ebx
  80078a:	79 02                	jns    80078e <vprintfmt+0x14a>
				err = -err;
  80078c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80078e:	83 fb 64             	cmp    $0x64,%ebx
  800791:	7f 0b                	jg     80079e <vprintfmt+0x15a>
  800793:	8b 34 9d c0 1f 80 00 	mov    0x801fc0(,%ebx,4),%esi
  80079a:	85 f6                	test   %esi,%esi
  80079c:	75 19                	jne    8007b7 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80079e:	53                   	push   %ebx
  80079f:	68 65 21 80 00       	push   $0x802165
  8007a4:	ff 75 0c             	pushl  0xc(%ebp)
  8007a7:	ff 75 08             	pushl  0x8(%ebp)
  8007aa:	e8 70 02 00 00       	call   800a1f <printfmt>
  8007af:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007b2:	e9 5b 02 00 00       	jmp    800a12 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007b7:	56                   	push   %esi
  8007b8:	68 6e 21 80 00       	push   $0x80216e
  8007bd:	ff 75 0c             	pushl  0xc(%ebp)
  8007c0:	ff 75 08             	pushl  0x8(%ebp)
  8007c3:	e8 57 02 00 00       	call   800a1f <printfmt>
  8007c8:	83 c4 10             	add    $0x10,%esp
			break;
  8007cb:	e9 42 02 00 00       	jmp    800a12 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8007d3:	83 c0 04             	add    $0x4,%eax
  8007d6:	89 45 14             	mov    %eax,0x14(%ebp)
  8007d9:	8b 45 14             	mov    0x14(%ebp),%eax
  8007dc:	83 e8 04             	sub    $0x4,%eax
  8007df:	8b 30                	mov    (%eax),%esi
  8007e1:	85 f6                	test   %esi,%esi
  8007e3:	75 05                	jne    8007ea <vprintfmt+0x1a6>
				p = "(null)";
  8007e5:	be 71 21 80 00       	mov    $0x802171,%esi
			if (width > 0 && padc != '-')
  8007ea:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007ee:	7e 6d                	jle    80085d <vprintfmt+0x219>
  8007f0:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007f4:	74 67                	je     80085d <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007f9:	83 ec 08             	sub    $0x8,%esp
  8007fc:	50                   	push   %eax
  8007fd:	56                   	push   %esi
  8007fe:	e8 1e 03 00 00       	call   800b21 <strnlen>
  800803:	83 c4 10             	add    $0x10,%esp
  800806:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800809:	eb 16                	jmp    800821 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80080b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80080f:	83 ec 08             	sub    $0x8,%esp
  800812:	ff 75 0c             	pushl  0xc(%ebp)
  800815:	50                   	push   %eax
  800816:	8b 45 08             	mov    0x8(%ebp),%eax
  800819:	ff d0                	call   *%eax
  80081b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80081e:	ff 4d e4             	decl   -0x1c(%ebp)
  800821:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800825:	7f e4                	jg     80080b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800827:	eb 34                	jmp    80085d <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800829:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80082d:	74 1c                	je     80084b <vprintfmt+0x207>
  80082f:	83 fb 1f             	cmp    $0x1f,%ebx
  800832:	7e 05                	jle    800839 <vprintfmt+0x1f5>
  800834:	83 fb 7e             	cmp    $0x7e,%ebx
  800837:	7e 12                	jle    80084b <vprintfmt+0x207>
					putch('?', putdat);
  800839:	83 ec 08             	sub    $0x8,%esp
  80083c:	ff 75 0c             	pushl  0xc(%ebp)
  80083f:	6a 3f                	push   $0x3f
  800841:	8b 45 08             	mov    0x8(%ebp),%eax
  800844:	ff d0                	call   *%eax
  800846:	83 c4 10             	add    $0x10,%esp
  800849:	eb 0f                	jmp    80085a <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80084b:	83 ec 08             	sub    $0x8,%esp
  80084e:	ff 75 0c             	pushl  0xc(%ebp)
  800851:	53                   	push   %ebx
  800852:	8b 45 08             	mov    0x8(%ebp),%eax
  800855:	ff d0                	call   *%eax
  800857:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80085a:	ff 4d e4             	decl   -0x1c(%ebp)
  80085d:	89 f0                	mov    %esi,%eax
  80085f:	8d 70 01             	lea    0x1(%eax),%esi
  800862:	8a 00                	mov    (%eax),%al
  800864:	0f be d8             	movsbl %al,%ebx
  800867:	85 db                	test   %ebx,%ebx
  800869:	74 24                	je     80088f <vprintfmt+0x24b>
  80086b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80086f:	78 b8                	js     800829 <vprintfmt+0x1e5>
  800871:	ff 4d e0             	decl   -0x20(%ebp)
  800874:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800878:	79 af                	jns    800829 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80087a:	eb 13                	jmp    80088f <vprintfmt+0x24b>
				putch(' ', putdat);
  80087c:	83 ec 08             	sub    $0x8,%esp
  80087f:	ff 75 0c             	pushl  0xc(%ebp)
  800882:	6a 20                	push   $0x20
  800884:	8b 45 08             	mov    0x8(%ebp),%eax
  800887:	ff d0                	call   *%eax
  800889:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80088c:	ff 4d e4             	decl   -0x1c(%ebp)
  80088f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800893:	7f e7                	jg     80087c <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800895:	e9 78 01 00 00       	jmp    800a12 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80089a:	83 ec 08             	sub    $0x8,%esp
  80089d:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a0:	8d 45 14             	lea    0x14(%ebp),%eax
  8008a3:	50                   	push   %eax
  8008a4:	e8 3c fd ff ff       	call   8005e5 <getint>
  8008a9:	83 c4 10             	add    $0x10,%esp
  8008ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008af:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008b5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008b8:	85 d2                	test   %edx,%edx
  8008ba:	79 23                	jns    8008df <vprintfmt+0x29b>
				putch('-', putdat);
  8008bc:	83 ec 08             	sub    $0x8,%esp
  8008bf:	ff 75 0c             	pushl  0xc(%ebp)
  8008c2:	6a 2d                	push   $0x2d
  8008c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c7:	ff d0                	call   *%eax
  8008c9:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008cf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008d2:	f7 d8                	neg    %eax
  8008d4:	83 d2 00             	adc    $0x0,%edx
  8008d7:	f7 da                	neg    %edx
  8008d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008dc:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008df:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008e6:	e9 bc 00 00 00       	jmp    8009a7 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008eb:	83 ec 08             	sub    $0x8,%esp
  8008ee:	ff 75 e8             	pushl  -0x18(%ebp)
  8008f1:	8d 45 14             	lea    0x14(%ebp),%eax
  8008f4:	50                   	push   %eax
  8008f5:	e8 84 fc ff ff       	call   80057e <getuint>
  8008fa:	83 c4 10             	add    $0x10,%esp
  8008fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800900:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800903:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80090a:	e9 98 00 00 00       	jmp    8009a7 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80090f:	83 ec 08             	sub    $0x8,%esp
  800912:	ff 75 0c             	pushl  0xc(%ebp)
  800915:	6a 58                	push   $0x58
  800917:	8b 45 08             	mov    0x8(%ebp),%eax
  80091a:	ff d0                	call   *%eax
  80091c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80091f:	83 ec 08             	sub    $0x8,%esp
  800922:	ff 75 0c             	pushl  0xc(%ebp)
  800925:	6a 58                	push   $0x58
  800927:	8b 45 08             	mov    0x8(%ebp),%eax
  80092a:	ff d0                	call   *%eax
  80092c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80092f:	83 ec 08             	sub    $0x8,%esp
  800932:	ff 75 0c             	pushl  0xc(%ebp)
  800935:	6a 58                	push   $0x58
  800937:	8b 45 08             	mov    0x8(%ebp),%eax
  80093a:	ff d0                	call   *%eax
  80093c:	83 c4 10             	add    $0x10,%esp
			break;
  80093f:	e9 ce 00 00 00       	jmp    800a12 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800944:	83 ec 08             	sub    $0x8,%esp
  800947:	ff 75 0c             	pushl  0xc(%ebp)
  80094a:	6a 30                	push   $0x30
  80094c:	8b 45 08             	mov    0x8(%ebp),%eax
  80094f:	ff d0                	call   *%eax
  800951:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800954:	83 ec 08             	sub    $0x8,%esp
  800957:	ff 75 0c             	pushl  0xc(%ebp)
  80095a:	6a 78                	push   $0x78
  80095c:	8b 45 08             	mov    0x8(%ebp),%eax
  80095f:	ff d0                	call   *%eax
  800961:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800964:	8b 45 14             	mov    0x14(%ebp),%eax
  800967:	83 c0 04             	add    $0x4,%eax
  80096a:	89 45 14             	mov    %eax,0x14(%ebp)
  80096d:	8b 45 14             	mov    0x14(%ebp),%eax
  800970:	83 e8 04             	sub    $0x4,%eax
  800973:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800975:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800978:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80097f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800986:	eb 1f                	jmp    8009a7 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800988:	83 ec 08             	sub    $0x8,%esp
  80098b:	ff 75 e8             	pushl  -0x18(%ebp)
  80098e:	8d 45 14             	lea    0x14(%ebp),%eax
  800991:	50                   	push   %eax
  800992:	e8 e7 fb ff ff       	call   80057e <getuint>
  800997:	83 c4 10             	add    $0x10,%esp
  80099a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80099d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009a0:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009a7:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009ae:	83 ec 04             	sub    $0x4,%esp
  8009b1:	52                   	push   %edx
  8009b2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009b5:	50                   	push   %eax
  8009b6:	ff 75 f4             	pushl  -0xc(%ebp)
  8009b9:	ff 75 f0             	pushl  -0x10(%ebp)
  8009bc:	ff 75 0c             	pushl  0xc(%ebp)
  8009bf:	ff 75 08             	pushl  0x8(%ebp)
  8009c2:	e8 00 fb ff ff       	call   8004c7 <printnum>
  8009c7:	83 c4 20             	add    $0x20,%esp
			break;
  8009ca:	eb 46                	jmp    800a12 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009cc:	83 ec 08             	sub    $0x8,%esp
  8009cf:	ff 75 0c             	pushl  0xc(%ebp)
  8009d2:	53                   	push   %ebx
  8009d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d6:	ff d0                	call   *%eax
  8009d8:	83 c4 10             	add    $0x10,%esp
			break;
  8009db:	eb 35                	jmp    800a12 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009dd:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009e4:	eb 2c                	jmp    800a12 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009e6:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009ed:	eb 23                	jmp    800a12 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009ef:	83 ec 08             	sub    $0x8,%esp
  8009f2:	ff 75 0c             	pushl  0xc(%ebp)
  8009f5:	6a 25                	push   $0x25
  8009f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fa:	ff d0                	call   *%eax
  8009fc:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8009ff:	ff 4d 10             	decl   0x10(%ebp)
  800a02:	eb 03                	jmp    800a07 <vprintfmt+0x3c3>
  800a04:	ff 4d 10             	decl   0x10(%ebp)
  800a07:	8b 45 10             	mov    0x10(%ebp),%eax
  800a0a:	48                   	dec    %eax
  800a0b:	8a 00                	mov    (%eax),%al
  800a0d:	3c 25                	cmp    $0x25,%al
  800a0f:	75 f3                	jne    800a04 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a11:	90                   	nop
		}
	}
  800a12:	e9 35 fc ff ff       	jmp    80064c <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a17:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a18:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a1b:	5b                   	pop    %ebx
  800a1c:	5e                   	pop    %esi
  800a1d:	5d                   	pop    %ebp
  800a1e:	c3                   	ret    

00800a1f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a1f:	55                   	push   %ebp
  800a20:	89 e5                	mov    %esp,%ebp
  800a22:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a25:	8d 45 10             	lea    0x10(%ebp),%eax
  800a28:	83 c0 04             	add    $0x4,%eax
  800a2b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a2e:	8b 45 10             	mov    0x10(%ebp),%eax
  800a31:	ff 75 f4             	pushl  -0xc(%ebp)
  800a34:	50                   	push   %eax
  800a35:	ff 75 0c             	pushl  0xc(%ebp)
  800a38:	ff 75 08             	pushl  0x8(%ebp)
  800a3b:	e8 04 fc ff ff       	call   800644 <vprintfmt>
  800a40:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a43:	90                   	nop
  800a44:	c9                   	leave  
  800a45:	c3                   	ret    

00800a46 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a46:	55                   	push   %ebp
  800a47:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4c:	8b 40 08             	mov    0x8(%eax),%eax
  800a4f:	8d 50 01             	lea    0x1(%eax),%edx
  800a52:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a55:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a58:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5b:	8b 10                	mov    (%eax),%edx
  800a5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a60:	8b 40 04             	mov    0x4(%eax),%eax
  800a63:	39 c2                	cmp    %eax,%edx
  800a65:	73 12                	jae    800a79 <sprintputch+0x33>
		*b->buf++ = ch;
  800a67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6a:	8b 00                	mov    (%eax),%eax
  800a6c:	8d 48 01             	lea    0x1(%eax),%ecx
  800a6f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a72:	89 0a                	mov    %ecx,(%edx)
  800a74:	8b 55 08             	mov    0x8(%ebp),%edx
  800a77:	88 10                	mov    %dl,(%eax)
}
  800a79:	90                   	nop
  800a7a:	5d                   	pop    %ebp
  800a7b:	c3                   	ret    

00800a7c <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a7c:	55                   	push   %ebp
  800a7d:	89 e5                	mov    %esp,%ebp
  800a7f:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a82:	8b 45 08             	mov    0x8(%ebp),%eax
  800a85:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a88:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a91:	01 d0                	add    %edx,%eax
  800a93:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a96:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a9d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800aa1:	74 06                	je     800aa9 <vsnprintf+0x2d>
  800aa3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800aa7:	7f 07                	jg     800ab0 <vsnprintf+0x34>
		return -E_INVAL;
  800aa9:	b8 03 00 00 00       	mov    $0x3,%eax
  800aae:	eb 20                	jmp    800ad0 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ab0:	ff 75 14             	pushl  0x14(%ebp)
  800ab3:	ff 75 10             	pushl  0x10(%ebp)
  800ab6:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ab9:	50                   	push   %eax
  800aba:	68 46 0a 80 00       	push   $0x800a46
  800abf:	e8 80 fb ff ff       	call   800644 <vprintfmt>
  800ac4:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ac7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800aca:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800acd:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ad0:	c9                   	leave  
  800ad1:	c3                   	ret    

00800ad2 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ad2:	55                   	push   %ebp
  800ad3:	89 e5                	mov    %esp,%ebp
  800ad5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ad8:	8d 45 10             	lea    0x10(%ebp),%eax
  800adb:	83 c0 04             	add    $0x4,%eax
  800ade:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ae1:	8b 45 10             	mov    0x10(%ebp),%eax
  800ae4:	ff 75 f4             	pushl  -0xc(%ebp)
  800ae7:	50                   	push   %eax
  800ae8:	ff 75 0c             	pushl  0xc(%ebp)
  800aeb:	ff 75 08             	pushl  0x8(%ebp)
  800aee:	e8 89 ff ff ff       	call   800a7c <vsnprintf>
  800af3:	83 c4 10             	add    $0x10,%esp
  800af6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800af9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800afc:	c9                   	leave  
  800afd:	c3                   	ret    

00800afe <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800afe:	55                   	push   %ebp
  800aff:	89 e5                	mov    %esp,%ebp
  800b01:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b04:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b0b:	eb 06                	jmp    800b13 <strlen+0x15>
		n++;
  800b0d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b10:	ff 45 08             	incl   0x8(%ebp)
  800b13:	8b 45 08             	mov    0x8(%ebp),%eax
  800b16:	8a 00                	mov    (%eax),%al
  800b18:	84 c0                	test   %al,%al
  800b1a:	75 f1                	jne    800b0d <strlen+0xf>
		n++;
	return n;
  800b1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b1f:	c9                   	leave  
  800b20:	c3                   	ret    

00800b21 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b21:	55                   	push   %ebp
  800b22:	89 e5                	mov    %esp,%ebp
  800b24:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b27:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b2e:	eb 09                	jmp    800b39 <strnlen+0x18>
		n++;
  800b30:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b33:	ff 45 08             	incl   0x8(%ebp)
  800b36:	ff 4d 0c             	decl   0xc(%ebp)
  800b39:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b3d:	74 09                	je     800b48 <strnlen+0x27>
  800b3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b42:	8a 00                	mov    (%eax),%al
  800b44:	84 c0                	test   %al,%al
  800b46:	75 e8                	jne    800b30 <strnlen+0xf>
		n++;
	return n;
  800b48:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b4b:	c9                   	leave  
  800b4c:	c3                   	ret    

00800b4d <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b4d:	55                   	push   %ebp
  800b4e:	89 e5                	mov    %esp,%ebp
  800b50:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b53:	8b 45 08             	mov    0x8(%ebp),%eax
  800b56:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b59:	90                   	nop
  800b5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5d:	8d 50 01             	lea    0x1(%eax),%edx
  800b60:	89 55 08             	mov    %edx,0x8(%ebp)
  800b63:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b66:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b69:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b6c:	8a 12                	mov    (%edx),%dl
  800b6e:	88 10                	mov    %dl,(%eax)
  800b70:	8a 00                	mov    (%eax),%al
  800b72:	84 c0                	test   %al,%al
  800b74:	75 e4                	jne    800b5a <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b76:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b79:	c9                   	leave  
  800b7a:	c3                   	ret    

00800b7b <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b7b:	55                   	push   %ebp
  800b7c:	89 e5                	mov    %esp,%ebp
  800b7e:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b81:	8b 45 08             	mov    0x8(%ebp),%eax
  800b84:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b87:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b8e:	eb 1f                	jmp    800baf <strncpy+0x34>
		*dst++ = *src;
  800b90:	8b 45 08             	mov    0x8(%ebp),%eax
  800b93:	8d 50 01             	lea    0x1(%eax),%edx
  800b96:	89 55 08             	mov    %edx,0x8(%ebp)
  800b99:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b9c:	8a 12                	mov    (%edx),%dl
  800b9e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800ba0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba3:	8a 00                	mov    (%eax),%al
  800ba5:	84 c0                	test   %al,%al
  800ba7:	74 03                	je     800bac <strncpy+0x31>
			src++;
  800ba9:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800bac:	ff 45 fc             	incl   -0x4(%ebp)
  800baf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bb2:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bb5:	72 d9                	jb     800b90 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800bb7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800bba:	c9                   	leave  
  800bbb:	c3                   	ret    

00800bbc <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800bbc:	55                   	push   %ebp
  800bbd:	89 e5                	mov    %esp,%ebp
  800bbf:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800bc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800bc8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bcc:	74 30                	je     800bfe <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800bce:	eb 16                	jmp    800be6 <strlcpy+0x2a>
			*dst++ = *src++;
  800bd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd3:	8d 50 01             	lea    0x1(%eax),%edx
  800bd6:	89 55 08             	mov    %edx,0x8(%ebp)
  800bd9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bdc:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bdf:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800be2:	8a 12                	mov    (%edx),%dl
  800be4:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800be6:	ff 4d 10             	decl   0x10(%ebp)
  800be9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bed:	74 09                	je     800bf8 <strlcpy+0x3c>
  800bef:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf2:	8a 00                	mov    (%eax),%al
  800bf4:	84 c0                	test   %al,%al
  800bf6:	75 d8                	jne    800bd0 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800bf8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfb:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800bfe:	8b 55 08             	mov    0x8(%ebp),%edx
  800c01:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c04:	29 c2                	sub    %eax,%edx
  800c06:	89 d0                	mov    %edx,%eax
}
  800c08:	c9                   	leave  
  800c09:	c3                   	ret    

00800c0a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c0a:	55                   	push   %ebp
  800c0b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c0d:	eb 06                	jmp    800c15 <strcmp+0xb>
		p++, q++;
  800c0f:	ff 45 08             	incl   0x8(%ebp)
  800c12:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c15:	8b 45 08             	mov    0x8(%ebp),%eax
  800c18:	8a 00                	mov    (%eax),%al
  800c1a:	84 c0                	test   %al,%al
  800c1c:	74 0e                	je     800c2c <strcmp+0x22>
  800c1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c21:	8a 10                	mov    (%eax),%dl
  800c23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c26:	8a 00                	mov    (%eax),%al
  800c28:	38 c2                	cmp    %al,%dl
  800c2a:	74 e3                	je     800c0f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2f:	8a 00                	mov    (%eax),%al
  800c31:	0f b6 d0             	movzbl %al,%edx
  800c34:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c37:	8a 00                	mov    (%eax),%al
  800c39:	0f b6 c0             	movzbl %al,%eax
  800c3c:	29 c2                	sub    %eax,%edx
  800c3e:	89 d0                	mov    %edx,%eax
}
  800c40:	5d                   	pop    %ebp
  800c41:	c3                   	ret    

00800c42 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c42:	55                   	push   %ebp
  800c43:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c45:	eb 09                	jmp    800c50 <strncmp+0xe>
		n--, p++, q++;
  800c47:	ff 4d 10             	decl   0x10(%ebp)
  800c4a:	ff 45 08             	incl   0x8(%ebp)
  800c4d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c50:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c54:	74 17                	je     800c6d <strncmp+0x2b>
  800c56:	8b 45 08             	mov    0x8(%ebp),%eax
  800c59:	8a 00                	mov    (%eax),%al
  800c5b:	84 c0                	test   %al,%al
  800c5d:	74 0e                	je     800c6d <strncmp+0x2b>
  800c5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c62:	8a 10                	mov    (%eax),%dl
  800c64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c67:	8a 00                	mov    (%eax),%al
  800c69:	38 c2                	cmp    %al,%dl
  800c6b:	74 da                	je     800c47 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c6d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c71:	75 07                	jne    800c7a <strncmp+0x38>
		return 0;
  800c73:	b8 00 00 00 00       	mov    $0x0,%eax
  800c78:	eb 14                	jmp    800c8e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7d:	8a 00                	mov    (%eax),%al
  800c7f:	0f b6 d0             	movzbl %al,%edx
  800c82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c85:	8a 00                	mov    (%eax),%al
  800c87:	0f b6 c0             	movzbl %al,%eax
  800c8a:	29 c2                	sub    %eax,%edx
  800c8c:	89 d0                	mov    %edx,%eax
}
  800c8e:	5d                   	pop    %ebp
  800c8f:	c3                   	ret    

00800c90 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c90:	55                   	push   %ebp
  800c91:	89 e5                	mov    %esp,%ebp
  800c93:	83 ec 04             	sub    $0x4,%esp
  800c96:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c99:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c9c:	eb 12                	jmp    800cb0 <strchr+0x20>
		if (*s == c)
  800c9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca1:	8a 00                	mov    (%eax),%al
  800ca3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ca6:	75 05                	jne    800cad <strchr+0x1d>
			return (char *) s;
  800ca8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cab:	eb 11                	jmp    800cbe <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800cad:	ff 45 08             	incl   0x8(%ebp)
  800cb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb3:	8a 00                	mov    (%eax),%al
  800cb5:	84 c0                	test   %al,%al
  800cb7:	75 e5                	jne    800c9e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800cb9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800cbe:	c9                   	leave  
  800cbf:	c3                   	ret    

00800cc0 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800cc0:	55                   	push   %ebp
  800cc1:	89 e5                	mov    %esp,%ebp
  800cc3:	83 ec 04             	sub    $0x4,%esp
  800cc6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ccc:	eb 0d                	jmp    800cdb <strfind+0x1b>
		if (*s == c)
  800cce:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd1:	8a 00                	mov    (%eax),%al
  800cd3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cd6:	74 0e                	je     800ce6 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800cd8:	ff 45 08             	incl   0x8(%ebp)
  800cdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cde:	8a 00                	mov    (%eax),%al
  800ce0:	84 c0                	test   %al,%al
  800ce2:	75 ea                	jne    800cce <strfind+0xe>
  800ce4:	eb 01                	jmp    800ce7 <strfind+0x27>
		if (*s == c)
			break;
  800ce6:	90                   	nop
	return (char *) s;
  800ce7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800cea:	c9                   	leave  
  800ceb:	c3                   	ret    

00800cec <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800cec:	55                   	push   %ebp
  800ced:	89 e5                	mov    %esp,%ebp
  800cef:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800cf2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800cf8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800cfc:	76 63                	jbe    800d61 <memset+0x75>
		uint64 data_block = c;
  800cfe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d01:	99                   	cltd   
  800d02:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d05:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d0b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d0e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d12:	c1 e0 08             	shl    $0x8,%eax
  800d15:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d18:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d1e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d21:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d25:	c1 e0 10             	shl    $0x10,%eax
  800d28:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d2b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d31:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d34:	89 c2                	mov    %eax,%edx
  800d36:	b8 00 00 00 00       	mov    $0x0,%eax
  800d3b:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d3e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d41:	eb 18                	jmp    800d5b <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d43:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d46:	8d 41 08             	lea    0x8(%ecx),%eax
  800d49:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d4f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d52:	89 01                	mov    %eax,(%ecx)
  800d54:	89 51 04             	mov    %edx,0x4(%ecx)
  800d57:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d5b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d5f:	77 e2                	ja     800d43 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d61:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d65:	74 23                	je     800d8a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d67:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d6a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d6d:	eb 0e                	jmp    800d7d <memset+0x91>
			*p8++ = (uint8)c;
  800d6f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d72:	8d 50 01             	lea    0x1(%eax),%edx
  800d75:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d78:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d7b:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d7d:	8b 45 10             	mov    0x10(%ebp),%eax
  800d80:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d83:	89 55 10             	mov    %edx,0x10(%ebp)
  800d86:	85 c0                	test   %eax,%eax
  800d88:	75 e5                	jne    800d6f <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d8a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d8d:	c9                   	leave  
  800d8e:	c3                   	ret    

00800d8f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d8f:	55                   	push   %ebp
  800d90:	89 e5                	mov    %esp,%ebp
  800d92:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d95:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d98:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800da1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800da5:	76 24                	jbe    800dcb <memcpy+0x3c>
		while(n >= 8){
  800da7:	eb 1c                	jmp    800dc5 <memcpy+0x36>
			*d64 = *s64;
  800da9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dac:	8b 50 04             	mov    0x4(%eax),%edx
  800daf:	8b 00                	mov    (%eax),%eax
  800db1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800db4:	89 01                	mov    %eax,(%ecx)
  800db6:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800db9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800dbd:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800dc1:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800dc5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dc9:	77 de                	ja     800da9 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800dcb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dcf:	74 31                	je     800e02 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800dd1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800dd7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dda:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800ddd:	eb 16                	jmp    800df5 <memcpy+0x66>
			*d8++ = *s8++;
  800ddf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800de2:	8d 50 01             	lea    0x1(%eax),%edx
  800de5:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800de8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800deb:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dee:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800df1:	8a 12                	mov    (%edx),%dl
  800df3:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800df5:	8b 45 10             	mov    0x10(%ebp),%eax
  800df8:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dfb:	89 55 10             	mov    %edx,0x10(%ebp)
  800dfe:	85 c0                	test   %eax,%eax
  800e00:	75 dd                	jne    800ddf <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e02:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e05:	c9                   	leave  
  800e06:	c3                   	ret    

00800e07 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e07:	55                   	push   %ebp
  800e08:	89 e5                	mov    %esp,%ebp
  800e0a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e10:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e13:	8b 45 08             	mov    0x8(%ebp),%eax
  800e16:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e19:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e1c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e1f:	73 50                	jae    800e71 <memmove+0x6a>
  800e21:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e24:	8b 45 10             	mov    0x10(%ebp),%eax
  800e27:	01 d0                	add    %edx,%eax
  800e29:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e2c:	76 43                	jbe    800e71 <memmove+0x6a>
		s += n;
  800e2e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e31:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e34:	8b 45 10             	mov    0x10(%ebp),%eax
  800e37:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e3a:	eb 10                	jmp    800e4c <memmove+0x45>
			*--d = *--s;
  800e3c:	ff 4d f8             	decl   -0x8(%ebp)
  800e3f:	ff 4d fc             	decl   -0x4(%ebp)
  800e42:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e45:	8a 10                	mov    (%eax),%dl
  800e47:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e4a:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e4c:	8b 45 10             	mov    0x10(%ebp),%eax
  800e4f:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e52:	89 55 10             	mov    %edx,0x10(%ebp)
  800e55:	85 c0                	test   %eax,%eax
  800e57:	75 e3                	jne    800e3c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e59:	eb 23                	jmp    800e7e <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e5b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e5e:	8d 50 01             	lea    0x1(%eax),%edx
  800e61:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e64:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e67:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e6a:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e6d:	8a 12                	mov    (%edx),%dl
  800e6f:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e71:	8b 45 10             	mov    0x10(%ebp),%eax
  800e74:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e77:	89 55 10             	mov    %edx,0x10(%ebp)
  800e7a:	85 c0                	test   %eax,%eax
  800e7c:	75 dd                	jne    800e5b <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e7e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e81:	c9                   	leave  
  800e82:	c3                   	ret    

00800e83 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e83:	55                   	push   %ebp
  800e84:	89 e5                	mov    %esp,%ebp
  800e86:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e89:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e92:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e95:	eb 2a                	jmp    800ec1 <memcmp+0x3e>
		if (*s1 != *s2)
  800e97:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e9a:	8a 10                	mov    (%eax),%dl
  800e9c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e9f:	8a 00                	mov    (%eax),%al
  800ea1:	38 c2                	cmp    %al,%dl
  800ea3:	74 16                	je     800ebb <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800ea5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ea8:	8a 00                	mov    (%eax),%al
  800eaa:	0f b6 d0             	movzbl %al,%edx
  800ead:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eb0:	8a 00                	mov    (%eax),%al
  800eb2:	0f b6 c0             	movzbl %al,%eax
  800eb5:	29 c2                	sub    %eax,%edx
  800eb7:	89 d0                	mov    %edx,%eax
  800eb9:	eb 18                	jmp    800ed3 <memcmp+0x50>
		s1++, s2++;
  800ebb:	ff 45 fc             	incl   -0x4(%ebp)
  800ebe:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800ec1:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec4:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ec7:	89 55 10             	mov    %edx,0x10(%ebp)
  800eca:	85 c0                	test   %eax,%eax
  800ecc:	75 c9                	jne    800e97 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800ece:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ed3:	c9                   	leave  
  800ed4:	c3                   	ret    

00800ed5 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800ed5:	55                   	push   %ebp
  800ed6:	89 e5                	mov    %esp,%ebp
  800ed8:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800edb:	8b 55 08             	mov    0x8(%ebp),%edx
  800ede:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee1:	01 d0                	add    %edx,%eax
  800ee3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800ee6:	eb 15                	jmp    800efd <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800ee8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eeb:	8a 00                	mov    (%eax),%al
  800eed:	0f b6 d0             	movzbl %al,%edx
  800ef0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef3:	0f b6 c0             	movzbl %al,%eax
  800ef6:	39 c2                	cmp    %eax,%edx
  800ef8:	74 0d                	je     800f07 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800efa:	ff 45 08             	incl   0x8(%ebp)
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f03:	72 e3                	jb     800ee8 <memfind+0x13>
  800f05:	eb 01                	jmp    800f08 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f07:	90                   	nop
	return (void *) s;
  800f08:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f0b:	c9                   	leave  
  800f0c:	c3                   	ret    

00800f0d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f0d:	55                   	push   %ebp
  800f0e:	89 e5                	mov    %esp,%ebp
  800f10:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f13:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f1a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f21:	eb 03                	jmp    800f26 <strtol+0x19>
		s++;
  800f23:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f26:	8b 45 08             	mov    0x8(%ebp),%eax
  800f29:	8a 00                	mov    (%eax),%al
  800f2b:	3c 20                	cmp    $0x20,%al
  800f2d:	74 f4                	je     800f23 <strtol+0x16>
  800f2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f32:	8a 00                	mov    (%eax),%al
  800f34:	3c 09                	cmp    $0x9,%al
  800f36:	74 eb                	je     800f23 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f38:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3b:	8a 00                	mov    (%eax),%al
  800f3d:	3c 2b                	cmp    $0x2b,%al
  800f3f:	75 05                	jne    800f46 <strtol+0x39>
		s++;
  800f41:	ff 45 08             	incl   0x8(%ebp)
  800f44:	eb 13                	jmp    800f59 <strtol+0x4c>
	else if (*s == '-')
  800f46:	8b 45 08             	mov    0x8(%ebp),%eax
  800f49:	8a 00                	mov    (%eax),%al
  800f4b:	3c 2d                	cmp    $0x2d,%al
  800f4d:	75 0a                	jne    800f59 <strtol+0x4c>
		s++, neg = 1;
  800f4f:	ff 45 08             	incl   0x8(%ebp)
  800f52:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f59:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f5d:	74 06                	je     800f65 <strtol+0x58>
  800f5f:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f63:	75 20                	jne    800f85 <strtol+0x78>
  800f65:	8b 45 08             	mov    0x8(%ebp),%eax
  800f68:	8a 00                	mov    (%eax),%al
  800f6a:	3c 30                	cmp    $0x30,%al
  800f6c:	75 17                	jne    800f85 <strtol+0x78>
  800f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f71:	40                   	inc    %eax
  800f72:	8a 00                	mov    (%eax),%al
  800f74:	3c 78                	cmp    $0x78,%al
  800f76:	75 0d                	jne    800f85 <strtol+0x78>
		s += 2, base = 16;
  800f78:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f7c:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f83:	eb 28                	jmp    800fad <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f85:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f89:	75 15                	jne    800fa0 <strtol+0x93>
  800f8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8e:	8a 00                	mov    (%eax),%al
  800f90:	3c 30                	cmp    $0x30,%al
  800f92:	75 0c                	jne    800fa0 <strtol+0x93>
		s++, base = 8;
  800f94:	ff 45 08             	incl   0x8(%ebp)
  800f97:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f9e:	eb 0d                	jmp    800fad <strtol+0xa0>
	else if (base == 0)
  800fa0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa4:	75 07                	jne    800fad <strtol+0xa0>
		base = 10;
  800fa6:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800fad:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb0:	8a 00                	mov    (%eax),%al
  800fb2:	3c 2f                	cmp    $0x2f,%al
  800fb4:	7e 19                	jle    800fcf <strtol+0xc2>
  800fb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb9:	8a 00                	mov    (%eax),%al
  800fbb:	3c 39                	cmp    $0x39,%al
  800fbd:	7f 10                	jg     800fcf <strtol+0xc2>
			dig = *s - '0';
  800fbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc2:	8a 00                	mov    (%eax),%al
  800fc4:	0f be c0             	movsbl %al,%eax
  800fc7:	83 e8 30             	sub    $0x30,%eax
  800fca:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fcd:	eb 42                	jmp    801011 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800fcf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd2:	8a 00                	mov    (%eax),%al
  800fd4:	3c 60                	cmp    $0x60,%al
  800fd6:	7e 19                	jle    800ff1 <strtol+0xe4>
  800fd8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdb:	8a 00                	mov    (%eax),%al
  800fdd:	3c 7a                	cmp    $0x7a,%al
  800fdf:	7f 10                	jg     800ff1 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800fe1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe4:	8a 00                	mov    (%eax),%al
  800fe6:	0f be c0             	movsbl %al,%eax
  800fe9:	83 e8 57             	sub    $0x57,%eax
  800fec:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fef:	eb 20                	jmp    801011 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800ff1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff4:	8a 00                	mov    (%eax),%al
  800ff6:	3c 40                	cmp    $0x40,%al
  800ff8:	7e 39                	jle    801033 <strtol+0x126>
  800ffa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffd:	8a 00                	mov    (%eax),%al
  800fff:	3c 5a                	cmp    $0x5a,%al
  801001:	7f 30                	jg     801033 <strtol+0x126>
			dig = *s - 'A' + 10;
  801003:	8b 45 08             	mov    0x8(%ebp),%eax
  801006:	8a 00                	mov    (%eax),%al
  801008:	0f be c0             	movsbl %al,%eax
  80100b:	83 e8 37             	sub    $0x37,%eax
  80100e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801011:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801014:	3b 45 10             	cmp    0x10(%ebp),%eax
  801017:	7d 19                	jge    801032 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801019:	ff 45 08             	incl   0x8(%ebp)
  80101c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101f:	0f af 45 10          	imul   0x10(%ebp),%eax
  801023:	89 c2                	mov    %eax,%edx
  801025:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801028:	01 d0                	add    %edx,%eax
  80102a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80102d:	e9 7b ff ff ff       	jmp    800fad <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801032:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801033:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801037:	74 08                	je     801041 <strtol+0x134>
		*endptr = (char *) s;
  801039:	8b 45 0c             	mov    0xc(%ebp),%eax
  80103c:	8b 55 08             	mov    0x8(%ebp),%edx
  80103f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801041:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801045:	74 07                	je     80104e <strtol+0x141>
  801047:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80104a:	f7 d8                	neg    %eax
  80104c:	eb 03                	jmp    801051 <strtol+0x144>
  80104e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801051:	c9                   	leave  
  801052:	c3                   	ret    

00801053 <ltostr>:

void
ltostr(long value, char *str)
{
  801053:	55                   	push   %ebp
  801054:	89 e5                	mov    %esp,%ebp
  801056:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801059:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801060:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801067:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80106b:	79 13                	jns    801080 <ltostr+0x2d>
	{
		neg = 1;
  80106d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801074:	8b 45 0c             	mov    0xc(%ebp),%eax
  801077:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80107a:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80107d:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801080:	8b 45 08             	mov    0x8(%ebp),%eax
  801083:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801088:	99                   	cltd   
  801089:	f7 f9                	idiv   %ecx
  80108b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80108e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801091:	8d 50 01             	lea    0x1(%eax),%edx
  801094:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801097:	89 c2                	mov    %eax,%edx
  801099:	8b 45 0c             	mov    0xc(%ebp),%eax
  80109c:	01 d0                	add    %edx,%eax
  80109e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8010a1:	83 c2 30             	add    $0x30,%edx
  8010a4:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8010a6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010a9:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8010ae:	f7 e9                	imul   %ecx
  8010b0:	c1 fa 02             	sar    $0x2,%edx
  8010b3:	89 c8                	mov    %ecx,%eax
  8010b5:	c1 f8 1f             	sar    $0x1f,%eax
  8010b8:	29 c2                	sub    %eax,%edx
  8010ba:	89 d0                	mov    %edx,%eax
  8010bc:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8010bf:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010c3:	75 bb                	jne    801080 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8010c5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8010cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010cf:	48                   	dec    %eax
  8010d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010d3:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010d7:	74 3d                	je     801116 <ltostr+0xc3>
		start = 1 ;
  8010d9:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010e0:	eb 34                	jmp    801116 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010e2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e8:	01 d0                	add    %edx,%eax
  8010ea:	8a 00                	mov    (%eax),%al
  8010ec:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8010ef:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f5:	01 c2                	add    %eax,%edx
  8010f7:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8010fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010fd:	01 c8                	add    %ecx,%eax
  8010ff:	8a 00                	mov    (%eax),%al
  801101:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801103:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801106:	8b 45 0c             	mov    0xc(%ebp),%eax
  801109:	01 c2                	add    %eax,%edx
  80110b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80110e:	88 02                	mov    %al,(%edx)
		start++ ;
  801110:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801113:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801116:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801119:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80111c:	7c c4                	jl     8010e2 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80111e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801121:	8b 45 0c             	mov    0xc(%ebp),%eax
  801124:	01 d0                	add    %edx,%eax
  801126:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801129:	90                   	nop
  80112a:	c9                   	leave  
  80112b:	c3                   	ret    

0080112c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80112c:	55                   	push   %ebp
  80112d:	89 e5                	mov    %esp,%ebp
  80112f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801132:	ff 75 08             	pushl  0x8(%ebp)
  801135:	e8 c4 f9 ff ff       	call   800afe <strlen>
  80113a:	83 c4 04             	add    $0x4,%esp
  80113d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801140:	ff 75 0c             	pushl  0xc(%ebp)
  801143:	e8 b6 f9 ff ff       	call   800afe <strlen>
  801148:	83 c4 04             	add    $0x4,%esp
  80114b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80114e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801155:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80115c:	eb 17                	jmp    801175 <strcconcat+0x49>
		final[s] = str1[s] ;
  80115e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801161:	8b 45 10             	mov    0x10(%ebp),%eax
  801164:	01 c2                	add    %eax,%edx
  801166:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801169:	8b 45 08             	mov    0x8(%ebp),%eax
  80116c:	01 c8                	add    %ecx,%eax
  80116e:	8a 00                	mov    (%eax),%al
  801170:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801172:	ff 45 fc             	incl   -0x4(%ebp)
  801175:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801178:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80117b:	7c e1                	jl     80115e <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80117d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801184:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80118b:	eb 1f                	jmp    8011ac <strcconcat+0x80>
		final[s++] = str2[i] ;
  80118d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801190:	8d 50 01             	lea    0x1(%eax),%edx
  801193:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801196:	89 c2                	mov    %eax,%edx
  801198:	8b 45 10             	mov    0x10(%ebp),%eax
  80119b:	01 c2                	add    %eax,%edx
  80119d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a3:	01 c8                	add    %ecx,%eax
  8011a5:	8a 00                	mov    (%eax),%al
  8011a7:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8011a9:	ff 45 f8             	incl   -0x8(%ebp)
  8011ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011af:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8011b2:	7c d9                	jl     80118d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8011b4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ba:	01 d0                	add    %edx,%eax
  8011bc:	c6 00 00             	movb   $0x0,(%eax)
}
  8011bf:	90                   	nop
  8011c0:	c9                   	leave  
  8011c1:	c3                   	ret    

008011c2 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8011c2:	55                   	push   %ebp
  8011c3:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8011c5:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011ce:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d1:	8b 00                	mov    (%eax),%eax
  8011d3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011da:	8b 45 10             	mov    0x10(%ebp),%eax
  8011dd:	01 d0                	add    %edx,%eax
  8011df:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011e5:	eb 0c                	jmp    8011f3 <strsplit+0x31>
			*string++ = 0;
  8011e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ea:	8d 50 01             	lea    0x1(%eax),%edx
  8011ed:	89 55 08             	mov    %edx,0x8(%ebp)
  8011f0:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f6:	8a 00                	mov    (%eax),%al
  8011f8:	84 c0                	test   %al,%al
  8011fa:	74 18                	je     801214 <strsplit+0x52>
  8011fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ff:	8a 00                	mov    (%eax),%al
  801201:	0f be c0             	movsbl %al,%eax
  801204:	50                   	push   %eax
  801205:	ff 75 0c             	pushl  0xc(%ebp)
  801208:	e8 83 fa ff ff       	call   800c90 <strchr>
  80120d:	83 c4 08             	add    $0x8,%esp
  801210:	85 c0                	test   %eax,%eax
  801212:	75 d3                	jne    8011e7 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801214:	8b 45 08             	mov    0x8(%ebp),%eax
  801217:	8a 00                	mov    (%eax),%al
  801219:	84 c0                	test   %al,%al
  80121b:	74 5a                	je     801277 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80121d:	8b 45 14             	mov    0x14(%ebp),%eax
  801220:	8b 00                	mov    (%eax),%eax
  801222:	83 f8 0f             	cmp    $0xf,%eax
  801225:	75 07                	jne    80122e <strsplit+0x6c>
		{
			return 0;
  801227:	b8 00 00 00 00       	mov    $0x0,%eax
  80122c:	eb 66                	jmp    801294 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80122e:	8b 45 14             	mov    0x14(%ebp),%eax
  801231:	8b 00                	mov    (%eax),%eax
  801233:	8d 48 01             	lea    0x1(%eax),%ecx
  801236:	8b 55 14             	mov    0x14(%ebp),%edx
  801239:	89 0a                	mov    %ecx,(%edx)
  80123b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801242:	8b 45 10             	mov    0x10(%ebp),%eax
  801245:	01 c2                	add    %eax,%edx
  801247:	8b 45 08             	mov    0x8(%ebp),%eax
  80124a:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80124c:	eb 03                	jmp    801251 <strsplit+0x8f>
			string++;
  80124e:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801251:	8b 45 08             	mov    0x8(%ebp),%eax
  801254:	8a 00                	mov    (%eax),%al
  801256:	84 c0                	test   %al,%al
  801258:	74 8b                	je     8011e5 <strsplit+0x23>
  80125a:	8b 45 08             	mov    0x8(%ebp),%eax
  80125d:	8a 00                	mov    (%eax),%al
  80125f:	0f be c0             	movsbl %al,%eax
  801262:	50                   	push   %eax
  801263:	ff 75 0c             	pushl  0xc(%ebp)
  801266:	e8 25 fa ff ff       	call   800c90 <strchr>
  80126b:	83 c4 08             	add    $0x8,%esp
  80126e:	85 c0                	test   %eax,%eax
  801270:	74 dc                	je     80124e <strsplit+0x8c>
			string++;
	}
  801272:	e9 6e ff ff ff       	jmp    8011e5 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801277:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801278:	8b 45 14             	mov    0x14(%ebp),%eax
  80127b:	8b 00                	mov    (%eax),%eax
  80127d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801284:	8b 45 10             	mov    0x10(%ebp),%eax
  801287:	01 d0                	add    %edx,%eax
  801289:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80128f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801294:	c9                   	leave  
  801295:	c3                   	ret    

00801296 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801296:	55                   	push   %ebp
  801297:	89 e5                	mov    %esp,%ebp
  801299:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80129c:	8b 45 08             	mov    0x8(%ebp),%eax
  80129f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8012a2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012a9:	eb 4a                	jmp    8012f5 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8012ab:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b1:	01 c2                	add    %eax,%edx
  8012b3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b9:	01 c8                	add    %ecx,%eax
  8012bb:	8a 00                	mov    (%eax),%al
  8012bd:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8012bf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c5:	01 d0                	add    %edx,%eax
  8012c7:	8a 00                	mov    (%eax),%al
  8012c9:	3c 40                	cmp    $0x40,%al
  8012cb:	7e 25                	jle    8012f2 <str2lower+0x5c>
  8012cd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d3:	01 d0                	add    %edx,%eax
  8012d5:	8a 00                	mov    (%eax),%al
  8012d7:	3c 5a                	cmp    $0x5a,%al
  8012d9:	7f 17                	jg     8012f2 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012db:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012de:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e1:	01 d0                	add    %edx,%eax
  8012e3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012e6:	8b 55 08             	mov    0x8(%ebp),%edx
  8012e9:	01 ca                	add    %ecx,%edx
  8012eb:	8a 12                	mov    (%edx),%dl
  8012ed:	83 c2 20             	add    $0x20,%edx
  8012f0:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8012f2:	ff 45 fc             	incl   -0x4(%ebp)
  8012f5:	ff 75 0c             	pushl  0xc(%ebp)
  8012f8:	e8 01 f8 ff ff       	call   800afe <strlen>
  8012fd:	83 c4 04             	add    $0x4,%esp
  801300:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801303:	7f a6                	jg     8012ab <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801305:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801308:	c9                   	leave  
  801309:	c3                   	ret    

0080130a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80130a:	55                   	push   %ebp
  80130b:	89 e5                	mov    %esp,%ebp
  80130d:	57                   	push   %edi
  80130e:	56                   	push   %esi
  80130f:	53                   	push   %ebx
  801310:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801313:	8b 45 08             	mov    0x8(%ebp),%eax
  801316:	8b 55 0c             	mov    0xc(%ebp),%edx
  801319:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80131c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80131f:	8b 7d 18             	mov    0x18(%ebp),%edi
  801322:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801325:	cd 30                	int    $0x30
  801327:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80132a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80132d:	83 c4 10             	add    $0x10,%esp
  801330:	5b                   	pop    %ebx
  801331:	5e                   	pop    %esi
  801332:	5f                   	pop    %edi
  801333:	5d                   	pop    %ebp
  801334:	c3                   	ret    

00801335 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801335:	55                   	push   %ebp
  801336:	89 e5                	mov    %esp,%ebp
  801338:	83 ec 04             	sub    $0x4,%esp
  80133b:	8b 45 10             	mov    0x10(%ebp),%eax
  80133e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801341:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801344:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801348:	8b 45 08             	mov    0x8(%ebp),%eax
  80134b:	6a 00                	push   $0x0
  80134d:	51                   	push   %ecx
  80134e:	52                   	push   %edx
  80134f:	ff 75 0c             	pushl  0xc(%ebp)
  801352:	50                   	push   %eax
  801353:	6a 00                	push   $0x0
  801355:	e8 b0 ff ff ff       	call   80130a <syscall>
  80135a:	83 c4 18             	add    $0x18,%esp
}
  80135d:	90                   	nop
  80135e:	c9                   	leave  
  80135f:	c3                   	ret    

00801360 <sys_cgetc>:

int
sys_cgetc(void)
{
  801360:	55                   	push   %ebp
  801361:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801363:	6a 00                	push   $0x0
  801365:	6a 00                	push   $0x0
  801367:	6a 00                	push   $0x0
  801369:	6a 00                	push   $0x0
  80136b:	6a 00                	push   $0x0
  80136d:	6a 02                	push   $0x2
  80136f:	e8 96 ff ff ff       	call   80130a <syscall>
  801374:	83 c4 18             	add    $0x18,%esp
}
  801377:	c9                   	leave  
  801378:	c3                   	ret    

00801379 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801379:	55                   	push   %ebp
  80137a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80137c:	6a 00                	push   $0x0
  80137e:	6a 00                	push   $0x0
  801380:	6a 00                	push   $0x0
  801382:	6a 00                	push   $0x0
  801384:	6a 00                	push   $0x0
  801386:	6a 03                	push   $0x3
  801388:	e8 7d ff ff ff       	call   80130a <syscall>
  80138d:	83 c4 18             	add    $0x18,%esp
}
  801390:	90                   	nop
  801391:	c9                   	leave  
  801392:	c3                   	ret    

00801393 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801393:	55                   	push   %ebp
  801394:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801396:	6a 00                	push   $0x0
  801398:	6a 00                	push   $0x0
  80139a:	6a 00                	push   $0x0
  80139c:	6a 00                	push   $0x0
  80139e:	6a 00                	push   $0x0
  8013a0:	6a 04                	push   $0x4
  8013a2:	e8 63 ff ff ff       	call   80130a <syscall>
  8013a7:	83 c4 18             	add    $0x18,%esp
}
  8013aa:	90                   	nop
  8013ab:	c9                   	leave  
  8013ac:	c3                   	ret    

008013ad <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8013ad:	55                   	push   %ebp
  8013ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8013b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b6:	6a 00                	push   $0x0
  8013b8:	6a 00                	push   $0x0
  8013ba:	6a 00                	push   $0x0
  8013bc:	52                   	push   %edx
  8013bd:	50                   	push   %eax
  8013be:	6a 08                	push   $0x8
  8013c0:	e8 45 ff ff ff       	call   80130a <syscall>
  8013c5:	83 c4 18             	add    $0x18,%esp
}
  8013c8:	c9                   	leave  
  8013c9:	c3                   	ret    

008013ca <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8013ca:	55                   	push   %ebp
  8013cb:	89 e5                	mov    %esp,%ebp
  8013cd:	56                   	push   %esi
  8013ce:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013cf:	8b 75 18             	mov    0x18(%ebp),%esi
  8013d2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013d5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013db:	8b 45 08             	mov    0x8(%ebp),%eax
  8013de:	56                   	push   %esi
  8013df:	53                   	push   %ebx
  8013e0:	51                   	push   %ecx
  8013e1:	52                   	push   %edx
  8013e2:	50                   	push   %eax
  8013e3:	6a 09                	push   $0x9
  8013e5:	e8 20 ff ff ff       	call   80130a <syscall>
  8013ea:	83 c4 18             	add    $0x18,%esp
}
  8013ed:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8013f0:	5b                   	pop    %ebx
  8013f1:	5e                   	pop    %esi
  8013f2:	5d                   	pop    %ebp
  8013f3:	c3                   	ret    

008013f4 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8013f4:	55                   	push   %ebp
  8013f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8013f7:	6a 00                	push   $0x0
  8013f9:	6a 00                	push   $0x0
  8013fb:	6a 00                	push   $0x0
  8013fd:	6a 00                	push   $0x0
  8013ff:	ff 75 08             	pushl  0x8(%ebp)
  801402:	6a 0a                	push   $0xa
  801404:	e8 01 ff ff ff       	call   80130a <syscall>
  801409:	83 c4 18             	add    $0x18,%esp
}
  80140c:	c9                   	leave  
  80140d:	c3                   	ret    

0080140e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80140e:	55                   	push   %ebp
  80140f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801411:	6a 00                	push   $0x0
  801413:	6a 00                	push   $0x0
  801415:	6a 00                	push   $0x0
  801417:	ff 75 0c             	pushl  0xc(%ebp)
  80141a:	ff 75 08             	pushl  0x8(%ebp)
  80141d:	6a 0b                	push   $0xb
  80141f:	e8 e6 fe ff ff       	call   80130a <syscall>
  801424:	83 c4 18             	add    $0x18,%esp
}
  801427:	c9                   	leave  
  801428:	c3                   	ret    

00801429 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801429:	55                   	push   %ebp
  80142a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80142c:	6a 00                	push   $0x0
  80142e:	6a 00                	push   $0x0
  801430:	6a 00                	push   $0x0
  801432:	6a 00                	push   $0x0
  801434:	6a 00                	push   $0x0
  801436:	6a 0c                	push   $0xc
  801438:	e8 cd fe ff ff       	call   80130a <syscall>
  80143d:	83 c4 18             	add    $0x18,%esp
}
  801440:	c9                   	leave  
  801441:	c3                   	ret    

00801442 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801442:	55                   	push   %ebp
  801443:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801445:	6a 00                	push   $0x0
  801447:	6a 00                	push   $0x0
  801449:	6a 00                	push   $0x0
  80144b:	6a 00                	push   $0x0
  80144d:	6a 00                	push   $0x0
  80144f:	6a 0d                	push   $0xd
  801451:	e8 b4 fe ff ff       	call   80130a <syscall>
  801456:	83 c4 18             	add    $0x18,%esp
}
  801459:	c9                   	leave  
  80145a:	c3                   	ret    

0080145b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80145b:	55                   	push   %ebp
  80145c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80145e:	6a 00                	push   $0x0
  801460:	6a 00                	push   $0x0
  801462:	6a 00                	push   $0x0
  801464:	6a 00                	push   $0x0
  801466:	6a 00                	push   $0x0
  801468:	6a 0e                	push   $0xe
  80146a:	e8 9b fe ff ff       	call   80130a <syscall>
  80146f:	83 c4 18             	add    $0x18,%esp
}
  801472:	c9                   	leave  
  801473:	c3                   	ret    

00801474 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801474:	55                   	push   %ebp
  801475:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801477:	6a 00                	push   $0x0
  801479:	6a 00                	push   $0x0
  80147b:	6a 00                	push   $0x0
  80147d:	6a 00                	push   $0x0
  80147f:	6a 00                	push   $0x0
  801481:	6a 0f                	push   $0xf
  801483:	e8 82 fe ff ff       	call   80130a <syscall>
  801488:	83 c4 18             	add    $0x18,%esp
}
  80148b:	c9                   	leave  
  80148c:	c3                   	ret    

0080148d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80148d:	55                   	push   %ebp
  80148e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801490:	6a 00                	push   $0x0
  801492:	6a 00                	push   $0x0
  801494:	6a 00                	push   $0x0
  801496:	6a 00                	push   $0x0
  801498:	ff 75 08             	pushl  0x8(%ebp)
  80149b:	6a 10                	push   $0x10
  80149d:	e8 68 fe ff ff       	call   80130a <syscall>
  8014a2:	83 c4 18             	add    $0x18,%esp
}
  8014a5:	c9                   	leave  
  8014a6:	c3                   	ret    

008014a7 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8014a7:	55                   	push   %ebp
  8014a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8014aa:	6a 00                	push   $0x0
  8014ac:	6a 00                	push   $0x0
  8014ae:	6a 00                	push   $0x0
  8014b0:	6a 00                	push   $0x0
  8014b2:	6a 00                	push   $0x0
  8014b4:	6a 11                	push   $0x11
  8014b6:	e8 4f fe ff ff       	call   80130a <syscall>
  8014bb:	83 c4 18             	add    $0x18,%esp
}
  8014be:	90                   	nop
  8014bf:	c9                   	leave  
  8014c0:	c3                   	ret    

008014c1 <sys_cputc>:

void
sys_cputc(const char c)
{
  8014c1:	55                   	push   %ebp
  8014c2:	89 e5                	mov    %esp,%ebp
  8014c4:	83 ec 04             	sub    $0x4,%esp
  8014c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ca:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8014cd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014d1:	6a 00                	push   $0x0
  8014d3:	6a 00                	push   $0x0
  8014d5:	6a 00                	push   $0x0
  8014d7:	6a 00                	push   $0x0
  8014d9:	50                   	push   %eax
  8014da:	6a 01                	push   $0x1
  8014dc:	e8 29 fe ff ff       	call   80130a <syscall>
  8014e1:	83 c4 18             	add    $0x18,%esp
}
  8014e4:	90                   	nop
  8014e5:	c9                   	leave  
  8014e6:	c3                   	ret    

008014e7 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8014e7:	55                   	push   %ebp
  8014e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8014ea:	6a 00                	push   $0x0
  8014ec:	6a 00                	push   $0x0
  8014ee:	6a 00                	push   $0x0
  8014f0:	6a 00                	push   $0x0
  8014f2:	6a 00                	push   $0x0
  8014f4:	6a 14                	push   $0x14
  8014f6:	e8 0f fe ff ff       	call   80130a <syscall>
  8014fb:	83 c4 18             	add    $0x18,%esp
}
  8014fe:	90                   	nop
  8014ff:	c9                   	leave  
  801500:	c3                   	ret    

00801501 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801501:	55                   	push   %ebp
  801502:	89 e5                	mov    %esp,%ebp
  801504:	83 ec 04             	sub    $0x4,%esp
  801507:	8b 45 10             	mov    0x10(%ebp),%eax
  80150a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80150d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801510:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801514:	8b 45 08             	mov    0x8(%ebp),%eax
  801517:	6a 00                	push   $0x0
  801519:	51                   	push   %ecx
  80151a:	52                   	push   %edx
  80151b:	ff 75 0c             	pushl  0xc(%ebp)
  80151e:	50                   	push   %eax
  80151f:	6a 15                	push   $0x15
  801521:	e8 e4 fd ff ff       	call   80130a <syscall>
  801526:	83 c4 18             	add    $0x18,%esp
}
  801529:	c9                   	leave  
  80152a:	c3                   	ret    

0080152b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80152b:	55                   	push   %ebp
  80152c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80152e:	8b 55 10             	mov    0x10(%ebp),%edx
  801531:	8b 45 0c             	mov    0xc(%ebp),%eax
  801534:	6a 00                	push   $0x0
  801536:	6a 00                	push   $0x0
  801538:	52                   	push   %edx
  801539:	50                   	push   %eax
  80153a:	ff 75 08             	pushl  0x8(%ebp)
  80153d:	6a 16                	push   $0x16
  80153f:	e8 c6 fd ff ff       	call   80130a <syscall>
  801544:	83 c4 18             	add    $0x18,%esp
}
  801547:	c9                   	leave  
  801548:	c3                   	ret    

00801549 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801549:	55                   	push   %ebp
  80154a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80154c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80154f:	8b 45 08             	mov    0x8(%ebp),%eax
  801552:	6a 00                	push   $0x0
  801554:	6a 00                	push   $0x0
  801556:	6a 00                	push   $0x0
  801558:	52                   	push   %edx
  801559:	50                   	push   %eax
  80155a:	6a 17                	push   $0x17
  80155c:	e8 a9 fd ff ff       	call   80130a <syscall>
  801561:	83 c4 18             	add    $0x18,%esp
}
  801564:	c9                   	leave  
  801565:	c3                   	ret    

00801566 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801566:	55                   	push   %ebp
  801567:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801569:	8b 55 0c             	mov    0xc(%ebp),%edx
  80156c:	8b 45 08             	mov    0x8(%ebp),%eax
  80156f:	6a 00                	push   $0x0
  801571:	6a 00                	push   $0x0
  801573:	6a 00                	push   $0x0
  801575:	52                   	push   %edx
  801576:	50                   	push   %eax
  801577:	6a 18                	push   $0x18
  801579:	e8 8c fd ff ff       	call   80130a <syscall>
  80157e:	83 c4 18             	add    $0x18,%esp
}
  801581:	c9                   	leave  
  801582:	c3                   	ret    

00801583 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801583:	55                   	push   %ebp
  801584:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801586:	8b 45 08             	mov    0x8(%ebp),%eax
  801589:	6a 00                	push   $0x0
  80158b:	ff 75 14             	pushl  0x14(%ebp)
  80158e:	ff 75 10             	pushl  0x10(%ebp)
  801591:	ff 75 0c             	pushl  0xc(%ebp)
  801594:	50                   	push   %eax
  801595:	6a 19                	push   $0x19
  801597:	e8 6e fd ff ff       	call   80130a <syscall>
  80159c:	83 c4 18             	add    $0x18,%esp
}
  80159f:	c9                   	leave  
  8015a0:	c3                   	ret    

008015a1 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8015a1:	55                   	push   %ebp
  8015a2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8015a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a7:	6a 00                	push   $0x0
  8015a9:	6a 00                	push   $0x0
  8015ab:	6a 00                	push   $0x0
  8015ad:	6a 00                	push   $0x0
  8015af:	50                   	push   %eax
  8015b0:	6a 1a                	push   $0x1a
  8015b2:	e8 53 fd ff ff       	call   80130a <syscall>
  8015b7:	83 c4 18             	add    $0x18,%esp
}
  8015ba:	90                   	nop
  8015bb:	c9                   	leave  
  8015bc:	c3                   	ret    

008015bd <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8015bd:	55                   	push   %ebp
  8015be:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8015c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c3:	6a 00                	push   $0x0
  8015c5:	6a 00                	push   $0x0
  8015c7:	6a 00                	push   $0x0
  8015c9:	6a 00                	push   $0x0
  8015cb:	50                   	push   %eax
  8015cc:	6a 1b                	push   $0x1b
  8015ce:	e8 37 fd ff ff       	call   80130a <syscall>
  8015d3:	83 c4 18             	add    $0x18,%esp
}
  8015d6:	c9                   	leave  
  8015d7:	c3                   	ret    

008015d8 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015d8:	55                   	push   %ebp
  8015d9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015db:	6a 00                	push   $0x0
  8015dd:	6a 00                	push   $0x0
  8015df:	6a 00                	push   $0x0
  8015e1:	6a 00                	push   $0x0
  8015e3:	6a 00                	push   $0x0
  8015e5:	6a 05                	push   $0x5
  8015e7:	e8 1e fd ff ff       	call   80130a <syscall>
  8015ec:	83 c4 18             	add    $0x18,%esp
}
  8015ef:	c9                   	leave  
  8015f0:	c3                   	ret    

008015f1 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8015f1:	55                   	push   %ebp
  8015f2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8015f4:	6a 00                	push   $0x0
  8015f6:	6a 00                	push   $0x0
  8015f8:	6a 00                	push   $0x0
  8015fa:	6a 00                	push   $0x0
  8015fc:	6a 00                	push   $0x0
  8015fe:	6a 06                	push   $0x6
  801600:	e8 05 fd ff ff       	call   80130a <syscall>
  801605:	83 c4 18             	add    $0x18,%esp
}
  801608:	c9                   	leave  
  801609:	c3                   	ret    

0080160a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80160a:	55                   	push   %ebp
  80160b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80160d:	6a 00                	push   $0x0
  80160f:	6a 00                	push   $0x0
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	6a 07                	push   $0x7
  801619:	e8 ec fc ff ff       	call   80130a <syscall>
  80161e:	83 c4 18             	add    $0x18,%esp
}
  801621:	c9                   	leave  
  801622:	c3                   	ret    

00801623 <sys_exit_env>:


void sys_exit_env(void)
{
  801623:	55                   	push   %ebp
  801624:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801626:	6a 00                	push   $0x0
  801628:	6a 00                	push   $0x0
  80162a:	6a 00                	push   $0x0
  80162c:	6a 00                	push   $0x0
  80162e:	6a 00                	push   $0x0
  801630:	6a 1c                	push   $0x1c
  801632:	e8 d3 fc ff ff       	call   80130a <syscall>
  801637:	83 c4 18             	add    $0x18,%esp
}
  80163a:	90                   	nop
  80163b:	c9                   	leave  
  80163c:	c3                   	ret    

0080163d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80163d:	55                   	push   %ebp
  80163e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801640:	6a 00                	push   $0x0
  801642:	6a 00                	push   $0x0
  801644:	ff 75 10             	pushl  0x10(%ebp)
  801647:	ff 75 0c             	pushl  0xc(%ebp)
  80164a:	ff 75 08             	pushl  0x8(%ebp)
  80164d:	6a 13                	push   $0x13
  80164f:	e8 b6 fc ff ff       	call   80130a <syscall>
  801654:	83 c4 18             	add    $0x18,%esp
	return ;
  801657:	90                   	nop
}
  801658:	c9                   	leave  
  801659:	c3                   	ret    

0080165a <sys_rcr2>:
uint32 sys_rcr2()
{
  80165a:	55                   	push   %ebp
  80165b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80165d:	6a 00                	push   $0x0
  80165f:	6a 00                	push   $0x0
  801661:	6a 00                	push   $0x0
  801663:	6a 00                	push   $0x0
  801665:	6a 00                	push   $0x0
  801667:	6a 1e                	push   $0x1e
  801669:	e8 9c fc ff ff       	call   80130a <syscall>
  80166e:	83 c4 18             	add    $0x18,%esp
}
  801671:	c9                   	leave  
  801672:	c3                   	ret    

00801673 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801673:	55                   	push   %ebp
  801674:	89 e5                	mov    %esp,%ebp
  801676:	83 ec 04             	sub    $0x4,%esp
  801679:	8b 45 08             	mov    0x8(%ebp),%eax
  80167c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80167f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801683:	6a 00                	push   $0x0
  801685:	6a 00                	push   $0x0
  801687:	6a 00                	push   $0x0
  801689:	6a 00                	push   $0x0
  80168b:	50                   	push   %eax
  80168c:	6a 1f                	push   $0x1f
  80168e:	e8 77 fc ff ff       	call   80130a <syscall>
  801693:	83 c4 18             	add    $0x18,%esp
	return ;
  801696:	90                   	nop
}
  801697:	c9                   	leave  
  801698:	c3                   	ret    

00801699 <rsttst>:
void rsttst()
{
  801699:	55                   	push   %ebp
  80169a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80169c:	6a 00                	push   $0x0
  80169e:	6a 00                	push   $0x0
  8016a0:	6a 00                	push   $0x0
  8016a2:	6a 00                	push   $0x0
  8016a4:	6a 00                	push   $0x0
  8016a6:	6a 21                	push   $0x21
  8016a8:	e8 5d fc ff ff       	call   80130a <syscall>
  8016ad:	83 c4 18             	add    $0x18,%esp
	return ;
  8016b0:	90                   	nop
}
  8016b1:	c9                   	leave  
  8016b2:	c3                   	ret    

008016b3 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8016b3:	55                   	push   %ebp
  8016b4:	89 e5                	mov    %esp,%ebp
  8016b6:	83 ec 04             	sub    $0x4,%esp
  8016b9:	8b 45 14             	mov    0x14(%ebp),%eax
  8016bc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8016bf:	8b 55 18             	mov    0x18(%ebp),%edx
  8016c2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016c6:	52                   	push   %edx
  8016c7:	50                   	push   %eax
  8016c8:	ff 75 10             	pushl  0x10(%ebp)
  8016cb:	ff 75 0c             	pushl  0xc(%ebp)
  8016ce:	ff 75 08             	pushl  0x8(%ebp)
  8016d1:	6a 20                	push   $0x20
  8016d3:	e8 32 fc ff ff       	call   80130a <syscall>
  8016d8:	83 c4 18             	add    $0x18,%esp
	return ;
  8016db:	90                   	nop
}
  8016dc:	c9                   	leave  
  8016dd:	c3                   	ret    

008016de <chktst>:
void chktst(uint32 n)
{
  8016de:	55                   	push   %ebp
  8016df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016e1:	6a 00                	push   $0x0
  8016e3:	6a 00                	push   $0x0
  8016e5:	6a 00                	push   $0x0
  8016e7:	6a 00                	push   $0x0
  8016e9:	ff 75 08             	pushl  0x8(%ebp)
  8016ec:	6a 22                	push   $0x22
  8016ee:	e8 17 fc ff ff       	call   80130a <syscall>
  8016f3:	83 c4 18             	add    $0x18,%esp
	return ;
  8016f6:	90                   	nop
}
  8016f7:	c9                   	leave  
  8016f8:	c3                   	ret    

008016f9 <inctst>:

void inctst()
{
  8016f9:	55                   	push   %ebp
  8016fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8016fc:	6a 00                	push   $0x0
  8016fe:	6a 00                	push   $0x0
  801700:	6a 00                	push   $0x0
  801702:	6a 00                	push   $0x0
  801704:	6a 00                	push   $0x0
  801706:	6a 23                	push   $0x23
  801708:	e8 fd fb ff ff       	call   80130a <syscall>
  80170d:	83 c4 18             	add    $0x18,%esp
	return ;
  801710:	90                   	nop
}
  801711:	c9                   	leave  
  801712:	c3                   	ret    

00801713 <gettst>:
uint32 gettst()
{
  801713:	55                   	push   %ebp
  801714:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801716:	6a 00                	push   $0x0
  801718:	6a 00                	push   $0x0
  80171a:	6a 00                	push   $0x0
  80171c:	6a 00                	push   $0x0
  80171e:	6a 00                	push   $0x0
  801720:	6a 24                	push   $0x24
  801722:	e8 e3 fb ff ff       	call   80130a <syscall>
  801727:	83 c4 18             	add    $0x18,%esp
}
  80172a:	c9                   	leave  
  80172b:	c3                   	ret    

0080172c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80172c:	55                   	push   %ebp
  80172d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80172f:	6a 00                	push   $0x0
  801731:	6a 00                	push   $0x0
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	6a 00                	push   $0x0
  801739:	6a 25                	push   $0x25
  80173b:	e8 ca fb ff ff       	call   80130a <syscall>
  801740:	83 c4 18             	add    $0x18,%esp
  801743:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801748:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80174d:	c9                   	leave  
  80174e:	c3                   	ret    

0080174f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80174f:	55                   	push   %ebp
  801750:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801752:	8b 45 08             	mov    0x8(%ebp),%eax
  801755:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80175a:	6a 00                	push   $0x0
  80175c:	6a 00                	push   $0x0
  80175e:	6a 00                	push   $0x0
  801760:	6a 00                	push   $0x0
  801762:	ff 75 08             	pushl  0x8(%ebp)
  801765:	6a 26                	push   $0x26
  801767:	e8 9e fb ff ff       	call   80130a <syscall>
  80176c:	83 c4 18             	add    $0x18,%esp
	return ;
  80176f:	90                   	nop
}
  801770:	c9                   	leave  
  801771:	c3                   	ret    

00801772 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801772:	55                   	push   %ebp
  801773:	89 e5                	mov    %esp,%ebp
  801775:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801776:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801779:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80177c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80177f:	8b 45 08             	mov    0x8(%ebp),%eax
  801782:	6a 00                	push   $0x0
  801784:	53                   	push   %ebx
  801785:	51                   	push   %ecx
  801786:	52                   	push   %edx
  801787:	50                   	push   %eax
  801788:	6a 27                	push   $0x27
  80178a:	e8 7b fb ff ff       	call   80130a <syscall>
  80178f:	83 c4 18             	add    $0x18,%esp
}
  801792:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801795:	c9                   	leave  
  801796:	c3                   	ret    

00801797 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801797:	55                   	push   %ebp
  801798:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80179a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80179d:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a0:	6a 00                	push   $0x0
  8017a2:	6a 00                	push   $0x0
  8017a4:	6a 00                	push   $0x0
  8017a6:	52                   	push   %edx
  8017a7:	50                   	push   %eax
  8017a8:	6a 28                	push   $0x28
  8017aa:	e8 5b fb ff ff       	call   80130a <syscall>
  8017af:	83 c4 18             	add    $0x18,%esp
}
  8017b2:	c9                   	leave  
  8017b3:	c3                   	ret    

008017b4 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8017b4:	55                   	push   %ebp
  8017b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8017b7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c0:	6a 00                	push   $0x0
  8017c2:	51                   	push   %ecx
  8017c3:	ff 75 10             	pushl  0x10(%ebp)
  8017c6:	52                   	push   %edx
  8017c7:	50                   	push   %eax
  8017c8:	6a 29                	push   $0x29
  8017ca:	e8 3b fb ff ff       	call   80130a <syscall>
  8017cf:	83 c4 18             	add    $0x18,%esp
}
  8017d2:	c9                   	leave  
  8017d3:	c3                   	ret    

008017d4 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017d4:	55                   	push   %ebp
  8017d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017d7:	6a 00                	push   $0x0
  8017d9:	6a 00                	push   $0x0
  8017db:	ff 75 10             	pushl  0x10(%ebp)
  8017de:	ff 75 0c             	pushl  0xc(%ebp)
  8017e1:	ff 75 08             	pushl  0x8(%ebp)
  8017e4:	6a 12                	push   $0x12
  8017e6:	e8 1f fb ff ff       	call   80130a <syscall>
  8017eb:	83 c4 18             	add    $0x18,%esp
	return ;
  8017ee:	90                   	nop
}
  8017ef:	c9                   	leave  
  8017f0:	c3                   	ret    

008017f1 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8017f1:	55                   	push   %ebp
  8017f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8017f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	52                   	push   %edx
  801801:	50                   	push   %eax
  801802:	6a 2a                	push   $0x2a
  801804:	e8 01 fb ff ff       	call   80130a <syscall>
  801809:	83 c4 18             	add    $0x18,%esp
	return;
  80180c:	90                   	nop
}
  80180d:	c9                   	leave  
  80180e:	c3                   	ret    

0080180f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80180f:	55                   	push   %ebp
  801810:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801812:	6a 00                	push   $0x0
  801814:	6a 00                	push   $0x0
  801816:	6a 00                	push   $0x0
  801818:	6a 00                	push   $0x0
  80181a:	6a 00                	push   $0x0
  80181c:	6a 2b                	push   $0x2b
  80181e:	e8 e7 fa ff ff       	call   80130a <syscall>
  801823:	83 c4 18             	add    $0x18,%esp
}
  801826:	c9                   	leave  
  801827:	c3                   	ret    

00801828 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801828:	55                   	push   %ebp
  801829:	89 e5                	mov    %esp,%ebp
  80182b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80182e:	83 ec 04             	sub    $0x4,%esp
  801831:	68 e8 22 80 00       	push   $0x8022e8
  801836:	68 0a 01 00 00       	push   $0x10a
  80183b:	68 f8 22 80 00       	push   $0x8022f8
  801840:	e8 38 00 00 00       	call   80187d <_panic>

00801845 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801845:	55                   	push   %ebp
  801846:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801848:	6a 00                	push   $0x0
  80184a:	6a 00                	push   $0x0
  80184c:	6a 00                	push   $0x0
  80184e:	ff 75 0c             	pushl  0xc(%ebp)
  801851:	ff 75 08             	pushl  0x8(%ebp)
  801854:	6a 33                	push   $0x33
  801856:	e8 af fa ff ff       	call   80130a <syscall>
  80185b:	83 c4 18             	add    $0x18,%esp
	return;
  80185e:	90                   	nop
}
  80185f:	c9                   	leave  
  801860:	c3                   	ret    

00801861 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801861:	55                   	push   %ebp
  801862:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801864:	6a 00                	push   $0x0
  801866:	6a 00                	push   $0x0
  801868:	6a 00                	push   $0x0
  80186a:	ff 75 0c             	pushl  0xc(%ebp)
  80186d:	ff 75 08             	pushl  0x8(%ebp)
  801870:	6a 34                	push   $0x34
  801872:	e8 93 fa ff ff       	call   80130a <syscall>
  801877:	83 c4 18             	add    $0x18,%esp
	return ;
  80187a:	90                   	nop
}
  80187b:	c9                   	leave  
  80187c:	c3                   	ret    

0080187d <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80187d:	55                   	push   %ebp
  80187e:	89 e5                	mov    %esp,%ebp
  801880:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801883:	8d 45 10             	lea    0x10(%ebp),%eax
  801886:	83 c0 04             	add    $0x4,%eax
  801889:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80188c:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801891:	85 c0                	test   %eax,%eax
  801893:	74 16                	je     8018ab <_panic+0x2e>
		cprintf("%s: ", argv0);
  801895:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80189a:	83 ec 08             	sub    $0x8,%esp
  80189d:	50                   	push   %eax
  80189e:	68 08 23 80 00       	push   $0x802308
  8018a3:	e8 7d eb ff ff       	call   800425 <cprintf>
  8018a8:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8018ab:	a1 04 30 80 00       	mov    0x803004,%eax
  8018b0:	83 ec 0c             	sub    $0xc,%esp
  8018b3:	ff 75 0c             	pushl  0xc(%ebp)
  8018b6:	ff 75 08             	pushl  0x8(%ebp)
  8018b9:	50                   	push   %eax
  8018ba:	68 10 23 80 00       	push   $0x802310
  8018bf:	6a 74                	push   $0x74
  8018c1:	e8 8c eb ff ff       	call   800452 <cprintf_colored>
  8018c6:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8018c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8018cc:	83 ec 08             	sub    $0x8,%esp
  8018cf:	ff 75 f4             	pushl  -0xc(%ebp)
  8018d2:	50                   	push   %eax
  8018d3:	e8 de ea ff ff       	call   8003b6 <vcprintf>
  8018d8:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018db:	83 ec 08             	sub    $0x8,%esp
  8018de:	6a 00                	push   $0x0
  8018e0:	68 38 23 80 00       	push   $0x802338
  8018e5:	e8 cc ea ff ff       	call   8003b6 <vcprintf>
  8018ea:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8018ed:	e8 45 ea ff ff       	call   800337 <exit>

	// should not return here
	while (1) ;
  8018f2:	eb fe                	jmp    8018f2 <_panic+0x75>

008018f4 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8018f4:	55                   	push   %ebp
  8018f5:	89 e5                	mov    %esp,%ebp
  8018f7:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8018fa:	a1 20 30 80 00       	mov    0x803020,%eax
  8018ff:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801905:	8b 45 0c             	mov    0xc(%ebp),%eax
  801908:	39 c2                	cmp    %eax,%edx
  80190a:	74 14                	je     801920 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80190c:	83 ec 04             	sub    $0x4,%esp
  80190f:	68 3c 23 80 00       	push   $0x80233c
  801914:	6a 26                	push   $0x26
  801916:	68 88 23 80 00       	push   $0x802388
  80191b:	e8 5d ff ff ff       	call   80187d <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801920:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801927:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80192e:	e9 c5 00 00 00       	jmp    8019f8 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801933:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801936:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80193d:	8b 45 08             	mov    0x8(%ebp),%eax
  801940:	01 d0                	add    %edx,%eax
  801942:	8b 00                	mov    (%eax),%eax
  801944:	85 c0                	test   %eax,%eax
  801946:	75 08                	jne    801950 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801948:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80194b:	e9 a5 00 00 00       	jmp    8019f5 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801950:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801957:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80195e:	eb 69                	jmp    8019c9 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801960:	a1 20 30 80 00       	mov    0x803020,%eax
  801965:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80196b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80196e:	89 d0                	mov    %edx,%eax
  801970:	01 c0                	add    %eax,%eax
  801972:	01 d0                	add    %edx,%eax
  801974:	c1 e0 03             	shl    $0x3,%eax
  801977:	01 c8                	add    %ecx,%eax
  801979:	8a 40 04             	mov    0x4(%eax),%al
  80197c:	84 c0                	test   %al,%al
  80197e:	75 46                	jne    8019c6 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801980:	a1 20 30 80 00       	mov    0x803020,%eax
  801985:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80198b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80198e:	89 d0                	mov    %edx,%eax
  801990:	01 c0                	add    %eax,%eax
  801992:	01 d0                	add    %edx,%eax
  801994:	c1 e0 03             	shl    $0x3,%eax
  801997:	01 c8                	add    %ecx,%eax
  801999:	8b 00                	mov    (%eax),%eax
  80199b:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80199e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019a1:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8019a6:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8019a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019ab:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8019b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b5:	01 c8                	add    %ecx,%eax
  8019b7:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019b9:	39 c2                	cmp    %eax,%edx
  8019bb:	75 09                	jne    8019c6 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8019bd:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8019c4:	eb 15                	jmp    8019db <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019c6:	ff 45 e8             	incl   -0x18(%ebp)
  8019c9:	a1 20 30 80 00       	mov    0x803020,%eax
  8019ce:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8019d4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019d7:	39 c2                	cmp    %eax,%edx
  8019d9:	77 85                	ja     801960 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019db:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019df:	75 14                	jne    8019f5 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019e1:	83 ec 04             	sub    $0x4,%esp
  8019e4:	68 94 23 80 00       	push   $0x802394
  8019e9:	6a 3a                	push   $0x3a
  8019eb:	68 88 23 80 00       	push   $0x802388
  8019f0:	e8 88 fe ff ff       	call   80187d <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8019f5:	ff 45 f0             	incl   -0x10(%ebp)
  8019f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019fb:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8019fe:	0f 8c 2f ff ff ff    	jl     801933 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801a04:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a0b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801a12:	eb 26                	jmp    801a3a <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801a14:	a1 20 30 80 00       	mov    0x803020,%eax
  801a19:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801a1f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a22:	89 d0                	mov    %edx,%eax
  801a24:	01 c0                	add    %eax,%eax
  801a26:	01 d0                	add    %edx,%eax
  801a28:	c1 e0 03             	shl    $0x3,%eax
  801a2b:	01 c8                	add    %ecx,%eax
  801a2d:	8a 40 04             	mov    0x4(%eax),%al
  801a30:	3c 01                	cmp    $0x1,%al
  801a32:	75 03                	jne    801a37 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a34:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a37:	ff 45 e0             	incl   -0x20(%ebp)
  801a3a:	a1 20 30 80 00       	mov    0x803020,%eax
  801a3f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801a45:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a48:	39 c2                	cmp    %eax,%edx
  801a4a:	77 c8                	ja     801a14 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a4c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a4f:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a52:	74 14                	je     801a68 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a54:	83 ec 04             	sub    $0x4,%esp
  801a57:	68 e8 23 80 00       	push   $0x8023e8
  801a5c:	6a 44                	push   $0x44
  801a5e:	68 88 23 80 00       	push   $0x802388
  801a63:	e8 15 fe ff ff       	call   80187d <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a68:	90                   	nop
  801a69:	c9                   	leave  
  801a6a:	c3                   	ret    
  801a6b:	90                   	nop

00801a6c <__udivdi3>:
  801a6c:	55                   	push   %ebp
  801a6d:	57                   	push   %edi
  801a6e:	56                   	push   %esi
  801a6f:	53                   	push   %ebx
  801a70:	83 ec 1c             	sub    $0x1c,%esp
  801a73:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a77:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a7b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a7f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a83:	89 ca                	mov    %ecx,%edx
  801a85:	89 f8                	mov    %edi,%eax
  801a87:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a8b:	85 f6                	test   %esi,%esi
  801a8d:	75 2d                	jne    801abc <__udivdi3+0x50>
  801a8f:	39 cf                	cmp    %ecx,%edi
  801a91:	77 65                	ja     801af8 <__udivdi3+0x8c>
  801a93:	89 fd                	mov    %edi,%ebp
  801a95:	85 ff                	test   %edi,%edi
  801a97:	75 0b                	jne    801aa4 <__udivdi3+0x38>
  801a99:	b8 01 00 00 00       	mov    $0x1,%eax
  801a9e:	31 d2                	xor    %edx,%edx
  801aa0:	f7 f7                	div    %edi
  801aa2:	89 c5                	mov    %eax,%ebp
  801aa4:	31 d2                	xor    %edx,%edx
  801aa6:	89 c8                	mov    %ecx,%eax
  801aa8:	f7 f5                	div    %ebp
  801aaa:	89 c1                	mov    %eax,%ecx
  801aac:	89 d8                	mov    %ebx,%eax
  801aae:	f7 f5                	div    %ebp
  801ab0:	89 cf                	mov    %ecx,%edi
  801ab2:	89 fa                	mov    %edi,%edx
  801ab4:	83 c4 1c             	add    $0x1c,%esp
  801ab7:	5b                   	pop    %ebx
  801ab8:	5e                   	pop    %esi
  801ab9:	5f                   	pop    %edi
  801aba:	5d                   	pop    %ebp
  801abb:	c3                   	ret    
  801abc:	39 ce                	cmp    %ecx,%esi
  801abe:	77 28                	ja     801ae8 <__udivdi3+0x7c>
  801ac0:	0f bd fe             	bsr    %esi,%edi
  801ac3:	83 f7 1f             	xor    $0x1f,%edi
  801ac6:	75 40                	jne    801b08 <__udivdi3+0x9c>
  801ac8:	39 ce                	cmp    %ecx,%esi
  801aca:	72 0a                	jb     801ad6 <__udivdi3+0x6a>
  801acc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801ad0:	0f 87 9e 00 00 00    	ja     801b74 <__udivdi3+0x108>
  801ad6:	b8 01 00 00 00       	mov    $0x1,%eax
  801adb:	89 fa                	mov    %edi,%edx
  801add:	83 c4 1c             	add    $0x1c,%esp
  801ae0:	5b                   	pop    %ebx
  801ae1:	5e                   	pop    %esi
  801ae2:	5f                   	pop    %edi
  801ae3:	5d                   	pop    %ebp
  801ae4:	c3                   	ret    
  801ae5:	8d 76 00             	lea    0x0(%esi),%esi
  801ae8:	31 ff                	xor    %edi,%edi
  801aea:	31 c0                	xor    %eax,%eax
  801aec:	89 fa                	mov    %edi,%edx
  801aee:	83 c4 1c             	add    $0x1c,%esp
  801af1:	5b                   	pop    %ebx
  801af2:	5e                   	pop    %esi
  801af3:	5f                   	pop    %edi
  801af4:	5d                   	pop    %ebp
  801af5:	c3                   	ret    
  801af6:	66 90                	xchg   %ax,%ax
  801af8:	89 d8                	mov    %ebx,%eax
  801afa:	f7 f7                	div    %edi
  801afc:	31 ff                	xor    %edi,%edi
  801afe:	89 fa                	mov    %edi,%edx
  801b00:	83 c4 1c             	add    $0x1c,%esp
  801b03:	5b                   	pop    %ebx
  801b04:	5e                   	pop    %esi
  801b05:	5f                   	pop    %edi
  801b06:	5d                   	pop    %ebp
  801b07:	c3                   	ret    
  801b08:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b0d:	89 eb                	mov    %ebp,%ebx
  801b0f:	29 fb                	sub    %edi,%ebx
  801b11:	89 f9                	mov    %edi,%ecx
  801b13:	d3 e6                	shl    %cl,%esi
  801b15:	89 c5                	mov    %eax,%ebp
  801b17:	88 d9                	mov    %bl,%cl
  801b19:	d3 ed                	shr    %cl,%ebp
  801b1b:	89 e9                	mov    %ebp,%ecx
  801b1d:	09 f1                	or     %esi,%ecx
  801b1f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b23:	89 f9                	mov    %edi,%ecx
  801b25:	d3 e0                	shl    %cl,%eax
  801b27:	89 c5                	mov    %eax,%ebp
  801b29:	89 d6                	mov    %edx,%esi
  801b2b:	88 d9                	mov    %bl,%cl
  801b2d:	d3 ee                	shr    %cl,%esi
  801b2f:	89 f9                	mov    %edi,%ecx
  801b31:	d3 e2                	shl    %cl,%edx
  801b33:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b37:	88 d9                	mov    %bl,%cl
  801b39:	d3 e8                	shr    %cl,%eax
  801b3b:	09 c2                	or     %eax,%edx
  801b3d:	89 d0                	mov    %edx,%eax
  801b3f:	89 f2                	mov    %esi,%edx
  801b41:	f7 74 24 0c          	divl   0xc(%esp)
  801b45:	89 d6                	mov    %edx,%esi
  801b47:	89 c3                	mov    %eax,%ebx
  801b49:	f7 e5                	mul    %ebp
  801b4b:	39 d6                	cmp    %edx,%esi
  801b4d:	72 19                	jb     801b68 <__udivdi3+0xfc>
  801b4f:	74 0b                	je     801b5c <__udivdi3+0xf0>
  801b51:	89 d8                	mov    %ebx,%eax
  801b53:	31 ff                	xor    %edi,%edi
  801b55:	e9 58 ff ff ff       	jmp    801ab2 <__udivdi3+0x46>
  801b5a:	66 90                	xchg   %ax,%ax
  801b5c:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b60:	89 f9                	mov    %edi,%ecx
  801b62:	d3 e2                	shl    %cl,%edx
  801b64:	39 c2                	cmp    %eax,%edx
  801b66:	73 e9                	jae    801b51 <__udivdi3+0xe5>
  801b68:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b6b:	31 ff                	xor    %edi,%edi
  801b6d:	e9 40 ff ff ff       	jmp    801ab2 <__udivdi3+0x46>
  801b72:	66 90                	xchg   %ax,%ax
  801b74:	31 c0                	xor    %eax,%eax
  801b76:	e9 37 ff ff ff       	jmp    801ab2 <__udivdi3+0x46>
  801b7b:	90                   	nop

00801b7c <__umoddi3>:
  801b7c:	55                   	push   %ebp
  801b7d:	57                   	push   %edi
  801b7e:	56                   	push   %esi
  801b7f:	53                   	push   %ebx
  801b80:	83 ec 1c             	sub    $0x1c,%esp
  801b83:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b87:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b8b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b8f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b93:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b97:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b9b:	89 f3                	mov    %esi,%ebx
  801b9d:	89 fa                	mov    %edi,%edx
  801b9f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801ba3:	89 34 24             	mov    %esi,(%esp)
  801ba6:	85 c0                	test   %eax,%eax
  801ba8:	75 1a                	jne    801bc4 <__umoddi3+0x48>
  801baa:	39 f7                	cmp    %esi,%edi
  801bac:	0f 86 a2 00 00 00    	jbe    801c54 <__umoddi3+0xd8>
  801bb2:	89 c8                	mov    %ecx,%eax
  801bb4:	89 f2                	mov    %esi,%edx
  801bb6:	f7 f7                	div    %edi
  801bb8:	89 d0                	mov    %edx,%eax
  801bba:	31 d2                	xor    %edx,%edx
  801bbc:	83 c4 1c             	add    $0x1c,%esp
  801bbf:	5b                   	pop    %ebx
  801bc0:	5e                   	pop    %esi
  801bc1:	5f                   	pop    %edi
  801bc2:	5d                   	pop    %ebp
  801bc3:	c3                   	ret    
  801bc4:	39 f0                	cmp    %esi,%eax
  801bc6:	0f 87 ac 00 00 00    	ja     801c78 <__umoddi3+0xfc>
  801bcc:	0f bd e8             	bsr    %eax,%ebp
  801bcf:	83 f5 1f             	xor    $0x1f,%ebp
  801bd2:	0f 84 ac 00 00 00    	je     801c84 <__umoddi3+0x108>
  801bd8:	bf 20 00 00 00       	mov    $0x20,%edi
  801bdd:	29 ef                	sub    %ebp,%edi
  801bdf:	89 fe                	mov    %edi,%esi
  801be1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801be5:	89 e9                	mov    %ebp,%ecx
  801be7:	d3 e0                	shl    %cl,%eax
  801be9:	89 d7                	mov    %edx,%edi
  801beb:	89 f1                	mov    %esi,%ecx
  801bed:	d3 ef                	shr    %cl,%edi
  801bef:	09 c7                	or     %eax,%edi
  801bf1:	89 e9                	mov    %ebp,%ecx
  801bf3:	d3 e2                	shl    %cl,%edx
  801bf5:	89 14 24             	mov    %edx,(%esp)
  801bf8:	89 d8                	mov    %ebx,%eax
  801bfa:	d3 e0                	shl    %cl,%eax
  801bfc:	89 c2                	mov    %eax,%edx
  801bfe:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c02:	d3 e0                	shl    %cl,%eax
  801c04:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c08:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c0c:	89 f1                	mov    %esi,%ecx
  801c0e:	d3 e8                	shr    %cl,%eax
  801c10:	09 d0                	or     %edx,%eax
  801c12:	d3 eb                	shr    %cl,%ebx
  801c14:	89 da                	mov    %ebx,%edx
  801c16:	f7 f7                	div    %edi
  801c18:	89 d3                	mov    %edx,%ebx
  801c1a:	f7 24 24             	mull   (%esp)
  801c1d:	89 c6                	mov    %eax,%esi
  801c1f:	89 d1                	mov    %edx,%ecx
  801c21:	39 d3                	cmp    %edx,%ebx
  801c23:	0f 82 87 00 00 00    	jb     801cb0 <__umoddi3+0x134>
  801c29:	0f 84 91 00 00 00    	je     801cc0 <__umoddi3+0x144>
  801c2f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c33:	29 f2                	sub    %esi,%edx
  801c35:	19 cb                	sbb    %ecx,%ebx
  801c37:	89 d8                	mov    %ebx,%eax
  801c39:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c3d:	d3 e0                	shl    %cl,%eax
  801c3f:	89 e9                	mov    %ebp,%ecx
  801c41:	d3 ea                	shr    %cl,%edx
  801c43:	09 d0                	or     %edx,%eax
  801c45:	89 e9                	mov    %ebp,%ecx
  801c47:	d3 eb                	shr    %cl,%ebx
  801c49:	89 da                	mov    %ebx,%edx
  801c4b:	83 c4 1c             	add    $0x1c,%esp
  801c4e:	5b                   	pop    %ebx
  801c4f:	5e                   	pop    %esi
  801c50:	5f                   	pop    %edi
  801c51:	5d                   	pop    %ebp
  801c52:	c3                   	ret    
  801c53:	90                   	nop
  801c54:	89 fd                	mov    %edi,%ebp
  801c56:	85 ff                	test   %edi,%edi
  801c58:	75 0b                	jne    801c65 <__umoddi3+0xe9>
  801c5a:	b8 01 00 00 00       	mov    $0x1,%eax
  801c5f:	31 d2                	xor    %edx,%edx
  801c61:	f7 f7                	div    %edi
  801c63:	89 c5                	mov    %eax,%ebp
  801c65:	89 f0                	mov    %esi,%eax
  801c67:	31 d2                	xor    %edx,%edx
  801c69:	f7 f5                	div    %ebp
  801c6b:	89 c8                	mov    %ecx,%eax
  801c6d:	f7 f5                	div    %ebp
  801c6f:	89 d0                	mov    %edx,%eax
  801c71:	e9 44 ff ff ff       	jmp    801bba <__umoddi3+0x3e>
  801c76:	66 90                	xchg   %ax,%ax
  801c78:	89 c8                	mov    %ecx,%eax
  801c7a:	89 f2                	mov    %esi,%edx
  801c7c:	83 c4 1c             	add    $0x1c,%esp
  801c7f:	5b                   	pop    %ebx
  801c80:	5e                   	pop    %esi
  801c81:	5f                   	pop    %edi
  801c82:	5d                   	pop    %ebp
  801c83:	c3                   	ret    
  801c84:	3b 04 24             	cmp    (%esp),%eax
  801c87:	72 06                	jb     801c8f <__umoddi3+0x113>
  801c89:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c8d:	77 0f                	ja     801c9e <__umoddi3+0x122>
  801c8f:	89 f2                	mov    %esi,%edx
  801c91:	29 f9                	sub    %edi,%ecx
  801c93:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c97:	89 14 24             	mov    %edx,(%esp)
  801c9a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c9e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801ca2:	8b 14 24             	mov    (%esp),%edx
  801ca5:	83 c4 1c             	add    $0x1c,%esp
  801ca8:	5b                   	pop    %ebx
  801ca9:	5e                   	pop    %esi
  801caa:	5f                   	pop    %edi
  801cab:	5d                   	pop    %ebp
  801cac:	c3                   	ret    
  801cad:	8d 76 00             	lea    0x0(%esi),%esi
  801cb0:	2b 04 24             	sub    (%esp),%eax
  801cb3:	19 fa                	sbb    %edi,%edx
  801cb5:	89 d1                	mov    %edx,%ecx
  801cb7:	89 c6                	mov    %eax,%esi
  801cb9:	e9 71 ff ff ff       	jmp    801c2f <__umoddi3+0xb3>
  801cbe:	66 90                	xchg   %ax,%ax
  801cc0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801cc4:	72 ea                	jb     801cb0 <__umoddi3+0x134>
  801cc6:	89 d9                	mov    %ebx,%ecx
  801cc8:	e9 62 ff ff ff       	jmp    801c2f <__umoddi3+0xb3>
