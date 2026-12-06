
obj/user/sc_fos_add:     file format elf32-i386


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
  800031:	e8 65 00 00 00       	call   80009b <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
// hello, world
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 18             	sub    $0x18,%esp

	int i1=0;
  80003e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int i2=0;
  800045:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	i1 = strtol("1", NULL, 10);
  80004c:	83 ec 04             	sub    $0x4,%esp
  80004f:	6a 0a                	push   $0xa
  800051:	6a 00                	push   $0x0
  800053:	68 c0 1c 80 00       	push   $0x801cc0
  800058:	e8 82 0e 00 00       	call   800edf <strtol>
  80005d:	83 c4 10             	add    $0x10,%esp
  800060:	89 45 f4             	mov    %eax,-0xc(%ebp)
	i2 = strtol("2", NULL, 10);
  800063:	83 ec 04             	sub    $0x4,%esp
  800066:	6a 0a                	push   $0xa
  800068:	6a 00                	push   $0x0
  80006a:	68 c2 1c 80 00       	push   $0x801cc2
  80006f:	e8 6b 0e 00 00       	call   800edf <strtol>
  800074:	83 c4 10             	add    $0x10,%esp
  800077:	89 45 f0             	mov    %eax,-0x10(%ebp)

	atomic_cprintf("number 1 + number 2 = %d\n",i1+i2);
  80007a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80007d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800080:	01 d0                	add    %edx,%eax
  800082:	83 ec 08             	sub    $0x8,%esp
  800085:	50                   	push   %eax
  800086:	68 c4 1c 80 00       	push   $0x801cc4
  80008b:	e8 d9 03 00 00       	call   800469 <atomic_cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
	//cprintf("number 1 + number 2 = \n");

	inctst();
  800093:	e8 33 16 00 00       	call   8016cb <inctst>
	return;
  800098:	90                   	nop
}
  800099:	c9                   	leave  
  80009a:	c3                   	ret    

0080009b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80009b:	55                   	push   %ebp
  80009c:	89 e5                	mov    %esp,%ebp
  80009e:	57                   	push   %edi
  80009f:	56                   	push   %esi
  8000a0:	53                   	push   %ebx
  8000a1:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000a7:	e8 17 15 00 00       	call   8015c3 <sys_getenvindex>
  8000ac:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000af:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000b2:	89 d0                	mov    %edx,%eax
  8000b4:	c1 e0 03             	shl    $0x3,%eax
  8000b7:	01 d0                	add    %edx,%eax
  8000b9:	c1 e0 05             	shl    $0x5,%eax
  8000bc:	01 d0                	add    %edx,%eax
  8000be:	c1 e0 04             	shl    $0x4,%eax
  8000c1:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000c6:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8000cb:	a1 20 30 80 00       	mov    0x803020,%eax
  8000d0:	8a 40 10             	mov    0x10(%eax),%al
  8000d3:	84 c0                	test   %al,%al
  8000d5:	74 0d                	je     8000e4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8000d7:	a1 20 30 80 00       	mov    0x803020,%eax
  8000dc:	83 c0 10             	add    $0x10,%eax
  8000df:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8000e4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000e8:	7e 0a                	jle    8000f4 <libmain+0x59>
		binaryname = argv[0];
  8000ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000ed:	8b 00                	mov    (%eax),%eax
  8000ef:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000f4:	83 ec 08             	sub    $0x8,%esp
  8000f7:	ff 75 0c             	pushl  0xc(%ebp)
  8000fa:	ff 75 08             	pushl  0x8(%ebp)
  8000fd:	e8 36 ff ff ff       	call   800038 <_main>
  800102:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800105:	a1 00 30 80 00       	mov    0x803000,%eax
  80010a:	85 c0                	test   %eax,%eax
  80010c:	0f 84 d3 01 00 00    	je     8002e5 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800112:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800118:	bb 5b 1e 80 00       	mov    $0x801e5b,%ebx
  80011d:	ba 0e 00 00 00       	mov    $0xe,%edx
  800122:	89 c7                	mov    %eax,%edi
  800124:	89 de                	mov    %ebx,%esi
  800126:	89 d1                	mov    %edx,%ecx
  800128:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80012a:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800130:	b9 56 00 00 00       	mov    $0x56,%ecx
  800135:	b0 00                	mov    $0x0,%al
  800137:	89 d7                	mov    %edx,%edi
  800139:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80013b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800142:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800145:	83 ec 08             	sub    $0x8,%esp
  800148:	50                   	push   %eax
  800149:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80014f:	50                   	push   %eax
  800150:	e8 6e 16 00 00       	call   8017c3 <sys_utilities>
  800155:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800158:	e8 ee 11 00 00       	call   80134b <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80015d:	83 ec 0c             	sub    $0xc,%esp
  800160:	68 f8 1c 80 00       	push   $0x801cf8
  800165:	e8 8d 02 00 00       	call   8003f7 <cprintf>
  80016a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80016d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800170:	85 c0                	test   %eax,%eax
  800172:	74 58                	je     8001cc <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800174:	e8 68 16 00 00       	call   8017e1 <sys_get_optimal_num_faults>
  800179:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80017c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800182:	bb bf 1e 80 00       	mov    $0x801ebf,%ebx
  800187:	ba 11 00 00 00       	mov    $0x11,%edx
  80018c:	89 c7                	mov    %eax,%edi
  80018e:	89 de                	mov    %ebx,%esi
  800190:	89 d1                	mov    %edx,%ecx
  800192:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800194:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800197:	b9 53 00 00 00       	mov    $0x53,%ecx
  80019c:	b0 00                	mov    $0x0,%al
  80019e:	89 d7                	mov    %edx,%edi
  8001a0:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001a2:	83 ec 08             	sub    $0x8,%esp
  8001a5:	ff 75 dc             	pushl  -0x24(%ebp)
  8001a8:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001ae:	50                   	push   %eax
  8001af:	e8 0f 16 00 00       	call   8017c3 <sys_utilities>
  8001b4:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001b7:	83 ec 08             	sub    $0x8,%esp
  8001ba:	ff 75 dc             	pushl  -0x24(%ebp)
  8001bd:	68 20 1d 80 00       	push   $0x801d20
  8001c2:	e8 30 02 00 00       	call   8003f7 <cprintf>
  8001c7:	83 c4 10             	add    $0x10,%esp
  8001ca:	eb 59                	jmp    800225 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001cc:	a1 20 30 80 00       	mov    0x803020,%eax
  8001d1:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8001d7:	a1 20 30 80 00       	mov    0x803020,%eax
  8001dc:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001e2:	83 ec 04             	sub    $0x4,%esp
  8001e5:	52                   	push   %edx
  8001e6:	50                   	push   %eax
  8001e7:	68 44 1d 80 00       	push   $0x801d44
  8001ec:	e8 06 02 00 00       	call   8003f7 <cprintf>
  8001f1:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001f4:	a1 20 30 80 00       	mov    0x803020,%eax
  8001f9:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8001ff:	a1 20 30 80 00       	mov    0x803020,%eax
  800204:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80020a:	a1 20 30 80 00       	mov    0x803020,%eax
  80020f:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800215:	51                   	push   %ecx
  800216:	52                   	push   %edx
  800217:	50                   	push   %eax
  800218:	68 70 1d 80 00       	push   $0x801d70
  80021d:	e8 d5 01 00 00       	call   8003f7 <cprintf>
  800222:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800225:	a1 20 30 80 00       	mov    0x803020,%eax
  80022a:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800230:	83 ec 08             	sub    $0x8,%esp
  800233:	50                   	push   %eax
  800234:	68 cd 1d 80 00       	push   $0x801dcd
  800239:	e8 b9 01 00 00       	call   8003f7 <cprintf>
  80023e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800241:	83 ec 0c             	sub    $0xc,%esp
  800244:	68 e6 1d 80 00       	push   $0x801de6
  800249:	e8 a9 01 00 00       	call   8003f7 <cprintf>
  80024e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800251:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800258:	eb 28                	jmp    800282 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80025a:	a1 20 30 80 00       	mov    0x803020,%eax
  80025f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800262:	81 c2 74 04 00 00    	add    $0x474,%edx
  800268:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80026b:	83 ec 04             	sub    $0x4,%esp
  80026e:	50                   	push   %eax
  80026f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800272:	68 02 1e 80 00       	push   $0x801e02
  800277:	e8 7b 01 00 00       	call   8003f7 <cprintf>
  80027c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80027f:	ff 45 e4             	incl   -0x1c(%ebp)
  800282:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800286:	7e d2                	jle    80025a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800288:	83 ec 0c             	sub    $0xc,%esp
  80028b:	68 11 1e 80 00       	push   $0x801e11
  800290:	e8 62 01 00 00       	call   8003f7 <cprintf>
  800295:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800298:	a1 20 30 80 00       	mov    0x803020,%eax
  80029d:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002a3:	83 ec 08             	sub    $0x8,%esp
  8002a6:	50                   	push   %eax
  8002a7:	68 18 1e 80 00       	push   $0x801e18
  8002ac:	e8 46 01 00 00       	call   8003f7 <cprintf>
  8002b1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002b4:	a1 20 30 80 00       	mov    0x803020,%eax
  8002b9:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  8002bf:	83 ec 08             	sub    $0x8,%esp
  8002c2:	50                   	push   %eax
  8002c3:	68 38 1e 80 00       	push   $0x801e38
  8002c8:	e8 2a 01 00 00       	call   8003f7 <cprintf>
  8002cd:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002d0:	83 ec 0c             	sub    $0xc,%esp
  8002d3:	68 f8 1c 80 00       	push   $0x801cf8
  8002d8:	e8 1a 01 00 00       	call   8003f7 <cprintf>
  8002dd:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002e0:	e8 80 10 00 00       	call   801365 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002e5:	e8 1f 00 00 00       	call   800309 <exit>
}
  8002ea:	90                   	nop
  8002eb:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002ee:	5b                   	pop    %ebx
  8002ef:	5e                   	pop    %esi
  8002f0:	5f                   	pop    %edi
  8002f1:	5d                   	pop    %ebp
  8002f2:	c3                   	ret    

008002f3 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002f3:	55                   	push   %ebp
  8002f4:	89 e5                	mov    %esp,%ebp
  8002f6:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002f9:	83 ec 0c             	sub    $0xc,%esp
  8002fc:	6a 00                	push   $0x0
  8002fe:	e8 8c 12 00 00       	call   80158f <sys_destroy_env>
  800303:	83 c4 10             	add    $0x10,%esp
}
  800306:	90                   	nop
  800307:	c9                   	leave  
  800308:	c3                   	ret    

00800309 <exit>:

void
exit(void)
{
  800309:	55                   	push   %ebp
  80030a:	89 e5                	mov    %esp,%ebp
  80030c:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80030f:	e8 e1 12 00 00       	call   8015f5 <sys_exit_env>
}
  800314:	90                   	nop
  800315:	c9                   	leave  
  800316:	c3                   	ret    

00800317 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800317:	55                   	push   %ebp
  800318:	89 e5                	mov    %esp,%ebp
  80031a:	53                   	push   %ebx
  80031b:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80031e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800321:	8b 00                	mov    (%eax),%eax
  800323:	8d 48 01             	lea    0x1(%eax),%ecx
  800326:	8b 55 0c             	mov    0xc(%ebp),%edx
  800329:	89 0a                	mov    %ecx,(%edx)
  80032b:	8b 55 08             	mov    0x8(%ebp),%edx
  80032e:	88 d1                	mov    %dl,%cl
  800330:	8b 55 0c             	mov    0xc(%ebp),%edx
  800333:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800337:	8b 45 0c             	mov    0xc(%ebp),%eax
  80033a:	8b 00                	mov    (%eax),%eax
  80033c:	3d ff 00 00 00       	cmp    $0xff,%eax
  800341:	75 30                	jne    800373 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800343:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800349:	a0 40 30 80 00       	mov    0x803040,%al
  80034e:	0f b6 c0             	movzbl %al,%eax
  800351:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800354:	8b 09                	mov    (%ecx),%ecx
  800356:	89 cb                	mov    %ecx,%ebx
  800358:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80035b:	83 c1 08             	add    $0x8,%ecx
  80035e:	52                   	push   %edx
  80035f:	50                   	push   %eax
  800360:	53                   	push   %ebx
  800361:	51                   	push   %ecx
  800362:	e8 a0 0f 00 00       	call   801307 <sys_cputs>
  800367:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80036a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80036d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800373:	8b 45 0c             	mov    0xc(%ebp),%eax
  800376:	8b 40 04             	mov    0x4(%eax),%eax
  800379:	8d 50 01             	lea    0x1(%eax),%edx
  80037c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80037f:	89 50 04             	mov    %edx,0x4(%eax)
}
  800382:	90                   	nop
  800383:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800386:	c9                   	leave  
  800387:	c3                   	ret    

00800388 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800388:	55                   	push   %ebp
  800389:	89 e5                	mov    %esp,%ebp
  80038b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800391:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800398:	00 00 00 
	b.cnt = 0;
  80039b:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003a2:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003a5:	ff 75 0c             	pushl  0xc(%ebp)
  8003a8:	ff 75 08             	pushl  0x8(%ebp)
  8003ab:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003b1:	50                   	push   %eax
  8003b2:	68 17 03 80 00       	push   $0x800317
  8003b7:	e8 5a 02 00 00       	call   800616 <vprintfmt>
  8003bc:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003bf:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8003c5:	a0 40 30 80 00       	mov    0x803040,%al
  8003ca:	0f b6 c0             	movzbl %al,%eax
  8003cd:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8003d3:	52                   	push   %edx
  8003d4:	50                   	push   %eax
  8003d5:	51                   	push   %ecx
  8003d6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003dc:	83 c0 08             	add    $0x8,%eax
  8003df:	50                   	push   %eax
  8003e0:	e8 22 0f 00 00       	call   801307 <sys_cputs>
  8003e5:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003e8:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8003ef:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8003f5:	c9                   	leave  
  8003f6:	c3                   	ret    

008003f7 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8003f7:	55                   	push   %ebp
  8003f8:	89 e5                	mov    %esp,%ebp
  8003fa:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003fd:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800404:	8d 45 0c             	lea    0xc(%ebp),%eax
  800407:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80040a:	8b 45 08             	mov    0x8(%ebp),%eax
  80040d:	83 ec 08             	sub    $0x8,%esp
  800410:	ff 75 f4             	pushl  -0xc(%ebp)
  800413:	50                   	push   %eax
  800414:	e8 6f ff ff ff       	call   800388 <vcprintf>
  800419:	83 c4 10             	add    $0x10,%esp
  80041c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80041f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800422:	c9                   	leave  
  800423:	c3                   	ret    

00800424 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800424:	55                   	push   %ebp
  800425:	89 e5                	mov    %esp,%ebp
  800427:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80042a:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800431:	8b 45 08             	mov    0x8(%ebp),%eax
  800434:	c1 e0 08             	shl    $0x8,%eax
  800437:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80043c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80043f:	83 c0 04             	add    $0x4,%eax
  800442:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800445:	8b 45 0c             	mov    0xc(%ebp),%eax
  800448:	83 ec 08             	sub    $0x8,%esp
  80044b:	ff 75 f4             	pushl  -0xc(%ebp)
  80044e:	50                   	push   %eax
  80044f:	e8 34 ff ff ff       	call   800388 <vcprintf>
  800454:	83 c4 10             	add    $0x10,%esp
  800457:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80045a:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  800461:	07 00 00 

	return cnt;
  800464:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800467:	c9                   	leave  
  800468:	c3                   	ret    

00800469 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800469:	55                   	push   %ebp
  80046a:	89 e5                	mov    %esp,%ebp
  80046c:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80046f:	e8 d7 0e 00 00       	call   80134b <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800474:	8d 45 0c             	lea    0xc(%ebp),%eax
  800477:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80047a:	8b 45 08             	mov    0x8(%ebp),%eax
  80047d:	83 ec 08             	sub    $0x8,%esp
  800480:	ff 75 f4             	pushl  -0xc(%ebp)
  800483:	50                   	push   %eax
  800484:	e8 ff fe ff ff       	call   800388 <vcprintf>
  800489:	83 c4 10             	add    $0x10,%esp
  80048c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80048f:	e8 d1 0e 00 00       	call   801365 <sys_unlock_cons>
	return cnt;
  800494:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800497:	c9                   	leave  
  800498:	c3                   	ret    

