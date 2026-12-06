
obj/user/fos_factorial:     file format elf32-i386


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
  800031:	e8 be 00 00 00       	call   8000f4 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

int64 factorial(int n);

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	int i1=0;
  800041:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	char buff1[256];
	atomic_readline("Please enter a number:", buff1);
  800048:	83 ec 08             	sub    $0x8,%esp
  80004b:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  800051:	50                   	push   %eax
  800052:	68 60 1f 80 00       	push   $0x801f60
  800057:	e8 cc 0b 00 00       	call   800c28 <atomic_readline>
  80005c:	83 c4 10             	add    $0x10,%esp
	i1 = strtol(buff1, NULL, 10);
  80005f:	83 ec 04             	sub    $0x4,%esp
  800062:	6a 0a                	push   $0xa
  800064:	6a 00                	push   $0x0
  800066:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  80006c:	50                   	push   %eax
  80006d:	e8 ce 10 00 00       	call   801140 <strtol>
  800072:	83 c4 10             	add    $0x10,%esp
  800075:	89 45 f4             	mov    %eax,-0xc(%ebp)

	int64 res = factorial(i1) ;
  800078:	83 ec 0c             	sub    $0xc,%esp
  80007b:	ff 75 f4             	pushl  -0xc(%ebp)
  80007e:	e8 22 00 00 00       	call   8000a5 <factorial>
  800083:	83 c4 10             	add    $0x10,%esp
  800086:	89 45 e8             	mov    %eax,-0x18(%ebp)
  800089:	89 55 ec             	mov    %edx,-0x14(%ebp)

	atomic_cprintf("Factorial %d = %lld\n",i1, res);
  80008c:	ff 75 ec             	pushl  -0x14(%ebp)
  80008f:	ff 75 e8             	pushl  -0x18(%ebp)
  800092:	ff 75 f4             	pushl  -0xc(%ebp)
  800095:	68 77 1f 80 00       	push   $0x801f77
  80009a:	e8 23 04 00 00       	call   8004c2 <atomic_cprintf>
  80009f:	83 c4 10             	add    $0x10,%esp
	return;
  8000a2:	90                   	nop
}
  8000a3:	c9                   	leave  
  8000a4:	c3                   	ret    

008000a5 <factorial>:


int64 factorial(int n)
{
  8000a5:	55                   	push   %ebp
  8000a6:	89 e5                	mov    %esp,%ebp
  8000a8:	57                   	push   %edi
  8000a9:	56                   	push   %esi
  8000aa:	53                   	push   %ebx
  8000ab:	83 ec 0c             	sub    $0xc,%esp
	if (n <= 1)
  8000ae:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  8000b2:	7f 0c                	jg     8000c0 <factorial+0x1b>
		return 1 ;
  8000b4:	b8 01 00 00 00       	mov    $0x1,%eax
  8000b9:	ba 00 00 00 00       	mov    $0x0,%edx
  8000be:	eb 2c                	jmp    8000ec <factorial+0x47>
	return n * factorial(n-1) ;
  8000c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8000c3:	89 c3                	mov    %eax,%ebx
  8000c5:	89 c6                	mov    %eax,%esi
  8000c7:	c1 fe 1f             	sar    $0x1f,%esi
  8000ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8000cd:	48                   	dec    %eax
  8000ce:	83 ec 0c             	sub    $0xc,%esp
  8000d1:	50                   	push   %eax
  8000d2:	e8 ce ff ff ff       	call   8000a5 <factorial>
  8000d7:	83 c4 10             	add    $0x10,%esp
  8000da:	89 f7                	mov    %esi,%edi
  8000dc:	0f af f8             	imul   %eax,%edi
  8000df:	89 d1                	mov    %edx,%ecx
  8000e1:	0f af cb             	imul   %ebx,%ecx
  8000e4:	01 f9                	add    %edi,%ecx
  8000e6:	f7 e3                	mul    %ebx
  8000e8:	01 d1                	add    %edx,%ecx
  8000ea:	89 ca                	mov    %ecx,%edx
}
  8000ec:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000ef:	5b                   	pop    %ebx
  8000f0:	5e                   	pop    %esi
  8000f1:	5f                   	pop    %edi
  8000f2:	5d                   	pop    %ebp
  8000f3:	c3                   	ret    

008000f4 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000f4:	55                   	push   %ebp
  8000f5:	89 e5                	mov    %esp,%ebp
  8000f7:	57                   	push   %edi
  8000f8:	56                   	push   %esi
  8000f9:	53                   	push   %ebx
  8000fa:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800100:	e8 1f 17 00 00       	call   801824 <sys_getenvindex>
  800105:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800108:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80010b:	89 d0                	mov    %edx,%eax
  80010d:	c1 e0 03             	shl    $0x3,%eax
  800110:	01 d0                	add    %edx,%eax
  800112:	c1 e0 05             	shl    $0x5,%eax
  800115:	01 d0                	add    %edx,%eax
  800117:	c1 e0 04             	shl    $0x4,%eax
  80011a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80011f:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800124:	a1 20 30 80 00       	mov    0x803020,%eax
  800129:	8a 40 10             	mov    0x10(%eax),%al
  80012c:	84 c0                	test   %al,%al
  80012e:	74 0d                	je     80013d <libmain+0x49>
		binaryname = myEnv->prog_name;
  800130:	a1 20 30 80 00       	mov    0x803020,%eax
  800135:	83 c0 10             	add    $0x10,%eax
  800138:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80013d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800141:	7e 0a                	jle    80014d <libmain+0x59>
		binaryname = argv[0];
  800143:	8b 45 0c             	mov    0xc(%ebp),%eax
  800146:	8b 00                	mov    (%eax),%eax
  800148:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80014d:	83 ec 08             	sub    $0x8,%esp
  800150:	ff 75 0c             	pushl  0xc(%ebp)
  800153:	ff 75 08             	pushl  0x8(%ebp)
  800156:	e8 dd fe ff ff       	call   800038 <_main>
  80015b:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80015e:	a1 00 30 80 00       	mov    0x803000,%eax
  800163:	85 c0                	test   %eax,%eax
  800165:	0f 84 d3 01 00 00    	je     80033e <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80016b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800171:	bb 07 21 80 00       	mov    $0x802107,%ebx
  800176:	ba 0e 00 00 00       	mov    $0xe,%edx
  80017b:	89 c7                	mov    %eax,%edi
  80017d:	89 de                	mov    %ebx,%esi
  80017f:	89 d1                	mov    %edx,%ecx
  800181:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800183:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800189:	b9 56 00 00 00       	mov    $0x56,%ecx
  80018e:	b0 00                	mov    $0x0,%al
  800190:	89 d7                	mov    %edx,%edi
  800192:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800194:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80019b:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80019e:	83 ec 08             	sub    $0x8,%esp
  8001a1:	50                   	push   %eax
  8001a2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001a8:	50                   	push   %eax
  8001a9:	e8 76 18 00 00       	call   801a24 <sys_utilities>
  8001ae:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001b1:	e8 f6 13 00 00       	call   8015ac <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001b6:	83 ec 0c             	sub    $0xc,%esp
  8001b9:	68 a4 1f 80 00       	push   $0x801fa4
  8001be:	e8 8d 02 00 00       	call   800450 <cprintf>
  8001c3:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001c6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001c9:	85 c0                	test   %eax,%eax
  8001cb:	74 58                	je     800225 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001cd:	e8 70 18 00 00       	call   801a42 <sys_get_optimal_num_faults>
  8001d2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001d5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001db:	bb 6b 21 80 00       	mov    $0x80216b,%ebx
  8001e0:	ba 11 00 00 00       	mov    $0x11,%edx
  8001e5:	89 c7                	mov    %eax,%edi
  8001e7:	89 de                	mov    %ebx,%esi
  8001e9:	89 d1                	mov    %edx,%ecx
  8001eb:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001ed:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001f0:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001f5:	b0 00                	mov    $0x0,%al
  8001f7:	89 d7                	mov    %edx,%edi
  8001f9:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001fb:	83 ec 08             	sub    $0x8,%esp
  8001fe:	ff 75 dc             	pushl  -0x24(%ebp)
  800201:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800207:	50                   	push   %eax
  800208:	e8 17 18 00 00       	call   801a24 <sys_utilities>
  80020d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800210:	83 ec 08             	sub    $0x8,%esp
  800213:	ff 75 dc             	pushl  -0x24(%ebp)
  800216:	68 cc 1f 80 00       	push   $0x801fcc
  80021b:	e8 30 02 00 00       	call   800450 <cprintf>
  800220:	83 c4 10             	add    $0x10,%esp
  800223:	eb 59                	jmp    80027e <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800225:	a1 20 30 80 00       	mov    0x803020,%eax
  80022a:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800230:	a1 20 30 80 00       	mov    0x803020,%eax
  800235:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80023b:	83 ec 04             	sub    $0x4,%esp
  80023e:	52                   	push   %edx
  80023f:	50                   	push   %eax
  800240:	68 f0 1f 80 00       	push   $0x801ff0
  800245:	e8 06 02 00 00       	call   800450 <cprintf>
  80024a:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80024d:	a1 20 30 80 00       	mov    0x803020,%eax
  800252:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800258:	a1 20 30 80 00       	mov    0x803020,%eax
  80025d:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800263:	a1 20 30 80 00       	mov    0x803020,%eax
  800268:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80026e:	51                   	push   %ecx
  80026f:	52                   	push   %edx
  800270:	50                   	push   %eax
  800271:	68 1c 20 80 00       	push   $0x80201c
  800276:	e8 d5 01 00 00       	call   800450 <cprintf>
  80027b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80027e:	a1 20 30 80 00       	mov    0x803020,%eax
  800283:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800289:	83 ec 08             	sub    $0x8,%esp
  80028c:	50                   	push   %eax
  80028d:	68 79 20 80 00       	push   $0x802079
  800292:	e8 b9 01 00 00       	call   800450 <cprintf>
  800297:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80029a:	83 ec 0c             	sub    $0xc,%esp
  80029d:	68 92 20 80 00       	push   $0x802092
  8002a2:	e8 a9 01 00 00       	call   800450 <cprintf>
  8002a7:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002aa:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002b1:	eb 28                	jmp    8002db <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002b3:	a1 20 30 80 00       	mov    0x803020,%eax
  8002b8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002bb:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002c1:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8002c4:	83 ec 04             	sub    $0x4,%esp
  8002c7:	50                   	push   %eax
  8002c8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002cb:	68 ae 20 80 00       	push   $0x8020ae
  8002d0:	e8 7b 01 00 00       	call   800450 <cprintf>
  8002d5:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002d8:	ff 45 e4             	incl   -0x1c(%ebp)
  8002db:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002df:	7e d2                	jle    8002b3 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002e1:	83 ec 0c             	sub    $0xc,%esp
  8002e4:	68 bd 20 80 00       	push   $0x8020bd
  8002e9:	e8 62 01 00 00       	call   800450 <cprintf>
  8002ee:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002f1:	a1 20 30 80 00       	mov    0x803020,%eax
  8002f6:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002fc:	83 ec 08             	sub    $0x8,%esp
  8002ff:	50                   	push   %eax
  800300:	68 c4 20 80 00       	push   $0x8020c4
  800305:	e8 46 01 00 00       	call   800450 <cprintf>
  80030a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80030d:	a1 20 30 80 00       	mov    0x803020,%eax
  800312:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800318:	83 ec 08             	sub    $0x8,%esp
  80031b:	50                   	push   %eax
  80031c:	68 e4 20 80 00       	push   $0x8020e4
  800321:	e8 2a 01 00 00       	call   800450 <cprintf>
  800326:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800329:	83 ec 0c             	sub    $0xc,%esp
  80032c:	68 a4 1f 80 00       	push   $0x801fa4
  800331:	e8 1a 01 00 00       	call   800450 <cprintf>
  800336:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800339:	e8 88 12 00 00       	call   8015c6 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80033e:	e8 1f 00 00 00       	call   800362 <exit>
}
  800343:	90                   	nop
  800344:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800347:	5b                   	pop    %ebx
  800348:	5e                   	pop    %esi
  800349:	5f                   	pop    %edi
  80034a:	5d                   	pop    %ebp
  80034b:	c3                   	ret    

0080034c <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80034c:	55                   	push   %ebp
  80034d:	89 e5                	mov    %esp,%ebp
  80034f:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800352:	83 ec 0c             	sub    $0xc,%esp
  800355:	6a 00                	push   $0x0
  800357:	e8 94 14 00 00       	call   8017f0 <sys_destroy_env>
  80035c:	83 c4 10             	add    $0x10,%esp
}
  80035f:	90                   	nop
  800360:	c9                   	leave  
  800361:	c3                   	ret    

00800362 <exit>:

void
exit(void)
{
  800362:	55                   	push   %ebp
  800363:	89 e5                	mov    %esp,%ebp
  800365:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800368:	e8 e9 14 00 00       	call   801856 <sys_exit_env>
}
  80036d:	90                   	nop
  80036e:	c9                   	leave  
  80036f:	c3                   	ret    

00800370 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800370:	55                   	push   %ebp
  800371:	89 e5                	mov    %esp,%ebp
  800373:	53                   	push   %ebx
  800374:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800377:	8b 45 0c             	mov    0xc(%ebp),%eax
  80037a:	8b 00                	mov    (%eax),%eax
  80037c:	8d 48 01             	lea    0x1(%eax),%ecx
  80037f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800382:	89 0a                	mov    %ecx,(%edx)
  800384:	8b 55 08             	mov    0x8(%ebp),%edx
  800387:	88 d1                	mov    %dl,%cl
  800389:	8b 55 0c             	mov    0xc(%ebp),%edx
  80038c:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800390:	8b 45 0c             	mov    0xc(%ebp),%eax
  800393:	8b 00                	mov    (%eax),%eax
  800395:	3d ff 00 00 00       	cmp    $0xff,%eax
  80039a:	75 30                	jne    8003cc <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80039c:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8003a2:	a0 40 30 80 00       	mov    0x803040,%al
  8003a7:	0f b6 c0             	movzbl %al,%eax
  8003aa:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003ad:	8b 09                	mov    (%ecx),%ecx
  8003af:	89 cb                	mov    %ecx,%ebx
  8003b1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003b4:	83 c1 08             	add    $0x8,%ecx
  8003b7:	52                   	push   %edx
  8003b8:	50                   	push   %eax
  8003b9:	53                   	push   %ebx
  8003ba:	51                   	push   %ecx
  8003bb:	e8 a8 11 00 00       	call   801568 <sys_cputs>
  8003c0:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8003c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003cf:	8b 40 04             	mov    0x4(%eax),%eax
  8003d2:	8d 50 01             	lea    0x1(%eax),%edx
  8003d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003d8:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003db:	90                   	nop
  8003dc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003df:	c9                   	leave  
  8003e0:	c3                   	ret    

008003e1 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003e1:	55                   	push   %ebp
  8003e2:	89 e5                	mov    %esp,%ebp
  8003e4:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003ea:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003f1:	00 00 00 
	b.cnt = 0;
  8003f4:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003fb:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003fe:	ff 75 0c             	pushl  0xc(%ebp)
  800401:	ff 75 08             	pushl  0x8(%ebp)
  800404:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80040a:	50                   	push   %eax
  80040b:	68 70 03 80 00       	push   $0x800370
  800410:	e8 5a 02 00 00       	call   80066f <vprintfmt>
  800415:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800418:	8b 15 28 31 80 00    	mov    0x803128,%edx
  80041e:	a0 40 30 80 00       	mov    0x803040,%al
  800423:	0f b6 c0             	movzbl %al,%eax
  800426:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80042c:	52                   	push   %edx
  80042d:	50                   	push   %eax
  80042e:	51                   	push   %ecx
  80042f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800435:	83 c0 08             	add    $0x8,%eax
  800438:	50                   	push   %eax
  800439:	e8 2a 11 00 00       	call   801568 <sys_cputs>
  80043e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800441:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800448:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80044e:	c9                   	leave  
  80044f:	c3                   	ret    

00800450 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800450:	55                   	push   %ebp
  800451:	89 e5                	mov    %esp,%ebp
  800453:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800456:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80045d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800460:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800463:	8b 45 08             	mov    0x8(%ebp),%eax
  800466:	83 ec 08             	sub    $0x8,%esp
  800469:	ff 75 f4             	pushl  -0xc(%ebp)
  80046c:	50                   	push   %eax
  80046d:	e8 6f ff ff ff       	call   8003e1 <vcprintf>
  800472:	83 c4 10             	add    $0x10,%esp
  800475:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800478:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80047b:	c9                   	leave  
  80047c:	c3                   	ret    

0080047d <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80047d:	55                   	push   %ebp
  80047e:	89 e5                	mov    %esp,%ebp
  800480:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800483:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80048a:	8b 45 08             	mov    0x8(%ebp),%eax
  80048d:	c1 e0 08             	shl    $0x8,%eax
  800490:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  800495:	8d 45 0c             	lea    0xc(%ebp),%eax
  800498:	83 c0 04             	add    $0x4,%eax
  80049b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80049e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004a1:	83 ec 08             	sub    $0x8,%esp
  8004a4:	ff 75 f4             	pushl  -0xc(%ebp)
  8004a7:	50                   	push   %eax
  8004a8:	e8 34 ff ff ff       	call   8003e1 <vcprintf>
  8004ad:	83 c4 10             	add    $0x10,%esp
  8004b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8004b3:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  8004ba:	07 00 00 

	return cnt;
  8004bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004c0:	c9                   	leave  
  8004c1:	c3                   	ret    