00800499 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800499:	55                   	push   %ebp
  80049a:	89 e5                	mov    %esp,%ebp
  80049c:	53                   	push   %ebx
  80049d:	83 ec 14             	sub    $0x14,%esp
  8004a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8004a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8004a9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004ac:	8b 45 18             	mov    0x18(%ebp),%eax
  8004af:	ba 00 00 00 00       	mov    $0x0,%edx
  8004b4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004b7:	77 55                	ja     80050e <printnum+0x75>
  8004b9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004bc:	72 05                	jb     8004c3 <printnum+0x2a>
  8004be:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004c1:	77 4b                	ja     80050e <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004c3:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004c6:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004c9:	8b 45 18             	mov    0x18(%ebp),%eax
  8004cc:	ba 00 00 00 00       	mov    $0x0,%edx
  8004d1:	52                   	push   %edx
  8004d2:	50                   	push   %eax
  8004d3:	ff 75 f4             	pushl  -0xc(%ebp)
  8004d6:	ff 75 f0             	pushl  -0x10(%ebp)
  8004d9:	e8 62 15 00 00       	call   801a40 <__udivdi3>
  8004de:	83 c4 10             	add    $0x10,%esp
  8004e1:	83 ec 04             	sub    $0x4,%esp
  8004e4:	ff 75 20             	pushl  0x20(%ebp)
  8004e7:	53                   	push   %ebx
  8004e8:	ff 75 18             	pushl  0x18(%ebp)
  8004eb:	52                   	push   %edx
  8004ec:	50                   	push   %eax
  8004ed:	ff 75 0c             	pushl  0xc(%ebp)
  8004f0:	ff 75 08             	pushl  0x8(%ebp)
  8004f3:	e8 a1 ff ff ff       	call   800499 <printnum>
  8004f8:	83 c4 20             	add    $0x20,%esp
  8004fb:	eb 1a                	jmp    800517 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004fd:	83 ec 08             	sub    $0x8,%esp
  800500:	ff 75 0c             	pushl  0xc(%ebp)
  800503:	ff 75 20             	pushl  0x20(%ebp)
  800506:	8b 45 08             	mov    0x8(%ebp),%eax
  800509:	ff d0                	call   *%eax
  80050b:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80050e:	ff 4d 1c             	decl   0x1c(%ebp)
  800511:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800515:	7f e6                	jg     8004fd <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800517:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80051a:	bb 00 00 00 00       	mov    $0x0,%ebx
  80051f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800522:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800525:	53                   	push   %ebx
  800526:	51                   	push   %ecx
  800527:	52                   	push   %edx
  800528:	50                   	push   %eax
  800529:	e8 22 16 00 00       	call   801b50 <__umoddi3>
  80052e:	83 c4 10             	add    $0x10,%esp
  800531:	05 54 21 80 00       	add    $0x802154,%eax
  800536:	8a 00                	mov    (%eax),%al
  800538:	0f be c0             	movsbl %al,%eax
  80053b:	83 ec 08             	sub    $0x8,%esp
  80053e:	ff 75 0c             	pushl  0xc(%ebp)
  800541:	50                   	push   %eax
  800542:	8b 45 08             	mov    0x8(%ebp),%eax
  800545:	ff d0                	call   *%eax
  800547:	83 c4 10             	add    $0x10,%esp
}
  80054a:	90                   	nop
  80054b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80054e:	c9                   	leave  
  80054f:	c3                   	ret    

00800550 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800550:	55                   	push   %ebp
  800551:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800553:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800557:	7e 1c                	jle    800575 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800559:	8b 45 08             	mov    0x8(%ebp),%eax
  80055c:	8b 00                	mov    (%eax),%eax
  80055e:	8d 50 08             	lea    0x8(%eax),%edx
  800561:	8b 45 08             	mov    0x8(%ebp),%eax
  800564:	89 10                	mov    %edx,(%eax)
  800566:	8b 45 08             	mov    0x8(%ebp),%eax
  800569:	8b 00                	mov    (%eax),%eax
  80056b:	83 e8 08             	sub    $0x8,%eax
  80056e:	8b 50 04             	mov    0x4(%eax),%edx
  800571:	8b 00                	mov    (%eax),%eax
  800573:	eb 40                	jmp    8005b5 <getuint+0x65>
	else if (lflag)
  800575:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800579:	74 1e                	je     800599 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80057b:	8b 45 08             	mov    0x8(%ebp),%eax
  80057e:	8b 00                	mov    (%eax),%eax
  800580:	8d 50 04             	lea    0x4(%eax),%edx
  800583:	8b 45 08             	mov    0x8(%ebp),%eax
  800586:	89 10                	mov    %edx,(%eax)
  800588:	8b 45 08             	mov    0x8(%ebp),%eax
  80058b:	8b 00                	mov    (%eax),%eax
  80058d:	83 e8 04             	sub    $0x4,%eax
  800590:	8b 00                	mov    (%eax),%eax
  800592:	ba 00 00 00 00       	mov    $0x0,%edx
  800597:	eb 1c                	jmp    8005b5 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800599:	8b 45 08             	mov    0x8(%ebp),%eax
  80059c:	8b 00                	mov    (%eax),%eax
  80059e:	8d 50 04             	lea    0x4(%eax),%edx
  8005a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a4:	89 10                	mov    %edx,(%eax)
  8005a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a9:	8b 00                	mov    (%eax),%eax
  8005ab:	83 e8 04             	sub    $0x4,%eax
  8005ae:	8b 00                	mov    (%eax),%eax
  8005b0:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005b5:	5d                   	pop    %ebp
  8005b6:	c3                   	ret    

008005b7 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005b7:	55                   	push   %ebp
  8005b8:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005ba:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005be:	7e 1c                	jle    8005dc <getint+0x25>
		return va_arg(*ap, long long);
  8005c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c3:	8b 00                	mov    (%eax),%eax
  8005c5:	8d 50 08             	lea    0x8(%eax),%edx
  8005c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cb:	89 10                	mov    %edx,(%eax)
  8005cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d0:	8b 00                	mov    (%eax),%eax
  8005d2:	83 e8 08             	sub    $0x8,%eax
  8005d5:	8b 50 04             	mov    0x4(%eax),%edx
  8005d8:	8b 00                	mov    (%eax),%eax
  8005da:	eb 38                	jmp    800614 <getint+0x5d>
	else if (lflag)
  8005dc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005e0:	74 1a                	je     8005fc <getint+0x45>
		return va_arg(*ap, long);
  8005e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e5:	8b 00                	mov    (%eax),%eax
  8005e7:	8d 50 04             	lea    0x4(%eax),%edx
  8005ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ed:	89 10                	mov    %edx,(%eax)
  8005ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f2:	8b 00                	mov    (%eax),%eax
  8005f4:	83 e8 04             	sub    $0x4,%eax
  8005f7:	8b 00                	mov    (%eax),%eax
  8005f9:	99                   	cltd   
  8005fa:	eb 18                	jmp    800614 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8005fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ff:	8b 00                	mov    (%eax),%eax
  800601:	8d 50 04             	lea    0x4(%eax),%edx
  800604:	8b 45 08             	mov    0x8(%ebp),%eax
  800607:	89 10                	mov    %edx,(%eax)
  800609:	8b 45 08             	mov    0x8(%ebp),%eax
  80060c:	8b 00                	mov    (%eax),%eax
  80060e:	83 e8 04             	sub    $0x4,%eax
  800611:	8b 00                	mov    (%eax),%eax
  800613:	99                   	cltd   
}
  800614:	5d                   	pop    %ebp
  800615:	c3                   	ret    

00800616 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800616:	55                   	push   %ebp
  800617:	89 e5                	mov    %esp,%ebp
  800619:	56                   	push   %esi
  80061a:	53                   	push   %ebx
  80061b:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80061e:	eb 17                	jmp    800637 <vprintfmt+0x21>
			if (ch == '\0')
  800620:	85 db                	test   %ebx,%ebx
  800622:	0f 84 c1 03 00 00    	je     8009e9 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800628:	83 ec 08             	sub    $0x8,%esp
  80062b:	ff 75 0c             	pushl  0xc(%ebp)
  80062e:	53                   	push   %ebx
  80062f:	8b 45 08             	mov    0x8(%ebp),%eax
  800632:	ff d0                	call   *%eax
  800634:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800637:	8b 45 10             	mov    0x10(%ebp),%eax
  80063a:	8d 50 01             	lea    0x1(%eax),%edx
  80063d:	89 55 10             	mov    %edx,0x10(%ebp)
  800640:	8a 00                	mov    (%eax),%al
  800642:	0f b6 d8             	movzbl %al,%ebx
  800645:	83 fb 25             	cmp    $0x25,%ebx
  800648:	75 d6                	jne    800620 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80064a:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80064e:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800655:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80065c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800663:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80066a:	8b 45 10             	mov    0x10(%ebp),%eax
  80066d:	8d 50 01             	lea    0x1(%eax),%edx
  800670:	89 55 10             	mov    %edx,0x10(%ebp)
  800673:	8a 00                	mov    (%eax),%al
  800675:	0f b6 d8             	movzbl %al,%ebx
  800678:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80067b:	83 f8 5b             	cmp    $0x5b,%eax
  80067e:	0f 87 3d 03 00 00    	ja     8009c1 <vprintfmt+0x3ab>
  800684:	8b 04 85 78 21 80 00 	mov    0x802178(,%eax,4),%eax
  80068b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80068d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800691:	eb d7                	jmp    80066a <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800693:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800697:	eb d1                	jmp    80066a <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800699:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006a0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006a3:	89 d0                	mov    %edx,%eax
  8006a5:	c1 e0 02             	shl    $0x2,%eax
  8006a8:	01 d0                	add    %edx,%eax
  8006aa:	01 c0                	add    %eax,%eax
  8006ac:	01 d8                	add    %ebx,%eax
  8006ae:	83 e8 30             	sub    $0x30,%eax
  8006b1:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8006b7:	8a 00                	mov    (%eax),%al
  8006b9:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006bc:	83 fb 2f             	cmp    $0x2f,%ebx
  8006bf:	7e 3e                	jle    8006ff <vprintfmt+0xe9>
  8006c1:	83 fb 39             	cmp    $0x39,%ebx
  8006c4:	7f 39                	jg     8006ff <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006c6:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006c9:	eb d5                	jmp    8006a0 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ce:	83 c0 04             	add    $0x4,%eax
  8006d1:	89 45 14             	mov    %eax,0x14(%ebp)
  8006d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8006d7:	83 e8 04             	sub    $0x4,%eax
  8006da:	8b 00                	mov    (%eax),%eax
  8006dc:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8006df:	eb 1f                	jmp    800700 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8006e1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006e5:	79 83                	jns    80066a <vprintfmt+0x54>
				width = 0;
  8006e7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006ee:	e9 77 ff ff ff       	jmp    80066a <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8006f3:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8006fa:	e9 6b ff ff ff       	jmp    80066a <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8006ff:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800700:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800704:	0f 89 60 ff ff ff    	jns    80066a <vprintfmt+0x54>
				width = precision, precision = -1;
  80070a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80070d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800710:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800717:	e9 4e ff ff ff       	jmp    80066a <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80071c:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80071f:	e9 46 ff ff ff       	jmp    80066a <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800724:	8b 45 14             	mov    0x14(%ebp),%eax
  800727:	83 c0 04             	add    $0x4,%eax
  80072a:	89 45 14             	mov    %eax,0x14(%ebp)
  80072d:	8b 45 14             	mov    0x14(%ebp),%eax
  800730:	83 e8 04             	sub    $0x4,%eax
  800733:	8b 00                	mov    (%eax),%eax
  800735:	83 ec 08             	sub    $0x8,%esp
  800738:	ff 75 0c             	pushl  0xc(%ebp)
  80073b:	50                   	push   %eax
  80073c:	8b 45 08             	mov    0x8(%ebp),%eax
  80073f:	ff d0                	call   *%eax
  800741:	83 c4 10             	add    $0x10,%esp
			break;
  800744:	e9 9b 02 00 00       	jmp    8009e4 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800749:	8b 45 14             	mov    0x14(%ebp),%eax
  80074c:	83 c0 04             	add    $0x4,%eax
  80074f:	89 45 14             	mov    %eax,0x14(%ebp)
  800752:	8b 45 14             	mov    0x14(%ebp),%eax
  800755:	83 e8 04             	sub    $0x4,%eax
  800758:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80075a:	85 db                	test   %ebx,%ebx
  80075c:	79 02                	jns    800760 <vprintfmt+0x14a>
				err = -err;
  80075e:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800760:	83 fb 64             	cmp    $0x64,%ebx
  800763:	7f 0b                	jg     800770 <vprintfmt+0x15a>
  800765:	8b 34 9d c0 1f 80 00 	mov    0x801fc0(,%ebx,4),%esi
  80076c:	85 f6                	test   %esi,%esi
  80076e:	75 19                	jne    800789 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800770:	53                   	push   %ebx
  800771:	68 65 21 80 00       	push   $0x802165
  800776:	ff 75 0c             	pushl  0xc(%ebp)
  800779:	ff 75 08             	pushl  0x8(%ebp)
  80077c:	e8 70 02 00 00       	call   8009f1 <printfmt>
  800781:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800784:	e9 5b 02 00 00       	jmp    8009e4 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800789:	56                   	push   %esi
  80078a:	68 6e 21 80 00       	push   $0x80216e
  80078f:	ff 75 0c             	pushl  0xc(%ebp)
  800792:	ff 75 08             	pushl  0x8(%ebp)
  800795:	e8 57 02 00 00       	call   8009f1 <printfmt>
  80079a:	83 c4 10             	add    $0x10,%esp
			break;
  80079d:	e9 42 02 00 00       	jmp    8009e4 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007a2:	8b 45 14             	mov    0x14(%ebp),%eax
  8007a5:	83 c0 04             	add    $0x4,%eax
  8007a8:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ab:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ae:	83 e8 04             	sub    $0x4,%eax
  8007b1:	8b 30                	mov    (%eax),%esi
  8007b3:	85 f6                	test   %esi,%esi
  8007b5:	75 05                	jne    8007bc <vprintfmt+0x1a6>
				p = "(null)";
  8007b7:	be 71 21 80 00       	mov    $0x802171,%esi
			if (width > 0 && padc != '-')
  8007bc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007c0:	7e 6d                	jle    80082f <vprintfmt+0x219>
  8007c2:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007c6:	74 67                	je     80082f <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007cb:	83 ec 08             	sub    $0x8,%esp
  8007ce:	50                   	push   %eax
  8007cf:	56                   	push   %esi
  8007d0:	e8 1e 03 00 00       	call   800af3 <strnlen>
  8007d5:	83 c4 10             	add    $0x10,%esp
  8007d8:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8007db:	eb 16                	jmp    8007f3 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8007dd:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8007e1:	83 ec 08             	sub    $0x8,%esp
  8007e4:	ff 75 0c             	pushl  0xc(%ebp)
  8007e7:	50                   	push   %eax
  8007e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007eb:	ff d0                	call   *%eax
  8007ed:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007f0:	ff 4d e4             	decl   -0x1c(%ebp)
  8007f3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007f7:	7f e4                	jg     8007dd <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007f9:	eb 34                	jmp    80082f <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8007fb:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8007ff:	74 1c                	je     80081d <vprintfmt+0x207>
  800801:	83 fb 1f             	cmp    $0x1f,%ebx
  800804:	7e 05                	jle    80080b <vprintfmt+0x1f5>
  800806:	83 fb 7e             	cmp    $0x7e,%ebx
  800809:	7e 12                	jle    80081d <vprintfmt+0x207>
					putch('?', putdat);
  80080b:	83 ec 08             	sub    $0x8,%esp
  80080e:	ff 75 0c             	pushl  0xc(%ebp)
  800811:	6a 3f                	push   $0x3f
  800813:	8b 45 08             	mov    0x8(%ebp),%eax
  800816:	ff d0                	call   *%eax
  800818:	83 c4 10             	add    $0x10,%esp
  80081b:	eb 0f                	jmp    80082c <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80081d:	83 ec 08             	sub    $0x8,%esp
  800820:	ff 75 0c             	pushl  0xc(%ebp)
  800823:	53                   	push   %ebx
  800824:	8b 45 08             	mov    0x8(%ebp),%eax
  800827:	ff d0                	call   *%eax
  800829:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80082c:	ff 4d e4             	decl   -0x1c(%ebp)
  80082f:	89 f0                	mov    %esi,%eax
  800831:	8d 70 01             	lea    0x1(%eax),%esi
  800834:	8a 00                	mov    (%eax),%al
  800836:	0f be d8             	movsbl %al,%ebx
  800839:	85 db                	test   %ebx,%ebx
  80083b:	74 24                	je     800861 <vprintfmt+0x24b>
  80083d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800841:	78 b8                	js     8007fb <vprintfmt+0x1e5>
  800843:	ff 4d e0             	decl   -0x20(%ebp)
  800846:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80084a:	79 af                	jns    8007fb <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80084c:	eb 13                	jmp    800861 <vprintfmt+0x24b>
				putch(' ', putdat);
  80084e:	83 ec 08             	sub    $0x8,%esp
  800851:	ff 75 0c             	pushl  0xc(%ebp)
  800854:	6a 20                	push   $0x20
  800856:	8b 45 08             	mov    0x8(%ebp),%eax
  800859:	ff d0                	call   *%eax
  80085b:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80085e:	ff 4d e4             	decl   -0x1c(%ebp)
  800861:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800865:	7f e7                	jg     80084e <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800867:	e9 78 01 00 00       	jmp    8009e4 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80086c:	83 ec 08             	sub    $0x8,%esp
  80086f:	ff 75 e8             	pushl  -0x18(%ebp)
  800872:	8d 45 14             	lea    0x14(%ebp),%eax
  800875:	50                   	push   %eax
  800876:	e8 3c fd ff ff       	call   8005b7 <getint>
  80087b:	83 c4 10             	add    $0x10,%esp
  80087e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800881:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800884:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800887:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80088a:	85 d2                	test   %edx,%edx
  80088c:	79 23                	jns    8008b1 <vprintfmt+0x29b>
				putch('-', putdat);
  80088e:	83 ec 08             	sub    $0x8,%esp
  800891:	ff 75 0c             	pushl  0xc(%ebp)
  800894:	6a 2d                	push   $0x2d
  800896:	8b 45 08             	mov    0x8(%ebp),%eax
  800899:	ff d0                	call   *%eax
  80089b:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80089e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008a1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008a4:	f7 d8                	neg    %eax
  8008a6:	83 d2 00             	adc    $0x0,%edx
  8008a9:	f7 da                	neg    %edx
  8008ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008ae:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008b1:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008b8:	e9 bc 00 00 00       	jmp    800979 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008bd:	83 ec 08             	sub    $0x8,%esp
  8008c0:	ff 75 e8             	pushl  -0x18(%ebp)
  8008c3:	8d 45 14             	lea    0x14(%ebp),%eax
  8008c6:	50                   	push   %eax
  8008c7:	e8 84 fc ff ff       	call   800550 <getuint>
  8008cc:	83 c4 10             	add    $0x10,%esp
  8008cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008d2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8008d5:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008dc:	e9 98 00 00 00       	jmp    800979 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8008e1:	83 ec 08             	sub    $0x8,%esp
  8008e4:	ff 75 0c             	pushl  0xc(%ebp)
  8008e7:	6a 58                	push   $0x58
  8008e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ec:	ff d0                	call   *%eax
  8008ee:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008f1:	83 ec 08             	sub    $0x8,%esp
  8008f4:	ff 75 0c             	pushl  0xc(%ebp)
  8008f7:	6a 58                	push   $0x58
  8008f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008fc:	ff d0                	call   *%eax
  8008fe:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800901:	83 ec 08             	sub    $0x8,%esp
  800904:	ff 75 0c             	pushl  0xc(%ebp)
  800907:	6a 58                	push   $0x58
  800909:	8b 45 08             	mov    0x8(%ebp),%eax
  80090c:	ff d0                	call   *%eax
  80090e:	83 c4 10             	add    $0x10,%esp
			break;
  800911:	e9 ce 00 00 00       	jmp    8009e4 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800916:	83 ec 08             	sub    $0x8,%esp
  800919:	ff 75 0c             	pushl  0xc(%ebp)
  80091c:	6a 30                	push   $0x30
  80091e:	8b 45 08             	mov    0x8(%ebp),%eax
  800921:	ff d0                	call   *%eax
  800923:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800926:	83 ec 08             	sub    $0x8,%esp
  800929:	ff 75 0c             	pushl  0xc(%ebp)
  80092c:	6a 78                	push   $0x78
  80092e:	8b 45 08             	mov    0x8(%ebp),%eax
  800931:	ff d0                	call   *%eax
  800933:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800936:	8b 45 14             	mov    0x14(%ebp),%eax
  800939:	83 c0 04             	add    $0x4,%eax
  80093c:	89 45 14             	mov    %eax,0x14(%ebp)
  80093f:	8b 45 14             	mov    0x14(%ebp),%eax
  800942:	83 e8 04             	sub    $0x4,%eax
  800945:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800947:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80094a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800951:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800958:	eb 1f                	jmp    800979 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80095a:	83 ec 08             	sub    $0x8,%esp
  80095d:	ff 75 e8             	pushl  -0x18(%ebp)
  800960:	8d 45 14             	lea    0x14(%ebp),%eax
  800963:	50                   	push   %eax
  800964:	e8 e7 fb ff ff       	call   800550 <getuint>
  800969:	83 c4 10             	add    $0x10,%esp
  80096c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80096f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800972:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800979:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80097d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800980:	83 ec 04             	sub    $0x4,%esp
  800983:	52                   	push   %edx
  800984:	ff 75 e4             	pushl  -0x1c(%ebp)
  800987:	50                   	push   %eax
  800988:	ff 75 f4             	pushl  -0xc(%ebp)
  80098b:	ff 75 f0             	pushl  -0x10(%ebp)
  80098e:	ff 75 0c             	pushl  0xc(%ebp)
  800991:	ff 75 08             	pushl  0x8(%ebp)
  800994:	e8 00 fb ff ff       	call   800499 <printnum>
  800999:	83 c4 20             	add    $0x20,%esp
			break;
  80099c:	eb 46                	jmp    8009e4 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80099e:	83 ec 08             	sub    $0x8,%esp
  8009a1:	ff 75 0c             	pushl  0xc(%ebp)
  8009a4:	53                   	push   %ebx
  8009a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a8:	ff d0                	call   *%eax
  8009aa:	83 c4 10             	add    $0x10,%esp
			break;
  8009ad:	eb 35                	jmp    8009e4 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009af:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009b6:	eb 2c                	jmp    8009e4 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009b8:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009bf:	eb 23                	jmp    8009e4 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009c1:	83 ec 08             	sub    $0x8,%esp
  8009c4:	ff 75 0c             	pushl  0xc(%ebp)
  8009c7:	6a 25                	push   $0x25
  8009c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cc:	ff d0                	call   *%eax
  8009ce:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8009d1:	ff 4d 10             	decl   0x10(%ebp)
  8009d4:	eb 03                	jmp    8009d9 <vprintfmt+0x3c3>
  8009d6:	ff 4d 10             	decl   0x10(%ebp)
  8009d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8009dc:	48                   	dec    %eax
  8009dd:	8a 00                	mov    (%eax),%al
  8009df:	3c 25                	cmp    $0x25,%al
  8009e1:	75 f3                	jne    8009d6 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8009e3:	90                   	nop
		}
	}
  8009e4:	e9 35 fc ff ff       	jmp    80061e <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009e9:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009ea:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009ed:	5b                   	pop    %ebx
  8009ee:	5e                   	pop    %esi
  8009ef:	5d                   	pop    %ebp
  8009f0:	c3                   	ret    

008009f1 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8009f1:	55                   	push   %ebp
  8009f2:	89 e5                	mov    %esp,%ebp
  8009f4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8009f7:	8d 45 10             	lea    0x10(%ebp),%eax
  8009fa:	83 c0 04             	add    $0x4,%eax
  8009fd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a00:	8b 45 10             	mov    0x10(%ebp),%eax
  800a03:	ff 75 f4             	pushl  -0xc(%ebp)
  800a06:	50                   	push   %eax
  800a07:	ff 75 0c             	pushl  0xc(%ebp)
  800a0a:	ff 75 08             	pushl  0x8(%ebp)
  800a0d:	e8 04 fc ff ff       	call   800616 <vprintfmt>
  800a12:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a15:	90                   	nop
  800a16:	c9                   	leave  
  800a17:	c3                   	ret    

00800a18 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a18:	55                   	push   %ebp
  800a19:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a1e:	8b 40 08             	mov    0x8(%eax),%eax
  800a21:	8d 50 01             	lea    0x1(%eax),%edx
  800a24:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a27:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a2d:	8b 10                	mov    (%eax),%edx
  800a2f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a32:	8b 40 04             	mov    0x4(%eax),%eax
  800a35:	39 c2                	cmp    %eax,%edx
  800a37:	73 12                	jae    800a4b <sprintputch+0x33>
		*b->buf++ = ch;
  800a39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a3c:	8b 00                	mov    (%eax),%eax
  800a3e:	8d 48 01             	lea    0x1(%eax),%ecx
  800a41:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a44:	89 0a                	mov    %ecx,(%edx)
  800a46:	8b 55 08             	mov    0x8(%ebp),%edx
  800a49:	88 10                	mov    %dl,(%eax)
}
  800a4b:	90                   	nop
  800a4c:	5d                   	pop    %ebp
  800a4d:	c3                   	ret    

00800a4e <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a4e:	55                   	push   %ebp
  800a4f:	89 e5                	mov    %esp,%ebp
  800a51:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a54:	8b 45 08             	mov    0x8(%ebp),%eax
  800a57:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a5a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a60:	8b 45 08             	mov    0x8(%ebp),%eax
  800a63:	01 d0                	add    %edx,%eax
  800a65:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a68:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a6f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a73:	74 06                	je     800a7b <vsnprintf+0x2d>
  800a75:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a79:	7f 07                	jg     800a82 <vsnprintf+0x34>
		return -E_INVAL;
  800a7b:	b8 03 00 00 00       	mov    $0x3,%eax
  800a80:	eb 20                	jmp    800aa2 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a82:	ff 75 14             	pushl  0x14(%ebp)
  800a85:	ff 75 10             	pushl  0x10(%ebp)
  800a88:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a8b:	50                   	push   %eax
  800a8c:	68 18 0a 80 00       	push   $0x800a18
  800a91:	e8 80 fb ff ff       	call   800616 <vprintfmt>
  800a96:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a99:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a9c:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800aa2:	c9                   	leave  
  800aa3:	c3                   	ret    

00800aa4 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800aa4:	55                   	push   %ebp
  800aa5:	89 e5                	mov    %esp,%ebp
  800aa7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800aaa:	8d 45 10             	lea    0x10(%ebp),%eax
  800aad:	83 c0 04             	add    $0x4,%eax
  800ab0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ab3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ab6:	ff 75 f4             	pushl  -0xc(%ebp)
  800ab9:	50                   	push   %eax
  800aba:	ff 75 0c             	pushl  0xc(%ebp)
  800abd:	ff 75 08             	pushl  0x8(%ebp)
  800ac0:	e8 89 ff ff ff       	call   800a4e <vsnprintf>
  800ac5:	83 c4 10             	add    $0x10,%esp
  800ac8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800acb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ace:	c9                   	leave  
  800acf:	c3                   	ret    

00800ad0 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ad0:	55                   	push   %ebp
  800ad1:	89 e5                	mov    %esp,%ebp
  800ad3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ad6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800add:	eb 06                	jmp    800ae5 <strlen+0x15>
		n++;
  800adf:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ae2:	ff 45 08             	incl   0x8(%ebp)
  800ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae8:	8a 00                	mov    (%eax),%al
  800aea:	84 c0                	test   %al,%al
  800aec:	75 f1                	jne    800adf <strlen+0xf>
		n++;
	return n;
  800aee:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800af1:	c9                   	leave  
  800af2:	c3                   	ret    

00800af3 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800af3:	55                   	push   %ebp
  800af4:	89 e5                	mov    %esp,%ebp
  800af6:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800af9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b00:	eb 09                	jmp    800b0b <strnlen+0x18>
		n++;
  800b02:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b05:	ff 45 08             	incl   0x8(%ebp)
  800b08:	ff 4d 0c             	decl   0xc(%ebp)
  800b0b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b0f:	74 09                	je     800b1a <strnlen+0x27>
  800b11:	8b 45 08             	mov    0x8(%ebp),%eax
  800b14:	8a 00                	mov    (%eax),%al
  800b16:	84 c0                	test   %al,%al
  800b18:	75 e8                	jne    800b02 <strnlen+0xf>
		n++;
	return n;
  800b1a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b1d:	c9                   	leave  
  800b1e:	c3                   	ret    

00800b1f <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b1f:	55                   	push   %ebp
  800b20:	89 e5                	mov    %esp,%ebp
  800b22:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b25:	8b 45 08             	mov    0x8(%ebp),%eax
  800b28:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b2b:	90                   	nop
  800b2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2f:	8d 50 01             	lea    0x1(%eax),%edx
  800b32:	89 55 08             	mov    %edx,0x8(%ebp)
  800b35:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b38:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b3b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b3e:	8a 12                	mov    (%edx),%dl
  800b40:	88 10                	mov    %dl,(%eax)
  800b42:	8a 00                	mov    (%eax),%al
  800b44:	84 c0                	test   %al,%al
  800b46:	75 e4                	jne    800b2c <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b48:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b4b:	c9                   	leave  
  800b4c:	c3                   	ret    

00800b4d <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b4d:	55                   	push   %ebp
  800b4e:	89 e5                	mov    %esp,%ebp
  800b50:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b53:	8b 45 08             	mov    0x8(%ebp),%eax
  800b56:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b59:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b60:	eb 1f                	jmp    800b81 <strncpy+0x34>
		*dst++ = *src;
  800b62:	8b 45 08             	mov    0x8(%ebp),%eax
  800b65:	8d 50 01             	lea    0x1(%eax),%edx
  800b68:	89 55 08             	mov    %edx,0x8(%ebp)
  800b6b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b6e:	8a 12                	mov    (%edx),%dl
  800b70:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b72:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b75:	8a 00                	mov    (%eax),%al
  800b77:	84 c0                	test   %al,%al
  800b79:	74 03                	je     800b7e <strncpy+0x31>
			src++;
  800b7b:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b7e:	ff 45 fc             	incl   -0x4(%ebp)
  800b81:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b84:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b87:	72 d9                	jb     800b62 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b89:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b8c:	c9                   	leave  
  800b8d:	c3                   	ret    

00800b8e <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b8e:	55                   	push   %ebp
  800b8f:	89 e5                	mov    %esp,%ebp
  800b91:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b94:	8b 45 08             	mov    0x8(%ebp),%eax
  800b97:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b9a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b9e:	74 30                	je     800bd0 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800ba0:	eb 16                	jmp    800bb8 <strlcpy+0x2a>
			*dst++ = *src++;
  800ba2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba5:	8d 50 01             	lea    0x1(%eax),%edx
  800ba8:	89 55 08             	mov    %edx,0x8(%ebp)
  800bab:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bae:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bb1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bb4:	8a 12                	mov    (%edx),%dl
  800bb6:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800bb8:	ff 4d 10             	decl   0x10(%ebp)
  800bbb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bbf:	74 09                	je     800bca <strlcpy+0x3c>
  800bc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc4:	8a 00                	mov    (%eax),%al
  800bc6:	84 c0                	test   %al,%al
  800bc8:	75 d8                	jne    800ba2 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800bca:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcd:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800bd0:	8b 55 08             	mov    0x8(%ebp),%edx
  800bd3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bd6:	29 c2                	sub    %eax,%edx
  800bd8:	89 d0                	mov    %edx,%eax
}
  800bda:	c9                   	leave  
  800bdb:	c3                   	ret    