008004c2 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8004c2:	55                   	push   %ebp
  8004c3:	89 e5                	mov    %esp,%ebp
  8004c5:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004c8:	e8 df 10 00 00       	call   8015ac <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004cd:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004d0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d6:	83 ec 08             	sub    $0x8,%esp
  8004d9:	ff 75 f4             	pushl  -0xc(%ebp)
  8004dc:	50                   	push   %eax
  8004dd:	e8 ff fe ff ff       	call   8003e1 <vcprintf>
  8004e2:	83 c4 10             	add    $0x10,%esp
  8004e5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004e8:	e8 d9 10 00 00       	call   8015c6 <sys_unlock_cons>
	return cnt;
  8004ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004f0:	c9                   	leave  
  8004f1:	c3                   	ret    

008004f2 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004f2:	55                   	push   %ebp
  8004f3:	89 e5                	mov    %esp,%ebp
  8004f5:	53                   	push   %ebx
  8004f6:	83 ec 14             	sub    $0x14,%esp
  8004f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8004fc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004ff:	8b 45 14             	mov    0x14(%ebp),%eax
  800502:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800505:	8b 45 18             	mov    0x18(%ebp),%eax
  800508:	ba 00 00 00 00       	mov    $0x0,%edx
  80050d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800510:	77 55                	ja     800567 <printnum+0x75>
  800512:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800515:	72 05                	jb     80051c <printnum+0x2a>
  800517:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80051a:	77 4b                	ja     800567 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80051c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80051f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800522:	8b 45 18             	mov    0x18(%ebp),%eax
  800525:	ba 00 00 00 00       	mov    $0x0,%edx
  80052a:	52                   	push   %edx
  80052b:	50                   	push   %eax
  80052c:	ff 75 f4             	pushl  -0xc(%ebp)
  80052f:	ff 75 f0             	pushl  -0x10(%ebp)
  800532:	e8 a9 17 00 00       	call   801ce0 <__udivdi3>
  800537:	83 c4 10             	add    $0x10,%esp
  80053a:	83 ec 04             	sub    $0x4,%esp
  80053d:	ff 75 20             	pushl  0x20(%ebp)
  800540:	53                   	push   %ebx
  800541:	ff 75 18             	pushl  0x18(%ebp)
  800544:	52                   	push   %edx
  800545:	50                   	push   %eax
  800546:	ff 75 0c             	pushl  0xc(%ebp)
  800549:	ff 75 08             	pushl  0x8(%ebp)
  80054c:	e8 a1 ff ff ff       	call   8004f2 <printnum>
  800551:	83 c4 20             	add    $0x20,%esp
  800554:	eb 1a                	jmp    800570 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800556:	83 ec 08             	sub    $0x8,%esp
  800559:	ff 75 0c             	pushl  0xc(%ebp)
  80055c:	ff 75 20             	pushl  0x20(%ebp)
  80055f:	8b 45 08             	mov    0x8(%ebp),%eax
  800562:	ff d0                	call   *%eax
  800564:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800567:	ff 4d 1c             	decl   0x1c(%ebp)
  80056a:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80056e:	7f e6                	jg     800556 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800570:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800573:	bb 00 00 00 00       	mov    $0x0,%ebx
  800578:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80057b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80057e:	53                   	push   %ebx
  80057f:	51                   	push   %ecx
  800580:	52                   	push   %edx
  800581:	50                   	push   %eax
  800582:	e8 69 18 00 00       	call   801df0 <__umoddi3>
  800587:	83 c4 10             	add    $0x10,%esp
  80058a:	05 f4 23 80 00       	add    $0x8023f4,%eax
  80058f:	8a 00                	mov    (%eax),%al
  800591:	0f be c0             	movsbl %al,%eax
  800594:	83 ec 08             	sub    $0x8,%esp
  800597:	ff 75 0c             	pushl  0xc(%ebp)
  80059a:	50                   	push   %eax
  80059b:	8b 45 08             	mov    0x8(%ebp),%eax
  80059e:	ff d0                	call   *%eax
  8005a0:	83 c4 10             	add    $0x10,%esp
}
  8005a3:	90                   	nop
  8005a4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005a7:	c9                   	leave  
  8005a8:	c3                   	ret    

008005a9 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8005a9:	55                   	push   %ebp
  8005aa:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005ac:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005b0:	7e 1c                	jle    8005ce <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8005b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b5:	8b 00                	mov    (%eax),%eax
  8005b7:	8d 50 08             	lea    0x8(%eax),%edx
  8005ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bd:	89 10                	mov    %edx,(%eax)
  8005bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c2:	8b 00                	mov    (%eax),%eax
  8005c4:	83 e8 08             	sub    $0x8,%eax
  8005c7:	8b 50 04             	mov    0x4(%eax),%edx
  8005ca:	8b 00                	mov    (%eax),%eax
  8005cc:	eb 40                	jmp    80060e <getuint+0x65>
	else if (lflag)
  8005ce:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005d2:	74 1e                	je     8005f2 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d7:	8b 00                	mov    (%eax),%eax
  8005d9:	8d 50 04             	lea    0x4(%eax),%edx
  8005dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005df:	89 10                	mov    %edx,(%eax)
  8005e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e4:	8b 00                	mov    (%eax),%eax
  8005e6:	83 e8 04             	sub    $0x4,%eax
  8005e9:	8b 00                	mov    (%eax),%eax
  8005eb:	ba 00 00 00 00       	mov    $0x0,%edx
  8005f0:	eb 1c                	jmp    80060e <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f5:	8b 00                	mov    (%eax),%eax
  8005f7:	8d 50 04             	lea    0x4(%eax),%edx
  8005fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fd:	89 10                	mov    %edx,(%eax)
  8005ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800602:	8b 00                	mov    (%eax),%eax
  800604:	83 e8 04             	sub    $0x4,%eax
  800607:	8b 00                	mov    (%eax),%eax
  800609:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80060e:	5d                   	pop    %ebp
  80060f:	c3                   	ret    

00800610 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800610:	55                   	push   %ebp
  800611:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800613:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800617:	7e 1c                	jle    800635 <getint+0x25>
		return va_arg(*ap, long long);
  800619:	8b 45 08             	mov    0x8(%ebp),%eax
  80061c:	8b 00                	mov    (%eax),%eax
  80061e:	8d 50 08             	lea    0x8(%eax),%edx
  800621:	8b 45 08             	mov    0x8(%ebp),%eax
  800624:	89 10                	mov    %edx,(%eax)
  800626:	8b 45 08             	mov    0x8(%ebp),%eax
  800629:	8b 00                	mov    (%eax),%eax
  80062b:	83 e8 08             	sub    $0x8,%eax
  80062e:	8b 50 04             	mov    0x4(%eax),%edx
  800631:	8b 00                	mov    (%eax),%eax
  800633:	eb 38                	jmp    80066d <getint+0x5d>
	else if (lflag)
  800635:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800639:	74 1a                	je     800655 <getint+0x45>
		return va_arg(*ap, long);
  80063b:	8b 45 08             	mov    0x8(%ebp),%eax
  80063e:	8b 00                	mov    (%eax),%eax
  800640:	8d 50 04             	lea    0x4(%eax),%edx
  800643:	8b 45 08             	mov    0x8(%ebp),%eax
  800646:	89 10                	mov    %edx,(%eax)
  800648:	8b 45 08             	mov    0x8(%ebp),%eax
  80064b:	8b 00                	mov    (%eax),%eax
  80064d:	83 e8 04             	sub    $0x4,%eax
  800650:	8b 00                	mov    (%eax),%eax
  800652:	99                   	cltd   
  800653:	eb 18                	jmp    80066d <getint+0x5d>
	else
		return va_arg(*ap, int);
  800655:	8b 45 08             	mov    0x8(%ebp),%eax
  800658:	8b 00                	mov    (%eax),%eax
  80065a:	8d 50 04             	lea    0x4(%eax),%edx
  80065d:	8b 45 08             	mov    0x8(%ebp),%eax
  800660:	89 10                	mov    %edx,(%eax)
  800662:	8b 45 08             	mov    0x8(%ebp),%eax
  800665:	8b 00                	mov    (%eax),%eax
  800667:	83 e8 04             	sub    $0x4,%eax
  80066a:	8b 00                	mov    (%eax),%eax
  80066c:	99                   	cltd   
}
  80066d:	5d                   	pop    %ebp
  80066e:	c3                   	ret    

0080066f <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80066f:	55                   	push   %ebp
  800670:	89 e5                	mov    %esp,%ebp
  800672:	56                   	push   %esi
  800673:	53                   	push   %ebx
  800674:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800677:	eb 17                	jmp    800690 <vprintfmt+0x21>
			if (ch == '\0')
  800679:	85 db                	test   %ebx,%ebx
  80067b:	0f 84 c1 03 00 00    	je     800a42 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800681:	83 ec 08             	sub    $0x8,%esp
  800684:	ff 75 0c             	pushl  0xc(%ebp)
  800687:	53                   	push   %ebx
  800688:	8b 45 08             	mov    0x8(%ebp),%eax
  80068b:	ff d0                	call   *%eax
  80068d:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800690:	8b 45 10             	mov    0x10(%ebp),%eax
  800693:	8d 50 01             	lea    0x1(%eax),%edx
  800696:	89 55 10             	mov    %edx,0x10(%ebp)
  800699:	8a 00                	mov    (%eax),%al
  80069b:	0f b6 d8             	movzbl %al,%ebx
  80069e:	83 fb 25             	cmp    $0x25,%ebx
  8006a1:	75 d6                	jne    800679 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8006a3:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8006a7:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8006ae:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8006b5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8006bc:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8006c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8006c6:	8d 50 01             	lea    0x1(%eax),%edx
  8006c9:	89 55 10             	mov    %edx,0x10(%ebp)
  8006cc:	8a 00                	mov    (%eax),%al
  8006ce:	0f b6 d8             	movzbl %al,%ebx
  8006d1:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006d4:	83 f8 5b             	cmp    $0x5b,%eax
  8006d7:	0f 87 3d 03 00 00    	ja     800a1a <vprintfmt+0x3ab>
  8006dd:	8b 04 85 18 24 80 00 	mov    0x802418(,%eax,4),%eax
  8006e4:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006e6:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006ea:	eb d7                	jmp    8006c3 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006ec:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006f0:	eb d1                	jmp    8006c3 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006f2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006f9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006fc:	89 d0                	mov    %edx,%eax
  8006fe:	c1 e0 02             	shl    $0x2,%eax
  800701:	01 d0                	add    %edx,%eax
  800703:	01 c0                	add    %eax,%eax
  800705:	01 d8                	add    %ebx,%eax
  800707:	83 e8 30             	sub    $0x30,%eax
  80070a:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80070d:	8b 45 10             	mov    0x10(%ebp),%eax
  800710:	8a 00                	mov    (%eax),%al
  800712:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800715:	83 fb 2f             	cmp    $0x2f,%ebx
  800718:	7e 3e                	jle    800758 <vprintfmt+0xe9>
  80071a:	83 fb 39             	cmp    $0x39,%ebx
  80071d:	7f 39                	jg     800758 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80071f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800722:	eb d5                	jmp    8006f9 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800724:	8b 45 14             	mov    0x14(%ebp),%eax
  800727:	83 c0 04             	add    $0x4,%eax
  80072a:	89 45 14             	mov    %eax,0x14(%ebp)
  80072d:	8b 45 14             	mov    0x14(%ebp),%eax
  800730:	83 e8 04             	sub    $0x4,%eax
  800733:	8b 00                	mov    (%eax),%eax
  800735:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800738:	eb 1f                	jmp    800759 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80073a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80073e:	79 83                	jns    8006c3 <vprintfmt+0x54>
				width = 0;
  800740:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800747:	e9 77 ff ff ff       	jmp    8006c3 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80074c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800753:	e9 6b ff ff ff       	jmp    8006c3 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800758:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800759:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80075d:	0f 89 60 ff ff ff    	jns    8006c3 <vprintfmt+0x54>
				width = precision, precision = -1;
  800763:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800766:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800769:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800770:	e9 4e ff ff ff       	jmp    8006c3 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800775:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800778:	e9 46 ff ff ff       	jmp    8006c3 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80077d:	8b 45 14             	mov    0x14(%ebp),%eax
  800780:	83 c0 04             	add    $0x4,%eax
  800783:	89 45 14             	mov    %eax,0x14(%ebp)
  800786:	8b 45 14             	mov    0x14(%ebp),%eax
  800789:	83 e8 04             	sub    $0x4,%eax
  80078c:	8b 00                	mov    (%eax),%eax
  80078e:	83 ec 08             	sub    $0x8,%esp
  800791:	ff 75 0c             	pushl  0xc(%ebp)
  800794:	50                   	push   %eax
  800795:	8b 45 08             	mov    0x8(%ebp),%eax
  800798:	ff d0                	call   *%eax
  80079a:	83 c4 10             	add    $0x10,%esp
			break;
  80079d:	e9 9b 02 00 00       	jmp    800a3d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8007a2:	8b 45 14             	mov    0x14(%ebp),%eax
  8007a5:	83 c0 04             	add    $0x4,%eax
  8007a8:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ab:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ae:	83 e8 04             	sub    $0x4,%eax
  8007b1:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8007b3:	85 db                	test   %ebx,%ebx
  8007b5:	79 02                	jns    8007b9 <vprintfmt+0x14a>
				err = -err;
  8007b7:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8007b9:	83 fb 64             	cmp    $0x64,%ebx
  8007bc:	7f 0b                	jg     8007c9 <vprintfmt+0x15a>
  8007be:	8b 34 9d 60 22 80 00 	mov    0x802260(,%ebx,4),%esi
  8007c5:	85 f6                	test   %esi,%esi
  8007c7:	75 19                	jne    8007e2 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007c9:	53                   	push   %ebx
  8007ca:	68 05 24 80 00       	push   $0x802405
  8007cf:	ff 75 0c             	pushl  0xc(%ebp)
  8007d2:	ff 75 08             	pushl  0x8(%ebp)
  8007d5:	e8 70 02 00 00       	call   800a4a <printfmt>
  8007da:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007dd:	e9 5b 02 00 00       	jmp    800a3d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007e2:	56                   	push   %esi
  8007e3:	68 0e 24 80 00       	push   $0x80240e
  8007e8:	ff 75 0c             	pushl  0xc(%ebp)
  8007eb:	ff 75 08             	pushl  0x8(%ebp)
  8007ee:	e8 57 02 00 00       	call   800a4a <printfmt>
  8007f3:	83 c4 10             	add    $0x10,%esp
			break;
  8007f6:	e9 42 02 00 00       	jmp    800a3d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007fb:	8b 45 14             	mov    0x14(%ebp),%eax
  8007fe:	83 c0 04             	add    $0x4,%eax
  800801:	89 45 14             	mov    %eax,0x14(%ebp)
  800804:	8b 45 14             	mov    0x14(%ebp),%eax
  800807:	83 e8 04             	sub    $0x4,%eax
  80080a:	8b 30                	mov    (%eax),%esi
  80080c:	85 f6                	test   %esi,%esi
  80080e:	75 05                	jne    800815 <vprintfmt+0x1a6>
				p = "(null)";
  800810:	be 11 24 80 00       	mov    $0x802411,%esi
			if (width > 0 && padc != '-')
  800815:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800819:	7e 6d                	jle    800888 <vprintfmt+0x219>
  80081b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80081f:	74 67                	je     800888 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800821:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800824:	83 ec 08             	sub    $0x8,%esp
  800827:	50                   	push   %eax
  800828:	56                   	push   %esi
  800829:	e8 26 05 00 00       	call   800d54 <strnlen>
  80082e:	83 c4 10             	add    $0x10,%esp
  800831:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800834:	eb 16                	jmp    80084c <vprintfmt+0x1dd>
					putch(padc, putdat);
  800836:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80083a:	83 ec 08             	sub    $0x8,%esp
  80083d:	ff 75 0c             	pushl  0xc(%ebp)
  800840:	50                   	push   %eax
  800841:	8b 45 08             	mov    0x8(%ebp),%eax
  800844:	ff d0                	call   *%eax
  800846:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800849:	ff 4d e4             	decl   -0x1c(%ebp)
  80084c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800850:	7f e4                	jg     800836 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800852:	eb 34                	jmp    800888 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800854:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800858:	74 1c                	je     800876 <vprintfmt+0x207>
  80085a:	83 fb 1f             	cmp    $0x1f,%ebx
  80085d:	7e 05                	jle    800864 <vprintfmt+0x1f5>
  80085f:	83 fb 7e             	cmp    $0x7e,%ebx
  800862:	7e 12                	jle    800876 <vprintfmt+0x207>
					putch('?', putdat);
  800864:	83 ec 08             	sub    $0x8,%esp
  800867:	ff 75 0c             	pushl  0xc(%ebp)
  80086a:	6a 3f                	push   $0x3f
  80086c:	8b 45 08             	mov    0x8(%ebp),%eax
  80086f:	ff d0                	call   *%eax
  800871:	83 c4 10             	add    $0x10,%esp
  800874:	eb 0f                	jmp    800885 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800876:	83 ec 08             	sub    $0x8,%esp
  800879:	ff 75 0c             	pushl  0xc(%ebp)
  80087c:	53                   	push   %ebx
  80087d:	8b 45 08             	mov    0x8(%ebp),%eax
  800880:	ff d0                	call   *%eax
  800882:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800885:	ff 4d e4             	decl   -0x1c(%ebp)
  800888:	89 f0                	mov    %esi,%eax
  80088a:	8d 70 01             	lea    0x1(%eax),%esi
  80088d:	8a 00                	mov    (%eax),%al
  80088f:	0f be d8             	movsbl %al,%ebx
  800892:	85 db                	test   %ebx,%ebx
  800894:	74 24                	je     8008ba <vprintfmt+0x24b>
  800896:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80089a:	78 b8                	js     800854 <vprintfmt+0x1e5>
  80089c:	ff 4d e0             	decl   -0x20(%ebp)
  80089f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008a3:	79 af                	jns    800854 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008a5:	eb 13                	jmp    8008ba <vprintfmt+0x24b>
				putch(' ', putdat);
  8008a7:	83 ec 08             	sub    $0x8,%esp
  8008aa:	ff 75 0c             	pushl  0xc(%ebp)
  8008ad:	6a 20                	push   $0x20
  8008af:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b2:	ff d0                	call   *%eax
  8008b4:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008b7:	ff 4d e4             	decl   -0x1c(%ebp)
  8008ba:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008be:	7f e7                	jg     8008a7 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8008c0:	e9 78 01 00 00       	jmp    800a3d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8008c5:	83 ec 08             	sub    $0x8,%esp
  8008c8:	ff 75 e8             	pushl  -0x18(%ebp)
  8008cb:	8d 45 14             	lea    0x14(%ebp),%eax
  8008ce:	50                   	push   %eax
  8008cf:	e8 3c fd ff ff       	call   800610 <getint>
  8008d4:	83 c4 10             	add    $0x10,%esp
  8008d7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008da:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008e0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008e3:	85 d2                	test   %edx,%edx
  8008e5:	79 23                	jns    80090a <vprintfmt+0x29b>
				putch('-', putdat);
  8008e7:	83 ec 08             	sub    $0x8,%esp
  8008ea:	ff 75 0c             	pushl  0xc(%ebp)
  8008ed:	6a 2d                	push   $0x2d
  8008ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f2:	ff d0                	call   *%eax
  8008f4:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008fa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008fd:	f7 d8                	neg    %eax
  8008ff:	83 d2 00             	adc    $0x0,%edx
  800902:	f7 da                	neg    %edx
  800904:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800907:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80090a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800911:	e9 bc 00 00 00       	jmp    8009d2 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800916:	83 ec 08             	sub    $0x8,%esp
  800919:	ff 75 e8             	pushl  -0x18(%ebp)
  80091c:	8d 45 14             	lea    0x14(%ebp),%eax
  80091f:	50                   	push   %eax
  800920:	e8 84 fc ff ff       	call   8005a9 <getuint>
  800925:	83 c4 10             	add    $0x10,%esp
  800928:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80092b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80092e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800935:	e9 98 00 00 00       	jmp    8009d2 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80093a:	83 ec 08             	sub    $0x8,%esp
  80093d:	ff 75 0c             	pushl  0xc(%ebp)
  800940:	6a 58                	push   $0x58
  800942:	8b 45 08             	mov    0x8(%ebp),%eax
  800945:	ff d0                	call   *%eax
  800947:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80094a:	83 ec 08             	sub    $0x8,%esp
  80094d:	ff 75 0c             	pushl  0xc(%ebp)
  800950:	6a 58                	push   $0x58
  800952:	8b 45 08             	mov    0x8(%ebp),%eax
  800955:	ff d0                	call   *%eax
  800957:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80095a:	83 ec 08             	sub    $0x8,%esp
  80095d:	ff 75 0c             	pushl  0xc(%ebp)
  800960:	6a 58                	push   $0x58
  800962:	8b 45 08             	mov    0x8(%ebp),%eax
  800965:	ff d0                	call   *%eax
  800967:	83 c4 10             	add    $0x10,%esp
			break;
  80096a:	e9 ce 00 00 00       	jmp    800a3d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80096f:	83 ec 08             	sub    $0x8,%esp
  800972:	ff 75 0c             	pushl  0xc(%ebp)
  800975:	6a 30                	push   $0x30
  800977:	8b 45 08             	mov    0x8(%ebp),%eax
  80097a:	ff d0                	call   *%eax
  80097c:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80097f:	83 ec 08             	sub    $0x8,%esp
  800982:	ff 75 0c             	pushl  0xc(%ebp)
  800985:	6a 78                	push   $0x78
  800987:	8b 45 08             	mov    0x8(%ebp),%eax
  80098a:	ff d0                	call   *%eax
  80098c:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80098f:	8b 45 14             	mov    0x14(%ebp),%eax
  800992:	83 c0 04             	add    $0x4,%eax
  800995:	89 45 14             	mov    %eax,0x14(%ebp)
  800998:	8b 45 14             	mov    0x14(%ebp),%eax
  80099b:	83 e8 04             	sub    $0x4,%eax
  80099e:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8009a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009a3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8009aa:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8009b1:	eb 1f                	jmp    8009d2 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8009b3:	83 ec 08             	sub    $0x8,%esp
  8009b6:	ff 75 e8             	pushl  -0x18(%ebp)
  8009b9:	8d 45 14             	lea    0x14(%ebp),%eax
  8009bc:	50                   	push   %eax
  8009bd:	e8 e7 fb ff ff       	call   8005a9 <getuint>
  8009c2:	83 c4 10             	add    $0x10,%esp
  8009c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009c8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009cb:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009d2:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009d6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009d9:	83 ec 04             	sub    $0x4,%esp
  8009dc:	52                   	push   %edx
  8009dd:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009e0:	50                   	push   %eax
  8009e1:	ff 75 f4             	pushl  -0xc(%ebp)
  8009e4:	ff 75 f0             	pushl  -0x10(%ebp)
  8009e7:	ff 75 0c             	pushl  0xc(%ebp)
  8009ea:	ff 75 08             	pushl  0x8(%ebp)
  8009ed:	e8 00 fb ff ff       	call   8004f2 <printnum>
  8009f2:	83 c4 20             	add    $0x20,%esp
			break;
  8009f5:	eb 46                	jmp    800a3d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009f7:	83 ec 08             	sub    $0x8,%esp
  8009fa:	ff 75 0c             	pushl  0xc(%ebp)
  8009fd:	53                   	push   %ebx
  8009fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800a01:	ff d0                	call   *%eax
  800a03:	83 c4 10             	add    $0x10,%esp
			break;
  800a06:	eb 35                	jmp    800a3d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a08:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800a0f:	eb 2c                	jmp    800a3d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a11:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800a18:	eb 23                	jmp    800a3d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a1a:	83 ec 08             	sub    $0x8,%esp
  800a1d:	ff 75 0c             	pushl  0xc(%ebp)
  800a20:	6a 25                	push   $0x25
  800a22:	8b 45 08             	mov    0x8(%ebp),%eax
  800a25:	ff d0                	call   *%eax
  800a27:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a2a:	ff 4d 10             	decl   0x10(%ebp)
  800a2d:	eb 03                	jmp    800a32 <vprintfmt+0x3c3>
  800a2f:	ff 4d 10             	decl   0x10(%ebp)
  800a32:	8b 45 10             	mov    0x10(%ebp),%eax
  800a35:	48                   	dec    %eax
  800a36:	8a 00                	mov    (%eax),%al
  800a38:	3c 25                	cmp    $0x25,%al
  800a3a:	75 f3                	jne    800a2f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a3c:	90                   	nop
		}
	}
  800a3d:	e9 35 fc ff ff       	jmp    800677 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a42:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a43:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a46:	5b                   	pop    %ebx
  800a47:	5e                   	pop    %esi
  800a48:	5d                   	pop    %ebp
  800a49:	c3                   	ret    