00800bdc <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800bdc:	55                   	push   %ebp
  800bdd:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800bdf:	eb 06                	jmp    800be7 <strcmp+0xb>
		p++, q++;
  800be1:	ff 45 08             	incl   0x8(%ebp)
  800be4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800be7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bea:	8a 00                	mov    (%eax),%al
  800bec:	84 c0                	test   %al,%al
  800bee:	74 0e                	je     800bfe <strcmp+0x22>
  800bf0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf3:	8a 10                	mov    (%eax),%dl
  800bf5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf8:	8a 00                	mov    (%eax),%al
  800bfa:	38 c2                	cmp    %al,%dl
  800bfc:	74 e3                	je     800be1 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800bfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800c01:	8a 00                	mov    (%eax),%al
  800c03:	0f b6 d0             	movzbl %al,%edx
  800c06:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c09:	8a 00                	mov    (%eax),%al
  800c0b:	0f b6 c0             	movzbl %al,%eax
  800c0e:	29 c2                	sub    %eax,%edx
  800c10:	89 d0                	mov    %edx,%eax
}
  800c12:	5d                   	pop    %ebp
  800c13:	c3                   	ret    

00800c14 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c14:	55                   	push   %ebp
  800c15:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c17:	eb 09                	jmp    800c22 <strncmp+0xe>
		n--, p++, q++;
  800c19:	ff 4d 10             	decl   0x10(%ebp)
  800c1c:	ff 45 08             	incl   0x8(%ebp)
  800c1f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c22:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c26:	74 17                	je     800c3f <strncmp+0x2b>
  800c28:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2b:	8a 00                	mov    (%eax),%al
  800c2d:	84 c0                	test   %al,%al
  800c2f:	74 0e                	je     800c3f <strncmp+0x2b>
  800c31:	8b 45 08             	mov    0x8(%ebp),%eax
  800c34:	8a 10                	mov    (%eax),%dl
  800c36:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c39:	8a 00                	mov    (%eax),%al
  800c3b:	38 c2                	cmp    %al,%dl
  800c3d:	74 da                	je     800c19 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c3f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c43:	75 07                	jne    800c4c <strncmp+0x38>
		return 0;
  800c45:	b8 00 00 00 00       	mov    $0x0,%eax
  800c4a:	eb 14                	jmp    800c60 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4f:	8a 00                	mov    (%eax),%al
  800c51:	0f b6 d0             	movzbl %al,%edx
  800c54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c57:	8a 00                	mov    (%eax),%al
  800c59:	0f b6 c0             	movzbl %al,%eax
  800c5c:	29 c2                	sub    %eax,%edx
  800c5e:	89 d0                	mov    %edx,%eax
}
  800c60:	5d                   	pop    %ebp
  800c61:	c3                   	ret    

00800c62 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c62:	55                   	push   %ebp
  800c63:	89 e5                	mov    %esp,%ebp
  800c65:	83 ec 04             	sub    $0x4,%esp
  800c68:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c6e:	eb 12                	jmp    800c82 <strchr+0x20>
		if (*s == c)
  800c70:	8b 45 08             	mov    0x8(%ebp),%eax
  800c73:	8a 00                	mov    (%eax),%al
  800c75:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c78:	75 05                	jne    800c7f <strchr+0x1d>
			return (char *) s;
  800c7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7d:	eb 11                	jmp    800c90 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c7f:	ff 45 08             	incl   0x8(%ebp)
  800c82:	8b 45 08             	mov    0x8(%ebp),%eax
  800c85:	8a 00                	mov    (%eax),%al
  800c87:	84 c0                	test   %al,%al
  800c89:	75 e5                	jne    800c70 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c8b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c90:	c9                   	leave  
  800c91:	c3                   	ret    

00800c92 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c92:	55                   	push   %ebp
  800c93:	89 e5                	mov    %esp,%ebp
  800c95:	83 ec 04             	sub    $0x4,%esp
  800c98:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c9e:	eb 0d                	jmp    800cad <strfind+0x1b>
		if (*s == c)
  800ca0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca3:	8a 00                	mov    (%eax),%al
  800ca5:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ca8:	74 0e                	je     800cb8 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800caa:	ff 45 08             	incl   0x8(%ebp)
  800cad:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb0:	8a 00                	mov    (%eax),%al
  800cb2:	84 c0                	test   %al,%al
  800cb4:	75 ea                	jne    800ca0 <strfind+0xe>
  800cb6:	eb 01                	jmp    800cb9 <strfind+0x27>
		if (*s == c)
			break;
  800cb8:	90                   	nop
	return (char *) s;
  800cb9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800cbc:	c9                   	leave  
  800cbd:	c3                   	ret    

00800cbe <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800cbe:	55                   	push   %ebp
  800cbf:	89 e5                	mov    %esp,%ebp
  800cc1:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800cc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800cca:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800cce:	76 63                	jbe    800d33 <memset+0x75>
		uint64 data_block = c;
  800cd0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd3:	99                   	cltd   
  800cd4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cd7:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800cda:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cdd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ce0:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800ce4:	c1 e0 08             	shl    $0x8,%eax
  800ce7:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cea:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ced:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cf0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cf3:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800cf7:	c1 e0 10             	shl    $0x10,%eax
  800cfa:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cfd:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d03:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d06:	89 c2                	mov    %eax,%edx
  800d08:	b8 00 00 00 00       	mov    $0x0,%eax
  800d0d:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d10:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d13:	eb 18                	jmp    800d2d <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d15:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d18:	8d 41 08             	lea    0x8(%ecx),%eax
  800d1b:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d21:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d24:	89 01                	mov    %eax,(%ecx)
  800d26:	89 51 04             	mov    %edx,0x4(%ecx)
  800d29:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d2d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d31:	77 e2                	ja     800d15 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d33:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d37:	74 23                	je     800d5c <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d39:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d3c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d3f:	eb 0e                	jmp    800d4f <memset+0x91>
			*p8++ = (uint8)c;
  800d41:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d44:	8d 50 01             	lea    0x1(%eax),%edx
  800d47:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d4a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d4d:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d4f:	8b 45 10             	mov    0x10(%ebp),%eax
  800d52:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d55:	89 55 10             	mov    %edx,0x10(%ebp)
  800d58:	85 c0                	test   %eax,%eax
  800d5a:	75 e5                	jne    800d41 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d5c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d5f:	c9                   	leave  
  800d60:	c3                   	ret    

00800d61 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d61:	55                   	push   %ebp
  800d62:	89 e5                	mov    %esp,%ebp
  800d64:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d6a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d70:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d73:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d77:	76 24                	jbe    800d9d <memcpy+0x3c>
		while(n >= 8){
  800d79:	eb 1c                	jmp    800d97 <memcpy+0x36>
			*d64 = *s64;
  800d7b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d7e:	8b 50 04             	mov    0x4(%eax),%edx
  800d81:	8b 00                	mov    (%eax),%eax
  800d83:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d86:	89 01                	mov    %eax,(%ecx)
  800d88:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d8b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d8f:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d93:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d97:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d9b:	77 de                	ja     800d7b <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d9d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800da1:	74 31                	je     800dd4 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800da3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800da6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800da9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dac:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800daf:	eb 16                	jmp    800dc7 <memcpy+0x66>
			*d8++ = *s8++;
  800db1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800db4:	8d 50 01             	lea    0x1(%eax),%edx
  800db7:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800dba:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dbd:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dc0:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800dc3:	8a 12                	mov    (%edx),%dl
  800dc5:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800dc7:	8b 45 10             	mov    0x10(%ebp),%eax
  800dca:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dcd:	89 55 10             	mov    %edx,0x10(%ebp)
  800dd0:	85 c0                	test   %eax,%eax
  800dd2:	75 dd                	jne    800db1 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800dd4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800dd7:	c9                   	leave  
  800dd8:	c3                   	ret    

00800dd9 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800dd9:	55                   	push   %ebp
  800dda:	89 e5                	mov    %esp,%ebp
  800ddc:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800ddf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800de5:	8b 45 08             	mov    0x8(%ebp),%eax
  800de8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800deb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dee:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800df1:	73 50                	jae    800e43 <memmove+0x6a>
  800df3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800df6:	8b 45 10             	mov    0x10(%ebp),%eax
  800df9:	01 d0                	add    %edx,%eax
  800dfb:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800dfe:	76 43                	jbe    800e43 <memmove+0x6a>
		s += n;
  800e00:	8b 45 10             	mov    0x10(%ebp),%eax
  800e03:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e06:	8b 45 10             	mov    0x10(%ebp),%eax
  800e09:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e0c:	eb 10                	jmp    800e1e <memmove+0x45>
			*--d = *--s;
  800e0e:	ff 4d f8             	decl   -0x8(%ebp)
  800e11:	ff 4d fc             	decl   -0x4(%ebp)
  800e14:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e17:	8a 10                	mov    (%eax),%dl
  800e19:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e1c:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e1e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e21:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e24:	89 55 10             	mov    %edx,0x10(%ebp)
  800e27:	85 c0                	test   %eax,%eax
  800e29:	75 e3                	jne    800e0e <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e2b:	eb 23                	jmp    800e50 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e2d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e30:	8d 50 01             	lea    0x1(%eax),%edx
  800e33:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e36:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e39:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e3c:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e3f:	8a 12                	mov    (%edx),%dl
  800e41:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e43:	8b 45 10             	mov    0x10(%ebp),%eax
  800e46:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e49:	89 55 10             	mov    %edx,0x10(%ebp)
  800e4c:	85 c0                	test   %eax,%eax
  800e4e:	75 dd                	jne    800e2d <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e50:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e53:	c9                   	leave  
  800e54:	c3                   	ret    

00800e55 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e55:	55                   	push   %ebp
  800e56:	89 e5                	mov    %esp,%ebp
  800e58:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e64:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e67:	eb 2a                	jmp    800e93 <memcmp+0x3e>
		if (*s1 != *s2)
  800e69:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e6c:	8a 10                	mov    (%eax),%dl
  800e6e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e71:	8a 00                	mov    (%eax),%al
  800e73:	38 c2                	cmp    %al,%dl
  800e75:	74 16                	je     800e8d <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e77:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e7a:	8a 00                	mov    (%eax),%al
  800e7c:	0f b6 d0             	movzbl %al,%edx
  800e7f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e82:	8a 00                	mov    (%eax),%al
  800e84:	0f b6 c0             	movzbl %al,%eax
  800e87:	29 c2                	sub    %eax,%edx
  800e89:	89 d0                	mov    %edx,%eax
  800e8b:	eb 18                	jmp    800ea5 <memcmp+0x50>
		s1++, s2++;
  800e8d:	ff 45 fc             	incl   -0x4(%ebp)
  800e90:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e93:	8b 45 10             	mov    0x10(%ebp),%eax
  800e96:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e99:	89 55 10             	mov    %edx,0x10(%ebp)
  800e9c:	85 c0                	test   %eax,%eax
  800e9e:	75 c9                	jne    800e69 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800ea0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ea5:	c9                   	leave  
  800ea6:	c3                   	ret    

00800ea7 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800ea7:	55                   	push   %ebp
  800ea8:	89 e5                	mov    %esp,%ebp
  800eaa:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800ead:	8b 55 08             	mov    0x8(%ebp),%edx
  800eb0:	8b 45 10             	mov    0x10(%ebp),%eax
  800eb3:	01 d0                	add    %edx,%eax
  800eb5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800eb8:	eb 15                	jmp    800ecf <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800eba:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebd:	8a 00                	mov    (%eax),%al
  800ebf:	0f b6 d0             	movzbl %al,%edx
  800ec2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec5:	0f b6 c0             	movzbl %al,%eax
  800ec8:	39 c2                	cmp    %eax,%edx
  800eca:	74 0d                	je     800ed9 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800ecc:	ff 45 08             	incl   0x8(%ebp)
  800ecf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800ed5:	72 e3                	jb     800eba <memfind+0x13>
  800ed7:	eb 01                	jmp    800eda <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800ed9:	90                   	nop
	return (void *) s;
  800eda:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800edd:	c9                   	leave  
  800ede:	c3                   	ret    

00800edf <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800edf:	55                   	push   %ebp
  800ee0:	89 e5                	mov    %esp,%ebp
  800ee2:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800ee5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800eec:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800ef3:	eb 03                	jmp    800ef8 <strtol+0x19>
		s++;
  800ef5:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800ef8:	8b 45 08             	mov    0x8(%ebp),%eax
  800efb:	8a 00                	mov    (%eax),%al
  800efd:	3c 20                	cmp    $0x20,%al
  800eff:	74 f4                	je     800ef5 <strtol+0x16>
  800f01:	8b 45 08             	mov    0x8(%ebp),%eax
  800f04:	8a 00                	mov    (%eax),%al
  800f06:	3c 09                	cmp    $0x9,%al
  800f08:	74 eb                	je     800ef5 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0d:	8a 00                	mov    (%eax),%al
  800f0f:	3c 2b                	cmp    $0x2b,%al
  800f11:	75 05                	jne    800f18 <strtol+0x39>
		s++;
  800f13:	ff 45 08             	incl   0x8(%ebp)
  800f16:	eb 13                	jmp    800f2b <strtol+0x4c>
	else if (*s == '-')
  800f18:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1b:	8a 00                	mov    (%eax),%al
  800f1d:	3c 2d                	cmp    $0x2d,%al
  800f1f:	75 0a                	jne    800f2b <strtol+0x4c>
		s++, neg = 1;
  800f21:	ff 45 08             	incl   0x8(%ebp)
  800f24:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f2b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f2f:	74 06                	je     800f37 <strtol+0x58>
  800f31:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f35:	75 20                	jne    800f57 <strtol+0x78>
  800f37:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3a:	8a 00                	mov    (%eax),%al
  800f3c:	3c 30                	cmp    $0x30,%al
  800f3e:	75 17                	jne    800f57 <strtol+0x78>
  800f40:	8b 45 08             	mov    0x8(%ebp),%eax
  800f43:	40                   	inc    %eax
  800f44:	8a 00                	mov    (%eax),%al
  800f46:	3c 78                	cmp    $0x78,%al
  800f48:	75 0d                	jne    800f57 <strtol+0x78>
		s += 2, base = 16;
  800f4a:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f4e:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f55:	eb 28                	jmp    800f7f <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f57:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f5b:	75 15                	jne    800f72 <strtol+0x93>
  800f5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f60:	8a 00                	mov    (%eax),%al
  800f62:	3c 30                	cmp    $0x30,%al
  800f64:	75 0c                	jne    800f72 <strtol+0x93>
		s++, base = 8;
  800f66:	ff 45 08             	incl   0x8(%ebp)
  800f69:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f70:	eb 0d                	jmp    800f7f <strtol+0xa0>
	else if (base == 0)
  800f72:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f76:	75 07                	jne    800f7f <strtol+0xa0>
		base = 10;
  800f78:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f82:	8a 00                	mov    (%eax),%al
  800f84:	3c 2f                	cmp    $0x2f,%al
  800f86:	7e 19                	jle    800fa1 <strtol+0xc2>
  800f88:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8b:	8a 00                	mov    (%eax),%al
  800f8d:	3c 39                	cmp    $0x39,%al
  800f8f:	7f 10                	jg     800fa1 <strtol+0xc2>
			dig = *s - '0';
  800f91:	8b 45 08             	mov    0x8(%ebp),%eax
  800f94:	8a 00                	mov    (%eax),%al
  800f96:	0f be c0             	movsbl %al,%eax
  800f99:	83 e8 30             	sub    $0x30,%eax
  800f9c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f9f:	eb 42                	jmp    800fe3 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800fa1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa4:	8a 00                	mov    (%eax),%al
  800fa6:	3c 60                	cmp    $0x60,%al
  800fa8:	7e 19                	jle    800fc3 <strtol+0xe4>
  800faa:	8b 45 08             	mov    0x8(%ebp),%eax
  800fad:	8a 00                	mov    (%eax),%al
  800faf:	3c 7a                	cmp    $0x7a,%al
  800fb1:	7f 10                	jg     800fc3 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800fb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb6:	8a 00                	mov    (%eax),%al
  800fb8:	0f be c0             	movsbl %al,%eax
  800fbb:	83 e8 57             	sub    $0x57,%eax
  800fbe:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fc1:	eb 20                	jmp    800fe3 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc6:	8a 00                	mov    (%eax),%al
  800fc8:	3c 40                	cmp    $0x40,%al
  800fca:	7e 39                	jle    801005 <strtol+0x126>
  800fcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcf:	8a 00                	mov    (%eax),%al
  800fd1:	3c 5a                	cmp    $0x5a,%al
  800fd3:	7f 30                	jg     801005 <strtol+0x126>
			dig = *s - 'A' + 10;
  800fd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd8:	8a 00                	mov    (%eax),%al
  800fda:	0f be c0             	movsbl %al,%eax
  800fdd:	83 e8 37             	sub    $0x37,%eax
  800fe0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800fe3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fe6:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fe9:	7d 19                	jge    801004 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800feb:	ff 45 08             	incl   0x8(%ebp)
  800fee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ff1:	0f af 45 10          	imul   0x10(%ebp),%eax
  800ff5:	89 c2                	mov    %eax,%edx
  800ff7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800ffa:	01 d0                	add    %edx,%eax
  800ffc:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800fff:	e9 7b ff ff ff       	jmp    800f7f <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801004:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801005:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801009:	74 08                	je     801013 <strtol+0x134>
		*endptr = (char *) s;
  80100b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80100e:	8b 55 08             	mov    0x8(%ebp),%edx
  801011:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801013:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801017:	74 07                	je     801020 <strtol+0x141>
  801019:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101c:	f7 d8                	neg    %eax
  80101e:	eb 03                	jmp    801023 <strtol+0x144>
  801020:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801023:	c9                   	leave  
  801024:	c3                   	ret    

00801025 <ltostr>:

void
ltostr(long value, char *str)
{
  801025:	55                   	push   %ebp
  801026:	89 e5                	mov    %esp,%ebp
  801028:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80102b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801032:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801039:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80103d:	79 13                	jns    801052 <ltostr+0x2d>
	{
		neg = 1;
  80103f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801046:	8b 45 0c             	mov    0xc(%ebp),%eax
  801049:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80104c:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80104f:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801052:	8b 45 08             	mov    0x8(%ebp),%eax
  801055:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80105a:	99                   	cltd   
  80105b:	f7 f9                	idiv   %ecx
  80105d:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801060:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801063:	8d 50 01             	lea    0x1(%eax),%edx
  801066:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801069:	89 c2                	mov    %eax,%edx
  80106b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106e:	01 d0                	add    %edx,%eax
  801070:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801073:	83 c2 30             	add    $0x30,%edx
  801076:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801078:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80107b:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801080:	f7 e9                	imul   %ecx
  801082:	c1 fa 02             	sar    $0x2,%edx
  801085:	89 c8                	mov    %ecx,%eax
  801087:	c1 f8 1f             	sar    $0x1f,%eax
  80108a:	29 c2                	sub    %eax,%edx
  80108c:	89 d0                	mov    %edx,%eax
  80108e:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801091:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801095:	75 bb                	jne    801052 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801097:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80109e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010a1:	48                   	dec    %eax
  8010a2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010a5:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010a9:	74 3d                	je     8010e8 <ltostr+0xc3>
		start = 1 ;
  8010ab:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010b2:	eb 34                	jmp    8010e8 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010b4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ba:	01 d0                	add    %edx,%eax
  8010bc:	8a 00                	mov    (%eax),%al
  8010be:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8010c1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c7:	01 c2                	add    %eax,%edx
  8010c9:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8010cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010cf:	01 c8                	add    %ecx,%eax
  8010d1:	8a 00                	mov    (%eax),%al
  8010d3:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8010d5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8010d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010db:	01 c2                	add    %eax,%edx
  8010dd:	8a 45 eb             	mov    -0x15(%ebp),%al
  8010e0:	88 02                	mov    %al,(%edx)
		start++ ;
  8010e2:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8010e5:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010eb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010ee:	7c c4                	jl     8010b4 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010f0:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8010f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f6:	01 d0                	add    %edx,%eax
  8010f8:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8010fb:	90                   	nop
  8010fc:	c9                   	leave  
  8010fd:	c3                   	ret    

008010fe <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010fe:	55                   	push   %ebp
  8010ff:	89 e5                	mov    %esp,%ebp
  801101:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801104:	ff 75 08             	pushl  0x8(%ebp)
  801107:	e8 c4 f9 ff ff       	call   800ad0 <strlen>
  80110c:	83 c4 04             	add    $0x4,%esp
  80110f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801112:	ff 75 0c             	pushl  0xc(%ebp)
  801115:	e8 b6 f9 ff ff       	call   800ad0 <strlen>
  80111a:	83 c4 04             	add    $0x4,%esp
  80111d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801120:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801127:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80112e:	eb 17                	jmp    801147 <strcconcat+0x49>
		final[s] = str1[s] ;
  801130:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801133:	8b 45 10             	mov    0x10(%ebp),%eax
  801136:	01 c2                	add    %eax,%edx
  801138:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80113b:	8b 45 08             	mov    0x8(%ebp),%eax
  80113e:	01 c8                	add    %ecx,%eax
  801140:	8a 00                	mov    (%eax),%al
  801142:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801144:	ff 45 fc             	incl   -0x4(%ebp)
  801147:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80114a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80114d:	7c e1                	jl     801130 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80114f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801156:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80115d:	eb 1f                	jmp    80117e <strcconcat+0x80>
		final[s++] = str2[i] ;
  80115f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801162:	8d 50 01             	lea    0x1(%eax),%edx
  801165:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801168:	89 c2                	mov    %eax,%edx
  80116a:	8b 45 10             	mov    0x10(%ebp),%eax
  80116d:	01 c2                	add    %eax,%edx
  80116f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801172:	8b 45 0c             	mov    0xc(%ebp),%eax
  801175:	01 c8                	add    %ecx,%eax
  801177:	8a 00                	mov    (%eax),%al
  801179:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80117b:	ff 45 f8             	incl   -0x8(%ebp)
  80117e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801181:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801184:	7c d9                	jl     80115f <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801186:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801189:	8b 45 10             	mov    0x10(%ebp),%eax
  80118c:	01 d0                	add    %edx,%eax
  80118e:	c6 00 00             	movb   $0x0,(%eax)
}
  801191:	90                   	nop
  801192:	c9                   	leave  
  801193:	c3                   	ret    

00801194 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801194:	55                   	push   %ebp
  801195:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801197:	8b 45 14             	mov    0x14(%ebp),%eax
  80119a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8011a3:	8b 00                	mov    (%eax),%eax
  8011a5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8011af:	01 d0                	add    %edx,%eax
  8011b1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011b7:	eb 0c                	jmp    8011c5 <strsplit+0x31>
			*string++ = 0;
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	8d 50 01             	lea    0x1(%eax),%edx
  8011bf:	89 55 08             	mov    %edx,0x8(%ebp)
  8011c2:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c8:	8a 00                	mov    (%eax),%al
  8011ca:	84 c0                	test   %al,%al
  8011cc:	74 18                	je     8011e6 <strsplit+0x52>
  8011ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d1:	8a 00                	mov    (%eax),%al
  8011d3:	0f be c0             	movsbl %al,%eax
  8011d6:	50                   	push   %eax
  8011d7:	ff 75 0c             	pushl  0xc(%ebp)
  8011da:	e8 83 fa ff ff       	call   800c62 <strchr>
  8011df:	83 c4 08             	add    $0x8,%esp
  8011e2:	85 c0                	test   %eax,%eax
  8011e4:	75 d3                	jne    8011b9 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e9:	8a 00                	mov    (%eax),%al
  8011eb:	84 c0                	test   %al,%al
  8011ed:	74 5a                	je     801249 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f2:	8b 00                	mov    (%eax),%eax
  8011f4:	83 f8 0f             	cmp    $0xf,%eax
  8011f7:	75 07                	jne    801200 <strsplit+0x6c>
		{
			return 0;
  8011f9:	b8 00 00 00 00       	mov    $0x0,%eax
  8011fe:	eb 66                	jmp    801266 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801200:	8b 45 14             	mov    0x14(%ebp),%eax
  801203:	8b 00                	mov    (%eax),%eax
  801205:	8d 48 01             	lea    0x1(%eax),%ecx
  801208:	8b 55 14             	mov    0x14(%ebp),%edx
  80120b:	89 0a                	mov    %ecx,(%edx)
  80120d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801214:	8b 45 10             	mov    0x10(%ebp),%eax
  801217:	01 c2                	add    %eax,%edx
  801219:	8b 45 08             	mov    0x8(%ebp),%eax
  80121c:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80121e:	eb 03                	jmp    801223 <strsplit+0x8f>
			string++;
  801220:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801223:	8b 45 08             	mov    0x8(%ebp),%eax
  801226:	8a 00                	mov    (%eax),%al
  801228:	84 c0                	test   %al,%al
  80122a:	74 8b                	je     8011b7 <strsplit+0x23>
  80122c:	8b 45 08             	mov    0x8(%ebp),%eax
  80122f:	8a 00                	mov    (%eax),%al
  801231:	0f be c0             	movsbl %al,%eax
  801234:	50                   	push   %eax
  801235:	ff 75 0c             	pushl  0xc(%ebp)
  801238:	e8 25 fa ff ff       	call   800c62 <strchr>
  80123d:	83 c4 08             	add    $0x8,%esp
  801240:	85 c0                	test   %eax,%eax
  801242:	74 dc                	je     801220 <strsplit+0x8c>
			string++;
	}
  801244:	e9 6e ff ff ff       	jmp    8011b7 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801249:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80124a:	8b 45 14             	mov    0x14(%ebp),%eax
  80124d:	8b 00                	mov    (%eax),%eax
  80124f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801256:	8b 45 10             	mov    0x10(%ebp),%eax
  801259:	01 d0                	add    %edx,%eax
  80125b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801261:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801266:	c9                   	leave  
  801267:	c3                   	ret    

00801268 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801268:	55                   	push   %ebp
  801269:	89 e5                	mov    %esp,%ebp
  80126b:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80126e:	8b 45 08             	mov    0x8(%ebp),%eax
  801271:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801274:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80127b:	eb 4a                	jmp    8012c7 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80127d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801280:	8b 45 08             	mov    0x8(%ebp),%eax
  801283:	01 c2                	add    %eax,%edx
  801285:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801288:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128b:	01 c8                	add    %ecx,%eax
  80128d:	8a 00                	mov    (%eax),%al
  80128f:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801291:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801294:	8b 45 0c             	mov    0xc(%ebp),%eax
  801297:	01 d0                	add    %edx,%eax
  801299:	8a 00                	mov    (%eax),%al
  80129b:	3c 40                	cmp    $0x40,%al
  80129d:	7e 25                	jle    8012c4 <str2lower+0x5c>
  80129f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a5:	01 d0                	add    %edx,%eax
  8012a7:	8a 00                	mov    (%eax),%al
  8012a9:	3c 5a                	cmp    $0x5a,%al
  8012ab:	7f 17                	jg     8012c4 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012ad:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b3:	01 d0                	add    %edx,%eax
  8012b5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012b8:	8b 55 08             	mov    0x8(%ebp),%edx
  8012bb:	01 ca                	add    %ecx,%edx
  8012bd:	8a 12                	mov    (%edx),%dl
  8012bf:	83 c2 20             	add    $0x20,%edx
  8012c2:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8012c4:	ff 45 fc             	incl   -0x4(%ebp)
  8012c7:	ff 75 0c             	pushl  0xc(%ebp)
  8012ca:	e8 01 f8 ff ff       	call   800ad0 <strlen>
  8012cf:	83 c4 04             	add    $0x4,%esp
  8012d2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012d5:	7f a6                	jg     80127d <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8012d7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012da:	c9                   	leave  
  8012db:	c3                   	ret    

008012dc <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8012dc:	55                   	push   %ebp
  8012dd:	89 e5                	mov    %esp,%ebp
  8012df:	57                   	push   %edi
  8012e0:	56                   	push   %esi
  8012e1:	53                   	push   %ebx
  8012e2:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8012e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012eb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012ee:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8012f1:	8b 7d 18             	mov    0x18(%ebp),%edi
  8012f4:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8012f7:	cd 30                	int    $0x30
  8012f9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8012fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012ff:	83 c4 10             	add    $0x10,%esp
  801302:	5b                   	pop    %ebx
  801303:	5e                   	pop    %esi
  801304:	5f                   	pop    %edi
  801305:	5d                   	pop    %ebp
  801306:	c3                   	ret    

00801307 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801307:	55                   	push   %ebp
  801308:	89 e5                	mov    %esp,%ebp
  80130a:	83 ec 04             	sub    $0x4,%esp
  80130d:	8b 45 10             	mov    0x10(%ebp),%eax
  801310:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801313:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801316:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80131a:	8b 45 08             	mov    0x8(%ebp),%eax
  80131d:	6a 00                	push   $0x0
  80131f:	51                   	push   %ecx
  801320:	52                   	push   %edx
  801321:	ff 75 0c             	pushl  0xc(%ebp)
  801324:	50                   	push   %eax
  801325:	6a 00                	push   $0x0
  801327:	e8 b0 ff ff ff       	call   8012dc <syscall>
  80132c:	83 c4 18             	add    $0x18,%esp
}
  80132f:	90                   	nop
  801330:	c9                   	leave  
  801331:	c3                   	ret    

00801332 <sys_cgetc>:

int
sys_cgetc(void)
{
  801332:	55                   	push   %ebp
  801333:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801335:	6a 00                	push   $0x0
  801337:	6a 00                	push   $0x0
  801339:	6a 00                	push   $0x0
  80133b:	6a 00                	push   $0x0
  80133d:	6a 00                	push   $0x0
  80133f:	6a 02                	push   $0x2
  801341:	e8 96 ff ff ff       	call   8012dc <syscall>
  801346:	83 c4 18             	add    $0x18,%esp
}
  801349:	c9                   	leave  
  80134a:	c3                   	ret    

0080134b <sys_lock_cons>:

void sys_lock_cons(void)
{
  80134b:	55                   	push   %ebp
  80134c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80134e:	6a 00                	push   $0x0
  801350:	6a 00                	push   $0x0
  801352:	6a 00                	push   $0x0
  801354:	6a 00                	push   $0x0
  801356:	6a 00                	push   $0x0
  801358:	6a 03                	push   $0x3
  80135a:	e8 7d ff ff ff       	call   8012dc <syscall>
  80135f:	83 c4 18             	add    $0x18,%esp
}
  801362:	90                   	nop
  801363:	c9                   	leave  
  801364:	c3                   	ret    

00801365 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801365:	55                   	push   %ebp
  801366:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801368:	6a 00                	push   $0x0
  80136a:	6a 00                	push   $0x0
  80136c:	6a 00                	push   $0x0
  80136e:	6a 00                	push   $0x0
  801370:	6a 00                	push   $0x0
  801372:	6a 04                	push   $0x4
  801374:	e8 63 ff ff ff       	call   8012dc <syscall>
  801379:	83 c4 18             	add    $0x18,%esp
}
  80137c:	90                   	nop
  80137d:	c9                   	leave  
  80137e:	c3                   	ret    