00800a4a <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a4a:	55                   	push   %ebp
  800a4b:	89 e5                	mov    %esp,%ebp
  800a4d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a50:	8d 45 10             	lea    0x10(%ebp),%eax
  800a53:	83 c0 04             	add    $0x4,%eax
  800a56:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a59:	8b 45 10             	mov    0x10(%ebp),%eax
  800a5c:	ff 75 f4             	pushl  -0xc(%ebp)
  800a5f:	50                   	push   %eax
  800a60:	ff 75 0c             	pushl  0xc(%ebp)
  800a63:	ff 75 08             	pushl  0x8(%ebp)
  800a66:	e8 04 fc ff ff       	call   80066f <vprintfmt>
  800a6b:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a6e:	90                   	nop
  800a6f:	c9                   	leave  
  800a70:	c3                   	ret    

00800a71 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a71:	55                   	push   %ebp
  800a72:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a74:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a77:	8b 40 08             	mov    0x8(%eax),%eax
  800a7a:	8d 50 01             	lea    0x1(%eax),%edx
  800a7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a80:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a83:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a86:	8b 10                	mov    (%eax),%edx
  800a88:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8b:	8b 40 04             	mov    0x4(%eax),%eax
  800a8e:	39 c2                	cmp    %eax,%edx
  800a90:	73 12                	jae    800aa4 <sprintputch+0x33>
		*b->buf++ = ch;
  800a92:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a95:	8b 00                	mov    (%eax),%eax
  800a97:	8d 48 01             	lea    0x1(%eax),%ecx
  800a9a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a9d:	89 0a                	mov    %ecx,(%edx)
  800a9f:	8b 55 08             	mov    0x8(%ebp),%edx
  800aa2:	88 10                	mov    %dl,(%eax)
}
  800aa4:	90                   	nop
  800aa5:	5d                   	pop    %ebp
  800aa6:	c3                   	ret    

00800aa7 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800aa7:	55                   	push   %ebp
  800aa8:	89 e5                	mov    %esp,%ebp
  800aaa:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800aad:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800ab3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab6:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ab9:	8b 45 08             	mov    0x8(%ebp),%eax
  800abc:	01 d0                	add    %edx,%eax
  800abe:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ac1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ac8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800acc:	74 06                	je     800ad4 <vsnprintf+0x2d>
  800ace:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ad2:	7f 07                	jg     800adb <vsnprintf+0x34>
		return -E_INVAL;
  800ad4:	b8 03 00 00 00       	mov    $0x3,%eax
  800ad9:	eb 20                	jmp    800afb <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800adb:	ff 75 14             	pushl  0x14(%ebp)
  800ade:	ff 75 10             	pushl  0x10(%ebp)
  800ae1:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ae4:	50                   	push   %eax
  800ae5:	68 71 0a 80 00       	push   $0x800a71
  800aea:	e8 80 fb ff ff       	call   80066f <vprintfmt>
  800aef:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800af2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800af5:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800af8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800afb:	c9                   	leave  
  800afc:	c3                   	ret    

00800afd <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800afd:	55                   	push   %ebp
  800afe:	89 e5                	mov    %esp,%ebp
  800b00:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800b03:	8d 45 10             	lea    0x10(%ebp),%eax
  800b06:	83 c0 04             	add    $0x4,%eax
  800b09:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b0c:	8b 45 10             	mov    0x10(%ebp),%eax
  800b0f:	ff 75 f4             	pushl  -0xc(%ebp)
  800b12:	50                   	push   %eax
  800b13:	ff 75 0c             	pushl  0xc(%ebp)
  800b16:	ff 75 08             	pushl  0x8(%ebp)
  800b19:	e8 89 ff ff ff       	call   800aa7 <vsnprintf>
  800b1e:	83 c4 10             	add    $0x10,%esp
  800b21:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b24:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b27:	c9                   	leave  
  800b28:	c3                   	ret    

00800b29 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800b29:	55                   	push   %ebp
  800b2a:	89 e5                	mov    %esp,%ebp
  800b2c:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800b2f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b33:	74 13                	je     800b48 <readline+0x1f>
		cprintf("%s", prompt);
  800b35:	83 ec 08             	sub    $0x8,%esp
  800b38:	ff 75 08             	pushl  0x8(%ebp)
  800b3b:	68 88 25 80 00       	push   $0x802588
  800b40:	e8 0b f9 ff ff       	call   800450 <cprintf>
  800b45:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800b48:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800b4f:	83 ec 0c             	sub    $0xc,%esp
  800b52:	6a 00                	push   $0x0
  800b54:	e8 8f 0f 00 00       	call   801ae8 <iscons>
  800b59:	83 c4 10             	add    $0x10,%esp
  800b5c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800b5f:	e8 6b 0f 00 00       	call   801acf <getchar>
  800b64:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800b67:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b6b:	79 22                	jns    800b8f <readline+0x66>
			if (c != -E_EOF)
  800b6d:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800b71:	0f 84 ad 00 00 00    	je     800c24 <readline+0xfb>
				cprintf("read error: %e\n", c);
  800b77:	83 ec 08             	sub    $0x8,%esp
  800b7a:	ff 75 ec             	pushl  -0x14(%ebp)
  800b7d:	68 8b 25 80 00       	push   $0x80258b
  800b82:	e8 c9 f8 ff ff       	call   800450 <cprintf>
  800b87:	83 c4 10             	add    $0x10,%esp
			break;
  800b8a:	e9 95 00 00 00       	jmp    800c24 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800b8f:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800b93:	7e 34                	jle    800bc9 <readline+0xa0>
  800b95:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800b9c:	7f 2b                	jg     800bc9 <readline+0xa0>
			if (echoing)
  800b9e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800ba2:	74 0e                	je     800bb2 <readline+0x89>
				cputchar(c);
  800ba4:	83 ec 0c             	sub    $0xc,%esp
  800ba7:	ff 75 ec             	pushl  -0x14(%ebp)
  800baa:	e8 01 0f 00 00       	call   801ab0 <cputchar>
  800baf:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800bb2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800bb5:	8d 50 01             	lea    0x1(%eax),%edx
  800bb8:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800bbb:	89 c2                	mov    %eax,%edx
  800bbd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc0:	01 d0                	add    %edx,%eax
  800bc2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800bc5:	88 10                	mov    %dl,(%eax)
  800bc7:	eb 56                	jmp    800c1f <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800bc9:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800bcd:	75 1f                	jne    800bee <readline+0xc5>
  800bcf:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800bd3:	7e 19                	jle    800bee <readline+0xc5>
			if (echoing)
  800bd5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800bd9:	74 0e                	je     800be9 <readline+0xc0>
				cputchar(c);
  800bdb:	83 ec 0c             	sub    $0xc,%esp
  800bde:	ff 75 ec             	pushl  -0x14(%ebp)
  800be1:	e8 ca 0e 00 00       	call   801ab0 <cputchar>
  800be6:	83 c4 10             	add    $0x10,%esp

			i--;
  800be9:	ff 4d f4             	decl   -0xc(%ebp)
  800bec:	eb 31                	jmp    800c1f <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800bee:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800bf2:	74 0a                	je     800bfe <readline+0xd5>
  800bf4:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800bf8:	0f 85 61 ff ff ff    	jne    800b5f <readline+0x36>
			if (echoing)
  800bfe:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c02:	74 0e                	je     800c12 <readline+0xe9>
				cputchar(c);
  800c04:	83 ec 0c             	sub    $0xc,%esp
  800c07:	ff 75 ec             	pushl  -0x14(%ebp)
  800c0a:	e8 a1 0e 00 00       	call   801ab0 <cputchar>
  800c0f:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800c12:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c18:	01 d0                	add    %edx,%eax
  800c1a:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800c1d:	eb 06                	jmp    800c25 <readline+0xfc>
		}
	}
  800c1f:	e9 3b ff ff ff       	jmp    800b5f <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800c24:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800c25:	90                   	nop
  800c26:	c9                   	leave  
  800c27:	c3                   	ret    