0080137f <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80137f:	55                   	push   %ebp
  801380:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801382:	8b 55 0c             	mov    0xc(%ebp),%edx
  801385:	8b 45 08             	mov    0x8(%ebp),%eax
  801388:	6a 00                	push   $0x0
  80138a:	6a 00                	push   $0x0
  80138c:	6a 00                	push   $0x0
  80138e:	52                   	push   %edx
  80138f:	50                   	push   %eax
  801390:	6a 08                	push   $0x8
  801392:	e8 45 ff ff ff       	call   8012dc <syscall>
  801397:	83 c4 18             	add    $0x18,%esp
}
  80139a:	c9                   	leave  
  80139b:	c3                   	ret    

0080139c <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80139c:	55                   	push   %ebp
  80139d:	89 e5                	mov    %esp,%ebp
  80139f:	56                   	push   %esi
  8013a0:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013a1:	8b 75 18             	mov    0x18(%ebp),%esi
  8013a4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013a7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b0:	56                   	push   %esi
  8013b1:	53                   	push   %ebx
  8013b2:	51                   	push   %ecx
  8013b3:	52                   	push   %edx
  8013b4:	50                   	push   %eax
  8013b5:	6a 09                	push   $0x9
  8013b7:	e8 20 ff ff ff       	call   8012dc <syscall>
  8013bc:	83 c4 18             	add    $0x18,%esp
}
  8013bf:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8013c2:	5b                   	pop    %ebx
  8013c3:	5e                   	pop    %esi
  8013c4:	5d                   	pop    %ebp
  8013c5:	c3                   	ret    

008013c6 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8013c6:	55                   	push   %ebp
  8013c7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8013c9:	6a 00                	push   $0x0
  8013cb:	6a 00                	push   $0x0
  8013cd:	6a 00                	push   $0x0
  8013cf:	6a 00                	push   $0x0
  8013d1:	ff 75 08             	pushl  0x8(%ebp)
  8013d4:	6a 0a                	push   $0xa
  8013d6:	e8 01 ff ff ff       	call   8012dc <syscall>
  8013db:	83 c4 18             	add    $0x18,%esp
}
  8013de:	c9                   	leave  
  8013df:	c3                   	ret    

008013e0 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8013e0:	55                   	push   %ebp
  8013e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8013e3:	6a 00                	push   $0x0
  8013e5:	6a 00                	push   $0x0
  8013e7:	6a 00                	push   $0x0
  8013e9:	ff 75 0c             	pushl  0xc(%ebp)
  8013ec:	ff 75 08             	pushl  0x8(%ebp)
  8013ef:	6a 0b                	push   $0xb
  8013f1:	e8 e6 fe ff ff       	call   8012dc <syscall>
  8013f6:	83 c4 18             	add    $0x18,%esp
}
  8013f9:	c9                   	leave  
  8013fa:	c3                   	ret    

008013fb <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8013fb:	55                   	push   %ebp
  8013fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013fe:	6a 00                	push   $0x0
  801400:	6a 00                	push   $0x0
  801402:	6a 00                	push   $0x0
  801404:	6a 00                	push   $0x0
  801406:	6a 00                	push   $0x0
  801408:	6a 0c                	push   $0xc
  80140a:	e8 cd fe ff ff       	call   8012dc <syscall>
  80140f:	83 c4 18             	add    $0x18,%esp
}
  801412:	c9                   	leave  
  801413:	c3                   	ret    

00801414 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801414:	55                   	push   %ebp
  801415:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801417:	6a 00                	push   $0x0
  801419:	6a 00                	push   $0x0
  80141b:	6a 00                	push   $0x0
  80141d:	6a 00                	push   $0x0
  80141f:	6a 00                	push   $0x0
  801421:	6a 0d                	push   $0xd
  801423:	e8 b4 fe ff ff       	call   8012dc <syscall>
  801428:	83 c4 18             	add    $0x18,%esp
}
  80142b:	c9                   	leave  
  80142c:	c3                   	ret    

0080142d <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80142d:	55                   	push   %ebp
  80142e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801430:	6a 00                	push   $0x0
  801432:	6a 00                	push   $0x0
  801434:	6a 00                	push   $0x0
  801436:	6a 00                	push   $0x0
  801438:	6a 00                	push   $0x0
  80143a:	6a 0e                	push   $0xe
  80143c:	e8 9b fe ff ff       	call   8012dc <syscall>
  801441:	83 c4 18             	add    $0x18,%esp
}
  801444:	c9                   	leave  
  801445:	c3                   	ret    

00801446 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801446:	55                   	push   %ebp
  801447:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801449:	6a 00                	push   $0x0
  80144b:	6a 00                	push   $0x0
  80144d:	6a 00                	push   $0x0
  80144f:	6a 00                	push   $0x0
  801451:	6a 00                	push   $0x0
  801453:	6a 0f                	push   $0xf
  801455:	e8 82 fe ff ff       	call   8012dc <syscall>
  80145a:	83 c4 18             	add    $0x18,%esp
}
  80145d:	c9                   	leave  
  80145e:	c3                   	ret    

0080145f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80145f:	55                   	push   %ebp
  801460:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801462:	6a 00                	push   $0x0
  801464:	6a 00                	push   $0x0
  801466:	6a 00                	push   $0x0
  801468:	6a 00                	push   $0x0
  80146a:	ff 75 08             	pushl  0x8(%ebp)
  80146d:	6a 10                	push   $0x10
  80146f:	e8 68 fe ff ff       	call   8012dc <syscall>
  801474:	83 c4 18             	add    $0x18,%esp
}
  801477:	c9                   	leave  
  801478:	c3                   	ret    

00801479 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801479:	55                   	push   %ebp
  80147a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80147c:	6a 00                	push   $0x0
  80147e:	6a 00                	push   $0x0
  801480:	6a 00                	push   $0x0
  801482:	6a 00                	push   $0x0
  801484:	6a 00                	push   $0x0
  801486:	6a 11                	push   $0x11
  801488:	e8 4f fe ff ff       	call   8012dc <syscall>
  80148d:	83 c4 18             	add    $0x18,%esp
}
  801490:	90                   	nop
  801491:	c9                   	leave  
  801492:	c3                   	ret    

00801493 <sys_cputc>:

void
sys_cputc(const char c)
{
  801493:	55                   	push   %ebp
  801494:	89 e5                	mov    %esp,%ebp
  801496:	83 ec 04             	sub    $0x4,%esp
  801499:	8b 45 08             	mov    0x8(%ebp),%eax
  80149c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80149f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014a3:	6a 00                	push   $0x0
  8014a5:	6a 00                	push   $0x0
  8014a7:	6a 00                	push   $0x0
  8014a9:	6a 00                	push   $0x0
  8014ab:	50                   	push   %eax
  8014ac:	6a 01                	push   $0x1
  8014ae:	e8 29 fe ff ff       	call   8012dc <syscall>
  8014b3:	83 c4 18             	add    $0x18,%esp
}
  8014b6:	90                   	nop
  8014b7:	c9                   	leave  
  8014b8:	c3                   	ret    

008014b9 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8014b9:	55                   	push   %ebp
  8014ba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8014bc:	6a 00                	push   $0x0
  8014be:	6a 00                	push   $0x0
  8014c0:	6a 00                	push   $0x0
  8014c2:	6a 00                	push   $0x0
  8014c4:	6a 00                	push   $0x0
  8014c6:	6a 14                	push   $0x14
  8014c8:	e8 0f fe ff ff       	call   8012dc <syscall>
  8014cd:	83 c4 18             	add    $0x18,%esp
}
  8014d0:	90                   	nop
  8014d1:	c9                   	leave  
  8014d2:	c3                   	ret    

008014d3 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8014d3:	55                   	push   %ebp
  8014d4:	89 e5                	mov    %esp,%ebp
  8014d6:	83 ec 04             	sub    $0x4,%esp
  8014d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8014dc:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8014df:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014e2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e9:	6a 00                	push   $0x0
  8014eb:	51                   	push   %ecx
  8014ec:	52                   	push   %edx
  8014ed:	ff 75 0c             	pushl  0xc(%ebp)
  8014f0:	50                   	push   %eax
  8014f1:	6a 15                	push   $0x15
  8014f3:	e8 e4 fd ff ff       	call   8012dc <syscall>
  8014f8:	83 c4 18             	add    $0x18,%esp
}
  8014fb:	c9                   	leave  
  8014fc:	c3                   	ret    

008014fd <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014fd:	55                   	push   %ebp
  8014fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801500:	8b 55 10             	mov    0x10(%ebp),%edx
  801503:	8b 45 0c             	mov    0xc(%ebp),%eax
  801506:	6a 00                	push   $0x0
  801508:	6a 00                	push   $0x0
  80150a:	52                   	push   %edx
  80150b:	50                   	push   %eax
  80150c:	ff 75 08             	pushl  0x8(%ebp)
  80150f:	6a 16                	push   $0x16
  801511:	e8 c6 fd ff ff       	call   8012dc <syscall>
  801516:	83 c4 18             	add    $0x18,%esp
}
  801519:	c9                   	leave  
  80151a:	c3                   	ret    

0080151b <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80151b:	55                   	push   %ebp
  80151c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80151e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801521:	8b 45 08             	mov    0x8(%ebp),%eax
  801524:	6a 00                	push   $0x0
  801526:	6a 00                	push   $0x0
  801528:	6a 00                	push   $0x0
  80152a:	52                   	push   %edx
  80152b:	50                   	push   %eax
  80152c:	6a 17                	push   $0x17
  80152e:	e8 a9 fd ff ff       	call   8012dc <syscall>
  801533:	83 c4 18             	add    $0x18,%esp
}
  801536:	c9                   	leave  
  801537:	c3                   	ret    

00801538 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801538:	55                   	push   %ebp
  801539:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80153b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80153e:	8b 45 08             	mov    0x8(%ebp),%eax
  801541:	6a 00                	push   $0x0
  801543:	6a 00                	push   $0x0
  801545:	6a 00                	push   $0x0
  801547:	52                   	push   %edx
  801548:	50                   	push   %eax
  801549:	6a 18                	push   $0x18
  80154b:	e8 8c fd ff ff       	call   8012dc <syscall>
  801550:	83 c4 18             	add    $0x18,%esp
}
  801553:	c9                   	leave  
  801554:	c3                   	ret    

00801555 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801555:	55                   	push   %ebp
  801556:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801558:	8b 45 08             	mov    0x8(%ebp),%eax
  80155b:	6a 00                	push   $0x0
  80155d:	ff 75 14             	pushl  0x14(%ebp)
  801560:	ff 75 10             	pushl  0x10(%ebp)
  801563:	ff 75 0c             	pushl  0xc(%ebp)
  801566:	50                   	push   %eax
  801567:	6a 19                	push   $0x19
  801569:	e8 6e fd ff ff       	call   8012dc <syscall>
  80156e:	83 c4 18             	add    $0x18,%esp
}
  801571:	c9                   	leave  
  801572:	c3                   	ret    

00801573 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801573:	55                   	push   %ebp
  801574:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801576:	8b 45 08             	mov    0x8(%ebp),%eax
  801579:	6a 00                	push   $0x0
  80157b:	6a 00                	push   $0x0
  80157d:	6a 00                	push   $0x0
  80157f:	6a 00                	push   $0x0
  801581:	50                   	push   %eax
  801582:	6a 1a                	push   $0x1a
  801584:	e8 53 fd ff ff       	call   8012dc <syscall>
  801589:	83 c4 18             	add    $0x18,%esp
}
  80158c:	90                   	nop
  80158d:	c9                   	leave  
  80158e:	c3                   	ret    

0080158f <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80158f:	55                   	push   %ebp
  801590:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801592:	8b 45 08             	mov    0x8(%ebp),%eax
  801595:	6a 00                	push   $0x0
  801597:	6a 00                	push   $0x0
  801599:	6a 00                	push   $0x0
  80159b:	6a 00                	push   $0x0
  80159d:	50                   	push   %eax
  80159e:	6a 1b                	push   $0x1b
  8015a0:	e8 37 fd ff ff       	call   8012dc <syscall>
  8015a5:	83 c4 18             	add    $0x18,%esp
}
  8015a8:	c9                   	leave  
  8015a9:	c3                   	ret    

008015aa <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015aa:	55                   	push   %ebp
  8015ab:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015ad:	6a 00                	push   $0x0
  8015af:	6a 00                	push   $0x0
  8015b1:	6a 00                	push   $0x0
  8015b3:	6a 00                	push   $0x0
  8015b5:	6a 00                	push   $0x0
  8015b7:	6a 05                	push   $0x5
  8015b9:	e8 1e fd ff ff       	call   8012dc <syscall>
  8015be:	83 c4 18             	add    $0x18,%esp
}
  8015c1:	c9                   	leave  
  8015c2:	c3                   	ret    

008015c3 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8015c3:	55                   	push   %ebp
  8015c4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8015c6:	6a 00                	push   $0x0
  8015c8:	6a 00                	push   $0x0
  8015ca:	6a 00                	push   $0x0
  8015cc:	6a 00                	push   $0x0
  8015ce:	6a 00                	push   $0x0
  8015d0:	6a 06                	push   $0x6
  8015d2:	e8 05 fd ff ff       	call   8012dc <syscall>
  8015d7:	83 c4 18             	add    $0x18,%esp
}
  8015da:	c9                   	leave  
  8015db:	c3                   	ret    

008015dc <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8015dc:	55                   	push   %ebp
  8015dd:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8015df:	6a 00                	push   $0x0
  8015e1:	6a 00                	push   $0x0
  8015e3:	6a 00                	push   $0x0
  8015e5:	6a 00                	push   $0x0
  8015e7:	6a 00                	push   $0x0
  8015e9:	6a 07                	push   $0x7
  8015eb:	e8 ec fc ff ff       	call   8012dc <syscall>
  8015f0:	83 c4 18             	add    $0x18,%esp
}
  8015f3:	c9                   	leave  
  8015f4:	c3                   	ret    

008015f5 <sys_exit_env>:


void sys_exit_env(void)
{
  8015f5:	55                   	push   %ebp
  8015f6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8015f8:	6a 00                	push   $0x0
  8015fa:	6a 00                	push   $0x0
  8015fc:	6a 00                	push   $0x0
  8015fe:	6a 00                	push   $0x0
  801600:	6a 00                	push   $0x0
  801602:	6a 1c                	push   $0x1c
  801604:	e8 d3 fc ff ff       	call   8012dc <syscall>
  801609:	83 c4 18             	add    $0x18,%esp
}
  80160c:	90                   	nop
  80160d:	c9                   	leave  
  80160e:	c3                   	ret    

0080160f <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80160f:	55                   	push   %ebp
  801610:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	ff 75 10             	pushl  0x10(%ebp)
  801619:	ff 75 0c             	pushl  0xc(%ebp)
  80161c:	ff 75 08             	pushl  0x8(%ebp)
  80161f:	6a 13                	push   $0x13
  801621:	e8 b6 fc ff ff       	call   8012dc <syscall>
  801626:	83 c4 18             	add    $0x18,%esp
	return ;
  801629:	90                   	nop
}
  80162a:	c9                   	leave  
  80162b:	c3                   	ret    

0080162c <sys_rcr2>:
uint32 sys_rcr2()
{
  80162c:	55                   	push   %ebp
  80162d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80162f:	6a 00                	push   $0x0
  801631:	6a 00                	push   $0x0
  801633:	6a 00                	push   $0x0
  801635:	6a 00                	push   $0x0
  801637:	6a 00                	push   $0x0
  801639:	6a 1e                	push   $0x1e
  80163b:	e8 9c fc ff ff       	call   8012dc <syscall>
  801640:	83 c4 18             	add    $0x18,%esp
}
  801643:	c9                   	leave  
  801644:	c3                   	ret    

00801645 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801645:	55                   	push   %ebp
  801646:	89 e5                	mov    %esp,%ebp
  801648:	83 ec 04             	sub    $0x4,%esp
  80164b:	8b 45 08             	mov    0x8(%ebp),%eax
  80164e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801651:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801655:	6a 00                	push   $0x0
  801657:	6a 00                	push   $0x0
  801659:	6a 00                	push   $0x0
  80165b:	6a 00                	push   $0x0
  80165d:	50                   	push   %eax
  80165e:	6a 1f                	push   $0x1f
  801660:	e8 77 fc ff ff       	call   8012dc <syscall>
  801665:	83 c4 18             	add    $0x18,%esp
	return ;
  801668:	90                   	nop
}
  801669:	c9                   	leave  
  80166a:	c3                   	ret    

0080166b <rsttst>:
void rsttst()
{
  80166b:	55                   	push   %ebp
  80166c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80166e:	6a 00                	push   $0x0
  801670:	6a 00                	push   $0x0
  801672:	6a 00                	push   $0x0
  801674:	6a 00                	push   $0x0
  801676:	6a 00                	push   $0x0
  801678:	6a 21                	push   $0x21
  80167a:	e8 5d fc ff ff       	call   8012dc <syscall>
  80167f:	83 c4 18             	add    $0x18,%esp
	return ;
  801682:	90                   	nop
}
  801683:	c9                   	leave  
  801684:	c3                   	ret    

00801685 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801685:	55                   	push   %ebp
  801686:	89 e5                	mov    %esp,%ebp
  801688:	83 ec 04             	sub    $0x4,%esp
  80168b:	8b 45 14             	mov    0x14(%ebp),%eax
  80168e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801691:	8b 55 18             	mov    0x18(%ebp),%edx
  801694:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801698:	52                   	push   %edx
  801699:	50                   	push   %eax
  80169a:	ff 75 10             	pushl  0x10(%ebp)
  80169d:	ff 75 0c             	pushl  0xc(%ebp)
  8016a0:	ff 75 08             	pushl  0x8(%ebp)
  8016a3:	6a 20                	push   $0x20
  8016a5:	e8 32 fc ff ff       	call   8012dc <syscall>
  8016aa:	83 c4 18             	add    $0x18,%esp
	return ;
  8016ad:	90                   	nop
}
  8016ae:	c9                   	leave  
  8016af:	c3                   	ret    

008016b0 <chktst>:
void chktst(uint32 n)
{
  8016b0:	55                   	push   %ebp
  8016b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016b3:	6a 00                	push   $0x0
  8016b5:	6a 00                	push   $0x0
  8016b7:	6a 00                	push   $0x0
  8016b9:	6a 00                	push   $0x0
  8016bb:	ff 75 08             	pushl  0x8(%ebp)
  8016be:	6a 22                	push   $0x22
  8016c0:	e8 17 fc ff ff       	call   8012dc <syscall>
  8016c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8016c8:	90                   	nop
}
  8016c9:	c9                   	leave  
  8016ca:	c3                   	ret    

008016cb <inctst>:

void inctst()
{
  8016cb:	55                   	push   %ebp
  8016cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8016ce:	6a 00                	push   $0x0
  8016d0:	6a 00                	push   $0x0
  8016d2:	6a 00                	push   $0x0
  8016d4:	6a 00                	push   $0x0
  8016d6:	6a 00                	push   $0x0
  8016d8:	6a 23                	push   $0x23
  8016da:	e8 fd fb ff ff       	call   8012dc <syscall>
  8016df:	83 c4 18             	add    $0x18,%esp
	return ;
  8016e2:	90                   	nop
}
  8016e3:	c9                   	leave  
  8016e4:	c3                   	ret    

008016e5 <gettst>:
uint32 gettst()
{
  8016e5:	55                   	push   %ebp
  8016e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016e8:	6a 00                	push   $0x0
  8016ea:	6a 00                	push   $0x0
  8016ec:	6a 00                	push   $0x0
  8016ee:	6a 00                	push   $0x0
  8016f0:	6a 00                	push   $0x0
  8016f2:	6a 24                	push   $0x24
  8016f4:	e8 e3 fb ff ff       	call   8012dc <syscall>
  8016f9:	83 c4 18             	add    $0x18,%esp
}
  8016fc:	c9                   	leave  
  8016fd:	c3                   	ret    

008016fe <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016fe:	55                   	push   %ebp
  8016ff:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801701:	6a 00                	push   $0x0
  801703:	6a 00                	push   $0x0
  801705:	6a 00                	push   $0x0
  801707:	6a 00                	push   $0x0
  801709:	6a 00                	push   $0x0
  80170b:	6a 25                	push   $0x25
  80170d:	e8 ca fb ff ff       	call   8012dc <syscall>
  801712:	83 c4 18             	add    $0x18,%esp
  801715:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  80171a:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80171f:	c9                   	leave  
  801720:	c3                   	ret    

00801721 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801721:	55                   	push   %ebp
  801722:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801724:	8b 45 08             	mov    0x8(%ebp),%eax
  801727:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80172c:	6a 00                	push   $0x0
  80172e:	6a 00                	push   $0x0
  801730:	6a 00                	push   $0x0
  801732:	6a 00                	push   $0x0
  801734:	ff 75 08             	pushl  0x8(%ebp)
  801737:	6a 26                	push   $0x26
  801739:	e8 9e fb ff ff       	call   8012dc <syscall>
  80173e:	83 c4 18             	add    $0x18,%esp
	return ;
  801741:	90                   	nop
}
  801742:	c9                   	leave  
  801743:	c3                   	ret    

00801744 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801744:	55                   	push   %ebp
  801745:	89 e5                	mov    %esp,%ebp
  801747:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801748:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80174b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80174e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801751:	8b 45 08             	mov    0x8(%ebp),%eax
  801754:	6a 00                	push   $0x0
  801756:	53                   	push   %ebx
  801757:	51                   	push   %ecx
  801758:	52                   	push   %edx
  801759:	50                   	push   %eax
  80175a:	6a 27                	push   $0x27
  80175c:	e8 7b fb ff ff       	call   8012dc <syscall>
  801761:	83 c4 18             	add    $0x18,%esp
}
  801764:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801767:	c9                   	leave  
  801768:	c3                   	ret    

00801769 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801769:	55                   	push   %ebp
  80176a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80176c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80176f:	8b 45 08             	mov    0x8(%ebp),%eax
  801772:	6a 00                	push   $0x0
  801774:	6a 00                	push   $0x0
  801776:	6a 00                	push   $0x0
  801778:	52                   	push   %edx
  801779:	50                   	push   %eax
  80177a:	6a 28                	push   $0x28
  80177c:	e8 5b fb ff ff       	call   8012dc <syscall>
  801781:	83 c4 18             	add    $0x18,%esp
}
  801784:	c9                   	leave  
  801785:	c3                   	ret    

00801786 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801786:	55                   	push   %ebp
  801787:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801789:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80178c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80178f:	8b 45 08             	mov    0x8(%ebp),%eax
  801792:	6a 00                	push   $0x0
  801794:	51                   	push   %ecx
  801795:	ff 75 10             	pushl  0x10(%ebp)
  801798:	52                   	push   %edx
  801799:	50                   	push   %eax
  80179a:	6a 29                	push   $0x29
  80179c:	e8 3b fb ff ff       	call   8012dc <syscall>
  8017a1:	83 c4 18             	add    $0x18,%esp
}
  8017a4:	c9                   	leave  
  8017a5:	c3                   	ret    

008017a6 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017a6:	55                   	push   %ebp
  8017a7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017a9:	6a 00                	push   $0x0
  8017ab:	6a 00                	push   $0x0
  8017ad:	ff 75 10             	pushl  0x10(%ebp)
  8017b0:	ff 75 0c             	pushl  0xc(%ebp)
  8017b3:	ff 75 08             	pushl  0x8(%ebp)
  8017b6:	6a 12                	push   $0x12
  8017b8:	e8 1f fb ff ff       	call   8012dc <syscall>
  8017bd:	83 c4 18             	add    $0x18,%esp
	return ;
  8017c0:	90                   	nop
}
  8017c1:	c9                   	leave  
  8017c2:	c3                   	ret    

008017c3 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8017c3:	55                   	push   %ebp
  8017c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8017c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cc:	6a 00                	push   $0x0
  8017ce:	6a 00                	push   $0x0
  8017d0:	6a 00                	push   $0x0
  8017d2:	52                   	push   %edx
  8017d3:	50                   	push   %eax
  8017d4:	6a 2a                	push   $0x2a
  8017d6:	e8 01 fb ff ff       	call   8012dc <syscall>
  8017db:	83 c4 18             	add    $0x18,%esp
	return;
  8017de:	90                   	nop
}
  8017df:	c9                   	leave  
  8017e0:	c3                   	ret    

008017e1 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8017e1:	55                   	push   %ebp
  8017e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8017e4:	6a 00                	push   $0x0
  8017e6:	6a 00                	push   $0x0
  8017e8:	6a 00                	push   $0x0
  8017ea:	6a 00                	push   $0x0
  8017ec:	6a 00                	push   $0x0
  8017ee:	6a 2b                	push   $0x2b
  8017f0:	e8 e7 fa ff ff       	call   8012dc <syscall>
  8017f5:	83 c4 18             	add    $0x18,%esp
}
  8017f8:	c9                   	leave  
  8017f9:	c3                   	ret    

008017fa <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8017fa:	55                   	push   %ebp
  8017fb:	89 e5                	mov    %esp,%ebp
  8017fd:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801800:	83 ec 04             	sub    $0x4,%esp
  801803:	68 e8 22 80 00       	push   $0x8022e8
  801808:	68 0a 01 00 00       	push   $0x10a
  80180d:	68 f8 22 80 00       	push   $0x8022f8
  801812:	e8 38 00 00 00       	call   80184f <_panic>

00801817 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801817:	55                   	push   %ebp
  801818:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80181a:	6a 00                	push   $0x0
  80181c:	6a 00                	push   $0x0
  80181e:	6a 00                	push   $0x0
  801820:	ff 75 0c             	pushl  0xc(%ebp)
  801823:	ff 75 08             	pushl  0x8(%ebp)
  801826:	6a 33                	push   $0x33
  801828:	e8 af fa ff ff       	call   8012dc <syscall>
  80182d:	83 c4 18             	add    $0x18,%esp
	return;
  801830:	90                   	nop
}
  801831:	c9                   	leave  
  801832:	c3                   	ret    

00801833 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801833:	55                   	push   %ebp
  801834:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801836:	6a 00                	push   $0x0
  801838:	6a 00                	push   $0x0
  80183a:	6a 00                	push   $0x0
  80183c:	ff 75 0c             	pushl  0xc(%ebp)
  80183f:	ff 75 08             	pushl  0x8(%ebp)
  801842:	6a 34                	push   $0x34
  801844:	e8 93 fa ff ff       	call   8012dc <syscall>
  801849:	83 c4 18             	add    $0x18,%esp
	return ;
  80184c:	90                   	nop
}
  80184d:	c9                   	leave  
  80184e:	c3                   	ret    

0080184f <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80184f:	55                   	push   %ebp
  801850:	89 e5                	mov    %esp,%ebp
  801852:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801855:	8d 45 10             	lea    0x10(%ebp),%eax
  801858:	83 c0 04             	add    $0x4,%eax
  80185b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80185e:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801863:	85 c0                	test   %eax,%eax
  801865:	74 16                	je     80187d <_panic+0x2e>
		cprintf("%s: ", argv0);
  801867:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80186c:	83 ec 08             	sub    $0x8,%esp
  80186f:	50                   	push   %eax
  801870:	68 08 23 80 00       	push   $0x802308
  801875:	e8 7d eb ff ff       	call   8003f7 <cprintf>
  80187a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80187d:	a1 04 30 80 00       	mov    0x803004,%eax
  801882:	83 ec 0c             	sub    $0xc,%esp
  801885:	ff 75 0c             	pushl  0xc(%ebp)
  801888:	ff 75 08             	pushl  0x8(%ebp)
  80188b:	50                   	push   %eax
  80188c:	68 10 23 80 00       	push   $0x802310
  801891:	6a 74                	push   $0x74
  801893:	e8 8c eb ff ff       	call   800424 <cprintf_colored>
  801898:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80189b:	8b 45 10             	mov    0x10(%ebp),%eax
  80189e:	83 ec 08             	sub    $0x8,%esp
  8018a1:	ff 75 f4             	pushl  -0xc(%ebp)
  8018a4:	50                   	push   %eax
  8018a5:	e8 de ea ff ff       	call   800388 <vcprintf>
  8018aa:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018ad:	83 ec 08             	sub    $0x8,%esp
  8018b0:	6a 00                	push   $0x0
  8018b2:	68 38 23 80 00       	push   $0x802338
  8018b7:	e8 cc ea ff ff       	call   800388 <vcprintf>
  8018bc:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8018bf:	e8 45 ea ff ff       	call   800309 <exit>

	// should not return here
	while (1) ;
  8018c4:	eb fe                	jmp    8018c4 <_panic+0x75>

008018c6 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8018c6:	55                   	push   %ebp
  8018c7:	89 e5                	mov    %esp,%ebp
  8018c9:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8018cc:	a1 20 30 80 00       	mov    0x803020,%eax
  8018d1:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8018d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018da:	39 c2                	cmp    %eax,%edx
  8018dc:	74 14                	je     8018f2 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8018de:	83 ec 04             	sub    $0x4,%esp
  8018e1:	68 3c 23 80 00       	push   $0x80233c
  8018e6:	6a 26                	push   $0x26
  8018e8:	68 88 23 80 00       	push   $0x802388
  8018ed:	e8 5d ff ff ff       	call   80184f <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8018f2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8018f9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801900:	e9 c5 00 00 00       	jmp    8019ca <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801905:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801908:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80190f:	8b 45 08             	mov    0x8(%ebp),%eax
  801912:	01 d0                	add    %edx,%eax
  801914:	8b 00                	mov    (%eax),%eax
  801916:	85 c0                	test   %eax,%eax
  801918:	75 08                	jne    801922 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80191a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80191d:	e9 a5 00 00 00       	jmp    8019c7 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801922:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801929:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801930:	eb 69                	jmp    80199b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801932:	a1 20 30 80 00       	mov    0x803020,%eax
  801937:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80193d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801940:	89 d0                	mov    %edx,%eax
  801942:	01 c0                	add    %eax,%eax
  801944:	01 d0                	add    %edx,%eax
  801946:	c1 e0 03             	shl    $0x3,%eax
  801949:	01 c8                	add    %ecx,%eax
  80194b:	8a 40 04             	mov    0x4(%eax),%al
  80194e:	84 c0                	test   %al,%al
  801950:	75 46                	jne    801998 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801952:	a1 20 30 80 00       	mov    0x803020,%eax
  801957:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80195d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801960:	89 d0                	mov    %edx,%eax
  801962:	01 c0                	add    %eax,%eax
  801964:	01 d0                	add    %edx,%eax
  801966:	c1 e0 03             	shl    $0x3,%eax
  801969:	01 c8                	add    %ecx,%eax
  80196b:	8b 00                	mov    (%eax),%eax
  80196d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801970:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801973:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801978:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80197a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80197d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801984:	8b 45 08             	mov    0x8(%ebp),%eax
  801987:	01 c8                	add    %ecx,%eax
  801989:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80198b:	39 c2                	cmp    %eax,%edx
  80198d:	75 09                	jne    801998 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80198f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801996:	eb 15                	jmp    8019ad <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801998:	ff 45 e8             	incl   -0x18(%ebp)
  80199b:	a1 20 30 80 00       	mov    0x803020,%eax
  8019a0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8019a6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019a9:	39 c2                	cmp    %eax,%edx
  8019ab:	77 85                	ja     801932 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019ad:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019b1:	75 14                	jne    8019c7 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019b3:	83 ec 04             	sub    $0x4,%esp
  8019b6:	68 94 23 80 00       	push   $0x802394
  8019bb:	6a 3a                	push   $0x3a
  8019bd:	68 88 23 80 00       	push   $0x802388
  8019c2:	e8 88 fe ff ff       	call   80184f <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8019c7:	ff 45 f0             	incl   -0x10(%ebp)
  8019ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019cd:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8019d0:	0f 8c 2f ff ff ff    	jl     801905 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8019d6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019dd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8019e4:	eb 26                	jmp    801a0c <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8019eb:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8019f1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019f4:	89 d0                	mov    %edx,%eax
  8019f6:	01 c0                	add    %eax,%eax
  8019f8:	01 d0                	add    %edx,%eax
  8019fa:	c1 e0 03             	shl    $0x3,%eax
  8019fd:	01 c8                	add    %ecx,%eax
  8019ff:	8a 40 04             	mov    0x4(%eax),%al
  801a02:	3c 01                	cmp    $0x1,%al
  801a04:	75 03                	jne    801a09 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a06:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a09:	ff 45 e0             	incl   -0x20(%ebp)
  801a0c:	a1 20 30 80 00       	mov    0x803020,%eax
  801a11:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801a17:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a1a:	39 c2                	cmp    %eax,%edx
  801a1c:	77 c8                	ja     8019e6 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a1e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a21:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a24:	74 14                	je     801a3a <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a26:	83 ec 04             	sub    $0x4,%esp
  801a29:	68 e8 23 80 00       	push   $0x8023e8
  801a2e:	6a 44                	push   $0x44
  801a30:	68 88 23 80 00       	push   $0x802388
  801a35:	e8 15 fe ff ff       	call   80184f <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a3a:	90                   	nop
  801a3b:	c9                   	leave  
  801a3c:	c3                   	ret    
  801a3d:	66 90                	xchg   %ax,%ax
  801a3f:	90                   	nop