00800c28 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800c28:	55                   	push   %ebp
  800c29:	89 e5                	mov    %esp,%ebp
  800c2b:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800c2e:	e8 79 09 00 00       	call   8015ac <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800c33:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c37:	74 13                	je     800c4c <atomic_readline+0x24>
			cprintf("%s", prompt);
  800c39:	83 ec 08             	sub    $0x8,%esp
  800c3c:	ff 75 08             	pushl  0x8(%ebp)
  800c3f:	68 88 25 80 00       	push   $0x802588
  800c44:	e8 07 f8 ff ff       	call   800450 <cprintf>
  800c49:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800c4c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800c53:	83 ec 0c             	sub    $0xc,%esp
  800c56:	6a 00                	push   $0x0
  800c58:	e8 8b 0e 00 00       	call   801ae8 <iscons>
  800c5d:	83 c4 10             	add    $0x10,%esp
  800c60:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800c63:	e8 67 0e 00 00       	call   801acf <getchar>
  800c68:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800c6b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800c6f:	79 22                	jns    800c93 <atomic_readline+0x6b>
				if (c != -E_EOF)
  800c71:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800c75:	0f 84 ad 00 00 00    	je     800d28 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800c7b:	83 ec 08             	sub    $0x8,%esp
  800c7e:	ff 75 ec             	pushl  -0x14(%ebp)
  800c81:	68 8b 25 80 00       	push   $0x80258b
  800c86:	e8 c5 f7 ff ff       	call   800450 <cprintf>
  800c8b:	83 c4 10             	add    $0x10,%esp
				break;
  800c8e:	e9 95 00 00 00       	jmp    800d28 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800c93:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c97:	7e 34                	jle    800ccd <atomic_readline+0xa5>
  800c99:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800ca0:	7f 2b                	jg     800ccd <atomic_readline+0xa5>
				if (echoing)
  800ca2:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800ca6:	74 0e                	je     800cb6 <atomic_readline+0x8e>
					cputchar(c);
  800ca8:	83 ec 0c             	sub    $0xc,%esp
  800cab:	ff 75 ec             	pushl  -0x14(%ebp)
  800cae:	e8 fd 0d 00 00       	call   801ab0 <cputchar>
  800cb3:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800cb6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800cb9:	8d 50 01             	lea    0x1(%eax),%edx
  800cbc:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800cbf:	89 c2                	mov    %eax,%edx
  800cc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc4:	01 d0                	add    %edx,%eax
  800cc6:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800cc9:	88 10                	mov    %dl,(%eax)
  800ccb:	eb 56                	jmp    800d23 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800ccd:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800cd1:	75 1f                	jne    800cf2 <atomic_readline+0xca>
  800cd3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800cd7:	7e 19                	jle    800cf2 <atomic_readline+0xca>
				if (echoing)
  800cd9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800cdd:	74 0e                	je     800ced <atomic_readline+0xc5>
					cputchar(c);
  800cdf:	83 ec 0c             	sub    $0xc,%esp
  800ce2:	ff 75 ec             	pushl  -0x14(%ebp)
  800ce5:	e8 c6 0d 00 00       	call   801ab0 <cputchar>
  800cea:	83 c4 10             	add    $0x10,%esp
				i--;
  800ced:	ff 4d f4             	decl   -0xc(%ebp)
  800cf0:	eb 31                	jmp    800d23 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800cf2:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800cf6:	74 0a                	je     800d02 <atomic_readline+0xda>
  800cf8:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800cfc:	0f 85 61 ff ff ff    	jne    800c63 <atomic_readline+0x3b>
				if (echoing)
  800d02:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d06:	74 0e                	je     800d16 <atomic_readline+0xee>
					cputchar(c);
  800d08:	83 ec 0c             	sub    $0xc,%esp
  800d0b:	ff 75 ec             	pushl  -0x14(%ebp)
  800d0e:	e8 9d 0d 00 00       	call   801ab0 <cputchar>
  800d13:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800d16:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1c:	01 d0                	add    %edx,%eax
  800d1e:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800d21:	eb 06                	jmp    800d29 <atomic_readline+0x101>
			}
		}
  800d23:	e9 3b ff ff ff       	jmp    800c63 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800d28:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800d29:	e8 98 08 00 00       	call   8015c6 <sys_unlock_cons>
}
  800d2e:	90                   	nop
  800d2f:	c9                   	leave  
  800d30:	c3                   	ret    

00800d31 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d31:	55                   	push   %ebp
  800d32:	89 e5                	mov    %esp,%ebp
  800d34:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d37:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d3e:	eb 06                	jmp    800d46 <strlen+0x15>
		n++;
  800d40:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d43:	ff 45 08             	incl   0x8(%ebp)
  800d46:	8b 45 08             	mov    0x8(%ebp),%eax
  800d49:	8a 00                	mov    (%eax),%al
  800d4b:	84 c0                	test   %al,%al
  800d4d:	75 f1                	jne    800d40 <strlen+0xf>
		n++;
	return n;
  800d4f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d52:	c9                   	leave  
  800d53:	c3                   	ret    

00800d54 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d54:	55                   	push   %ebp
  800d55:	89 e5                	mov    %esp,%ebp
  800d57:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d5a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d61:	eb 09                	jmp    800d6c <strnlen+0x18>
		n++;
  800d63:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d66:	ff 45 08             	incl   0x8(%ebp)
  800d69:	ff 4d 0c             	decl   0xc(%ebp)
  800d6c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d70:	74 09                	je     800d7b <strnlen+0x27>
  800d72:	8b 45 08             	mov    0x8(%ebp),%eax
  800d75:	8a 00                	mov    (%eax),%al
  800d77:	84 c0                	test   %al,%al
  800d79:	75 e8                	jne    800d63 <strnlen+0xf>
		n++;
	return n;
  800d7b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d7e:	c9                   	leave  
  800d7f:	c3                   	ret    

00800d80 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d80:	55                   	push   %ebp
  800d81:	89 e5                	mov    %esp,%ebp
  800d83:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d86:	8b 45 08             	mov    0x8(%ebp),%eax
  800d89:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d8c:	90                   	nop
  800d8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d90:	8d 50 01             	lea    0x1(%eax),%edx
  800d93:	89 55 08             	mov    %edx,0x8(%ebp)
  800d96:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d99:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d9c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d9f:	8a 12                	mov    (%edx),%dl
  800da1:	88 10                	mov    %dl,(%eax)
  800da3:	8a 00                	mov    (%eax),%al
  800da5:	84 c0                	test   %al,%al
  800da7:	75 e4                	jne    800d8d <strcpy+0xd>
		/* do nothing */;
	return ret;
  800da9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dac:	c9                   	leave  
  800dad:	c3                   	ret    

00800dae <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800dae:	55                   	push   %ebp
  800daf:	89 e5                	mov    %esp,%ebp
  800db1:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800db4:	8b 45 08             	mov    0x8(%ebp),%eax
  800db7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800dba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dc1:	eb 1f                	jmp    800de2 <strncpy+0x34>
		*dst++ = *src;
  800dc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc6:	8d 50 01             	lea    0x1(%eax),%edx
  800dc9:	89 55 08             	mov    %edx,0x8(%ebp)
  800dcc:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dcf:	8a 12                	mov    (%edx),%dl
  800dd1:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800dd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd6:	8a 00                	mov    (%eax),%al
  800dd8:	84 c0                	test   %al,%al
  800dda:	74 03                	je     800ddf <strncpy+0x31>
			src++;
  800ddc:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800ddf:	ff 45 fc             	incl   -0x4(%ebp)
  800de2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800de5:	3b 45 10             	cmp    0x10(%ebp),%eax
  800de8:	72 d9                	jb     800dc3 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800dea:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800ded:	c9                   	leave  
  800dee:	c3                   	ret    

00800def <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800def:	55                   	push   %ebp
  800df0:	89 e5                	mov    %esp,%ebp
  800df2:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800df5:	8b 45 08             	mov    0x8(%ebp),%eax
  800df8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800dfb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dff:	74 30                	je     800e31 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e01:	eb 16                	jmp    800e19 <strlcpy+0x2a>
			*dst++ = *src++;
  800e03:	8b 45 08             	mov    0x8(%ebp),%eax
  800e06:	8d 50 01             	lea    0x1(%eax),%edx
  800e09:	89 55 08             	mov    %edx,0x8(%ebp)
  800e0c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e0f:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e12:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e15:	8a 12                	mov    (%edx),%dl
  800e17:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e19:	ff 4d 10             	decl   0x10(%ebp)
  800e1c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e20:	74 09                	je     800e2b <strlcpy+0x3c>
  800e22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e25:	8a 00                	mov    (%eax),%al
  800e27:	84 c0                	test   %al,%al
  800e29:	75 d8                	jne    800e03 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2e:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e31:	8b 55 08             	mov    0x8(%ebp),%edx
  800e34:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e37:	29 c2                	sub    %eax,%edx
  800e39:	89 d0                	mov    %edx,%eax
}
  800e3b:	c9                   	leave  
  800e3c:	c3                   	ret    

00800e3d <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e3d:	55                   	push   %ebp
  800e3e:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e40:	eb 06                	jmp    800e48 <strcmp+0xb>
		p++, q++;
  800e42:	ff 45 08             	incl   0x8(%ebp)
  800e45:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e48:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4b:	8a 00                	mov    (%eax),%al
  800e4d:	84 c0                	test   %al,%al
  800e4f:	74 0e                	je     800e5f <strcmp+0x22>
  800e51:	8b 45 08             	mov    0x8(%ebp),%eax
  800e54:	8a 10                	mov    (%eax),%dl
  800e56:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e59:	8a 00                	mov    (%eax),%al
  800e5b:	38 c2                	cmp    %al,%dl
  800e5d:	74 e3                	je     800e42 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e62:	8a 00                	mov    (%eax),%al
  800e64:	0f b6 d0             	movzbl %al,%edx
  800e67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e6a:	8a 00                	mov    (%eax),%al
  800e6c:	0f b6 c0             	movzbl %al,%eax
  800e6f:	29 c2                	sub    %eax,%edx
  800e71:	89 d0                	mov    %edx,%eax
}
  800e73:	5d                   	pop    %ebp
  800e74:	c3                   	ret    

00800e75 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e75:	55                   	push   %ebp
  800e76:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e78:	eb 09                	jmp    800e83 <strncmp+0xe>
		n--, p++, q++;
  800e7a:	ff 4d 10             	decl   0x10(%ebp)
  800e7d:	ff 45 08             	incl   0x8(%ebp)
  800e80:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e83:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e87:	74 17                	je     800ea0 <strncmp+0x2b>
  800e89:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8c:	8a 00                	mov    (%eax),%al
  800e8e:	84 c0                	test   %al,%al
  800e90:	74 0e                	je     800ea0 <strncmp+0x2b>
  800e92:	8b 45 08             	mov    0x8(%ebp),%eax
  800e95:	8a 10                	mov    (%eax),%dl
  800e97:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9a:	8a 00                	mov    (%eax),%al
  800e9c:	38 c2                	cmp    %al,%dl
  800e9e:	74 da                	je     800e7a <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ea0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ea4:	75 07                	jne    800ead <strncmp+0x38>
		return 0;
  800ea6:	b8 00 00 00 00       	mov    $0x0,%eax
  800eab:	eb 14                	jmp    800ec1 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ead:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb0:	8a 00                	mov    (%eax),%al
  800eb2:	0f b6 d0             	movzbl %al,%edx
  800eb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb8:	8a 00                	mov    (%eax),%al
  800eba:	0f b6 c0             	movzbl %al,%eax
  800ebd:	29 c2                	sub    %eax,%edx
  800ebf:	89 d0                	mov    %edx,%eax
}
  800ec1:	5d                   	pop    %ebp
  800ec2:	c3                   	ret    

00800ec3 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ec3:	55                   	push   %ebp
  800ec4:	89 e5                	mov    %esp,%ebp
  800ec6:	83 ec 04             	sub    $0x4,%esp
  800ec9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ecc:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ecf:	eb 12                	jmp    800ee3 <strchr+0x20>
		if (*s == c)
  800ed1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed4:	8a 00                	mov    (%eax),%al
  800ed6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ed9:	75 05                	jne    800ee0 <strchr+0x1d>
			return (char *) s;
  800edb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ede:	eb 11                	jmp    800ef1 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ee0:	ff 45 08             	incl   0x8(%ebp)
  800ee3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee6:	8a 00                	mov    (%eax),%al
  800ee8:	84 c0                	test   %al,%al
  800eea:	75 e5                	jne    800ed1 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800eec:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ef1:	c9                   	leave  
  800ef2:	c3                   	ret    

00800ef3 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ef3:	55                   	push   %ebp
  800ef4:	89 e5                	mov    %esp,%ebp
  800ef6:	83 ec 04             	sub    $0x4,%esp
  800ef9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efc:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800eff:	eb 0d                	jmp    800f0e <strfind+0x1b>
		if (*s == c)
  800f01:	8b 45 08             	mov    0x8(%ebp),%eax
  800f04:	8a 00                	mov    (%eax),%al
  800f06:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f09:	74 0e                	je     800f19 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f0b:	ff 45 08             	incl   0x8(%ebp)
  800f0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f11:	8a 00                	mov    (%eax),%al
  800f13:	84 c0                	test   %al,%al
  800f15:	75 ea                	jne    800f01 <strfind+0xe>
  800f17:	eb 01                	jmp    800f1a <strfind+0x27>
		if (*s == c)
			break;
  800f19:	90                   	nop
	return (char *) s;
  800f1a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f1d:	c9                   	leave  
  800f1e:	c3                   	ret    

00800f1f <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f1f:	55                   	push   %ebp
  800f20:	89 e5                	mov    %esp,%ebp
  800f22:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f25:	8b 45 08             	mov    0x8(%ebp),%eax
  800f28:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f2b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f2f:	76 63                	jbe    800f94 <memset+0x75>
		uint64 data_block = c;
  800f31:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f34:	99                   	cltd   
  800f35:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f38:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f3e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f41:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f45:	c1 e0 08             	shl    $0x8,%eax
  800f48:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f4b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f51:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f54:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f58:	c1 e0 10             	shl    $0x10,%eax
  800f5b:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f5e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f64:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f67:	89 c2                	mov    %eax,%edx
  800f69:	b8 00 00 00 00       	mov    $0x0,%eax
  800f6e:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f71:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f74:	eb 18                	jmp    800f8e <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f76:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f79:	8d 41 08             	lea    0x8(%ecx),%eax
  800f7c:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f82:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f85:	89 01                	mov    %eax,(%ecx)
  800f87:	89 51 04             	mov    %edx,0x4(%ecx)
  800f8a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f8e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f92:	77 e2                	ja     800f76 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f94:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f98:	74 23                	je     800fbd <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f9a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f9d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fa0:	eb 0e                	jmp    800fb0 <memset+0x91>
			*p8++ = (uint8)c;
  800fa2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fa5:	8d 50 01             	lea    0x1(%eax),%edx
  800fa8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fab:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fae:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fb0:	8b 45 10             	mov    0x10(%ebp),%eax
  800fb3:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fb6:	89 55 10             	mov    %edx,0x10(%ebp)
  800fb9:	85 c0                	test   %eax,%eax
  800fbb:	75 e5                	jne    800fa2 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fbd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fc0:	c9                   	leave  
  800fc1:	c3                   	ret    

00800fc2 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fc2:	55                   	push   %ebp
  800fc3:	89 e5                	mov    %esp,%ebp
  800fc5:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fc8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fcb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fce:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fd4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fd8:	76 24                	jbe    800ffe <memcpy+0x3c>
		while(n >= 8){
  800fda:	eb 1c                	jmp    800ff8 <memcpy+0x36>
			*d64 = *s64;
  800fdc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fdf:	8b 50 04             	mov    0x4(%eax),%edx
  800fe2:	8b 00                	mov    (%eax),%eax
  800fe4:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fe7:	89 01                	mov    %eax,(%ecx)
  800fe9:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fec:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800ff0:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800ff4:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800ff8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ffc:	77 de                	ja     800fdc <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800ffe:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801002:	74 31                	je     801035 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801004:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801007:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80100a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80100d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801010:	eb 16                	jmp    801028 <memcpy+0x66>
			*d8++ = *s8++;
  801012:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801015:	8d 50 01             	lea    0x1(%eax),%edx
  801018:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80101b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80101e:	8d 4a 01             	lea    0x1(%edx),%ecx
  801021:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801024:	8a 12                	mov    (%edx),%dl
  801026:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801028:	8b 45 10             	mov    0x10(%ebp),%eax
  80102b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80102e:	89 55 10             	mov    %edx,0x10(%ebp)
  801031:	85 c0                	test   %eax,%eax
  801033:	75 dd                	jne    801012 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801035:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801038:	c9                   	leave  
  801039:	c3                   	ret    

0080103a <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80103a:	55                   	push   %ebp
  80103b:	89 e5                	mov    %esp,%ebp
  80103d:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801040:	8b 45 0c             	mov    0xc(%ebp),%eax
  801043:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801046:	8b 45 08             	mov    0x8(%ebp),%eax
  801049:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80104c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80104f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801052:	73 50                	jae    8010a4 <memmove+0x6a>
  801054:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801057:	8b 45 10             	mov    0x10(%ebp),%eax
  80105a:	01 d0                	add    %edx,%eax
  80105c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80105f:	76 43                	jbe    8010a4 <memmove+0x6a>
		s += n;
  801061:	8b 45 10             	mov    0x10(%ebp),%eax
  801064:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801067:	8b 45 10             	mov    0x10(%ebp),%eax
  80106a:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80106d:	eb 10                	jmp    80107f <memmove+0x45>
			*--d = *--s;
  80106f:	ff 4d f8             	decl   -0x8(%ebp)
  801072:	ff 4d fc             	decl   -0x4(%ebp)
  801075:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801078:	8a 10                	mov    (%eax),%dl
  80107a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80107d:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80107f:	8b 45 10             	mov    0x10(%ebp),%eax
  801082:	8d 50 ff             	lea    -0x1(%eax),%edx
  801085:	89 55 10             	mov    %edx,0x10(%ebp)
  801088:	85 c0                	test   %eax,%eax
  80108a:	75 e3                	jne    80106f <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80108c:	eb 23                	jmp    8010b1 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80108e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801091:	8d 50 01             	lea    0x1(%eax),%edx
  801094:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801097:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80109a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80109d:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010a0:	8a 12                	mov    (%edx),%dl
  8010a2:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010aa:	89 55 10             	mov    %edx,0x10(%ebp)
  8010ad:	85 c0                	test   %eax,%eax
  8010af:	75 dd                	jne    80108e <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010b1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010b4:	c9                   	leave  
  8010b5:	c3                   	ret    

008010b6 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010b6:	55                   	push   %ebp
  8010b7:	89 e5                	mov    %esp,%ebp
  8010b9:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c5:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010c8:	eb 2a                	jmp    8010f4 <memcmp+0x3e>
		if (*s1 != *s2)
  8010ca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010cd:	8a 10                	mov    (%eax),%dl
  8010cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d2:	8a 00                	mov    (%eax),%al
  8010d4:	38 c2                	cmp    %al,%dl
  8010d6:	74 16                	je     8010ee <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010d8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010db:	8a 00                	mov    (%eax),%al
  8010dd:	0f b6 d0             	movzbl %al,%edx
  8010e0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010e3:	8a 00                	mov    (%eax),%al
  8010e5:	0f b6 c0             	movzbl %al,%eax
  8010e8:	29 c2                	sub    %eax,%edx
  8010ea:	89 d0                	mov    %edx,%eax
  8010ec:	eb 18                	jmp    801106 <memcmp+0x50>
		s1++, s2++;
  8010ee:	ff 45 fc             	incl   -0x4(%ebp)
  8010f1:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8010fd:	85 c0                	test   %eax,%eax
  8010ff:	75 c9                	jne    8010ca <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801101:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801106:	c9                   	leave  
  801107:	c3                   	ret    

00801108 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801108:	55                   	push   %ebp
  801109:	89 e5                	mov    %esp,%ebp
  80110b:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80110e:	8b 55 08             	mov    0x8(%ebp),%edx
  801111:	8b 45 10             	mov    0x10(%ebp),%eax
  801114:	01 d0                	add    %edx,%eax
  801116:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801119:	eb 15                	jmp    801130 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80111b:	8b 45 08             	mov    0x8(%ebp),%eax
  80111e:	8a 00                	mov    (%eax),%al
  801120:	0f b6 d0             	movzbl %al,%edx
  801123:	8b 45 0c             	mov    0xc(%ebp),%eax
  801126:	0f b6 c0             	movzbl %al,%eax
  801129:	39 c2                	cmp    %eax,%edx
  80112b:	74 0d                	je     80113a <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80112d:	ff 45 08             	incl   0x8(%ebp)
  801130:	8b 45 08             	mov    0x8(%ebp),%eax
  801133:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801136:	72 e3                	jb     80111b <memfind+0x13>
  801138:	eb 01                	jmp    80113b <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80113a:	90                   	nop
	return (void *) s;
  80113b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80113e:	c9                   	leave  
  80113f:	c3                   	ret    

00801140 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801140:	55                   	push   %ebp
  801141:	89 e5                	mov    %esp,%ebp
  801143:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801146:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80114d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801154:	eb 03                	jmp    801159 <strtol+0x19>
		s++;
  801156:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801159:	8b 45 08             	mov    0x8(%ebp),%eax
  80115c:	8a 00                	mov    (%eax),%al
  80115e:	3c 20                	cmp    $0x20,%al
  801160:	74 f4                	je     801156 <strtol+0x16>
  801162:	8b 45 08             	mov    0x8(%ebp),%eax
  801165:	8a 00                	mov    (%eax),%al
  801167:	3c 09                	cmp    $0x9,%al
  801169:	74 eb                	je     801156 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80116b:	8b 45 08             	mov    0x8(%ebp),%eax
  80116e:	8a 00                	mov    (%eax),%al
  801170:	3c 2b                	cmp    $0x2b,%al
  801172:	75 05                	jne    801179 <strtol+0x39>
		s++;
  801174:	ff 45 08             	incl   0x8(%ebp)
  801177:	eb 13                	jmp    80118c <strtol+0x4c>
	else if (*s == '-')
  801179:	8b 45 08             	mov    0x8(%ebp),%eax
  80117c:	8a 00                	mov    (%eax),%al
  80117e:	3c 2d                	cmp    $0x2d,%al
  801180:	75 0a                	jne    80118c <strtol+0x4c>
		s++, neg = 1;
  801182:	ff 45 08             	incl   0x8(%ebp)
  801185:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80118c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801190:	74 06                	je     801198 <strtol+0x58>
  801192:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801196:	75 20                	jne    8011b8 <strtol+0x78>
  801198:	8b 45 08             	mov    0x8(%ebp),%eax
  80119b:	8a 00                	mov    (%eax),%al
  80119d:	3c 30                	cmp    $0x30,%al
  80119f:	75 17                	jne    8011b8 <strtol+0x78>
  8011a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a4:	40                   	inc    %eax
  8011a5:	8a 00                	mov    (%eax),%al
  8011a7:	3c 78                	cmp    $0x78,%al
  8011a9:	75 0d                	jne    8011b8 <strtol+0x78>
		s += 2, base = 16;
  8011ab:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011af:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011b6:	eb 28                	jmp    8011e0 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011b8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011bc:	75 15                	jne    8011d3 <strtol+0x93>
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	8a 00                	mov    (%eax),%al
  8011c3:	3c 30                	cmp    $0x30,%al
  8011c5:	75 0c                	jne    8011d3 <strtol+0x93>
		s++, base = 8;
  8011c7:	ff 45 08             	incl   0x8(%ebp)
  8011ca:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011d1:	eb 0d                	jmp    8011e0 <strtol+0xa0>
	else if (base == 0)
  8011d3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d7:	75 07                	jne    8011e0 <strtol+0xa0>
		base = 10;
  8011d9:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e3:	8a 00                	mov    (%eax),%al
  8011e5:	3c 2f                	cmp    $0x2f,%al
  8011e7:	7e 19                	jle    801202 <strtol+0xc2>
  8011e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ec:	8a 00                	mov    (%eax),%al
  8011ee:	3c 39                	cmp    $0x39,%al
  8011f0:	7f 10                	jg     801202 <strtol+0xc2>
			dig = *s - '0';
  8011f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f5:	8a 00                	mov    (%eax),%al
  8011f7:	0f be c0             	movsbl %al,%eax
  8011fa:	83 e8 30             	sub    $0x30,%eax
  8011fd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801200:	eb 42                	jmp    801244 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801202:	8b 45 08             	mov    0x8(%ebp),%eax
  801205:	8a 00                	mov    (%eax),%al
  801207:	3c 60                	cmp    $0x60,%al
  801209:	7e 19                	jle    801224 <strtol+0xe4>
  80120b:	8b 45 08             	mov    0x8(%ebp),%eax
  80120e:	8a 00                	mov    (%eax),%al
  801210:	3c 7a                	cmp    $0x7a,%al
  801212:	7f 10                	jg     801224 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801214:	8b 45 08             	mov    0x8(%ebp),%eax
  801217:	8a 00                	mov    (%eax),%al
  801219:	0f be c0             	movsbl %al,%eax
  80121c:	83 e8 57             	sub    $0x57,%eax
  80121f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801222:	eb 20                	jmp    801244 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801224:	8b 45 08             	mov    0x8(%ebp),%eax
  801227:	8a 00                	mov    (%eax),%al
  801229:	3c 40                	cmp    $0x40,%al
  80122b:	7e 39                	jle    801266 <strtol+0x126>
  80122d:	8b 45 08             	mov    0x8(%ebp),%eax
  801230:	8a 00                	mov    (%eax),%al
  801232:	3c 5a                	cmp    $0x5a,%al
  801234:	7f 30                	jg     801266 <strtol+0x126>
			dig = *s - 'A' + 10;
  801236:	8b 45 08             	mov    0x8(%ebp),%eax
  801239:	8a 00                	mov    (%eax),%al
  80123b:	0f be c0             	movsbl %al,%eax
  80123e:	83 e8 37             	sub    $0x37,%eax
  801241:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801244:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801247:	3b 45 10             	cmp    0x10(%ebp),%eax
  80124a:	7d 19                	jge    801265 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80124c:	ff 45 08             	incl   0x8(%ebp)
  80124f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801252:	0f af 45 10          	imul   0x10(%ebp),%eax
  801256:	89 c2                	mov    %eax,%edx
  801258:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80125b:	01 d0                	add    %edx,%eax
  80125d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801260:	e9 7b ff ff ff       	jmp    8011e0 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801265:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801266:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80126a:	74 08                	je     801274 <strtol+0x134>
		*endptr = (char *) s;
  80126c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80126f:	8b 55 08             	mov    0x8(%ebp),%edx
  801272:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801274:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801278:	74 07                	je     801281 <strtol+0x141>
  80127a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80127d:	f7 d8                	neg    %eax
  80127f:	eb 03                	jmp    801284 <strtol+0x144>
  801281:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801284:	c9                   	leave  
  801285:	c3                   	ret    

00801286 <ltostr>:

void
ltostr(long value, char *str)
{
  801286:	55                   	push   %ebp
  801287:	89 e5                	mov    %esp,%ebp
  801289:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80128c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801293:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80129a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80129e:	79 13                	jns    8012b3 <ltostr+0x2d>
	{
		neg = 1;
  8012a0:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012aa:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012ad:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012b0:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b6:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012bb:	99                   	cltd   
  8012bc:	f7 f9                	idiv   %ecx
  8012be:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012c1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012c4:	8d 50 01             	lea    0x1(%eax),%edx
  8012c7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012ca:	89 c2                	mov    %eax,%edx
  8012cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cf:	01 d0                	add    %edx,%eax
  8012d1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012d4:	83 c2 30             	add    $0x30,%edx
  8012d7:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012d9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012dc:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012e1:	f7 e9                	imul   %ecx
  8012e3:	c1 fa 02             	sar    $0x2,%edx
  8012e6:	89 c8                	mov    %ecx,%eax
  8012e8:	c1 f8 1f             	sar    $0x1f,%eax
  8012eb:	29 c2                	sub    %eax,%edx
  8012ed:	89 d0                	mov    %edx,%eax
  8012ef:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012f2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012f6:	75 bb                	jne    8012b3 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012f8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012ff:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801302:	48                   	dec    %eax
  801303:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801306:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80130a:	74 3d                	je     801349 <ltostr+0xc3>
		start = 1 ;
  80130c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801313:	eb 34                	jmp    801349 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801315:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801318:	8b 45 0c             	mov    0xc(%ebp),%eax
  80131b:	01 d0                	add    %edx,%eax
  80131d:	8a 00                	mov    (%eax),%al
  80131f:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801322:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801325:	8b 45 0c             	mov    0xc(%ebp),%eax
  801328:	01 c2                	add    %eax,%edx
  80132a:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80132d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801330:	01 c8                	add    %ecx,%eax
  801332:	8a 00                	mov    (%eax),%al
  801334:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801336:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801339:	8b 45 0c             	mov    0xc(%ebp),%eax
  80133c:	01 c2                	add    %eax,%edx
  80133e:	8a 45 eb             	mov    -0x15(%ebp),%al
  801341:	88 02                	mov    %al,(%edx)
		start++ ;
  801343:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801346:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801349:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80134c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80134f:	7c c4                	jl     801315 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801351:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801354:	8b 45 0c             	mov    0xc(%ebp),%eax
  801357:	01 d0                	add    %edx,%eax
  801359:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80135c:	90                   	nop
  80135d:	c9                   	leave  
  80135e:	c3                   	ret    

0080135f <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80135f:	55                   	push   %ebp
  801360:	89 e5                	mov    %esp,%ebp
  801362:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801365:	ff 75 08             	pushl  0x8(%ebp)
  801368:	e8 c4 f9 ff ff       	call   800d31 <strlen>
  80136d:	83 c4 04             	add    $0x4,%esp
  801370:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801373:	ff 75 0c             	pushl  0xc(%ebp)
  801376:	e8 b6 f9 ff ff       	call   800d31 <strlen>
  80137b:	83 c4 04             	add    $0x4,%esp
  80137e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801381:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801388:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80138f:	eb 17                	jmp    8013a8 <strcconcat+0x49>
		final[s] = str1[s] ;
  801391:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801394:	8b 45 10             	mov    0x10(%ebp),%eax
  801397:	01 c2                	add    %eax,%edx
  801399:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80139c:	8b 45 08             	mov    0x8(%ebp),%eax
  80139f:	01 c8                	add    %ecx,%eax
  8013a1:	8a 00                	mov    (%eax),%al
  8013a3:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013a5:	ff 45 fc             	incl   -0x4(%ebp)
  8013a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013ab:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013ae:	7c e1                	jl     801391 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013b0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013b7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013be:	eb 1f                	jmp    8013df <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013c3:	8d 50 01             	lea    0x1(%eax),%edx
  8013c6:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013c9:	89 c2                	mov    %eax,%edx
  8013cb:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ce:	01 c2                	add    %eax,%edx
  8013d0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d6:	01 c8                	add    %ecx,%eax
  8013d8:	8a 00                	mov    (%eax),%al
  8013da:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013dc:	ff 45 f8             	incl   -0x8(%ebp)
  8013df:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013e2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013e5:	7c d9                	jl     8013c0 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013e7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ed:	01 d0                	add    %edx,%eax
  8013ef:	c6 00 00             	movb   $0x0,(%eax)
}
  8013f2:	90                   	nop
  8013f3:	c9                   	leave  
  8013f4:	c3                   	ret    

008013f5 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013f5:	55                   	push   %ebp
  8013f6:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013f8:	8b 45 14             	mov    0x14(%ebp),%eax
  8013fb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801401:	8b 45 14             	mov    0x14(%ebp),%eax
  801404:	8b 00                	mov    (%eax),%eax
  801406:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80140d:	8b 45 10             	mov    0x10(%ebp),%eax
  801410:	01 d0                	add    %edx,%eax
  801412:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801418:	eb 0c                	jmp    801426 <strsplit+0x31>
			*string++ = 0;
  80141a:	8b 45 08             	mov    0x8(%ebp),%eax
  80141d:	8d 50 01             	lea    0x1(%eax),%edx
  801420:	89 55 08             	mov    %edx,0x8(%ebp)
  801423:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801426:	8b 45 08             	mov    0x8(%ebp),%eax
  801429:	8a 00                	mov    (%eax),%al
  80142b:	84 c0                	test   %al,%al
  80142d:	74 18                	je     801447 <strsplit+0x52>
  80142f:	8b 45 08             	mov    0x8(%ebp),%eax
  801432:	8a 00                	mov    (%eax),%al
  801434:	0f be c0             	movsbl %al,%eax
  801437:	50                   	push   %eax
  801438:	ff 75 0c             	pushl  0xc(%ebp)
  80143b:	e8 83 fa ff ff       	call   800ec3 <strchr>
  801440:	83 c4 08             	add    $0x8,%esp
  801443:	85 c0                	test   %eax,%eax
  801445:	75 d3                	jne    80141a <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801447:	8b 45 08             	mov    0x8(%ebp),%eax
  80144a:	8a 00                	mov    (%eax),%al
  80144c:	84 c0                	test   %al,%al
  80144e:	74 5a                	je     8014aa <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801450:	8b 45 14             	mov    0x14(%ebp),%eax
  801453:	8b 00                	mov    (%eax),%eax
  801455:	83 f8 0f             	cmp    $0xf,%eax
  801458:	75 07                	jne    801461 <strsplit+0x6c>
		{
			return 0;
  80145a:	b8 00 00 00 00       	mov    $0x0,%eax
  80145f:	eb 66                	jmp    8014c7 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801461:	8b 45 14             	mov    0x14(%ebp),%eax
  801464:	8b 00                	mov    (%eax),%eax
  801466:	8d 48 01             	lea    0x1(%eax),%ecx
  801469:	8b 55 14             	mov    0x14(%ebp),%edx
  80146c:	89 0a                	mov    %ecx,(%edx)
  80146e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801475:	8b 45 10             	mov    0x10(%ebp),%eax
  801478:	01 c2                	add    %eax,%edx
  80147a:	8b 45 08             	mov    0x8(%ebp),%eax
  80147d:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80147f:	eb 03                	jmp    801484 <strsplit+0x8f>
			string++;
  801481:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801484:	8b 45 08             	mov    0x8(%ebp),%eax
  801487:	8a 00                	mov    (%eax),%al
  801489:	84 c0                	test   %al,%al
  80148b:	74 8b                	je     801418 <strsplit+0x23>
  80148d:	8b 45 08             	mov    0x8(%ebp),%eax
  801490:	8a 00                	mov    (%eax),%al
  801492:	0f be c0             	movsbl %al,%eax
  801495:	50                   	push   %eax
  801496:	ff 75 0c             	pushl  0xc(%ebp)
  801499:	e8 25 fa ff ff       	call   800ec3 <strchr>
  80149e:	83 c4 08             	add    $0x8,%esp
  8014a1:	85 c0                	test   %eax,%eax
  8014a3:	74 dc                	je     801481 <strsplit+0x8c>
			string++;
	}
  8014a5:	e9 6e ff ff ff       	jmp    801418 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014aa:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014ab:	8b 45 14             	mov    0x14(%ebp),%eax
  8014ae:	8b 00                	mov    (%eax),%eax
  8014b0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ba:	01 d0                	add    %edx,%eax
  8014bc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014c2:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014c7:	c9                   	leave  
  8014c8:	c3                   	ret    

008014c9 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014c9:	55                   	push   %ebp
  8014ca:	89 e5                	mov    %esp,%ebp
  8014cc:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014d5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014dc:	eb 4a                	jmp    801528 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014de:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e4:	01 c2                	add    %eax,%edx
  8014e6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ec:	01 c8                	add    %ecx,%eax
  8014ee:	8a 00                	mov    (%eax),%al
  8014f0:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014f2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f8:	01 d0                	add    %edx,%eax
  8014fa:	8a 00                	mov    (%eax),%al
  8014fc:	3c 40                	cmp    $0x40,%al
  8014fe:	7e 25                	jle    801525 <str2lower+0x5c>
  801500:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801503:	8b 45 0c             	mov    0xc(%ebp),%eax
  801506:	01 d0                	add    %edx,%eax
  801508:	8a 00                	mov    (%eax),%al
  80150a:	3c 5a                	cmp    $0x5a,%al
  80150c:	7f 17                	jg     801525 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80150e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801511:	8b 45 08             	mov    0x8(%ebp),%eax
  801514:	01 d0                	add    %edx,%eax
  801516:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801519:	8b 55 08             	mov    0x8(%ebp),%edx
  80151c:	01 ca                	add    %ecx,%edx
  80151e:	8a 12                	mov    (%edx),%dl
  801520:	83 c2 20             	add    $0x20,%edx
  801523:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801525:	ff 45 fc             	incl   -0x4(%ebp)
  801528:	ff 75 0c             	pushl  0xc(%ebp)
  80152b:	e8 01 f8 ff ff       	call   800d31 <strlen>
  801530:	83 c4 04             	add    $0x4,%esp
  801533:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801536:	7f a6                	jg     8014de <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801538:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80153b:	c9                   	leave  
  80153c:	c3                   	ret    

0080153d <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80153d:	55                   	push   %ebp
  80153e:	89 e5                	mov    %esp,%ebp
  801540:	57                   	push   %edi
  801541:	56                   	push   %esi
  801542:	53                   	push   %ebx
  801543:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801546:	8b 45 08             	mov    0x8(%ebp),%eax
  801549:	8b 55 0c             	mov    0xc(%ebp),%edx
  80154c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80154f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801552:	8b 7d 18             	mov    0x18(%ebp),%edi
  801555:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801558:	cd 30                	int    $0x30
  80155a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80155d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801560:	83 c4 10             	add    $0x10,%esp
  801563:	5b                   	pop    %ebx
  801564:	5e                   	pop    %esi
  801565:	5f                   	pop    %edi
  801566:	5d                   	pop    %ebp
  801567:	c3                   	ret    

00801568 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801568:	55                   	push   %ebp
  801569:	89 e5                	mov    %esp,%ebp
  80156b:	83 ec 04             	sub    $0x4,%esp
  80156e:	8b 45 10             	mov    0x10(%ebp),%eax
  801571:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801574:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801577:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80157b:	8b 45 08             	mov    0x8(%ebp),%eax
  80157e:	6a 00                	push   $0x0
  801580:	51                   	push   %ecx
  801581:	52                   	push   %edx
  801582:	ff 75 0c             	pushl  0xc(%ebp)
  801585:	50                   	push   %eax
  801586:	6a 00                	push   $0x0
  801588:	e8 b0 ff ff ff       	call   80153d <syscall>
  80158d:	83 c4 18             	add    $0x18,%esp
}
  801590:	90                   	nop
  801591:	c9                   	leave  
  801592:	c3                   	ret    

00801593 <sys_cgetc>:

int
sys_cgetc(void)
{
  801593:	55                   	push   %ebp
  801594:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801596:	6a 00                	push   $0x0
  801598:	6a 00                	push   $0x0
  80159a:	6a 00                	push   $0x0
  80159c:	6a 00                	push   $0x0
  80159e:	6a 00                	push   $0x0
  8015a0:	6a 02                	push   $0x2
  8015a2:	e8 96 ff ff ff       	call   80153d <syscall>
  8015a7:	83 c4 18             	add    $0x18,%esp
}
  8015aa:	c9                   	leave  
  8015ab:	c3                   	ret    

008015ac <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015ac:	55                   	push   %ebp
  8015ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015af:	6a 00                	push   $0x0
  8015b1:	6a 00                	push   $0x0
  8015b3:	6a 00                	push   $0x0
  8015b5:	6a 00                	push   $0x0
  8015b7:	6a 00                	push   $0x0
  8015b9:	6a 03                	push   $0x3
  8015bb:	e8 7d ff ff ff       	call   80153d <syscall>
  8015c0:	83 c4 18             	add    $0x18,%esp
}
  8015c3:	90                   	nop
  8015c4:	c9                   	leave  
  8015c5:	c3                   	ret    