00801a40 <__udivdi3>:
  801a40:	55                   	push   %ebp
  801a41:	57                   	push   %edi
  801a42:	56                   	push   %esi
  801a43:	53                   	push   %ebx
  801a44:	83 ec 1c             	sub    $0x1c,%esp
  801a47:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a4b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a4f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a53:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a57:	89 ca                	mov    %ecx,%edx
  801a59:	89 f8                	mov    %edi,%eax
  801a5b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a5f:	85 f6                	test   %esi,%esi
  801a61:	75 2d                	jne    801a90 <__udivdi3+0x50>
  801a63:	39 cf                	cmp    %ecx,%edi
  801a65:	77 65                	ja     801acc <__udivdi3+0x8c>
  801a67:	89 fd                	mov    %edi,%ebp
  801a69:	85 ff                	test   %edi,%edi
  801a6b:	75 0b                	jne    801a78 <__udivdi3+0x38>
  801a6d:	b8 01 00 00 00       	mov    $0x1,%eax
  801a72:	31 d2                	xor    %edx,%edx
  801a74:	f7 f7                	div    %edi
  801a76:	89 c5                	mov    %eax,%ebp
  801a78:	31 d2                	xor    %edx,%edx
  801a7a:	89 c8                	mov    %ecx,%eax
  801a7c:	f7 f5                	div    %ebp
  801a7e:	89 c1                	mov    %eax,%ecx
  801a80:	89 d8                	mov    %ebx,%eax
  801a82:	f7 f5                	div    %ebp
  801a84:	89 cf                	mov    %ecx,%edi
  801a86:	89 fa                	mov    %edi,%edx
  801a88:	83 c4 1c             	add    $0x1c,%esp
  801a8b:	5b                   	pop    %ebx
  801a8c:	5e                   	pop    %esi
  801a8d:	5f                   	pop    %edi
  801a8e:	5d                   	pop    %ebp
  801a8f:	c3                   	ret    
  801a90:	39 ce                	cmp    %ecx,%esi
  801a92:	77 28                	ja     801abc <__udivdi3+0x7c>
  801a94:	0f bd fe             	bsr    %esi,%edi
  801a97:	83 f7 1f             	xor    $0x1f,%edi
  801a9a:	75 40                	jne    801adc <__udivdi3+0x9c>
  801a9c:	39 ce                	cmp    %ecx,%esi
  801a9e:	72 0a                	jb     801aaa <__udivdi3+0x6a>
  801aa0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801aa4:	0f 87 9e 00 00 00    	ja     801b48 <__udivdi3+0x108>
  801aaa:	b8 01 00 00 00       	mov    $0x1,%eax
  801aaf:	89 fa                	mov    %edi,%edx
  801ab1:	83 c4 1c             	add    $0x1c,%esp
  801ab4:	5b                   	pop    %ebx
  801ab5:	5e                   	pop    %esi
  801ab6:	5f                   	pop    %edi
  801ab7:	5d                   	pop    %ebp
  801ab8:	c3                   	ret    
  801ab9:	8d 76 00             	lea    0x0(%esi),%esi
  801abc:	31 ff                	xor    %edi,%edi
  801abe:	31 c0                	xor    %eax,%eax
  801ac0:	89 fa                	mov    %edi,%edx
  801ac2:	83 c4 1c             	add    $0x1c,%esp
  801ac5:	5b                   	pop    %ebx
  801ac6:	5e                   	pop    %esi
  801ac7:	5f                   	pop    %edi
  801ac8:	5d                   	pop    %ebp
  801ac9:	c3                   	ret    
  801aca:	66 90                	xchg   %ax,%ax
  801acc:	89 d8                	mov    %ebx,%eax
  801ace:	f7 f7                	div    %edi
  801ad0:	31 ff                	xor    %edi,%edi
  801ad2:	89 fa                	mov    %edi,%edx
  801ad4:	83 c4 1c             	add    $0x1c,%esp
  801ad7:	5b                   	pop    %ebx
  801ad8:	5e                   	pop    %esi
  801ad9:	5f                   	pop    %edi
  801ada:	5d                   	pop    %ebp
  801adb:	c3                   	ret    
  801adc:	bd 20 00 00 00       	mov    $0x20,%ebp
  801ae1:	89 eb                	mov    %ebp,%ebx
  801ae3:	29 fb                	sub    %edi,%ebx
  801ae5:	89 f9                	mov    %edi,%ecx
  801ae7:	d3 e6                	shl    %cl,%esi
  801ae9:	89 c5                	mov    %eax,%ebp
  801aeb:	88 d9                	mov    %bl,%cl
  801aed:	d3 ed                	shr    %cl,%ebp
  801aef:	89 e9                	mov    %ebp,%ecx
  801af1:	09 f1                	or     %esi,%ecx
  801af3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801af7:	89 f9                	mov    %edi,%ecx
  801af9:	d3 e0                	shl    %cl,%eax
  801afb:	89 c5                	mov    %eax,%ebp
  801afd:	89 d6                	mov    %edx,%esi
  801aff:	88 d9                	mov    %bl,%cl
  801b01:	d3 ee                	shr    %cl,%esi
  801b03:	89 f9                	mov    %edi,%ecx
  801b05:	d3 e2                	shl    %cl,%edx
  801b07:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b0b:	88 d9                	mov    %bl,%cl
  801b0d:	d3 e8                	shr    %cl,%eax
  801b0f:	09 c2                	or     %eax,%edx
  801b11:	89 d0                	mov    %edx,%eax
  801b13:	89 f2                	mov    %esi,%edx
  801b15:	f7 74 24 0c          	divl   0xc(%esp)
  801b19:	89 d6                	mov    %edx,%esi
  801b1b:	89 c3                	mov    %eax,%ebx
  801b1d:	f7 e5                	mul    %ebp
  801b1f:	39 d6                	cmp    %edx,%esi
  801b21:	72 19                	jb     801b3c <__udivdi3+0xfc>
  801b23:	74 0b                	je     801b30 <__udivdi3+0xf0>
  801b25:	89 d8                	mov    %ebx,%eax
  801b27:	31 ff                	xor    %edi,%edi
  801b29:	e9 58 ff ff ff       	jmp    801a86 <__udivdi3+0x46>
  801b2e:	66 90                	xchg   %ax,%ax
  801b30:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b34:	89 f9                	mov    %edi,%ecx
  801b36:	d3 e2                	shl    %cl,%edx
  801b38:	39 c2                	cmp    %eax,%edx
  801b3a:	73 e9                	jae    801b25 <__udivdi3+0xe5>
  801b3c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b3f:	31 ff                	xor    %edi,%edi
  801b41:	e9 40 ff ff ff       	jmp    801a86 <__udivdi3+0x46>
  801b46:	66 90                	xchg   %ax,%ax
  801b48:	31 c0                	xor    %eax,%eax
  801b4a:	e9 37 ff ff ff       	jmp    801a86 <__udivdi3+0x46>
  801b4f:	90                   	nop

00801b50 <__umoddi3>:
  801b50:	55                   	push   %ebp
  801b51:	57                   	push   %edi
  801b52:	56                   	push   %esi
  801b53:	53                   	push   %ebx
  801b54:	83 ec 1c             	sub    $0x1c,%esp
  801b57:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b5b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b5f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b63:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b67:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b6b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b6f:	89 f3                	mov    %esi,%ebx
  801b71:	89 fa                	mov    %edi,%edx
  801b73:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b77:	89 34 24             	mov    %esi,(%esp)
  801b7a:	85 c0                	test   %eax,%eax
  801b7c:	75 1a                	jne    801b98 <__umoddi3+0x48>
  801b7e:	39 f7                	cmp    %esi,%edi
  801b80:	0f 86 a2 00 00 00    	jbe    801c28 <__umoddi3+0xd8>
  801b86:	89 c8                	mov    %ecx,%eax
  801b88:	89 f2                	mov    %esi,%edx
  801b8a:	f7 f7                	div    %edi
  801b8c:	89 d0                	mov    %edx,%eax
  801b8e:	31 d2                	xor    %edx,%edx
  801b90:	83 c4 1c             	add    $0x1c,%esp
  801b93:	5b                   	pop    %ebx
  801b94:	5e                   	pop    %esi
  801b95:	5f                   	pop    %edi
  801b96:	5d                   	pop    %ebp
  801b97:	c3                   	ret    
  801b98:	39 f0                	cmp    %esi,%eax
  801b9a:	0f 87 ac 00 00 00    	ja     801c4c <__umoddi3+0xfc>
  801ba0:	0f bd e8             	bsr    %eax,%ebp
  801ba3:	83 f5 1f             	xor    $0x1f,%ebp
  801ba6:	0f 84 ac 00 00 00    	je     801c58 <__umoddi3+0x108>
  801bac:	bf 20 00 00 00       	mov    $0x20,%edi
  801bb1:	29 ef                	sub    %ebp,%edi
  801bb3:	89 fe                	mov    %edi,%esi
  801bb5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801bb9:	89 e9                	mov    %ebp,%ecx
  801bbb:	d3 e0                	shl    %cl,%eax
  801bbd:	89 d7                	mov    %edx,%edi
  801bbf:	89 f1                	mov    %esi,%ecx
  801bc1:	d3 ef                	shr    %cl,%edi
  801bc3:	09 c7                	or     %eax,%edi
  801bc5:	89 e9                	mov    %ebp,%ecx
  801bc7:	d3 e2                	shl    %cl,%edx
  801bc9:	89 14 24             	mov    %edx,(%esp)
  801bcc:	89 d8                	mov    %ebx,%eax
  801bce:	d3 e0                	shl    %cl,%eax
  801bd0:	89 c2                	mov    %eax,%edx
  801bd2:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bd6:	d3 e0                	shl    %cl,%eax
  801bd8:	89 44 24 04          	mov    %eax,0x4(%esp)
  801bdc:	8b 44 24 08          	mov    0x8(%esp),%eax
  801be0:	89 f1                	mov    %esi,%ecx
  801be2:	d3 e8                	shr    %cl,%eax
  801be4:	09 d0                	or     %edx,%eax
  801be6:	d3 eb                	shr    %cl,%ebx
  801be8:	89 da                	mov    %ebx,%edx
  801bea:	f7 f7                	div    %edi
  801bec:	89 d3                	mov    %edx,%ebx
  801bee:	f7 24 24             	mull   (%esp)
  801bf1:	89 c6                	mov    %eax,%esi
  801bf3:	89 d1                	mov    %edx,%ecx
  801bf5:	39 d3                	cmp    %edx,%ebx
  801bf7:	0f 82 87 00 00 00    	jb     801c84 <__umoddi3+0x134>
  801bfd:	0f 84 91 00 00 00    	je     801c94 <__umoddi3+0x144>
  801c03:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c07:	29 f2                	sub    %esi,%edx
  801c09:	19 cb                	sbb    %ecx,%ebx
  801c0b:	89 d8                	mov    %ebx,%eax
  801c0d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c11:	d3 e0                	shl    %cl,%eax
  801c13:	89 e9                	mov    %ebp,%ecx
  801c15:	d3 ea                	shr    %cl,%edx
  801c17:	09 d0                	or     %edx,%eax
  801c19:	89 e9                	mov    %ebp,%ecx
  801c1b:	d3 eb                	shr    %cl,%ebx
  801c1d:	89 da                	mov    %ebx,%edx
  801c1f:	83 c4 1c             	add    $0x1c,%esp
  801c22:	5b                   	pop    %ebx
  801c23:	5e                   	pop    %esi
  801c24:	5f                   	pop    %edi
  801c25:	5d                   	pop    %ebp
  801c26:	c3                   	ret    
  801c27:	90                   	nop
  801c28:	89 fd                	mov    %edi,%ebp
  801c2a:	85 ff                	test   %edi,%edi
  801c2c:	75 0b                	jne    801c39 <__umoddi3+0xe9>
  801c2e:	b8 01 00 00 00       	mov    $0x1,%eax
  801c33:	31 d2                	xor    %edx,%edx
  801c35:	f7 f7                	div    %edi
  801c37:	89 c5                	mov    %eax,%ebp
  801c39:	89 f0                	mov    %esi,%eax
  801c3b:	31 d2                	xor    %edx,%edx
  801c3d:	f7 f5                	div    %ebp
  801c3f:	89 c8                	mov    %ecx,%eax
  801c41:	f7 f5                	div    %ebp
  801c43:	89 d0                	mov    %edx,%eax
  801c45:	e9 44 ff ff ff       	jmp    801b8e <__umoddi3+0x3e>
  801c4a:	66 90                	xchg   %ax,%ax
  801c4c:	89 c8                	mov    %ecx,%eax
  801c4e:	89 f2                	mov    %esi,%edx
  801c50:	83 c4 1c             	add    $0x1c,%esp
  801c53:	5b                   	pop    %ebx
  801c54:	5e                   	pop    %esi
  801c55:	5f                   	pop    %edi
  801c56:	5d                   	pop    %ebp
  801c57:	c3                   	ret    
  801c58:	3b 04 24             	cmp    (%esp),%eax
  801c5b:	72 06                	jb     801c63 <__umoddi3+0x113>
  801c5d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c61:	77 0f                	ja     801c72 <__umoddi3+0x122>
  801c63:	89 f2                	mov    %esi,%edx
  801c65:	29 f9                	sub    %edi,%ecx
  801c67:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c6b:	89 14 24             	mov    %edx,(%esp)
  801c6e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c72:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c76:	8b 14 24             	mov    (%esp),%edx
  801c79:	83 c4 1c             	add    $0x1c,%esp
  801c7c:	5b                   	pop    %ebx
  801c7d:	5e                   	pop    %esi
  801c7e:	5f                   	pop    %edi
  801c7f:	5d                   	pop    %ebp
  801c80:	c3                   	ret    
  801c81:	8d 76 00             	lea    0x0(%esi),%esi
  801c84:	2b 04 24             	sub    (%esp),%eax
  801c87:	19 fa                	sbb    %edi,%edx
  801c89:	89 d1                	mov    %edx,%ecx
  801c8b:	89 c6                	mov    %eax,%esi
  801c8d:	e9 71 ff ff ff       	jmp    801c03 <__umoddi3+0xb3>
  801c92:	66 90                	xchg   %ax,%ax
  801c94:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c98:	72 ea                	jb     801c84 <__umoddi3+0x134>
  801c9a:	89 d9                	mov    %ebx,%ecx
  801c9c:	e9 62 ff ff ff       	jmp    801c03 <__umoddi3+0xb3>