008015c6 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015c6:	55                   	push   %ebp
  8015c7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015c9:	6a 00                	push   $0x0
  8015cb:	6a 00                	push   $0x0
  8015cd:	6a 00                	push   $0x0
  8015cf:	6a 00                	push   $0x0
  8015d1:	6a 00                	push   $0x0
  8015d3:	6a 04                	push   $0x4
  8015d5:	e8 63 ff ff ff       	call   80153d <syscall>
  8015da:	83 c4 18             	add    $0x18,%esp
}
  8015dd:	90                   	nop
  8015de:	c9                   	leave  
  8015df:	c3                   	ret    

008015e0 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015e0:	55                   	push   %ebp
  8015e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e9:	6a 00                	push   $0x0
  8015eb:	6a 00                	push   $0x0
  8015ed:	6a 00                	push   $0x0
  8015ef:	52                   	push   %edx
  8015f0:	50                   	push   %eax
  8015f1:	6a 08                	push   $0x8
  8015f3:	e8 45 ff ff ff       	call   80153d <syscall>
  8015f8:	83 c4 18             	add    $0x18,%esp
}
  8015fb:	c9                   	leave  
  8015fc:	c3                   	ret    

008015fd <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015fd:	55                   	push   %ebp
  8015fe:	89 e5                	mov    %esp,%ebp
  801600:	56                   	push   %esi
  801601:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801602:	8b 75 18             	mov    0x18(%ebp),%esi
  801605:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801608:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80160b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80160e:	8b 45 08             	mov    0x8(%ebp),%eax
  801611:	56                   	push   %esi
  801612:	53                   	push   %ebx
  801613:	51                   	push   %ecx
  801614:	52                   	push   %edx
  801615:	50                   	push   %eax
  801616:	6a 09                	push   $0x9
  801618:	e8 20 ff ff ff       	call   80153d <syscall>
  80161d:	83 c4 18             	add    $0x18,%esp
}
  801620:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801623:	5b                   	pop    %ebx
  801624:	5e                   	pop    %esi
  801625:	5d                   	pop    %ebp
  801626:	c3                   	ret    

00801627 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801627:	55                   	push   %ebp
  801628:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80162a:	6a 00                	push   $0x0
  80162c:	6a 00                	push   $0x0
  80162e:	6a 00                	push   $0x0
  801630:	6a 00                	push   $0x0
  801632:	ff 75 08             	pushl  0x8(%ebp)
  801635:	6a 0a                	push   $0xa
  801637:	e8 01 ff ff ff       	call   80153d <syscall>
  80163c:	83 c4 18             	add    $0x18,%esp
}
  80163f:	c9                   	leave  
  801640:	c3                   	ret    

00801641 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801641:	55                   	push   %ebp
  801642:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801644:	6a 00                	push   $0x0
  801646:	6a 00                	push   $0x0
  801648:	6a 00                	push   $0x0
  80164a:	ff 75 0c             	pushl  0xc(%ebp)
  80164d:	ff 75 08             	pushl  0x8(%ebp)
  801650:	6a 0b                	push   $0xb
  801652:	e8 e6 fe ff ff       	call   80153d <syscall>
  801657:	83 c4 18             	add    $0x18,%esp
}
  80165a:	c9                   	leave  
  80165b:	c3                   	ret    

0080165c <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80165c:	55                   	push   %ebp
  80165d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80165f:	6a 00                	push   $0x0
  801661:	6a 00                	push   $0x0
  801663:	6a 00                	push   $0x0
  801665:	6a 00                	push   $0x0
  801667:	6a 00                	push   $0x0
  801669:	6a 0c                	push   $0xc
  80166b:	e8 cd fe ff ff       	call   80153d <syscall>
  801670:	83 c4 18             	add    $0x18,%esp
}
  801673:	c9                   	leave  
  801674:	c3                   	ret    

00801675 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801675:	55                   	push   %ebp
  801676:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801678:	6a 00                	push   $0x0
  80167a:	6a 00                	push   $0x0
  80167c:	6a 00                	push   $0x0
  80167e:	6a 00                	push   $0x0
  801680:	6a 00                	push   $0x0
  801682:	6a 0d                	push   $0xd
  801684:	e8 b4 fe ff ff       	call   80153d <syscall>
  801689:	83 c4 18             	add    $0x18,%esp
}
  80168c:	c9                   	leave  
  80168d:	c3                   	ret    

0080168e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80168e:	55                   	push   %ebp
  80168f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801691:	6a 00                	push   $0x0
  801693:	6a 00                	push   $0x0
  801695:	6a 00                	push   $0x0
  801697:	6a 00                	push   $0x0
  801699:	6a 00                	push   $0x0
  80169b:	6a 0e                	push   $0xe
  80169d:	e8 9b fe ff ff       	call   80153d <syscall>
  8016a2:	83 c4 18             	add    $0x18,%esp
}
  8016a5:	c9                   	leave  
  8016a6:	c3                   	ret    

008016a7 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016a7:	55                   	push   %ebp
  8016a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016aa:	6a 00                	push   $0x0
  8016ac:	6a 00                	push   $0x0
  8016ae:	6a 00                	push   $0x0
  8016b0:	6a 00                	push   $0x0
  8016b2:	6a 00                	push   $0x0
  8016b4:	6a 0f                	push   $0xf
  8016b6:	e8 82 fe ff ff       	call   80153d <syscall>
  8016bb:	83 c4 18             	add    $0x18,%esp
}
  8016be:	c9                   	leave  
  8016bf:	c3                   	ret    

008016c0 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016c0:	55                   	push   %ebp
  8016c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016c3:	6a 00                	push   $0x0
  8016c5:	6a 00                	push   $0x0
  8016c7:	6a 00                	push   $0x0
  8016c9:	6a 00                	push   $0x0
  8016cb:	ff 75 08             	pushl  0x8(%ebp)
  8016ce:	6a 10                	push   $0x10
  8016d0:	e8 68 fe ff ff       	call   80153d <syscall>
  8016d5:	83 c4 18             	add    $0x18,%esp
}
  8016d8:	c9                   	leave  
  8016d9:	c3                   	ret    

008016da <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016da:	55                   	push   %ebp
  8016db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016dd:	6a 00                	push   $0x0
  8016df:	6a 00                	push   $0x0
  8016e1:	6a 00                	push   $0x0
  8016e3:	6a 00                	push   $0x0
  8016e5:	6a 00                	push   $0x0
  8016e7:	6a 11                	push   $0x11
  8016e9:	e8 4f fe ff ff       	call   80153d <syscall>
  8016ee:	83 c4 18             	add    $0x18,%esp
}
  8016f1:	90                   	nop
  8016f2:	c9                   	leave  
  8016f3:	c3                   	ret    

008016f4 <sys_cputc>:

void
sys_cputc(const char c)
{
  8016f4:	55                   	push   %ebp
  8016f5:	89 e5                	mov    %esp,%ebp
  8016f7:	83 ec 04             	sub    $0x4,%esp
  8016fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801700:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801704:	6a 00                	push   $0x0
  801706:	6a 00                	push   $0x0
  801708:	6a 00                	push   $0x0
  80170a:	6a 00                	push   $0x0
  80170c:	50                   	push   %eax
  80170d:	6a 01                	push   $0x1
  80170f:	e8 29 fe ff ff       	call   80153d <syscall>
  801714:	83 c4 18             	add    $0x18,%esp
}
  801717:	90                   	nop
  801718:	c9                   	leave  
  801719:	c3                   	ret    

0080171a <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80171a:	55                   	push   %ebp
  80171b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80171d:	6a 00                	push   $0x0
  80171f:	6a 00                	push   $0x0
  801721:	6a 00                	push   $0x0
  801723:	6a 00                	push   $0x0
  801725:	6a 00                	push   $0x0
  801727:	6a 14                	push   $0x14
  801729:	e8 0f fe ff ff       	call   80153d <syscall>
  80172e:	83 c4 18             	add    $0x18,%esp
}
  801731:	90                   	nop
  801732:	c9                   	leave  
  801733:	c3                   	ret    

00801734 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801734:	55                   	push   %ebp
  801735:	89 e5                	mov    %esp,%ebp
  801737:	83 ec 04             	sub    $0x4,%esp
  80173a:	8b 45 10             	mov    0x10(%ebp),%eax
  80173d:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801740:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801743:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801747:	8b 45 08             	mov    0x8(%ebp),%eax
  80174a:	6a 00                	push   $0x0
  80174c:	51                   	push   %ecx
  80174d:	52                   	push   %edx
  80174e:	ff 75 0c             	pushl  0xc(%ebp)
  801751:	50                   	push   %eax
  801752:	6a 15                	push   $0x15
  801754:	e8 e4 fd ff ff       	call   80153d <syscall>
  801759:	83 c4 18             	add    $0x18,%esp
}
  80175c:	c9                   	leave  
  80175d:	c3                   	ret    

0080175e <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80175e:	55                   	push   %ebp
  80175f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801761:	8b 55 10             	mov    0x10(%ebp),%edx
  801764:	8b 45 0c             	mov    0xc(%ebp),%eax
  801767:	6a 00                	push   $0x0
  801769:	6a 00                	push   $0x0
  80176b:	52                   	push   %edx
  80176c:	50                   	push   %eax
  80176d:	ff 75 08             	pushl  0x8(%ebp)
  801770:	6a 16                	push   $0x16
  801772:	e8 c6 fd ff ff       	call   80153d <syscall>
  801777:	83 c4 18             	add    $0x18,%esp
}
  80177a:	c9                   	leave  
  80177b:	c3                   	ret    

0080177c <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80177c:	55                   	push   %ebp
  80177d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80177f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801782:	8b 45 08             	mov    0x8(%ebp),%eax
  801785:	6a 00                	push   $0x0
  801787:	6a 00                	push   $0x0
  801789:	6a 00                	push   $0x0
  80178b:	52                   	push   %edx
  80178c:	50                   	push   %eax
  80178d:	6a 17                	push   $0x17
  80178f:	e8 a9 fd ff ff       	call   80153d <syscall>
  801794:	83 c4 18             	add    $0x18,%esp
}
  801797:	c9                   	leave  
  801798:	c3                   	ret    

00801799 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801799:	55                   	push   %ebp
  80179a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80179c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80179f:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a2:	6a 00                	push   $0x0
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	52                   	push   %edx
  8017a9:	50                   	push   %eax
  8017aa:	6a 18                	push   $0x18
  8017ac:	e8 8c fd ff ff       	call   80153d <syscall>
  8017b1:	83 c4 18             	add    $0x18,%esp
}
  8017b4:	c9                   	leave  
  8017b5:	c3                   	ret    

008017b6 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017b6:	55                   	push   %ebp
  8017b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bc:	6a 00                	push   $0x0
  8017be:	ff 75 14             	pushl  0x14(%ebp)
  8017c1:	ff 75 10             	pushl  0x10(%ebp)
  8017c4:	ff 75 0c             	pushl  0xc(%ebp)
  8017c7:	50                   	push   %eax
  8017c8:	6a 19                	push   $0x19
  8017ca:	e8 6e fd ff ff       	call   80153d <syscall>
  8017cf:	83 c4 18             	add    $0x18,%esp
}
  8017d2:	c9                   	leave  
  8017d3:	c3                   	ret    

008017d4 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017d4:	55                   	push   %ebp
  8017d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 00                	push   $0x0
  8017e2:	50                   	push   %eax
  8017e3:	6a 1a                	push   $0x1a
  8017e5:	e8 53 fd ff ff       	call   80153d <syscall>
  8017ea:	83 c4 18             	add    $0x18,%esp
}
  8017ed:	90                   	nop
  8017ee:	c9                   	leave  
  8017ef:	c3                   	ret    

008017f0 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017f0:	55                   	push   %ebp
  8017f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	50                   	push   %eax
  8017ff:	6a 1b                	push   $0x1b
  801801:	e8 37 fd ff ff       	call   80153d <syscall>
  801806:	83 c4 18             	add    $0x18,%esp
}
  801809:	c9                   	leave  
  80180a:	c3                   	ret    

0080180b <sys_getenvid>:

int32 sys_getenvid(void)
{
  80180b:	55                   	push   %ebp
  80180c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	6a 00                	push   $0x0
  801816:	6a 00                	push   $0x0
  801818:	6a 05                	push   $0x5
  80181a:	e8 1e fd ff ff       	call   80153d <syscall>
  80181f:	83 c4 18             	add    $0x18,%esp
}
  801822:	c9                   	leave  
  801823:	c3                   	ret    

00801824 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801824:	55                   	push   %ebp
  801825:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	6a 06                	push   $0x6
  801833:	e8 05 fd ff ff       	call   80153d <syscall>
  801838:	83 c4 18             	add    $0x18,%esp
}
  80183b:	c9                   	leave  
  80183c:	c3                   	ret    

0080183d <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80183d:	55                   	push   %ebp
  80183e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801840:	6a 00                	push   $0x0
  801842:	6a 00                	push   $0x0
  801844:	6a 00                	push   $0x0
  801846:	6a 00                	push   $0x0
  801848:	6a 00                	push   $0x0
  80184a:	6a 07                	push   $0x7
  80184c:	e8 ec fc ff ff       	call   80153d <syscall>
  801851:	83 c4 18             	add    $0x18,%esp
}
  801854:	c9                   	leave  
  801855:	c3                   	ret    

00801856 <sys_exit_env>:


void sys_exit_env(void)
{
  801856:	55                   	push   %ebp
  801857:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801859:	6a 00                	push   $0x0
  80185b:	6a 00                	push   $0x0
  80185d:	6a 00                	push   $0x0
  80185f:	6a 00                	push   $0x0
  801861:	6a 00                	push   $0x0
  801863:	6a 1c                	push   $0x1c
  801865:	e8 d3 fc ff ff       	call   80153d <syscall>
  80186a:	83 c4 18             	add    $0x18,%esp
}
  80186d:	90                   	nop
  80186e:	c9                   	leave  
  80186f:	c3                   	ret    

00801870 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801870:	55                   	push   %ebp
  801871:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801873:	6a 00                	push   $0x0
  801875:	6a 00                	push   $0x0
  801877:	ff 75 10             	pushl  0x10(%ebp)
  80187a:	ff 75 0c             	pushl  0xc(%ebp)
  80187d:	ff 75 08             	pushl  0x8(%ebp)
  801880:	6a 13                	push   $0x13
  801882:	e8 b6 fc ff ff       	call   80153d <syscall>
  801887:	83 c4 18             	add    $0x18,%esp
	return ;
  80188a:	90                   	nop
}
  80188b:	c9                   	leave  
  80188c:	c3                   	ret    

0080188d <sys_rcr2>:
uint32 sys_rcr2()
{
  80188d:	55                   	push   %ebp
  80188e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801890:	6a 00                	push   $0x0
  801892:	6a 00                	push   $0x0
  801894:	6a 00                	push   $0x0
  801896:	6a 00                	push   $0x0
  801898:	6a 00                	push   $0x0
  80189a:	6a 1e                	push   $0x1e
  80189c:	e8 9c fc ff ff       	call   80153d <syscall>
  8018a1:	83 c4 18             	add    $0x18,%esp
}
  8018a4:	c9                   	leave  
  8018a5:	c3                   	ret    

008018a6 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018a6:	55                   	push   %ebp
  8018a7:	89 e5                	mov    %esp,%ebp
  8018a9:	83 ec 04             	sub    $0x4,%esp
  8018ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8018af:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018b2:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018b6:	6a 00                	push   $0x0
  8018b8:	6a 00                	push   $0x0
  8018ba:	6a 00                	push   $0x0
  8018bc:	6a 00                	push   $0x0
  8018be:	50                   	push   %eax
  8018bf:	6a 1f                	push   $0x1f
  8018c1:	e8 77 fc ff ff       	call   80153d <syscall>
  8018c6:	83 c4 18             	add    $0x18,%esp
	return ;
  8018c9:	90                   	nop
}
  8018ca:	c9                   	leave  
  8018cb:	c3                   	ret    

008018cc <rsttst>:
void rsttst()
{
  8018cc:	55                   	push   %ebp
  8018cd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018cf:	6a 00                	push   $0x0
  8018d1:	6a 00                	push   $0x0
  8018d3:	6a 00                	push   $0x0
  8018d5:	6a 00                	push   $0x0
  8018d7:	6a 00                	push   $0x0
  8018d9:	6a 21                	push   $0x21
  8018db:	e8 5d fc ff ff       	call   80153d <syscall>
  8018e0:	83 c4 18             	add    $0x18,%esp
	return ;
  8018e3:	90                   	nop
}
  8018e4:	c9                   	leave  
  8018e5:	c3                   	ret    

008018e6 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018e6:	55                   	push   %ebp
  8018e7:	89 e5                	mov    %esp,%ebp
  8018e9:	83 ec 04             	sub    $0x4,%esp
  8018ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8018ef:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018f2:	8b 55 18             	mov    0x18(%ebp),%edx
  8018f5:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018f9:	52                   	push   %edx
  8018fa:	50                   	push   %eax
  8018fb:	ff 75 10             	pushl  0x10(%ebp)
  8018fe:	ff 75 0c             	pushl  0xc(%ebp)
  801901:	ff 75 08             	pushl  0x8(%ebp)
  801904:	6a 20                	push   $0x20
  801906:	e8 32 fc ff ff       	call   80153d <syscall>
  80190b:	83 c4 18             	add    $0x18,%esp
	return ;
  80190e:	90                   	nop
}
  80190f:	c9                   	leave  
  801910:	c3                   	ret    

00801911 <chktst>:
void chktst(uint32 n)
{
  801911:	55                   	push   %ebp
  801912:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801914:	6a 00                	push   $0x0
  801916:	6a 00                	push   $0x0
  801918:	6a 00                	push   $0x0
  80191a:	6a 00                	push   $0x0
  80191c:	ff 75 08             	pushl  0x8(%ebp)
  80191f:	6a 22                	push   $0x22
  801921:	e8 17 fc ff ff       	call   80153d <syscall>
  801926:	83 c4 18             	add    $0x18,%esp
	return ;
  801929:	90                   	nop
}
  80192a:	c9                   	leave  
  80192b:	c3                   	ret    

0080192c <inctst>:

void inctst()
{
  80192c:	55                   	push   %ebp
  80192d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80192f:	6a 00                	push   $0x0
  801931:	6a 00                	push   $0x0
  801933:	6a 00                	push   $0x0
  801935:	6a 00                	push   $0x0
  801937:	6a 00                	push   $0x0
  801939:	6a 23                	push   $0x23
  80193b:	e8 fd fb ff ff       	call   80153d <syscall>
  801940:	83 c4 18             	add    $0x18,%esp
	return ;
  801943:	90                   	nop
}
  801944:	c9                   	leave  
  801945:	c3                   	ret    

00801946 <gettst>:
uint32 gettst()
{
  801946:	55                   	push   %ebp
  801947:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801949:	6a 00                	push   $0x0
  80194b:	6a 00                	push   $0x0
  80194d:	6a 00                	push   $0x0
  80194f:	6a 00                	push   $0x0
  801951:	6a 00                	push   $0x0
  801953:	6a 24                	push   $0x24
  801955:	e8 e3 fb ff ff       	call   80153d <syscall>
  80195a:	83 c4 18             	add    $0x18,%esp
}
  80195d:	c9                   	leave  
  80195e:	c3                   	ret    

0080195f <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80195f:	55                   	push   %ebp
  801960:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801962:	6a 00                	push   $0x0
  801964:	6a 00                	push   $0x0
  801966:	6a 00                	push   $0x0
  801968:	6a 00                	push   $0x0
  80196a:	6a 00                	push   $0x0
  80196c:	6a 25                	push   $0x25
  80196e:	e8 ca fb ff ff       	call   80153d <syscall>
  801973:	83 c4 18             	add    $0x18,%esp
  801976:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  80197b:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801980:	c9                   	leave  
  801981:	c3                   	ret    

00801982 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801982:	55                   	push   %ebp
  801983:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801985:	8b 45 08             	mov    0x8(%ebp),%eax
  801988:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80198d:	6a 00                	push   $0x0
  80198f:	6a 00                	push   $0x0
  801991:	6a 00                	push   $0x0
  801993:	6a 00                	push   $0x0
  801995:	ff 75 08             	pushl  0x8(%ebp)
  801998:	6a 26                	push   $0x26
  80199a:	e8 9e fb ff ff       	call   80153d <syscall>
  80199f:	83 c4 18             	add    $0x18,%esp
	return ;
  8019a2:	90                   	nop
}
  8019a3:	c9                   	leave  
  8019a4:	c3                   	ret    

008019a5 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019a5:	55                   	push   %ebp
  8019a6:	89 e5                	mov    %esp,%ebp
  8019a8:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019a9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019ac:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019af:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b5:	6a 00                	push   $0x0
  8019b7:	53                   	push   %ebx
  8019b8:	51                   	push   %ecx
  8019b9:	52                   	push   %edx
  8019ba:	50                   	push   %eax
  8019bb:	6a 27                	push   $0x27
  8019bd:	e8 7b fb ff ff       	call   80153d <syscall>
  8019c2:	83 c4 18             	add    $0x18,%esp
}
  8019c5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019c8:	c9                   	leave  
  8019c9:	c3                   	ret    

008019ca <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019ca:	55                   	push   %ebp
  8019cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d3:	6a 00                	push   $0x0
  8019d5:	6a 00                	push   $0x0
  8019d7:	6a 00                	push   $0x0
  8019d9:	52                   	push   %edx
  8019da:	50                   	push   %eax
  8019db:	6a 28                	push   $0x28
  8019dd:	e8 5b fb ff ff       	call   80153d <syscall>
  8019e2:	83 c4 18             	add    $0x18,%esp
}
  8019e5:	c9                   	leave  
  8019e6:	c3                   	ret    

008019e7 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019e7:	55                   	push   %ebp
  8019e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019ea:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f3:	6a 00                	push   $0x0
  8019f5:	51                   	push   %ecx
  8019f6:	ff 75 10             	pushl  0x10(%ebp)
  8019f9:	52                   	push   %edx
  8019fa:	50                   	push   %eax
  8019fb:	6a 29                	push   $0x29
  8019fd:	e8 3b fb ff ff       	call   80153d <syscall>
  801a02:	83 c4 18             	add    $0x18,%esp
}
  801a05:	c9                   	leave  
  801a06:	c3                   	ret    

00801a07 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a07:	55                   	push   %ebp
  801a08:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a0a:	6a 00                	push   $0x0
  801a0c:	6a 00                	push   $0x0
  801a0e:	ff 75 10             	pushl  0x10(%ebp)
  801a11:	ff 75 0c             	pushl  0xc(%ebp)
  801a14:	ff 75 08             	pushl  0x8(%ebp)
  801a17:	6a 12                	push   $0x12
  801a19:	e8 1f fb ff ff       	call   80153d <syscall>
  801a1e:	83 c4 18             	add    $0x18,%esp
	return ;
  801a21:	90                   	nop
}
  801a22:	c9                   	leave  
  801a23:	c3                   	ret    

00801a24 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a24:	55                   	push   %ebp
  801a25:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a27:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	52                   	push   %edx
  801a34:	50                   	push   %eax
  801a35:	6a 2a                	push   $0x2a
  801a37:	e8 01 fb ff ff       	call   80153d <syscall>
  801a3c:	83 c4 18             	add    $0x18,%esp
	return;
  801a3f:	90                   	nop
}
  801a40:	c9                   	leave  
  801a41:	c3                   	ret    

00801a42 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a42:	55                   	push   %ebp
  801a43:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a45:	6a 00                	push   $0x0
  801a47:	6a 00                	push   $0x0
  801a49:	6a 00                	push   $0x0
  801a4b:	6a 00                	push   $0x0
  801a4d:	6a 00                	push   $0x0
  801a4f:	6a 2b                	push   $0x2b
  801a51:	e8 e7 fa ff ff       	call   80153d <syscall>
  801a56:	83 c4 18             	add    $0x18,%esp
}
  801a59:	c9                   	leave  
  801a5a:	c3                   	ret    

00801a5b <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a5b:	55                   	push   %ebp
  801a5c:	89 e5                	mov    %esp,%ebp
  801a5e:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a61:	83 ec 04             	sub    $0x4,%esp
  801a64:	68 9b 25 80 00       	push   $0x80259b
  801a69:	68 0a 01 00 00       	push   $0x10a
  801a6e:	68 ab 25 80 00       	push   $0x8025ab
  801a73:	e8 7a 00 00 00       	call   801af2 <_panic>

00801a78 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a78:	55                   	push   %ebp
  801a79:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a7b:	6a 00                	push   $0x0
  801a7d:	6a 00                	push   $0x0
  801a7f:	6a 00                	push   $0x0
  801a81:	ff 75 0c             	pushl  0xc(%ebp)
  801a84:	ff 75 08             	pushl  0x8(%ebp)
  801a87:	6a 33                	push   $0x33
  801a89:	e8 af fa ff ff       	call   80153d <syscall>
  801a8e:	83 c4 18             	add    $0x18,%esp
	return;
  801a91:	90                   	nop
}
  801a92:	c9                   	leave  
  801a93:	c3                   	ret    

00801a94 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a94:	55                   	push   %ebp
  801a95:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a97:	6a 00                	push   $0x0
  801a99:	6a 00                	push   $0x0
  801a9b:	6a 00                	push   $0x0
  801a9d:	ff 75 0c             	pushl  0xc(%ebp)
  801aa0:	ff 75 08             	pushl  0x8(%ebp)
  801aa3:	6a 34                	push   $0x34
  801aa5:	e8 93 fa ff ff       	call   80153d <syscall>
  801aaa:	83 c4 18             	add    $0x18,%esp
	return ;
  801aad:	90                   	nop
}
  801aae:	c9                   	leave  
  801aaf:	c3                   	ret    

00801ab0 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  801ab0:	55                   	push   %ebp
  801ab1:	89 e5                	mov    %esp,%ebp
  801ab3:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  801ab6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab9:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  801abc:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  801ac0:	83 ec 0c             	sub    $0xc,%esp
  801ac3:	50                   	push   %eax
  801ac4:	e8 2b fc ff ff       	call   8016f4 <sys_cputc>
  801ac9:	83 c4 10             	add    $0x10,%esp
}
  801acc:	90                   	nop
  801acd:	c9                   	leave  
  801ace:	c3                   	ret    

00801acf <getchar>:


int
getchar(void)
{
  801acf:	55                   	push   %ebp
  801ad0:	89 e5                	mov    %esp,%ebp
  801ad2:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  801ad5:	e8 b9 fa ff ff       	call   801593 <sys_cgetc>
  801ada:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801add:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801ae1:	74 f2                	je     801ad5 <getchar+0x6>
	return c;
  801ae3:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ae6:	c9                   	leave  
  801ae7:	c3                   	ret    

00801ae8 <iscons>:

int iscons(int fdnum)
{
  801ae8:	55                   	push   %ebp
  801ae9:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  801aeb:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801af0:	5d                   	pop    %ebp
  801af1:	c3                   	ret    

00801af2 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801af2:	55                   	push   %ebp
  801af3:	89 e5                	mov    %esp,%ebp
  801af5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801af8:	8d 45 10             	lea    0x10(%ebp),%eax
  801afb:	83 c0 04             	add    $0x4,%eax
  801afe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801b01:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801b06:	85 c0                	test   %eax,%eax
  801b08:	74 16                	je     801b20 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801b0a:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801b0f:	83 ec 08             	sub    $0x8,%esp
  801b12:	50                   	push   %eax
  801b13:	68 bc 25 80 00       	push   $0x8025bc
  801b18:	e8 33 e9 ff ff       	call   800450 <cprintf>
  801b1d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801b20:	a1 04 30 80 00       	mov    0x803004,%eax
  801b25:	83 ec 0c             	sub    $0xc,%esp
  801b28:	ff 75 0c             	pushl  0xc(%ebp)
  801b2b:	ff 75 08             	pushl  0x8(%ebp)
  801b2e:	50                   	push   %eax
  801b2f:	68 c4 25 80 00       	push   $0x8025c4
  801b34:	6a 74                	push   $0x74
  801b36:	e8 42 e9 ff ff       	call   80047d <cprintf_colored>
  801b3b:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b3e:	8b 45 10             	mov    0x10(%ebp),%eax
  801b41:	83 ec 08             	sub    $0x8,%esp
  801b44:	ff 75 f4             	pushl  -0xc(%ebp)
  801b47:	50                   	push   %eax
  801b48:	e8 94 e8 ff ff       	call   8003e1 <vcprintf>
  801b4d:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b50:	83 ec 08             	sub    $0x8,%esp
  801b53:	6a 00                	push   $0x0
  801b55:	68 ec 25 80 00       	push   $0x8025ec
  801b5a:	e8 82 e8 ff ff       	call   8003e1 <vcprintf>
  801b5f:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b62:	e8 fb e7 ff ff       	call   800362 <exit>

	// should not return here
	while (1) ;
  801b67:	eb fe                	jmp    801b67 <_panic+0x75>

00801b69 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b69:	55                   	push   %ebp
  801b6a:	89 e5                	mov    %esp,%ebp
  801b6c:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b6f:	a1 20 30 80 00       	mov    0x803020,%eax
  801b74:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801b7a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b7d:	39 c2                	cmp    %eax,%edx
  801b7f:	74 14                	je     801b95 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801b81:	83 ec 04             	sub    $0x4,%esp
  801b84:	68 f0 25 80 00       	push   $0x8025f0
  801b89:	6a 26                	push   $0x26
  801b8b:	68 3c 26 80 00       	push   $0x80263c
  801b90:	e8 5d ff ff ff       	call   801af2 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801b95:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801b9c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ba3:	e9 c5 00 00 00       	jmp    801c6d <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801ba8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bab:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bb2:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb5:	01 d0                	add    %edx,%eax
  801bb7:	8b 00                	mov    (%eax),%eax
  801bb9:	85 c0                	test   %eax,%eax
  801bbb:	75 08                	jne    801bc5 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801bbd:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801bc0:	e9 a5 00 00 00       	jmp    801c6a <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801bc5:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801bcc:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801bd3:	eb 69                	jmp    801c3e <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801bd5:	a1 20 30 80 00       	mov    0x803020,%eax
  801bda:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801be0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801be3:	89 d0                	mov    %edx,%eax
  801be5:	01 c0                	add    %eax,%eax
  801be7:	01 d0                	add    %edx,%eax
  801be9:	c1 e0 03             	shl    $0x3,%eax
  801bec:	01 c8                	add    %ecx,%eax
  801bee:	8a 40 04             	mov    0x4(%eax),%al
  801bf1:	84 c0                	test   %al,%al
  801bf3:	75 46                	jne    801c3b <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801bf5:	a1 20 30 80 00       	mov    0x803020,%eax
  801bfa:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801c00:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c03:	89 d0                	mov    %edx,%eax
  801c05:	01 c0                	add    %eax,%eax
  801c07:	01 d0                	add    %edx,%eax
  801c09:	c1 e0 03             	shl    $0x3,%eax
  801c0c:	01 c8                	add    %ecx,%eax
  801c0e:	8b 00                	mov    (%eax),%eax
  801c10:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c13:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c16:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801c1b:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801c1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c20:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c27:	8b 45 08             	mov    0x8(%ebp),%eax
  801c2a:	01 c8                	add    %ecx,%eax
  801c2c:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c2e:	39 c2                	cmp    %eax,%edx
  801c30:	75 09                	jne    801c3b <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c32:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c39:	eb 15                	jmp    801c50 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c3b:	ff 45 e8             	incl   -0x18(%ebp)
  801c3e:	a1 20 30 80 00       	mov    0x803020,%eax
  801c43:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801c49:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c4c:	39 c2                	cmp    %eax,%edx
  801c4e:	77 85                	ja     801bd5 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c50:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c54:	75 14                	jne    801c6a <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c56:	83 ec 04             	sub    $0x4,%esp
  801c59:	68 48 26 80 00       	push   $0x802648
  801c5e:	6a 3a                	push   $0x3a
  801c60:	68 3c 26 80 00       	push   $0x80263c
  801c65:	e8 88 fe ff ff       	call   801af2 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c6a:	ff 45 f0             	incl   -0x10(%ebp)
  801c6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c70:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c73:	0f 8c 2f ff ff ff    	jl     801ba8 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801c79:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c80:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801c87:	eb 26                	jmp    801caf <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801c89:	a1 20 30 80 00       	mov    0x803020,%eax
  801c8e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801c94:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c97:	89 d0                	mov    %edx,%eax
  801c99:	01 c0                	add    %eax,%eax
  801c9b:	01 d0                	add    %edx,%eax
  801c9d:	c1 e0 03             	shl    $0x3,%eax
  801ca0:	01 c8                	add    %ecx,%eax
  801ca2:	8a 40 04             	mov    0x4(%eax),%al
  801ca5:	3c 01                	cmp    $0x1,%al
  801ca7:	75 03                	jne    801cac <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801ca9:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801cac:	ff 45 e0             	incl   -0x20(%ebp)
  801caf:	a1 20 30 80 00       	mov    0x803020,%eax
  801cb4:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801cba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cbd:	39 c2                	cmp    %eax,%edx
  801cbf:	77 c8                	ja     801c89 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801cc1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cc4:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801cc7:	74 14                	je     801cdd <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801cc9:	83 ec 04             	sub    $0x4,%esp
  801ccc:	68 9c 26 80 00       	push   $0x80269c
  801cd1:	6a 44                	push   $0x44
  801cd3:	68 3c 26 80 00       	push   $0x80263c
  801cd8:	e8 15 fe ff ff       	call   801af2 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801cdd:	90                   	nop
  801cde:	c9                   	leave  
  801cdf:	c3                   	ret    

00801ce0 <__udivdi3>:
  801ce0:	55                   	push   %ebp
  801ce1:	57                   	push   %edi
  801ce2:	56                   	push   %esi
  801ce3:	53                   	push   %ebx
  801ce4:	83 ec 1c             	sub    $0x1c,%esp
  801ce7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801ceb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801cef:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801cf3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801cf7:	89 ca                	mov    %ecx,%edx
  801cf9:	89 f8                	mov    %edi,%eax
  801cfb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801cff:	85 f6                	test   %esi,%esi
  801d01:	75 2d                	jne    801d30 <__udivdi3+0x50>
  801d03:	39 cf                	cmp    %ecx,%edi
  801d05:	77 65                	ja     801d6c <__udivdi3+0x8c>
  801d07:	89 fd                	mov    %edi,%ebp
  801d09:	85 ff                	test   %edi,%edi
  801d0b:	75 0b                	jne    801d18 <__udivdi3+0x38>
  801d0d:	b8 01 00 00 00       	mov    $0x1,%eax
  801d12:	31 d2                	xor    %edx,%edx
  801d14:	f7 f7                	div    %edi
  801d16:	89 c5                	mov    %eax,%ebp
  801d18:	31 d2                	xor    %edx,%edx
  801d1a:	89 c8                	mov    %ecx,%eax
  801d1c:	f7 f5                	div    %ebp
  801d1e:	89 c1                	mov    %eax,%ecx
  801d20:	89 d8                	mov    %ebx,%eax
  801d22:	f7 f5                	div    %ebp
  801d24:	89 cf                	mov    %ecx,%edi
  801d26:	89 fa                	mov    %edi,%edx
  801d28:	83 c4 1c             	add    $0x1c,%esp
  801d2b:	5b                   	pop    %ebx
  801d2c:	5e                   	pop    %esi
  801d2d:	5f                   	pop    %edi
  801d2e:	5d                   	pop    %ebp
  801d2f:	c3                   	ret    
  801d30:	39 ce                	cmp    %ecx,%esi
  801d32:	77 28                	ja     801d5c <__udivdi3+0x7c>
  801d34:	0f bd fe             	bsr    %esi,%edi
  801d37:	83 f7 1f             	xor    $0x1f,%edi
  801d3a:	75 40                	jne    801d7c <__udivdi3+0x9c>
  801d3c:	39 ce                	cmp    %ecx,%esi
  801d3e:	72 0a                	jb     801d4a <__udivdi3+0x6a>
  801d40:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d44:	0f 87 9e 00 00 00    	ja     801de8 <__udivdi3+0x108>
  801d4a:	b8 01 00 00 00       	mov    $0x1,%eax
  801d4f:	89 fa                	mov    %edi,%edx
  801d51:	83 c4 1c             	add    $0x1c,%esp
  801d54:	5b                   	pop    %ebx
  801d55:	5e                   	pop    %esi
  801d56:	5f                   	pop    %edi
  801d57:	5d                   	pop    %ebp
  801d58:	c3                   	ret    
  801d59:	8d 76 00             	lea    0x0(%esi),%esi
  801d5c:	31 ff                	xor    %edi,%edi
  801d5e:	31 c0                	xor    %eax,%eax
  801d60:	89 fa                	mov    %edi,%edx
  801d62:	83 c4 1c             	add    $0x1c,%esp
  801d65:	5b                   	pop    %ebx
  801d66:	5e                   	pop    %esi
  801d67:	5f                   	pop    %edi
  801d68:	5d                   	pop    %ebp
  801d69:	c3                   	ret    
  801d6a:	66 90                	xchg   %ax,%ax
  801d6c:	89 d8                	mov    %ebx,%eax
  801d6e:	f7 f7                	div    %edi
  801d70:	31 ff                	xor    %edi,%edi
  801d72:	89 fa                	mov    %edi,%edx
  801d74:	83 c4 1c             	add    $0x1c,%esp
  801d77:	5b                   	pop    %ebx
  801d78:	5e                   	pop    %esi
  801d79:	5f                   	pop    %edi
  801d7a:	5d                   	pop    %ebp
  801d7b:	c3                   	ret    
  801d7c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d81:	89 eb                	mov    %ebp,%ebx
  801d83:	29 fb                	sub    %edi,%ebx
  801d85:	89 f9                	mov    %edi,%ecx
  801d87:	d3 e6                	shl    %cl,%esi
  801d89:	89 c5                	mov    %eax,%ebp
  801d8b:	88 d9                	mov    %bl,%cl
  801d8d:	d3 ed                	shr    %cl,%ebp
  801d8f:	89 e9                	mov    %ebp,%ecx
  801d91:	09 f1                	or     %esi,%ecx
  801d93:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d97:	89 f9                	mov    %edi,%ecx
  801d99:	d3 e0                	shl    %cl,%eax
  801d9b:	89 c5                	mov    %eax,%ebp
  801d9d:	89 d6                	mov    %edx,%esi
  801d9f:	88 d9                	mov    %bl,%cl
  801da1:	d3 ee                	shr    %cl,%esi
  801da3:	89 f9                	mov    %edi,%ecx
  801da5:	d3 e2                	shl    %cl,%edx
  801da7:	8b 44 24 08          	mov    0x8(%esp),%eax
  801dab:	88 d9                	mov    %bl,%cl
  801dad:	d3 e8                	shr    %cl,%eax
  801daf:	09 c2                	or     %eax,%edx
  801db1:	89 d0                	mov    %edx,%eax
  801db3:	89 f2                	mov    %esi,%edx
  801db5:	f7 74 24 0c          	divl   0xc(%esp)
  801db9:	89 d6                	mov    %edx,%esi
  801dbb:	89 c3                	mov    %eax,%ebx
  801dbd:	f7 e5                	mul    %ebp
  801dbf:	39 d6                	cmp    %edx,%esi
  801dc1:	72 19                	jb     801ddc <__udivdi3+0xfc>
  801dc3:	74 0b                	je     801dd0 <__udivdi3+0xf0>
  801dc5:	89 d8                	mov    %ebx,%eax
  801dc7:	31 ff                	xor    %edi,%edi
  801dc9:	e9 58 ff ff ff       	jmp    801d26 <__udivdi3+0x46>
  801dce:	66 90                	xchg   %ax,%ax
  801dd0:	8b 54 24 08          	mov    0x8(%esp),%edx
  801dd4:	89 f9                	mov    %edi,%ecx
  801dd6:	d3 e2                	shl    %cl,%edx
  801dd8:	39 c2                	cmp    %eax,%edx
  801dda:	73 e9                	jae    801dc5 <__udivdi3+0xe5>
  801ddc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801ddf:	31 ff                	xor    %edi,%edi
  801de1:	e9 40 ff ff ff       	jmp    801d26 <__udivdi3+0x46>
  801de6:	66 90                	xchg   %ax,%ax
  801de8:	31 c0                	xor    %eax,%eax
  801dea:	e9 37 ff ff ff       	jmp    801d26 <__udivdi3+0x46>
  801def:	90                   	nop

00801df0 <__umoddi3>:
  801df0:	55                   	push   %ebp
  801df1:	57                   	push   %edi
  801df2:	56                   	push   %esi
  801df3:	53                   	push   %ebx
  801df4:	83 ec 1c             	sub    $0x1c,%esp
  801df7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801dfb:	8b 74 24 34          	mov    0x34(%esp),%esi
  801dff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e03:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e07:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e0b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e0f:	89 f3                	mov    %esi,%ebx
  801e11:	89 fa                	mov    %edi,%edx
  801e13:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e17:	89 34 24             	mov    %esi,(%esp)
  801e1a:	85 c0                	test   %eax,%eax
  801e1c:	75 1a                	jne    801e38 <__umoddi3+0x48>
  801e1e:	39 f7                	cmp    %esi,%edi
  801e20:	0f 86 a2 00 00 00    	jbe    801ec8 <__umoddi3+0xd8>
  801e26:	89 c8                	mov    %ecx,%eax
  801e28:	89 f2                	mov    %esi,%edx
  801e2a:	f7 f7                	div    %edi
  801e2c:	89 d0                	mov    %edx,%eax
  801e2e:	31 d2                	xor    %edx,%edx
  801e30:	83 c4 1c             	add    $0x1c,%esp
  801e33:	5b                   	pop    %ebx
  801e34:	5e                   	pop    %esi
  801e35:	5f                   	pop    %edi
  801e36:	5d                   	pop    %ebp
  801e37:	c3                   	ret    
  801e38:	39 f0                	cmp    %esi,%eax
  801e3a:	0f 87 ac 00 00 00    	ja     801eec <__umoddi3+0xfc>
  801e40:	0f bd e8             	bsr    %eax,%ebp
  801e43:	83 f5 1f             	xor    $0x1f,%ebp
  801e46:	0f 84 ac 00 00 00    	je     801ef8 <__umoddi3+0x108>
  801e4c:	bf 20 00 00 00       	mov    $0x20,%edi
  801e51:	29 ef                	sub    %ebp,%edi
  801e53:	89 fe                	mov    %edi,%esi
  801e55:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e59:	89 e9                	mov    %ebp,%ecx
  801e5b:	d3 e0                	shl    %cl,%eax
  801e5d:	89 d7                	mov    %edx,%edi
  801e5f:	89 f1                	mov    %esi,%ecx
  801e61:	d3 ef                	shr    %cl,%edi
  801e63:	09 c7                	or     %eax,%edi
  801e65:	89 e9                	mov    %ebp,%ecx
  801e67:	d3 e2                	shl    %cl,%edx
  801e69:	89 14 24             	mov    %edx,(%esp)
  801e6c:	89 d8                	mov    %ebx,%eax
  801e6e:	d3 e0                	shl    %cl,%eax
  801e70:	89 c2                	mov    %eax,%edx
  801e72:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e76:	d3 e0                	shl    %cl,%eax
  801e78:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e7c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e80:	89 f1                	mov    %esi,%ecx
  801e82:	d3 e8                	shr    %cl,%eax
  801e84:	09 d0                	or     %edx,%eax
  801e86:	d3 eb                	shr    %cl,%ebx
  801e88:	89 da                	mov    %ebx,%edx
  801e8a:	f7 f7                	div    %edi
  801e8c:	89 d3                	mov    %edx,%ebx
  801e8e:	f7 24 24             	mull   (%esp)
  801e91:	89 c6                	mov    %eax,%esi
  801e93:	89 d1                	mov    %edx,%ecx
  801e95:	39 d3                	cmp    %edx,%ebx
  801e97:	0f 82 87 00 00 00    	jb     801f24 <__umoddi3+0x134>
  801e9d:	0f 84 91 00 00 00    	je     801f34 <__umoddi3+0x144>
  801ea3:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ea7:	29 f2                	sub    %esi,%edx
  801ea9:	19 cb                	sbb    %ecx,%ebx
  801eab:	89 d8                	mov    %ebx,%eax
  801ead:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801eb1:	d3 e0                	shl    %cl,%eax
  801eb3:	89 e9                	mov    %ebp,%ecx
  801eb5:	d3 ea                	shr    %cl,%edx
  801eb7:	09 d0                	or     %edx,%eax
  801eb9:	89 e9                	mov    %ebp,%ecx
  801ebb:	d3 eb                	shr    %cl,%ebx
  801ebd:	89 da                	mov    %ebx,%edx
  801ebf:	83 c4 1c             	add    $0x1c,%esp
  801ec2:	5b                   	pop    %ebx
  801ec3:	5e                   	pop    %esi
  801ec4:	5f                   	pop    %edi
  801ec5:	5d                   	pop    %ebp
  801ec6:	c3                   	ret    
  801ec7:	90                   	nop
  801ec8:	89 fd                	mov    %edi,%ebp
  801eca:	85 ff                	test   %edi,%edi
  801ecc:	75 0b                	jne    801ed9 <__umoddi3+0xe9>
  801ece:	b8 01 00 00 00       	mov    $0x1,%eax
  801ed3:	31 d2                	xor    %edx,%edx
  801ed5:	f7 f7                	div    %edi
  801ed7:	89 c5                	mov    %eax,%ebp
  801ed9:	89 f0                	mov    %esi,%eax
  801edb:	31 d2                	xor    %edx,%edx
  801edd:	f7 f5                	div    %ebp
  801edf:	89 c8                	mov    %ecx,%eax
  801ee1:	f7 f5                	div    %ebp
  801ee3:	89 d0                	mov    %edx,%eax
  801ee5:	e9 44 ff ff ff       	jmp    801e2e <__umoddi3+0x3e>
  801eea:	66 90                	xchg   %ax,%ax
  801eec:	89 c8                	mov    %ecx,%eax
  801eee:	89 f2                	mov    %esi,%edx
  801ef0:	83 c4 1c             	add    $0x1c,%esp
  801ef3:	5b                   	pop    %ebx
  801ef4:	5e                   	pop    %esi
  801ef5:	5f                   	pop    %edi
  801ef6:	5d                   	pop    %ebp
  801ef7:	c3                   	ret    
  801ef8:	3b 04 24             	cmp    (%esp),%eax
  801efb:	72 06                	jb     801f03 <__umoddi3+0x113>
  801efd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f01:	77 0f                	ja     801f12 <__umoddi3+0x122>
  801f03:	89 f2                	mov    %esi,%edx
  801f05:	29 f9                	sub    %edi,%ecx
  801f07:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f0b:	89 14 24             	mov    %edx,(%esp)
  801f0e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f12:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f16:	8b 14 24             	mov    (%esp),%edx
  801f19:	83 c4 1c             	add    $0x1c,%esp
  801f1c:	5b                   	pop    %ebx
  801f1d:	5e                   	pop    %esi
  801f1e:	5f                   	pop    %edi
  801f1f:	5d                   	pop    %ebp
  801f20:	c3                   	ret    
  801f21:	8d 76 00             	lea    0x0(%esi),%esi
  801f24:	2b 04 24             	sub    (%esp),%eax
  801f27:	19 fa                	sbb    %edi,%edx
  801f29:	89 d1                	mov    %edx,%ecx
  801f2b:	89 c6                	mov    %eax,%esi
  801f2d:	e9 71 ff ff ff       	jmp    801ea3 <__umoddi3+0xb3>
  801f32:	66 90                	xchg   %ax,%ax
  801f34:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f38:	72 ea                	jb     801f24 <__umoddi3+0x134>
  801f3a:	89 d9                	mov    %ebx,%ecx
  801f3c:	e9 62 ff ff ff       	jmp    801ea3 <__umoddi3+0xb3>
