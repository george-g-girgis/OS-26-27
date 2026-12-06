
obj/user/sc_fact_recursive:     file format elf32-i386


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
  800031:	e8 ad 00 00 00       	call   8000e3 <libmain>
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
	int n=0;
  800041:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	char buff1[256];

	n = 20 ;
  800048:	c7 45 f4 14 00 00 00 	movl   $0x14,-0xc(%ebp)
	atomic_cprintf("Please enter a number: %d\n", n);
  80004f:	83 ec 08             	sub    $0x8,%esp
  800052:	ff 75 f4             	pushl  -0xc(%ebp)
  800055:	68 00 1d 80 00       	push   $0x801d00
  80005a:	e8 52 04 00 00       	call   8004b1 <atomic_cprintf>
  80005f:	83 c4 10             	add    $0x10,%esp
	int64 res = factorial(n) ;
  800062:	83 ec 0c             	sub    $0xc,%esp
  800065:	ff 75 f4             	pushl  -0xc(%ebp)
  800068:	e8 27 00 00 00       	call   800094 <factorial>
  80006d:	83 c4 10             	add    $0x10,%esp
  800070:	89 45 e8             	mov    %eax,-0x18(%ebp)
  800073:	89 55 ec             	mov    %edx,-0x14(%ebp)

	atomic_cprintf("Factorial %d = %lld\n",n, res);
  800076:	ff 75 ec             	pushl  -0x14(%ebp)
  800079:	ff 75 e8             	pushl  -0x18(%ebp)
  80007c:	ff 75 f4             	pushl  -0xc(%ebp)
  80007f:	68 1b 1d 80 00       	push   $0x801d1b
  800084:	e8 28 04 00 00       	call   8004b1 <atomic_cprintf>
  800089:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  80008c:	e8 82 16 00 00       	call   801713 <inctst>
	return;
  800091:	90                   	nop
}
  800092:	c9                   	leave  
  800093:	c3                   	ret    

00800094 <factorial>:


int64 factorial(int n)
{
  800094:	55                   	push   %ebp
  800095:	89 e5                	mov    %esp,%ebp
  800097:	57                   	push   %edi
  800098:	56                   	push   %esi
  800099:	53                   	push   %ebx
  80009a:	83 ec 0c             	sub    $0xc,%esp
	if (n <= 1)
  80009d:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  8000a1:	7f 0c                	jg     8000af <factorial+0x1b>
		return 1 ;
  8000a3:	b8 01 00 00 00       	mov    $0x1,%eax
  8000a8:	ba 00 00 00 00       	mov    $0x0,%edx
  8000ad:	eb 2c                	jmp    8000db <factorial+0x47>
	return n * factorial(n-1) ;
  8000af:	8b 45 08             	mov    0x8(%ebp),%eax
  8000b2:	89 c3                	mov    %eax,%ebx
  8000b4:	89 c6                	mov    %eax,%esi
  8000b6:	c1 fe 1f             	sar    $0x1f,%esi
  8000b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8000bc:	48                   	dec    %eax
  8000bd:	83 ec 0c             	sub    $0xc,%esp
  8000c0:	50                   	push   %eax
  8000c1:	e8 ce ff ff ff       	call   800094 <factorial>
  8000c6:	83 c4 10             	add    $0x10,%esp
  8000c9:	89 f7                	mov    %esi,%edi
  8000cb:	0f af f8             	imul   %eax,%edi
  8000ce:	89 d1                	mov    %edx,%ecx
  8000d0:	0f af cb             	imul   %ebx,%ecx
  8000d3:	01 f9                	add    %edi,%ecx
  8000d5:	f7 e3                	mul    %ebx
  8000d7:	01 d1                	add    %edx,%ecx
  8000d9:	89 ca                	mov    %ecx,%edx
}
  8000db:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000de:	5b                   	pop    %ebx
  8000df:	5e                   	pop    %esi
  8000e0:	5f                   	pop    %edi
  8000e1:	5d                   	pop    %ebp
  8000e2:	c3                   	ret    

008000e3 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000e3:	55                   	push   %ebp
  8000e4:	89 e5                	mov    %esp,%ebp
  8000e6:	57                   	push   %edi
  8000e7:	56                   	push   %esi
  8000e8:	53                   	push   %ebx
  8000e9:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000ef:	e8 17 15 00 00       	call   80160b <sys_getenvindex>
  8000f4:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000f7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000fa:	89 d0                	mov    %edx,%eax
  8000fc:	c1 e0 03             	shl    $0x3,%eax
  8000ff:	01 d0                	add    %edx,%eax
  800101:	c1 e0 05             	shl    $0x5,%eax
  800104:	01 d0                	add    %edx,%eax
  800106:	c1 e0 04             	shl    $0x4,%eax
  800109:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80010e:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800113:	a1 20 30 80 00       	mov    0x803020,%eax
  800118:	8a 40 10             	mov    0x10(%eax),%al
  80011b:	84 c0                	test   %al,%al
  80011d:	74 0d                	je     80012c <libmain+0x49>
		binaryname = myEnv->prog_name;
  80011f:	a1 20 30 80 00       	mov    0x803020,%eax
  800124:	83 c0 10             	add    $0x10,%eax
  800127:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80012c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800130:	7e 0a                	jle    80013c <libmain+0x59>
		binaryname = argv[0];
  800132:	8b 45 0c             	mov    0xc(%ebp),%eax
  800135:	8b 00                	mov    (%eax),%eax
  800137:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80013c:	83 ec 08             	sub    $0x8,%esp
  80013f:	ff 75 0c             	pushl  0xc(%ebp)
  800142:	ff 75 08             	pushl  0x8(%ebp)
  800145:	e8 ee fe ff ff       	call   800038 <_main>
  80014a:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80014d:	a1 00 30 80 00       	mov    0x803000,%eax
  800152:	85 c0                	test   %eax,%eax
  800154:	0f 84 d3 01 00 00    	je     80032d <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80015a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800160:	bb ab 1e 80 00       	mov    $0x801eab,%ebx
  800165:	ba 0e 00 00 00       	mov    $0xe,%edx
  80016a:	89 c7                	mov    %eax,%edi
  80016c:	89 de                	mov    %ebx,%esi
  80016e:	89 d1                	mov    %edx,%ecx
  800170:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800172:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800178:	b9 56 00 00 00       	mov    $0x56,%ecx
  80017d:	b0 00                	mov    $0x0,%al
  80017f:	89 d7                	mov    %edx,%edi
  800181:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800183:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80018a:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	50                   	push   %eax
  800191:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800197:	50                   	push   %eax
  800198:	e8 6e 16 00 00       	call   80180b <sys_utilities>
  80019d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001a0:	e8 ee 11 00 00       	call   801393 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001a5:	83 ec 0c             	sub    $0xc,%esp
  8001a8:	68 48 1d 80 00       	push   $0x801d48
  8001ad:	e8 8d 02 00 00       	call   80043f <cprintf>
  8001b2:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001b5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001b8:	85 c0                	test   %eax,%eax
  8001ba:	74 58                	je     800214 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001bc:	e8 68 16 00 00       	call   801829 <sys_get_optimal_num_faults>
  8001c1:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001c4:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001ca:	bb 0f 1f 80 00       	mov    $0x801f0f,%ebx
  8001cf:	ba 11 00 00 00       	mov    $0x11,%edx
  8001d4:	89 c7                	mov    %eax,%edi
  8001d6:	89 de                	mov    %ebx,%esi
  8001d8:	89 d1                	mov    %edx,%ecx
  8001da:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001dc:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001df:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001e4:	b0 00                	mov    $0x0,%al
  8001e6:	89 d7                	mov    %edx,%edi
  8001e8:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001ea:	83 ec 08             	sub    $0x8,%esp
  8001ed:	ff 75 dc             	pushl  -0x24(%ebp)
  8001f0:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001f6:	50                   	push   %eax
  8001f7:	e8 0f 16 00 00       	call   80180b <sys_utilities>
  8001fc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001ff:	83 ec 08             	sub    $0x8,%esp
  800202:	ff 75 dc             	pushl  -0x24(%ebp)
  800205:	68 70 1d 80 00       	push   $0x801d70
  80020a:	e8 30 02 00 00       	call   80043f <cprintf>
  80020f:	83 c4 10             	add    $0x10,%esp
  800212:	eb 59                	jmp    80026d <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800214:	a1 20 30 80 00       	mov    0x803020,%eax
  800219:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80021f:	a1 20 30 80 00       	mov    0x803020,%eax
  800224:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80022a:	83 ec 04             	sub    $0x4,%esp
  80022d:	52                   	push   %edx
  80022e:	50                   	push   %eax
  80022f:	68 94 1d 80 00       	push   $0x801d94
  800234:	e8 06 02 00 00       	call   80043f <cprintf>
  800239:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80023c:	a1 20 30 80 00       	mov    0x803020,%eax
  800241:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  800247:	a1 20 30 80 00       	mov    0x803020,%eax
  80024c:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  800252:	a1 20 30 80 00       	mov    0x803020,%eax
  800257:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80025d:	51                   	push   %ecx
  80025e:	52                   	push   %edx
  80025f:	50                   	push   %eax
  800260:	68 c0 1d 80 00       	push   $0x801dc0
  800265:	e8 d5 01 00 00       	call   80043f <cprintf>
  80026a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80026d:	a1 20 30 80 00       	mov    0x803020,%eax
  800272:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800278:	83 ec 08             	sub    $0x8,%esp
  80027b:	50                   	push   %eax
  80027c:	68 1d 1e 80 00       	push   $0x801e1d
  800281:	e8 b9 01 00 00       	call   80043f <cprintf>
  800286:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	68 36 1e 80 00       	push   $0x801e36
  800291:	e8 a9 01 00 00       	call   80043f <cprintf>
  800296:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800299:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002a0:	eb 28                	jmp    8002ca <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002a2:	a1 20 30 80 00       	mov    0x803020,%eax
  8002a7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002aa:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002b0:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8002b3:	83 ec 04             	sub    $0x4,%esp
  8002b6:	50                   	push   %eax
  8002b7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002ba:	68 52 1e 80 00       	push   $0x801e52
  8002bf:	e8 7b 01 00 00       	call   80043f <cprintf>
  8002c4:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002c7:	ff 45 e4             	incl   -0x1c(%ebp)
  8002ca:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002ce:	7e d2                	jle    8002a2 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002d0:	83 ec 0c             	sub    $0xc,%esp
  8002d3:	68 61 1e 80 00       	push   $0x801e61
  8002d8:	e8 62 01 00 00       	call   80043f <cprintf>
  8002dd:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002e0:	a1 20 30 80 00       	mov    0x803020,%eax
  8002e5:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002eb:	83 ec 08             	sub    $0x8,%esp
  8002ee:	50                   	push   %eax
  8002ef:	68 68 1e 80 00       	push   $0x801e68
  8002f4:	e8 46 01 00 00       	call   80043f <cprintf>
  8002f9:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002fc:	a1 20 30 80 00       	mov    0x803020,%eax
  800301:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800307:	83 ec 08             	sub    $0x8,%esp
  80030a:	50                   	push   %eax
  80030b:	68 88 1e 80 00       	push   $0x801e88
  800310:	e8 2a 01 00 00       	call   80043f <cprintf>
  800315:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800318:	83 ec 0c             	sub    $0xc,%esp
  80031b:	68 48 1d 80 00       	push   $0x801d48
  800320:	e8 1a 01 00 00       	call   80043f <cprintf>
  800325:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800328:	e8 80 10 00 00       	call   8013ad <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80032d:	e8 1f 00 00 00       	call   800351 <exit>
}
  800332:	90                   	nop
  800333:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800336:	5b                   	pop    %ebx
  800337:	5e                   	pop    %esi
  800338:	5f                   	pop    %edi
  800339:	5d                   	pop    %ebp
  80033a:	c3                   	ret    

0080033b <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80033b:	55                   	push   %ebp
  80033c:	89 e5                	mov    %esp,%ebp
  80033e:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800341:	83 ec 0c             	sub    $0xc,%esp
  800344:	6a 00                	push   $0x0
  800346:	e8 8c 12 00 00       	call   8015d7 <sys_destroy_env>
  80034b:	83 c4 10             	add    $0x10,%esp
}
  80034e:	90                   	nop
  80034f:	c9                   	leave  
  800350:	c3                   	ret    

00800351 <exit>:

void
exit(void)
{
  800351:	55                   	push   %ebp
  800352:	89 e5                	mov    %esp,%ebp
  800354:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800357:	e8 e1 12 00 00       	call   80163d <sys_exit_env>
}
  80035c:	90                   	nop
  80035d:	c9                   	leave  
  80035e:	c3                   	ret    

0080035f <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80035f:	55                   	push   %ebp
  800360:	89 e5                	mov    %esp,%ebp
  800362:	53                   	push   %ebx
  800363:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800366:	8b 45 0c             	mov    0xc(%ebp),%eax
  800369:	8b 00                	mov    (%eax),%eax
  80036b:	8d 48 01             	lea    0x1(%eax),%ecx
  80036e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800371:	89 0a                	mov    %ecx,(%edx)
  800373:	8b 55 08             	mov    0x8(%ebp),%edx
  800376:	88 d1                	mov    %dl,%cl
  800378:	8b 55 0c             	mov    0xc(%ebp),%edx
  80037b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80037f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800382:	8b 00                	mov    (%eax),%eax
  800384:	3d ff 00 00 00       	cmp    $0xff,%eax
  800389:	75 30                	jne    8003bb <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80038b:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800391:	a0 40 30 80 00       	mov    0x803040,%al
  800396:	0f b6 c0             	movzbl %al,%eax
  800399:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80039c:	8b 09                	mov    (%ecx),%ecx
  80039e:	89 cb                	mov    %ecx,%ebx
  8003a0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003a3:	83 c1 08             	add    $0x8,%ecx
  8003a6:	52                   	push   %edx
  8003a7:	50                   	push   %eax
  8003a8:	53                   	push   %ebx
  8003a9:	51                   	push   %ecx
  8003aa:	e8 a0 0f 00 00       	call   80134f <sys_cputs>
  8003af:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8003b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003be:	8b 40 04             	mov    0x4(%eax),%eax
  8003c1:	8d 50 01             	lea    0x1(%eax),%edx
  8003c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c7:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003ca:	90                   	nop
  8003cb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003ce:	c9                   	leave  
  8003cf:	c3                   	ret    

008003d0 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003d0:	55                   	push   %ebp
  8003d1:	89 e5                	mov    %esp,%ebp
  8003d3:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003d9:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003e0:	00 00 00 
	b.cnt = 0;
  8003e3:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003ea:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003ed:	ff 75 0c             	pushl  0xc(%ebp)
  8003f0:	ff 75 08             	pushl  0x8(%ebp)
  8003f3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003f9:	50                   	push   %eax
  8003fa:	68 5f 03 80 00       	push   $0x80035f
  8003ff:	e8 5a 02 00 00       	call   80065e <vprintfmt>
  800404:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800407:	8b 15 28 31 80 00    	mov    0x803128,%edx
  80040d:	a0 40 30 80 00       	mov    0x803040,%al
  800412:	0f b6 c0             	movzbl %al,%eax
  800415:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80041b:	52                   	push   %edx
  80041c:	50                   	push   %eax
  80041d:	51                   	push   %ecx
  80041e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800424:	83 c0 08             	add    $0x8,%eax
  800427:	50                   	push   %eax
  800428:	e8 22 0f 00 00       	call   80134f <sys_cputs>
  80042d:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800430:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800437:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80043d:	c9                   	leave  
  80043e:	c3                   	ret    

0080043f <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80043f:	55                   	push   %ebp
  800440:	89 e5                	mov    %esp,%ebp
  800442:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800445:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80044c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80044f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800452:	8b 45 08             	mov    0x8(%ebp),%eax
  800455:	83 ec 08             	sub    $0x8,%esp
  800458:	ff 75 f4             	pushl  -0xc(%ebp)
  80045b:	50                   	push   %eax
  80045c:	e8 6f ff ff ff       	call   8003d0 <vcprintf>
  800461:	83 c4 10             	add    $0x10,%esp
  800464:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800467:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80046a:	c9                   	leave  
  80046b:	c3                   	ret    

0080046c <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80046c:	55                   	push   %ebp
  80046d:	89 e5                	mov    %esp,%ebp
  80046f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800472:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800479:	8b 45 08             	mov    0x8(%ebp),%eax
  80047c:	c1 e0 08             	shl    $0x8,%eax
  80047f:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  800484:	8d 45 0c             	lea    0xc(%ebp),%eax
  800487:	83 c0 04             	add    $0x4,%eax
  80048a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80048d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800490:	83 ec 08             	sub    $0x8,%esp
  800493:	ff 75 f4             	pushl  -0xc(%ebp)
  800496:	50                   	push   %eax
  800497:	e8 34 ff ff ff       	call   8003d0 <vcprintf>
  80049c:	83 c4 10             	add    $0x10,%esp
  80049f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8004a2:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  8004a9:	07 00 00 

	return cnt;
  8004ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004af:	c9                   	leave  
  8004b0:	c3                   	ret    

008004b1 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8004b1:	55                   	push   %ebp
  8004b2:	89 e5                	mov    %esp,%ebp
  8004b4:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004b7:	e8 d7 0e 00 00       	call   801393 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004bc:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004bf:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8004c5:	83 ec 08             	sub    $0x8,%esp
  8004c8:	ff 75 f4             	pushl  -0xc(%ebp)
  8004cb:	50                   	push   %eax
  8004cc:	e8 ff fe ff ff       	call   8003d0 <vcprintf>
  8004d1:	83 c4 10             	add    $0x10,%esp
  8004d4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004d7:	e8 d1 0e 00 00       	call   8013ad <sys_unlock_cons>
	return cnt;
  8004dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004df:	c9                   	leave  
  8004e0:	c3                   	ret    

008004e1 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004e1:	55                   	push   %ebp
  8004e2:	89 e5                	mov    %esp,%ebp
  8004e4:	53                   	push   %ebx
  8004e5:	83 ec 14             	sub    $0x14,%esp
  8004e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8004eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8004f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004f4:	8b 45 18             	mov    0x18(%ebp),%eax
  8004f7:	ba 00 00 00 00       	mov    $0x0,%edx
  8004fc:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004ff:	77 55                	ja     800556 <printnum+0x75>
  800501:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800504:	72 05                	jb     80050b <printnum+0x2a>
  800506:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800509:	77 4b                	ja     800556 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80050b:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80050e:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800511:	8b 45 18             	mov    0x18(%ebp),%eax
  800514:	ba 00 00 00 00       	mov    $0x0,%edx
  800519:	52                   	push   %edx
  80051a:	50                   	push   %eax
  80051b:	ff 75 f4             	pushl  -0xc(%ebp)
  80051e:	ff 75 f0             	pushl  -0x10(%ebp)
  800521:	e8 62 15 00 00       	call   801a88 <__udivdi3>
  800526:	83 c4 10             	add    $0x10,%esp
  800529:	83 ec 04             	sub    $0x4,%esp
  80052c:	ff 75 20             	pushl  0x20(%ebp)
  80052f:	53                   	push   %ebx
  800530:	ff 75 18             	pushl  0x18(%ebp)
  800533:	52                   	push   %edx
  800534:	50                   	push   %eax
  800535:	ff 75 0c             	pushl  0xc(%ebp)
  800538:	ff 75 08             	pushl  0x8(%ebp)
  80053b:	e8 a1 ff ff ff       	call   8004e1 <printnum>
  800540:	83 c4 20             	add    $0x20,%esp
  800543:	eb 1a                	jmp    80055f <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800545:	83 ec 08             	sub    $0x8,%esp
  800548:	ff 75 0c             	pushl  0xc(%ebp)
  80054b:	ff 75 20             	pushl  0x20(%ebp)
  80054e:	8b 45 08             	mov    0x8(%ebp),%eax
  800551:	ff d0                	call   *%eax
  800553:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800556:	ff 4d 1c             	decl   0x1c(%ebp)
  800559:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80055d:	7f e6                	jg     800545 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80055f:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800562:	bb 00 00 00 00       	mov    $0x0,%ebx
  800567:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80056a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80056d:	53                   	push   %ebx
  80056e:	51                   	push   %ecx
  80056f:	52                   	push   %edx
  800570:	50                   	push   %eax
  800571:	e8 22 16 00 00       	call   801b98 <__umoddi3>
  800576:	83 c4 10             	add    $0x10,%esp
  800579:	05 94 21 80 00       	add    $0x802194,%eax
  80057e:	8a 00                	mov    (%eax),%al
  800580:	0f be c0             	movsbl %al,%eax
  800583:	83 ec 08             	sub    $0x8,%esp
  800586:	ff 75 0c             	pushl  0xc(%ebp)
  800589:	50                   	push   %eax
  80058a:	8b 45 08             	mov    0x8(%ebp),%eax
  80058d:	ff d0                	call   *%eax
  80058f:	83 c4 10             	add    $0x10,%esp
}
  800592:	90                   	nop
  800593:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800596:	c9                   	leave  
  800597:	c3                   	ret    

00800598 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800598:	55                   	push   %ebp
  800599:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80059b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80059f:	7e 1c                	jle    8005bd <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8005a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a4:	8b 00                	mov    (%eax),%eax
  8005a6:	8d 50 08             	lea    0x8(%eax),%edx
  8005a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ac:	89 10                	mov    %edx,(%eax)
  8005ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b1:	8b 00                	mov    (%eax),%eax
  8005b3:	83 e8 08             	sub    $0x8,%eax
  8005b6:	8b 50 04             	mov    0x4(%eax),%edx
  8005b9:	8b 00                	mov    (%eax),%eax
  8005bb:	eb 40                	jmp    8005fd <getuint+0x65>
	else if (lflag)
  8005bd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005c1:	74 1e                	je     8005e1 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c6:	8b 00                	mov    (%eax),%eax
  8005c8:	8d 50 04             	lea    0x4(%eax),%edx
  8005cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ce:	89 10                	mov    %edx,(%eax)
  8005d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d3:	8b 00                	mov    (%eax),%eax
  8005d5:	83 e8 04             	sub    $0x4,%eax
  8005d8:	8b 00                	mov    (%eax),%eax
  8005da:	ba 00 00 00 00       	mov    $0x0,%edx
  8005df:	eb 1c                	jmp    8005fd <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e4:	8b 00                	mov    (%eax),%eax
  8005e6:	8d 50 04             	lea    0x4(%eax),%edx
  8005e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ec:	89 10                	mov    %edx,(%eax)
  8005ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f1:	8b 00                	mov    (%eax),%eax
  8005f3:	83 e8 04             	sub    $0x4,%eax
  8005f6:	8b 00                	mov    (%eax),%eax
  8005f8:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005fd:	5d                   	pop    %ebp
  8005fe:	c3                   	ret    

008005ff <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005ff:	55                   	push   %ebp
  800600:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800602:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800606:	7e 1c                	jle    800624 <getint+0x25>
		return va_arg(*ap, long long);
  800608:	8b 45 08             	mov    0x8(%ebp),%eax
  80060b:	8b 00                	mov    (%eax),%eax
  80060d:	8d 50 08             	lea    0x8(%eax),%edx
  800610:	8b 45 08             	mov    0x8(%ebp),%eax
  800613:	89 10                	mov    %edx,(%eax)
  800615:	8b 45 08             	mov    0x8(%ebp),%eax
  800618:	8b 00                	mov    (%eax),%eax
  80061a:	83 e8 08             	sub    $0x8,%eax
  80061d:	8b 50 04             	mov    0x4(%eax),%edx
  800620:	8b 00                	mov    (%eax),%eax
  800622:	eb 38                	jmp    80065c <getint+0x5d>
	else if (lflag)
  800624:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800628:	74 1a                	je     800644 <getint+0x45>
		return va_arg(*ap, long);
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
  800642:	eb 18                	jmp    80065c <getint+0x5d>
	else
		return va_arg(*ap, int);
  800644:	8b 45 08             	mov    0x8(%ebp),%eax
  800647:	8b 00                	mov    (%eax),%eax
  800649:	8d 50 04             	lea    0x4(%eax),%edx
  80064c:	8b 45 08             	mov    0x8(%ebp),%eax
  80064f:	89 10                	mov    %edx,(%eax)
  800651:	8b 45 08             	mov    0x8(%ebp),%eax
  800654:	8b 00                	mov    (%eax),%eax
  800656:	83 e8 04             	sub    $0x4,%eax
  800659:	8b 00                	mov    (%eax),%eax
  80065b:	99                   	cltd   
}
  80065c:	5d                   	pop    %ebp
  80065d:	c3                   	ret    

0080065e <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80065e:	55                   	push   %ebp
  80065f:	89 e5                	mov    %esp,%ebp
  800661:	56                   	push   %esi
  800662:	53                   	push   %ebx
  800663:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800666:	eb 17                	jmp    80067f <vprintfmt+0x21>
			if (ch == '\0')
  800668:	85 db                	test   %ebx,%ebx
  80066a:	0f 84 c1 03 00 00    	je     800a31 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800670:	83 ec 08             	sub    $0x8,%esp
  800673:	ff 75 0c             	pushl  0xc(%ebp)
  800676:	53                   	push   %ebx
  800677:	8b 45 08             	mov    0x8(%ebp),%eax
  80067a:	ff d0                	call   *%eax
  80067c:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80067f:	8b 45 10             	mov    0x10(%ebp),%eax
  800682:	8d 50 01             	lea    0x1(%eax),%edx
  800685:	89 55 10             	mov    %edx,0x10(%ebp)
  800688:	8a 00                	mov    (%eax),%al
  80068a:	0f b6 d8             	movzbl %al,%ebx
  80068d:	83 fb 25             	cmp    $0x25,%ebx
  800690:	75 d6                	jne    800668 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800692:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800696:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80069d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8006a4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8006ab:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8006b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8006b5:	8d 50 01             	lea    0x1(%eax),%edx
  8006b8:	89 55 10             	mov    %edx,0x10(%ebp)
  8006bb:	8a 00                	mov    (%eax),%al
  8006bd:	0f b6 d8             	movzbl %al,%ebx
  8006c0:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006c3:	83 f8 5b             	cmp    $0x5b,%eax
  8006c6:	0f 87 3d 03 00 00    	ja     800a09 <vprintfmt+0x3ab>
  8006cc:	8b 04 85 b8 21 80 00 	mov    0x8021b8(,%eax,4),%eax
  8006d3:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006d5:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006d9:	eb d7                	jmp    8006b2 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006db:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006df:	eb d1                	jmp    8006b2 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006e1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006e8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006eb:	89 d0                	mov    %edx,%eax
  8006ed:	c1 e0 02             	shl    $0x2,%eax
  8006f0:	01 d0                	add    %edx,%eax
  8006f2:	01 c0                	add    %eax,%eax
  8006f4:	01 d8                	add    %ebx,%eax
  8006f6:	83 e8 30             	sub    $0x30,%eax
  8006f9:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8006ff:	8a 00                	mov    (%eax),%al
  800701:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800704:	83 fb 2f             	cmp    $0x2f,%ebx
  800707:	7e 3e                	jle    800747 <vprintfmt+0xe9>
  800709:	83 fb 39             	cmp    $0x39,%ebx
  80070c:	7f 39                	jg     800747 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80070e:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800711:	eb d5                	jmp    8006e8 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800713:	8b 45 14             	mov    0x14(%ebp),%eax
  800716:	83 c0 04             	add    $0x4,%eax
  800719:	89 45 14             	mov    %eax,0x14(%ebp)
  80071c:	8b 45 14             	mov    0x14(%ebp),%eax
  80071f:	83 e8 04             	sub    $0x4,%eax
  800722:	8b 00                	mov    (%eax),%eax
  800724:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800727:	eb 1f                	jmp    800748 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800729:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80072d:	79 83                	jns    8006b2 <vprintfmt+0x54>
				width = 0;
  80072f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800736:	e9 77 ff ff ff       	jmp    8006b2 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80073b:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800742:	e9 6b ff ff ff       	jmp    8006b2 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800747:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800748:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80074c:	0f 89 60 ff ff ff    	jns    8006b2 <vprintfmt+0x54>
				width = precision, precision = -1;
  800752:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800755:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800758:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80075f:	e9 4e ff ff ff       	jmp    8006b2 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800764:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800767:	e9 46 ff ff ff       	jmp    8006b2 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80076c:	8b 45 14             	mov    0x14(%ebp),%eax
  80076f:	83 c0 04             	add    $0x4,%eax
  800772:	89 45 14             	mov    %eax,0x14(%ebp)
  800775:	8b 45 14             	mov    0x14(%ebp),%eax
  800778:	83 e8 04             	sub    $0x4,%eax
  80077b:	8b 00                	mov    (%eax),%eax
  80077d:	83 ec 08             	sub    $0x8,%esp
  800780:	ff 75 0c             	pushl  0xc(%ebp)
  800783:	50                   	push   %eax
  800784:	8b 45 08             	mov    0x8(%ebp),%eax
  800787:	ff d0                	call   *%eax
  800789:	83 c4 10             	add    $0x10,%esp
			break;
  80078c:	e9 9b 02 00 00       	jmp    800a2c <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800791:	8b 45 14             	mov    0x14(%ebp),%eax
  800794:	83 c0 04             	add    $0x4,%eax
  800797:	89 45 14             	mov    %eax,0x14(%ebp)
  80079a:	8b 45 14             	mov    0x14(%ebp),%eax
  80079d:	83 e8 04             	sub    $0x4,%eax
  8007a0:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8007a2:	85 db                	test   %ebx,%ebx
  8007a4:	79 02                	jns    8007a8 <vprintfmt+0x14a>
				err = -err;
  8007a6:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8007a8:	83 fb 64             	cmp    $0x64,%ebx
  8007ab:	7f 0b                	jg     8007b8 <vprintfmt+0x15a>
  8007ad:	8b 34 9d 00 20 80 00 	mov    0x802000(,%ebx,4),%esi
  8007b4:	85 f6                	test   %esi,%esi
  8007b6:	75 19                	jne    8007d1 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007b8:	53                   	push   %ebx
  8007b9:	68 a5 21 80 00       	push   $0x8021a5
  8007be:	ff 75 0c             	pushl  0xc(%ebp)
  8007c1:	ff 75 08             	pushl  0x8(%ebp)
  8007c4:	e8 70 02 00 00       	call   800a39 <printfmt>
  8007c9:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007cc:	e9 5b 02 00 00       	jmp    800a2c <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007d1:	56                   	push   %esi
  8007d2:	68 ae 21 80 00       	push   $0x8021ae
  8007d7:	ff 75 0c             	pushl  0xc(%ebp)
  8007da:	ff 75 08             	pushl  0x8(%ebp)
  8007dd:	e8 57 02 00 00       	call   800a39 <printfmt>
  8007e2:	83 c4 10             	add    $0x10,%esp
			break;
  8007e5:	e9 42 02 00 00       	jmp    800a2c <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007ea:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ed:	83 c0 04             	add    $0x4,%eax
  8007f0:	89 45 14             	mov    %eax,0x14(%ebp)
  8007f3:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f6:	83 e8 04             	sub    $0x4,%eax
  8007f9:	8b 30                	mov    (%eax),%esi
  8007fb:	85 f6                	test   %esi,%esi
  8007fd:	75 05                	jne    800804 <vprintfmt+0x1a6>
				p = "(null)";
  8007ff:	be b1 21 80 00       	mov    $0x8021b1,%esi
			if (width > 0 && padc != '-')
  800804:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800808:	7e 6d                	jle    800877 <vprintfmt+0x219>
  80080a:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80080e:	74 67                	je     800877 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800810:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800813:	83 ec 08             	sub    $0x8,%esp
  800816:	50                   	push   %eax
  800817:	56                   	push   %esi
  800818:	e8 1e 03 00 00       	call   800b3b <strnlen>
  80081d:	83 c4 10             	add    $0x10,%esp
  800820:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800823:	eb 16                	jmp    80083b <vprintfmt+0x1dd>
					putch(padc, putdat);
  800825:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800829:	83 ec 08             	sub    $0x8,%esp
  80082c:	ff 75 0c             	pushl  0xc(%ebp)
  80082f:	50                   	push   %eax
  800830:	8b 45 08             	mov    0x8(%ebp),%eax
  800833:	ff d0                	call   *%eax
  800835:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800838:	ff 4d e4             	decl   -0x1c(%ebp)
  80083b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80083f:	7f e4                	jg     800825 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800841:	eb 34                	jmp    800877 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800843:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800847:	74 1c                	je     800865 <vprintfmt+0x207>
  800849:	83 fb 1f             	cmp    $0x1f,%ebx
  80084c:	7e 05                	jle    800853 <vprintfmt+0x1f5>
  80084e:	83 fb 7e             	cmp    $0x7e,%ebx
  800851:	7e 12                	jle    800865 <vprintfmt+0x207>
					putch('?', putdat);
  800853:	83 ec 08             	sub    $0x8,%esp
  800856:	ff 75 0c             	pushl  0xc(%ebp)
  800859:	6a 3f                	push   $0x3f
  80085b:	8b 45 08             	mov    0x8(%ebp),%eax
  80085e:	ff d0                	call   *%eax
  800860:	83 c4 10             	add    $0x10,%esp
  800863:	eb 0f                	jmp    800874 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800865:	83 ec 08             	sub    $0x8,%esp
  800868:	ff 75 0c             	pushl  0xc(%ebp)
  80086b:	53                   	push   %ebx
  80086c:	8b 45 08             	mov    0x8(%ebp),%eax
  80086f:	ff d0                	call   *%eax
  800871:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800874:	ff 4d e4             	decl   -0x1c(%ebp)
  800877:	89 f0                	mov    %esi,%eax
  800879:	8d 70 01             	lea    0x1(%eax),%esi
  80087c:	8a 00                	mov    (%eax),%al
  80087e:	0f be d8             	movsbl %al,%ebx
  800881:	85 db                	test   %ebx,%ebx
  800883:	74 24                	je     8008a9 <vprintfmt+0x24b>
  800885:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800889:	78 b8                	js     800843 <vprintfmt+0x1e5>
  80088b:	ff 4d e0             	decl   -0x20(%ebp)
  80088e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800892:	79 af                	jns    800843 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800894:	eb 13                	jmp    8008a9 <vprintfmt+0x24b>
				putch(' ', putdat);
  800896:	83 ec 08             	sub    $0x8,%esp
  800899:	ff 75 0c             	pushl  0xc(%ebp)
  80089c:	6a 20                	push   $0x20
  80089e:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a1:	ff d0                	call   *%eax
  8008a3:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008a6:	ff 4d e4             	decl   -0x1c(%ebp)
  8008a9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008ad:	7f e7                	jg     800896 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8008af:	e9 78 01 00 00       	jmp    800a2c <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8008b4:	83 ec 08             	sub    $0x8,%esp
  8008b7:	ff 75 e8             	pushl  -0x18(%ebp)
  8008ba:	8d 45 14             	lea    0x14(%ebp),%eax
  8008bd:	50                   	push   %eax
  8008be:	e8 3c fd ff ff       	call   8005ff <getint>
  8008c3:	83 c4 10             	add    $0x10,%esp
  8008c6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008c9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008cf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008d2:	85 d2                	test   %edx,%edx
  8008d4:	79 23                	jns    8008f9 <vprintfmt+0x29b>
				putch('-', putdat);
  8008d6:	83 ec 08             	sub    $0x8,%esp
  8008d9:	ff 75 0c             	pushl  0xc(%ebp)
  8008dc:	6a 2d                	push   $0x2d
  8008de:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e1:	ff d0                	call   *%eax
  8008e3:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008e9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008ec:	f7 d8                	neg    %eax
  8008ee:	83 d2 00             	adc    $0x0,%edx
  8008f1:	f7 da                	neg    %edx
  8008f3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008f6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008f9:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800900:	e9 bc 00 00 00       	jmp    8009c1 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800905:	83 ec 08             	sub    $0x8,%esp
  800908:	ff 75 e8             	pushl  -0x18(%ebp)
  80090b:	8d 45 14             	lea    0x14(%ebp),%eax
  80090e:	50                   	push   %eax
  80090f:	e8 84 fc ff ff       	call   800598 <getuint>
  800914:	83 c4 10             	add    $0x10,%esp
  800917:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80091a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80091d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800924:	e9 98 00 00 00       	jmp    8009c1 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800929:	83 ec 08             	sub    $0x8,%esp
  80092c:	ff 75 0c             	pushl  0xc(%ebp)
  80092f:	6a 58                	push   $0x58
  800931:	8b 45 08             	mov    0x8(%ebp),%eax
  800934:	ff d0                	call   *%eax
  800936:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800939:	83 ec 08             	sub    $0x8,%esp
  80093c:	ff 75 0c             	pushl  0xc(%ebp)
  80093f:	6a 58                	push   $0x58
  800941:	8b 45 08             	mov    0x8(%ebp),%eax
  800944:	ff d0                	call   *%eax
  800946:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800949:	83 ec 08             	sub    $0x8,%esp
  80094c:	ff 75 0c             	pushl  0xc(%ebp)
  80094f:	6a 58                	push   $0x58
  800951:	8b 45 08             	mov    0x8(%ebp),%eax
  800954:	ff d0                	call   *%eax
  800956:	83 c4 10             	add    $0x10,%esp
			break;
  800959:	e9 ce 00 00 00       	jmp    800a2c <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80095e:	83 ec 08             	sub    $0x8,%esp
  800961:	ff 75 0c             	pushl  0xc(%ebp)
  800964:	6a 30                	push   $0x30
  800966:	8b 45 08             	mov    0x8(%ebp),%eax
  800969:	ff d0                	call   *%eax
  80096b:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80096e:	83 ec 08             	sub    $0x8,%esp
  800971:	ff 75 0c             	pushl  0xc(%ebp)
  800974:	6a 78                	push   $0x78
  800976:	8b 45 08             	mov    0x8(%ebp),%eax
  800979:	ff d0                	call   *%eax
  80097b:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80097e:	8b 45 14             	mov    0x14(%ebp),%eax
  800981:	83 c0 04             	add    $0x4,%eax
  800984:	89 45 14             	mov    %eax,0x14(%ebp)
  800987:	8b 45 14             	mov    0x14(%ebp),%eax
  80098a:	83 e8 04             	sub    $0x4,%eax
  80098d:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80098f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800992:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800999:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8009a0:	eb 1f                	jmp    8009c1 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8009a2:	83 ec 08             	sub    $0x8,%esp
  8009a5:	ff 75 e8             	pushl  -0x18(%ebp)
  8009a8:	8d 45 14             	lea    0x14(%ebp),%eax
  8009ab:	50                   	push   %eax
  8009ac:	e8 e7 fb ff ff       	call   800598 <getuint>
  8009b1:	83 c4 10             	add    $0x10,%esp
  8009b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009b7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009ba:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009c1:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009c5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009c8:	83 ec 04             	sub    $0x4,%esp
  8009cb:	52                   	push   %edx
  8009cc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009cf:	50                   	push   %eax
  8009d0:	ff 75 f4             	pushl  -0xc(%ebp)
  8009d3:	ff 75 f0             	pushl  -0x10(%ebp)
  8009d6:	ff 75 0c             	pushl  0xc(%ebp)
  8009d9:	ff 75 08             	pushl  0x8(%ebp)
  8009dc:	e8 00 fb ff ff       	call   8004e1 <printnum>
  8009e1:	83 c4 20             	add    $0x20,%esp
			break;
  8009e4:	eb 46                	jmp    800a2c <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009e6:	83 ec 08             	sub    $0x8,%esp
  8009e9:	ff 75 0c             	pushl  0xc(%ebp)
  8009ec:	53                   	push   %ebx
  8009ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f0:	ff d0                	call   *%eax
  8009f2:	83 c4 10             	add    $0x10,%esp
			break;
  8009f5:	eb 35                	jmp    800a2c <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009f7:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009fe:	eb 2c                	jmp    800a2c <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a00:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800a07:	eb 23                	jmp    800a2c <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a09:	83 ec 08             	sub    $0x8,%esp
  800a0c:	ff 75 0c             	pushl  0xc(%ebp)
  800a0f:	6a 25                	push   $0x25
  800a11:	8b 45 08             	mov    0x8(%ebp),%eax
  800a14:	ff d0                	call   *%eax
  800a16:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a19:	ff 4d 10             	decl   0x10(%ebp)
  800a1c:	eb 03                	jmp    800a21 <vprintfmt+0x3c3>
  800a1e:	ff 4d 10             	decl   0x10(%ebp)
  800a21:	8b 45 10             	mov    0x10(%ebp),%eax
  800a24:	48                   	dec    %eax
  800a25:	8a 00                	mov    (%eax),%al
  800a27:	3c 25                	cmp    $0x25,%al
  800a29:	75 f3                	jne    800a1e <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a2b:	90                   	nop
		}
	}
  800a2c:	e9 35 fc ff ff       	jmp    800666 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a31:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a32:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a35:	5b                   	pop    %ebx
  800a36:	5e                   	pop    %esi
  800a37:	5d                   	pop    %ebp
  800a38:	c3                   	ret    

00800a39 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a39:	55                   	push   %ebp
  800a3a:	89 e5                	mov    %esp,%ebp
  800a3c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a3f:	8d 45 10             	lea    0x10(%ebp),%eax
  800a42:	83 c0 04             	add    $0x4,%eax
  800a45:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a48:	8b 45 10             	mov    0x10(%ebp),%eax
  800a4b:	ff 75 f4             	pushl  -0xc(%ebp)
  800a4e:	50                   	push   %eax
  800a4f:	ff 75 0c             	pushl  0xc(%ebp)
  800a52:	ff 75 08             	pushl  0x8(%ebp)
  800a55:	e8 04 fc ff ff       	call   80065e <vprintfmt>
  800a5a:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a5d:	90                   	nop
  800a5e:	c9                   	leave  
  800a5f:	c3                   	ret    

00800a60 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a60:	55                   	push   %ebp
  800a61:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a66:	8b 40 08             	mov    0x8(%eax),%eax
  800a69:	8d 50 01             	lea    0x1(%eax),%edx
  800a6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6f:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a72:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a75:	8b 10                	mov    (%eax),%edx
  800a77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a7a:	8b 40 04             	mov    0x4(%eax),%eax
  800a7d:	39 c2                	cmp    %eax,%edx
  800a7f:	73 12                	jae    800a93 <sprintputch+0x33>
		*b->buf++ = ch;
  800a81:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a84:	8b 00                	mov    (%eax),%eax
  800a86:	8d 48 01             	lea    0x1(%eax),%ecx
  800a89:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a8c:	89 0a                	mov    %ecx,(%edx)
  800a8e:	8b 55 08             	mov    0x8(%ebp),%edx
  800a91:	88 10                	mov    %dl,(%eax)
}
  800a93:	90                   	nop
  800a94:	5d                   	pop    %ebp
  800a95:	c3                   	ret    

00800a96 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a96:	55                   	push   %ebp
  800a97:	89 e5                	mov    %esp,%ebp
  800a99:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800aa2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa5:	8d 50 ff             	lea    -0x1(%eax),%edx
  800aa8:	8b 45 08             	mov    0x8(%ebp),%eax
  800aab:	01 d0                	add    %edx,%eax
  800aad:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ab0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ab7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800abb:	74 06                	je     800ac3 <vsnprintf+0x2d>
  800abd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ac1:	7f 07                	jg     800aca <vsnprintf+0x34>
		return -E_INVAL;
  800ac3:	b8 03 00 00 00       	mov    $0x3,%eax
  800ac8:	eb 20                	jmp    800aea <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800aca:	ff 75 14             	pushl  0x14(%ebp)
  800acd:	ff 75 10             	pushl  0x10(%ebp)
  800ad0:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ad3:	50                   	push   %eax
  800ad4:	68 60 0a 80 00       	push   $0x800a60
  800ad9:	e8 80 fb ff ff       	call   80065e <vprintfmt>
  800ade:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ae1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ae4:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ae7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800aea:	c9                   	leave  
  800aeb:	c3                   	ret    

00800aec <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800aec:	55                   	push   %ebp
  800aed:	89 e5                	mov    %esp,%ebp
  800aef:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800af2:	8d 45 10             	lea    0x10(%ebp),%eax
  800af5:	83 c0 04             	add    $0x4,%eax
  800af8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800afb:	8b 45 10             	mov    0x10(%ebp),%eax
  800afe:	ff 75 f4             	pushl  -0xc(%ebp)
  800b01:	50                   	push   %eax
  800b02:	ff 75 0c             	pushl  0xc(%ebp)
  800b05:	ff 75 08             	pushl  0x8(%ebp)
  800b08:	e8 89 ff ff ff       	call   800a96 <vsnprintf>
  800b0d:	83 c4 10             	add    $0x10,%esp
  800b10:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b13:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b16:	c9                   	leave  
  800b17:	c3                   	ret    

00800b18 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800b18:	55                   	push   %ebp
  800b19:	89 e5                	mov    %esp,%ebp
  800b1b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b1e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b25:	eb 06                	jmp    800b2d <strlen+0x15>
		n++;
  800b27:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b2a:	ff 45 08             	incl   0x8(%ebp)
  800b2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b30:	8a 00                	mov    (%eax),%al
  800b32:	84 c0                	test   %al,%al
  800b34:	75 f1                	jne    800b27 <strlen+0xf>
		n++;
	return n;
  800b36:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b39:	c9                   	leave  
  800b3a:	c3                   	ret    

00800b3b <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b3b:	55                   	push   %ebp
  800b3c:	89 e5                	mov    %esp,%ebp
  800b3e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b41:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b48:	eb 09                	jmp    800b53 <strnlen+0x18>
		n++;
  800b4a:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b4d:	ff 45 08             	incl   0x8(%ebp)
  800b50:	ff 4d 0c             	decl   0xc(%ebp)
  800b53:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b57:	74 09                	je     800b62 <strnlen+0x27>
  800b59:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5c:	8a 00                	mov    (%eax),%al
  800b5e:	84 c0                	test   %al,%al
  800b60:	75 e8                	jne    800b4a <strnlen+0xf>
		n++;
	return n;
  800b62:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b65:	c9                   	leave  
  800b66:	c3                   	ret    

00800b67 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b67:	55                   	push   %ebp
  800b68:	89 e5                	mov    %esp,%ebp
  800b6a:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b70:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b73:	90                   	nop
  800b74:	8b 45 08             	mov    0x8(%ebp),%eax
  800b77:	8d 50 01             	lea    0x1(%eax),%edx
  800b7a:	89 55 08             	mov    %edx,0x8(%ebp)
  800b7d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b80:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b83:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b86:	8a 12                	mov    (%edx),%dl
  800b88:	88 10                	mov    %dl,(%eax)
  800b8a:	8a 00                	mov    (%eax),%al
  800b8c:	84 c0                	test   %al,%al
  800b8e:	75 e4                	jne    800b74 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b90:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b93:	c9                   	leave  
  800b94:	c3                   	ret    

00800b95 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b95:	55                   	push   %ebp
  800b96:	89 e5                	mov    %esp,%ebp
  800b98:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800ba1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ba8:	eb 1f                	jmp    800bc9 <strncpy+0x34>
		*dst++ = *src;
  800baa:	8b 45 08             	mov    0x8(%ebp),%eax
  800bad:	8d 50 01             	lea    0x1(%eax),%edx
  800bb0:	89 55 08             	mov    %edx,0x8(%ebp)
  800bb3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bb6:	8a 12                	mov    (%edx),%dl
  800bb8:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800bba:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bbd:	8a 00                	mov    (%eax),%al
  800bbf:	84 c0                	test   %al,%al
  800bc1:	74 03                	je     800bc6 <strncpy+0x31>
			src++;
  800bc3:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800bc6:	ff 45 fc             	incl   -0x4(%ebp)
  800bc9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bcc:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bcf:	72 d9                	jb     800baa <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800bd1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800bd4:	c9                   	leave  
  800bd5:	c3                   	ret    

00800bd6 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800bd6:	55                   	push   %ebp
  800bd7:	89 e5                	mov    %esp,%ebp
  800bd9:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800bdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800bdf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800be2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800be6:	74 30                	je     800c18 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800be8:	eb 16                	jmp    800c00 <strlcpy+0x2a>
			*dst++ = *src++;
  800bea:	8b 45 08             	mov    0x8(%ebp),%eax
  800bed:	8d 50 01             	lea    0x1(%eax),%edx
  800bf0:	89 55 08             	mov    %edx,0x8(%ebp)
  800bf3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bf6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bf9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bfc:	8a 12                	mov    (%edx),%dl
  800bfe:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800c00:	ff 4d 10             	decl   0x10(%ebp)
  800c03:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c07:	74 09                	je     800c12 <strlcpy+0x3c>
  800c09:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0c:	8a 00                	mov    (%eax),%al
  800c0e:	84 c0                	test   %al,%al
  800c10:	75 d8                	jne    800bea <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800c12:	8b 45 08             	mov    0x8(%ebp),%eax
  800c15:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800c18:	8b 55 08             	mov    0x8(%ebp),%edx
  800c1b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c1e:	29 c2                	sub    %eax,%edx
  800c20:	89 d0                	mov    %edx,%eax
}
  800c22:	c9                   	leave  
  800c23:	c3                   	ret    

00800c24 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c24:	55                   	push   %ebp
  800c25:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c27:	eb 06                	jmp    800c2f <strcmp+0xb>
		p++, q++;
  800c29:	ff 45 08             	incl   0x8(%ebp)
  800c2c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c32:	8a 00                	mov    (%eax),%al
  800c34:	84 c0                	test   %al,%al
  800c36:	74 0e                	je     800c46 <strcmp+0x22>
  800c38:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3b:	8a 10                	mov    (%eax),%dl
  800c3d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c40:	8a 00                	mov    (%eax),%al
  800c42:	38 c2                	cmp    %al,%dl
  800c44:	74 e3                	je     800c29 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c46:	8b 45 08             	mov    0x8(%ebp),%eax
  800c49:	8a 00                	mov    (%eax),%al
  800c4b:	0f b6 d0             	movzbl %al,%edx
  800c4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c51:	8a 00                	mov    (%eax),%al
  800c53:	0f b6 c0             	movzbl %al,%eax
  800c56:	29 c2                	sub    %eax,%edx
  800c58:	89 d0                	mov    %edx,%eax
}
  800c5a:	5d                   	pop    %ebp
  800c5b:	c3                   	ret    

00800c5c <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c5c:	55                   	push   %ebp
  800c5d:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c5f:	eb 09                	jmp    800c6a <strncmp+0xe>
		n--, p++, q++;
  800c61:	ff 4d 10             	decl   0x10(%ebp)
  800c64:	ff 45 08             	incl   0x8(%ebp)
  800c67:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c6a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c6e:	74 17                	je     800c87 <strncmp+0x2b>
  800c70:	8b 45 08             	mov    0x8(%ebp),%eax
  800c73:	8a 00                	mov    (%eax),%al
  800c75:	84 c0                	test   %al,%al
  800c77:	74 0e                	je     800c87 <strncmp+0x2b>
  800c79:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7c:	8a 10                	mov    (%eax),%dl
  800c7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c81:	8a 00                	mov    (%eax),%al
  800c83:	38 c2                	cmp    %al,%dl
  800c85:	74 da                	je     800c61 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c87:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c8b:	75 07                	jne    800c94 <strncmp+0x38>
		return 0;
  800c8d:	b8 00 00 00 00       	mov    $0x0,%eax
  800c92:	eb 14                	jmp    800ca8 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c94:	8b 45 08             	mov    0x8(%ebp),%eax
  800c97:	8a 00                	mov    (%eax),%al
  800c99:	0f b6 d0             	movzbl %al,%edx
  800c9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9f:	8a 00                	mov    (%eax),%al
  800ca1:	0f b6 c0             	movzbl %al,%eax
  800ca4:	29 c2                	sub    %eax,%edx
  800ca6:	89 d0                	mov    %edx,%eax
}
  800ca8:	5d                   	pop    %ebp
  800ca9:	c3                   	ret    

00800caa <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800caa:	55                   	push   %ebp
  800cab:	89 e5                	mov    %esp,%ebp
  800cad:	83 ec 04             	sub    $0x4,%esp
  800cb0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cb6:	eb 12                	jmp    800cca <strchr+0x20>
		if (*s == c)
  800cb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbb:	8a 00                	mov    (%eax),%al
  800cbd:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cc0:	75 05                	jne    800cc7 <strchr+0x1d>
			return (char *) s;
  800cc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc5:	eb 11                	jmp    800cd8 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800cc7:	ff 45 08             	incl   0x8(%ebp)
  800cca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccd:	8a 00                	mov    (%eax),%al
  800ccf:	84 c0                	test   %al,%al
  800cd1:	75 e5                	jne    800cb8 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800cd3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800cd8:	c9                   	leave  
  800cd9:	c3                   	ret    

00800cda <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800cda:	55                   	push   %ebp
  800cdb:	89 e5                	mov    %esp,%ebp
  800cdd:	83 ec 04             	sub    $0x4,%esp
  800ce0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ce6:	eb 0d                	jmp    800cf5 <strfind+0x1b>
		if (*s == c)
  800ce8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ceb:	8a 00                	mov    (%eax),%al
  800ced:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cf0:	74 0e                	je     800d00 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800cf2:	ff 45 08             	incl   0x8(%ebp)
  800cf5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf8:	8a 00                	mov    (%eax),%al
  800cfa:	84 c0                	test   %al,%al
  800cfc:	75 ea                	jne    800ce8 <strfind+0xe>
  800cfe:	eb 01                	jmp    800d01 <strfind+0x27>
		if (*s == c)
			break;
  800d00:	90                   	nop
	return (char *) s;
  800d01:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d04:	c9                   	leave  
  800d05:	c3                   	ret    

00800d06 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800d06:	55                   	push   %ebp
  800d07:	89 e5                	mov    %esp,%ebp
  800d09:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800d0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800d12:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d16:	76 63                	jbe    800d7b <memset+0x75>
		uint64 data_block = c;
  800d18:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1b:	99                   	cltd   
  800d1c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d1f:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d22:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d25:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d28:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d2c:	c1 e0 08             	shl    $0x8,%eax
  800d2f:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d32:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d35:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d38:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d3b:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d3f:	c1 e0 10             	shl    $0x10,%eax
  800d42:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d45:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d4b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d4e:	89 c2                	mov    %eax,%edx
  800d50:	b8 00 00 00 00       	mov    $0x0,%eax
  800d55:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d58:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d5b:	eb 18                	jmp    800d75 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d5d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d60:	8d 41 08             	lea    0x8(%ecx),%eax
  800d63:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d66:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d69:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d6c:	89 01                	mov    %eax,(%ecx)
  800d6e:	89 51 04             	mov    %edx,0x4(%ecx)
  800d71:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d75:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d79:	77 e2                	ja     800d5d <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d7b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d7f:	74 23                	je     800da4 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d81:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d84:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d87:	eb 0e                	jmp    800d97 <memset+0x91>
			*p8++ = (uint8)c;
  800d89:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d8c:	8d 50 01             	lea    0x1(%eax),%edx
  800d8f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d92:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d95:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d97:	8b 45 10             	mov    0x10(%ebp),%eax
  800d9a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d9d:	89 55 10             	mov    %edx,0x10(%ebp)
  800da0:	85 c0                	test   %eax,%eax
  800da2:	75 e5                	jne    800d89 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800da4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800da7:	c9                   	leave  
  800da8:	c3                   	ret    

00800da9 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800da9:	55                   	push   %ebp
  800daa:	89 e5                	mov    %esp,%ebp
  800dac:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800daf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800db5:	8b 45 08             	mov    0x8(%ebp),%eax
  800db8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800dbb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dbf:	76 24                	jbe    800de5 <memcpy+0x3c>
		while(n >= 8){
  800dc1:	eb 1c                	jmp    800ddf <memcpy+0x36>
			*d64 = *s64;
  800dc3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dc6:	8b 50 04             	mov    0x4(%eax),%edx
  800dc9:	8b 00                	mov    (%eax),%eax
  800dcb:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800dce:	89 01                	mov    %eax,(%ecx)
  800dd0:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800dd3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800dd7:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800ddb:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800ddf:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800de3:	77 de                	ja     800dc3 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800de5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800de9:	74 31                	je     800e1c <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800deb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dee:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800df1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800df4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800df7:	eb 16                	jmp    800e0f <memcpy+0x66>
			*d8++ = *s8++;
  800df9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dfc:	8d 50 01             	lea    0x1(%eax),%edx
  800dff:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800e02:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e05:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e08:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800e0b:	8a 12                	mov    (%edx),%dl
  800e0d:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800e0f:	8b 45 10             	mov    0x10(%ebp),%eax
  800e12:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e15:	89 55 10             	mov    %edx,0x10(%ebp)
  800e18:	85 c0                	test   %eax,%eax
  800e1a:	75 dd                	jne    800df9 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e1c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e1f:	c9                   	leave  
  800e20:	c3                   	ret    

00800e21 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e21:	55                   	push   %ebp
  800e22:	89 e5                	mov    %esp,%ebp
  800e24:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e27:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e2a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e30:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e33:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e36:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e39:	73 50                	jae    800e8b <memmove+0x6a>
  800e3b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e3e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e41:	01 d0                	add    %edx,%eax
  800e43:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e46:	76 43                	jbe    800e8b <memmove+0x6a>
		s += n;
  800e48:	8b 45 10             	mov    0x10(%ebp),%eax
  800e4b:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e4e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e51:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e54:	eb 10                	jmp    800e66 <memmove+0x45>
			*--d = *--s;
  800e56:	ff 4d f8             	decl   -0x8(%ebp)
  800e59:	ff 4d fc             	decl   -0x4(%ebp)
  800e5c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e5f:	8a 10                	mov    (%eax),%dl
  800e61:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e64:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e66:	8b 45 10             	mov    0x10(%ebp),%eax
  800e69:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e6c:	89 55 10             	mov    %edx,0x10(%ebp)
  800e6f:	85 c0                	test   %eax,%eax
  800e71:	75 e3                	jne    800e56 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e73:	eb 23                	jmp    800e98 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e75:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e78:	8d 50 01             	lea    0x1(%eax),%edx
  800e7b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e7e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e81:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e84:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e87:	8a 12                	mov    (%edx),%dl
  800e89:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e8b:	8b 45 10             	mov    0x10(%ebp),%eax
  800e8e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e91:	89 55 10             	mov    %edx,0x10(%ebp)
  800e94:	85 c0                	test   %eax,%eax
  800e96:	75 dd                	jne    800e75 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e98:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e9b:	c9                   	leave  
  800e9c:	c3                   	ret    

00800e9d <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e9d:	55                   	push   %ebp
  800e9e:	89 e5                	mov    %esp,%ebp
  800ea0:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800ea3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800ea9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eac:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800eaf:	eb 2a                	jmp    800edb <memcmp+0x3e>
		if (*s1 != *s2)
  800eb1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eb4:	8a 10                	mov    (%eax),%dl
  800eb6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eb9:	8a 00                	mov    (%eax),%al
  800ebb:	38 c2                	cmp    %al,%dl
  800ebd:	74 16                	je     800ed5 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800ebf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ec2:	8a 00                	mov    (%eax),%al
  800ec4:	0f b6 d0             	movzbl %al,%edx
  800ec7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eca:	8a 00                	mov    (%eax),%al
  800ecc:	0f b6 c0             	movzbl %al,%eax
  800ecf:	29 c2                	sub    %eax,%edx
  800ed1:	89 d0                	mov    %edx,%eax
  800ed3:	eb 18                	jmp    800eed <memcmp+0x50>
		s1++, s2++;
  800ed5:	ff 45 fc             	incl   -0x4(%ebp)
  800ed8:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800edb:	8b 45 10             	mov    0x10(%ebp),%eax
  800ede:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ee1:	89 55 10             	mov    %edx,0x10(%ebp)
  800ee4:	85 c0                	test   %eax,%eax
  800ee6:	75 c9                	jne    800eb1 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800ee8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800eed:	c9                   	leave  
  800eee:	c3                   	ret    

00800eef <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800eef:	55                   	push   %ebp
  800ef0:	89 e5                	mov    %esp,%ebp
  800ef2:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800ef5:	8b 55 08             	mov    0x8(%ebp),%edx
  800ef8:	8b 45 10             	mov    0x10(%ebp),%eax
  800efb:	01 d0                	add    %edx,%eax
  800efd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800f00:	eb 15                	jmp    800f17 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800f02:	8b 45 08             	mov    0x8(%ebp),%eax
  800f05:	8a 00                	mov    (%eax),%al
  800f07:	0f b6 d0             	movzbl %al,%edx
  800f0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f0d:	0f b6 c0             	movzbl %al,%eax
  800f10:	39 c2                	cmp    %eax,%edx
  800f12:	74 0d                	je     800f21 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800f14:	ff 45 08             	incl   0x8(%ebp)
  800f17:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f1d:	72 e3                	jb     800f02 <memfind+0x13>
  800f1f:	eb 01                	jmp    800f22 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f21:	90                   	nop
	return (void *) s;
  800f22:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f25:	c9                   	leave  
  800f26:	c3                   	ret    

00800f27 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f27:	55                   	push   %ebp
  800f28:	89 e5                	mov    %esp,%ebp
  800f2a:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f2d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f34:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f3b:	eb 03                	jmp    800f40 <strtol+0x19>
		s++;
  800f3d:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f40:	8b 45 08             	mov    0x8(%ebp),%eax
  800f43:	8a 00                	mov    (%eax),%al
  800f45:	3c 20                	cmp    $0x20,%al
  800f47:	74 f4                	je     800f3d <strtol+0x16>
  800f49:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4c:	8a 00                	mov    (%eax),%al
  800f4e:	3c 09                	cmp    $0x9,%al
  800f50:	74 eb                	je     800f3d <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f52:	8b 45 08             	mov    0x8(%ebp),%eax
  800f55:	8a 00                	mov    (%eax),%al
  800f57:	3c 2b                	cmp    $0x2b,%al
  800f59:	75 05                	jne    800f60 <strtol+0x39>
		s++;
  800f5b:	ff 45 08             	incl   0x8(%ebp)
  800f5e:	eb 13                	jmp    800f73 <strtol+0x4c>
	else if (*s == '-')
  800f60:	8b 45 08             	mov    0x8(%ebp),%eax
  800f63:	8a 00                	mov    (%eax),%al
  800f65:	3c 2d                	cmp    $0x2d,%al
  800f67:	75 0a                	jne    800f73 <strtol+0x4c>
		s++, neg = 1;
  800f69:	ff 45 08             	incl   0x8(%ebp)
  800f6c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f73:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f77:	74 06                	je     800f7f <strtol+0x58>
  800f79:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f7d:	75 20                	jne    800f9f <strtol+0x78>
  800f7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f82:	8a 00                	mov    (%eax),%al
  800f84:	3c 30                	cmp    $0x30,%al
  800f86:	75 17                	jne    800f9f <strtol+0x78>
  800f88:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8b:	40                   	inc    %eax
  800f8c:	8a 00                	mov    (%eax),%al
  800f8e:	3c 78                	cmp    $0x78,%al
  800f90:	75 0d                	jne    800f9f <strtol+0x78>
		s += 2, base = 16;
  800f92:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f96:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f9d:	eb 28                	jmp    800fc7 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f9f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa3:	75 15                	jne    800fba <strtol+0x93>
  800fa5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa8:	8a 00                	mov    (%eax),%al
  800faa:	3c 30                	cmp    $0x30,%al
  800fac:	75 0c                	jne    800fba <strtol+0x93>
		s++, base = 8;
  800fae:	ff 45 08             	incl   0x8(%ebp)
  800fb1:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800fb8:	eb 0d                	jmp    800fc7 <strtol+0xa0>
	else if (base == 0)
  800fba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fbe:	75 07                	jne    800fc7 <strtol+0xa0>
		base = 10;
  800fc0:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800fc7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fca:	8a 00                	mov    (%eax),%al
  800fcc:	3c 2f                	cmp    $0x2f,%al
  800fce:	7e 19                	jle    800fe9 <strtol+0xc2>
  800fd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd3:	8a 00                	mov    (%eax),%al
  800fd5:	3c 39                	cmp    $0x39,%al
  800fd7:	7f 10                	jg     800fe9 <strtol+0xc2>
			dig = *s - '0';
  800fd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdc:	8a 00                	mov    (%eax),%al
  800fde:	0f be c0             	movsbl %al,%eax
  800fe1:	83 e8 30             	sub    $0x30,%eax
  800fe4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fe7:	eb 42                	jmp    80102b <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800fe9:	8b 45 08             	mov    0x8(%ebp),%eax
  800fec:	8a 00                	mov    (%eax),%al
  800fee:	3c 60                	cmp    $0x60,%al
  800ff0:	7e 19                	jle    80100b <strtol+0xe4>
  800ff2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff5:	8a 00                	mov    (%eax),%al
  800ff7:	3c 7a                	cmp    $0x7a,%al
  800ff9:	7f 10                	jg     80100b <strtol+0xe4>
			dig = *s - 'a' + 10;
  800ffb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffe:	8a 00                	mov    (%eax),%al
  801000:	0f be c0             	movsbl %al,%eax
  801003:	83 e8 57             	sub    $0x57,%eax
  801006:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801009:	eb 20                	jmp    80102b <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80100b:	8b 45 08             	mov    0x8(%ebp),%eax
  80100e:	8a 00                	mov    (%eax),%al
  801010:	3c 40                	cmp    $0x40,%al
  801012:	7e 39                	jle    80104d <strtol+0x126>
  801014:	8b 45 08             	mov    0x8(%ebp),%eax
  801017:	8a 00                	mov    (%eax),%al
  801019:	3c 5a                	cmp    $0x5a,%al
  80101b:	7f 30                	jg     80104d <strtol+0x126>
			dig = *s - 'A' + 10;
  80101d:	8b 45 08             	mov    0x8(%ebp),%eax
  801020:	8a 00                	mov    (%eax),%al
  801022:	0f be c0             	movsbl %al,%eax
  801025:	83 e8 37             	sub    $0x37,%eax
  801028:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80102b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80102e:	3b 45 10             	cmp    0x10(%ebp),%eax
  801031:	7d 19                	jge    80104c <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801033:	ff 45 08             	incl   0x8(%ebp)
  801036:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801039:	0f af 45 10          	imul   0x10(%ebp),%eax
  80103d:	89 c2                	mov    %eax,%edx
  80103f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801042:	01 d0                	add    %edx,%eax
  801044:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801047:	e9 7b ff ff ff       	jmp    800fc7 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80104c:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80104d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801051:	74 08                	je     80105b <strtol+0x134>
		*endptr = (char *) s;
  801053:	8b 45 0c             	mov    0xc(%ebp),%eax
  801056:	8b 55 08             	mov    0x8(%ebp),%edx
  801059:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80105b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80105f:	74 07                	je     801068 <strtol+0x141>
  801061:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801064:	f7 d8                	neg    %eax
  801066:	eb 03                	jmp    80106b <strtol+0x144>
  801068:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80106b:	c9                   	leave  
  80106c:	c3                   	ret    

0080106d <ltostr>:

void
ltostr(long value, char *str)
{
  80106d:	55                   	push   %ebp
  80106e:	89 e5                	mov    %esp,%ebp
  801070:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801073:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80107a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801081:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801085:	79 13                	jns    80109a <ltostr+0x2d>
	{
		neg = 1;
  801087:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80108e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801091:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801094:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801097:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80109a:	8b 45 08             	mov    0x8(%ebp),%eax
  80109d:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8010a2:	99                   	cltd   
  8010a3:	f7 f9                	idiv   %ecx
  8010a5:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8010a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ab:	8d 50 01             	lea    0x1(%eax),%edx
  8010ae:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010b1:	89 c2                	mov    %eax,%edx
  8010b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b6:	01 d0                	add    %edx,%eax
  8010b8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8010bb:	83 c2 30             	add    $0x30,%edx
  8010be:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8010c0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010c3:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8010c8:	f7 e9                	imul   %ecx
  8010ca:	c1 fa 02             	sar    $0x2,%edx
  8010cd:	89 c8                	mov    %ecx,%eax
  8010cf:	c1 f8 1f             	sar    $0x1f,%eax
  8010d2:	29 c2                	sub    %eax,%edx
  8010d4:	89 d0                	mov    %edx,%eax
  8010d6:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8010d9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010dd:	75 bb                	jne    80109a <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8010df:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8010e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010e9:	48                   	dec    %eax
  8010ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010ed:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010f1:	74 3d                	je     801130 <ltostr+0xc3>
		start = 1 ;
  8010f3:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010fa:	eb 34                	jmp    801130 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010fc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801102:	01 d0                	add    %edx,%eax
  801104:	8a 00                	mov    (%eax),%al
  801106:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801109:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80110c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110f:	01 c2                	add    %eax,%edx
  801111:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801114:	8b 45 0c             	mov    0xc(%ebp),%eax
  801117:	01 c8                	add    %ecx,%eax
  801119:	8a 00                	mov    (%eax),%al
  80111b:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80111d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801120:	8b 45 0c             	mov    0xc(%ebp),%eax
  801123:	01 c2                	add    %eax,%edx
  801125:	8a 45 eb             	mov    -0x15(%ebp),%al
  801128:	88 02                	mov    %al,(%edx)
		start++ ;
  80112a:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80112d:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801130:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801133:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801136:	7c c4                	jl     8010fc <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801138:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80113b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113e:	01 d0                	add    %edx,%eax
  801140:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801143:	90                   	nop
  801144:	c9                   	leave  
  801145:	c3                   	ret    

00801146 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801146:	55                   	push   %ebp
  801147:	89 e5                	mov    %esp,%ebp
  801149:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80114c:	ff 75 08             	pushl  0x8(%ebp)
  80114f:	e8 c4 f9 ff ff       	call   800b18 <strlen>
  801154:	83 c4 04             	add    $0x4,%esp
  801157:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80115a:	ff 75 0c             	pushl  0xc(%ebp)
  80115d:	e8 b6 f9 ff ff       	call   800b18 <strlen>
  801162:	83 c4 04             	add    $0x4,%esp
  801165:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801168:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80116f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801176:	eb 17                	jmp    80118f <strcconcat+0x49>
		final[s] = str1[s] ;
  801178:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80117b:	8b 45 10             	mov    0x10(%ebp),%eax
  80117e:	01 c2                	add    %eax,%edx
  801180:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801183:	8b 45 08             	mov    0x8(%ebp),%eax
  801186:	01 c8                	add    %ecx,%eax
  801188:	8a 00                	mov    (%eax),%al
  80118a:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80118c:	ff 45 fc             	incl   -0x4(%ebp)
  80118f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801192:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801195:	7c e1                	jl     801178 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801197:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80119e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8011a5:	eb 1f                	jmp    8011c6 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8011a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011aa:	8d 50 01             	lea    0x1(%eax),%edx
  8011ad:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8011b0:	89 c2                	mov    %eax,%edx
  8011b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b5:	01 c2                	add    %eax,%edx
  8011b7:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011bd:	01 c8                	add    %ecx,%eax
  8011bf:	8a 00                	mov    (%eax),%al
  8011c1:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8011c3:	ff 45 f8             	incl   -0x8(%ebp)
  8011c6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011c9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8011cc:	7c d9                	jl     8011a7 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8011ce:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d4:	01 d0                	add    %edx,%eax
  8011d6:	c6 00 00             	movb   $0x0,(%eax)
}
  8011d9:	90                   	nop
  8011da:	c9                   	leave  
  8011db:	c3                   	ret    

008011dc <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8011dc:	55                   	push   %ebp
  8011dd:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8011df:	8b 45 14             	mov    0x14(%ebp),%eax
  8011e2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011e8:	8b 45 14             	mov    0x14(%ebp),%eax
  8011eb:	8b 00                	mov    (%eax),%eax
  8011ed:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f7:	01 d0                	add    %edx,%eax
  8011f9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011ff:	eb 0c                	jmp    80120d <strsplit+0x31>
			*string++ = 0;
  801201:	8b 45 08             	mov    0x8(%ebp),%eax
  801204:	8d 50 01             	lea    0x1(%eax),%edx
  801207:	89 55 08             	mov    %edx,0x8(%ebp)
  80120a:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80120d:	8b 45 08             	mov    0x8(%ebp),%eax
  801210:	8a 00                	mov    (%eax),%al
  801212:	84 c0                	test   %al,%al
  801214:	74 18                	je     80122e <strsplit+0x52>
  801216:	8b 45 08             	mov    0x8(%ebp),%eax
  801219:	8a 00                	mov    (%eax),%al
  80121b:	0f be c0             	movsbl %al,%eax
  80121e:	50                   	push   %eax
  80121f:	ff 75 0c             	pushl  0xc(%ebp)
  801222:	e8 83 fa ff ff       	call   800caa <strchr>
  801227:	83 c4 08             	add    $0x8,%esp
  80122a:	85 c0                	test   %eax,%eax
  80122c:	75 d3                	jne    801201 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80122e:	8b 45 08             	mov    0x8(%ebp),%eax
  801231:	8a 00                	mov    (%eax),%al
  801233:	84 c0                	test   %al,%al
  801235:	74 5a                	je     801291 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801237:	8b 45 14             	mov    0x14(%ebp),%eax
  80123a:	8b 00                	mov    (%eax),%eax
  80123c:	83 f8 0f             	cmp    $0xf,%eax
  80123f:	75 07                	jne    801248 <strsplit+0x6c>
		{
			return 0;
  801241:	b8 00 00 00 00       	mov    $0x0,%eax
  801246:	eb 66                	jmp    8012ae <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801248:	8b 45 14             	mov    0x14(%ebp),%eax
  80124b:	8b 00                	mov    (%eax),%eax
  80124d:	8d 48 01             	lea    0x1(%eax),%ecx
  801250:	8b 55 14             	mov    0x14(%ebp),%edx
  801253:	89 0a                	mov    %ecx,(%edx)
  801255:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80125c:	8b 45 10             	mov    0x10(%ebp),%eax
  80125f:	01 c2                	add    %eax,%edx
  801261:	8b 45 08             	mov    0x8(%ebp),%eax
  801264:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801266:	eb 03                	jmp    80126b <strsplit+0x8f>
			string++;
  801268:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80126b:	8b 45 08             	mov    0x8(%ebp),%eax
  80126e:	8a 00                	mov    (%eax),%al
  801270:	84 c0                	test   %al,%al
  801272:	74 8b                	je     8011ff <strsplit+0x23>
  801274:	8b 45 08             	mov    0x8(%ebp),%eax
  801277:	8a 00                	mov    (%eax),%al
  801279:	0f be c0             	movsbl %al,%eax
  80127c:	50                   	push   %eax
  80127d:	ff 75 0c             	pushl  0xc(%ebp)
  801280:	e8 25 fa ff ff       	call   800caa <strchr>
  801285:	83 c4 08             	add    $0x8,%esp
  801288:	85 c0                	test   %eax,%eax
  80128a:	74 dc                	je     801268 <strsplit+0x8c>
			string++;
	}
  80128c:	e9 6e ff ff ff       	jmp    8011ff <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801291:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801292:	8b 45 14             	mov    0x14(%ebp),%eax
  801295:	8b 00                	mov    (%eax),%eax
  801297:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80129e:	8b 45 10             	mov    0x10(%ebp),%eax
  8012a1:	01 d0                	add    %edx,%eax
  8012a3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8012a9:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8012ae:	c9                   	leave  
  8012af:	c3                   	ret    

008012b0 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8012b0:	55                   	push   %ebp
  8012b1:	89 e5                	mov    %esp,%ebp
  8012b3:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8012b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8012bc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012c3:	eb 4a                	jmp    80130f <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8012c5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cb:	01 c2                	add    %eax,%edx
  8012cd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d3:	01 c8                	add    %ecx,%eax
  8012d5:	8a 00                	mov    (%eax),%al
  8012d7:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8012d9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012df:	01 d0                	add    %edx,%eax
  8012e1:	8a 00                	mov    (%eax),%al
  8012e3:	3c 40                	cmp    $0x40,%al
  8012e5:	7e 25                	jle    80130c <str2lower+0x5c>
  8012e7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ed:	01 d0                	add    %edx,%eax
  8012ef:	8a 00                	mov    (%eax),%al
  8012f1:	3c 5a                	cmp    $0x5a,%al
  8012f3:	7f 17                	jg     80130c <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012f5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fb:	01 d0                	add    %edx,%eax
  8012fd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801300:	8b 55 08             	mov    0x8(%ebp),%edx
  801303:	01 ca                	add    %ecx,%edx
  801305:	8a 12                	mov    (%edx),%dl
  801307:	83 c2 20             	add    $0x20,%edx
  80130a:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80130c:	ff 45 fc             	incl   -0x4(%ebp)
  80130f:	ff 75 0c             	pushl  0xc(%ebp)
  801312:	e8 01 f8 ff ff       	call   800b18 <strlen>
  801317:	83 c4 04             	add    $0x4,%esp
  80131a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80131d:	7f a6                	jg     8012c5 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80131f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801322:	c9                   	leave  
  801323:	c3                   	ret    

00801324 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801324:	55                   	push   %ebp
  801325:	89 e5                	mov    %esp,%ebp
  801327:	57                   	push   %edi
  801328:	56                   	push   %esi
  801329:	53                   	push   %ebx
  80132a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80132d:	8b 45 08             	mov    0x8(%ebp),%eax
  801330:	8b 55 0c             	mov    0xc(%ebp),%edx
  801333:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801336:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801339:	8b 7d 18             	mov    0x18(%ebp),%edi
  80133c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80133f:	cd 30                	int    $0x30
  801341:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801344:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801347:	83 c4 10             	add    $0x10,%esp
  80134a:	5b                   	pop    %ebx
  80134b:	5e                   	pop    %esi
  80134c:	5f                   	pop    %edi
  80134d:	5d                   	pop    %ebp
  80134e:	c3                   	ret    

0080134f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80134f:	55                   	push   %ebp
  801350:	89 e5                	mov    %esp,%ebp
  801352:	83 ec 04             	sub    $0x4,%esp
  801355:	8b 45 10             	mov    0x10(%ebp),%eax
  801358:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80135b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80135e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801362:	8b 45 08             	mov    0x8(%ebp),%eax
  801365:	6a 00                	push   $0x0
  801367:	51                   	push   %ecx
  801368:	52                   	push   %edx
  801369:	ff 75 0c             	pushl  0xc(%ebp)
  80136c:	50                   	push   %eax
  80136d:	6a 00                	push   $0x0
  80136f:	e8 b0 ff ff ff       	call   801324 <syscall>
  801374:	83 c4 18             	add    $0x18,%esp
}
  801377:	90                   	nop
  801378:	c9                   	leave  
  801379:	c3                   	ret    

0080137a <sys_cgetc>:

int
sys_cgetc(void)
{
  80137a:	55                   	push   %ebp
  80137b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80137d:	6a 00                	push   $0x0
  80137f:	6a 00                	push   $0x0
  801381:	6a 00                	push   $0x0
  801383:	6a 00                	push   $0x0
  801385:	6a 00                	push   $0x0
  801387:	6a 02                	push   $0x2
  801389:	e8 96 ff ff ff       	call   801324 <syscall>
  80138e:	83 c4 18             	add    $0x18,%esp
}
  801391:	c9                   	leave  
  801392:	c3                   	ret    

00801393 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801393:	55                   	push   %ebp
  801394:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801396:	6a 00                	push   $0x0
  801398:	6a 00                	push   $0x0
  80139a:	6a 00                	push   $0x0
  80139c:	6a 00                	push   $0x0
  80139e:	6a 00                	push   $0x0
  8013a0:	6a 03                	push   $0x3
  8013a2:	e8 7d ff ff ff       	call   801324 <syscall>
  8013a7:	83 c4 18             	add    $0x18,%esp
}
  8013aa:	90                   	nop
  8013ab:	c9                   	leave  
  8013ac:	c3                   	ret    

008013ad <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8013ad:	55                   	push   %ebp
  8013ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8013b0:	6a 00                	push   $0x0
  8013b2:	6a 00                	push   $0x0
  8013b4:	6a 00                	push   $0x0
  8013b6:	6a 00                	push   $0x0
  8013b8:	6a 00                	push   $0x0
  8013ba:	6a 04                	push   $0x4
  8013bc:	e8 63 ff ff ff       	call   801324 <syscall>
  8013c1:	83 c4 18             	add    $0x18,%esp
}
  8013c4:	90                   	nop
  8013c5:	c9                   	leave  
  8013c6:	c3                   	ret    

008013c7 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8013c7:	55                   	push   %ebp
  8013c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8013ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d0:	6a 00                	push   $0x0
  8013d2:	6a 00                	push   $0x0
  8013d4:	6a 00                	push   $0x0
  8013d6:	52                   	push   %edx
  8013d7:	50                   	push   %eax
  8013d8:	6a 08                	push   $0x8
  8013da:	e8 45 ff ff ff       	call   801324 <syscall>
  8013df:	83 c4 18             	add    $0x18,%esp
}
  8013e2:	c9                   	leave  
  8013e3:	c3                   	ret    

008013e4 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8013e4:	55                   	push   %ebp
  8013e5:	89 e5                	mov    %esp,%ebp
  8013e7:	56                   	push   %esi
  8013e8:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013e9:	8b 75 18             	mov    0x18(%ebp),%esi
  8013ec:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013ef:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f8:	56                   	push   %esi
  8013f9:	53                   	push   %ebx
  8013fa:	51                   	push   %ecx
  8013fb:	52                   	push   %edx
  8013fc:	50                   	push   %eax
  8013fd:	6a 09                	push   $0x9
  8013ff:	e8 20 ff ff ff       	call   801324 <syscall>
  801404:	83 c4 18             	add    $0x18,%esp
}
  801407:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80140a:	5b                   	pop    %ebx
  80140b:	5e                   	pop    %esi
  80140c:	5d                   	pop    %ebp
  80140d:	c3                   	ret    

0080140e <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80140e:	55                   	push   %ebp
  80140f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801411:	6a 00                	push   $0x0
  801413:	6a 00                	push   $0x0
  801415:	6a 00                	push   $0x0
  801417:	6a 00                	push   $0x0
  801419:	ff 75 08             	pushl  0x8(%ebp)
  80141c:	6a 0a                	push   $0xa
  80141e:	e8 01 ff ff ff       	call   801324 <syscall>
  801423:	83 c4 18             	add    $0x18,%esp
}
  801426:	c9                   	leave  
  801427:	c3                   	ret    

00801428 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801428:	55                   	push   %ebp
  801429:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80142b:	6a 00                	push   $0x0
  80142d:	6a 00                	push   $0x0
  80142f:	6a 00                	push   $0x0
  801431:	ff 75 0c             	pushl  0xc(%ebp)
  801434:	ff 75 08             	pushl  0x8(%ebp)
  801437:	6a 0b                	push   $0xb
  801439:	e8 e6 fe ff ff       	call   801324 <syscall>
  80143e:	83 c4 18             	add    $0x18,%esp
}
  801441:	c9                   	leave  
  801442:	c3                   	ret    

00801443 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801443:	55                   	push   %ebp
  801444:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801446:	6a 00                	push   $0x0
  801448:	6a 00                	push   $0x0
  80144a:	6a 00                	push   $0x0
  80144c:	6a 00                	push   $0x0
  80144e:	6a 00                	push   $0x0
  801450:	6a 0c                	push   $0xc
  801452:	e8 cd fe ff ff       	call   801324 <syscall>
  801457:	83 c4 18             	add    $0x18,%esp
}
  80145a:	c9                   	leave  
  80145b:	c3                   	ret    

0080145c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80145c:	55                   	push   %ebp
  80145d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80145f:	6a 00                	push   $0x0
  801461:	6a 00                	push   $0x0
  801463:	6a 00                	push   $0x0
  801465:	6a 00                	push   $0x0
  801467:	6a 00                	push   $0x0
  801469:	6a 0d                	push   $0xd
  80146b:	e8 b4 fe ff ff       	call   801324 <syscall>
  801470:	83 c4 18             	add    $0x18,%esp
}
  801473:	c9                   	leave  
  801474:	c3                   	ret    

00801475 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801475:	55                   	push   %ebp
  801476:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801478:	6a 00                	push   $0x0
  80147a:	6a 00                	push   $0x0
  80147c:	6a 00                	push   $0x0
  80147e:	6a 00                	push   $0x0
  801480:	6a 00                	push   $0x0
  801482:	6a 0e                	push   $0xe
  801484:	e8 9b fe ff ff       	call   801324 <syscall>
  801489:	83 c4 18             	add    $0x18,%esp
}
  80148c:	c9                   	leave  
  80148d:	c3                   	ret    

0080148e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80148e:	55                   	push   %ebp
  80148f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801491:	6a 00                	push   $0x0
  801493:	6a 00                	push   $0x0
  801495:	6a 00                	push   $0x0
  801497:	6a 00                	push   $0x0
  801499:	6a 00                	push   $0x0
  80149b:	6a 0f                	push   $0xf
  80149d:	e8 82 fe ff ff       	call   801324 <syscall>
  8014a2:	83 c4 18             	add    $0x18,%esp
}
  8014a5:	c9                   	leave  
  8014a6:	c3                   	ret    

008014a7 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8014a7:	55                   	push   %ebp
  8014a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8014aa:	6a 00                	push   $0x0
  8014ac:	6a 00                	push   $0x0
  8014ae:	6a 00                	push   $0x0
  8014b0:	6a 00                	push   $0x0
  8014b2:	ff 75 08             	pushl  0x8(%ebp)
  8014b5:	6a 10                	push   $0x10
  8014b7:	e8 68 fe ff ff       	call   801324 <syscall>
  8014bc:	83 c4 18             	add    $0x18,%esp
}
  8014bf:	c9                   	leave  
  8014c0:	c3                   	ret    

008014c1 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8014c1:	55                   	push   %ebp
  8014c2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8014c4:	6a 00                	push   $0x0
  8014c6:	6a 00                	push   $0x0
  8014c8:	6a 00                	push   $0x0
  8014ca:	6a 00                	push   $0x0
  8014cc:	6a 00                	push   $0x0
  8014ce:	6a 11                	push   $0x11
  8014d0:	e8 4f fe ff ff       	call   801324 <syscall>
  8014d5:	83 c4 18             	add    $0x18,%esp
}
  8014d8:	90                   	nop
  8014d9:	c9                   	leave  
  8014da:	c3                   	ret    

008014db <sys_cputc>:

void
sys_cputc(const char c)
{
  8014db:	55                   	push   %ebp
  8014dc:	89 e5                	mov    %esp,%ebp
  8014de:	83 ec 04             	sub    $0x4,%esp
  8014e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8014e7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014eb:	6a 00                	push   $0x0
  8014ed:	6a 00                	push   $0x0
  8014ef:	6a 00                	push   $0x0
  8014f1:	6a 00                	push   $0x0
  8014f3:	50                   	push   %eax
  8014f4:	6a 01                	push   $0x1
  8014f6:	e8 29 fe ff ff       	call   801324 <syscall>
  8014fb:	83 c4 18             	add    $0x18,%esp
}
  8014fe:	90                   	nop
  8014ff:	c9                   	leave  
  801500:	c3                   	ret    

00801501 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801501:	55                   	push   %ebp
  801502:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801504:	6a 00                	push   $0x0
  801506:	6a 00                	push   $0x0
  801508:	6a 00                	push   $0x0
  80150a:	6a 00                	push   $0x0
  80150c:	6a 00                	push   $0x0
  80150e:	6a 14                	push   $0x14
  801510:	e8 0f fe ff ff       	call   801324 <syscall>
  801515:	83 c4 18             	add    $0x18,%esp
}
  801518:	90                   	nop
  801519:	c9                   	leave  
  80151a:	c3                   	ret    

0080151b <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80151b:	55                   	push   %ebp
  80151c:	89 e5                	mov    %esp,%ebp
  80151e:	83 ec 04             	sub    $0x4,%esp
  801521:	8b 45 10             	mov    0x10(%ebp),%eax
  801524:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801527:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80152a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80152e:	8b 45 08             	mov    0x8(%ebp),%eax
  801531:	6a 00                	push   $0x0
  801533:	51                   	push   %ecx
  801534:	52                   	push   %edx
  801535:	ff 75 0c             	pushl  0xc(%ebp)
  801538:	50                   	push   %eax
  801539:	6a 15                	push   $0x15
  80153b:	e8 e4 fd ff ff       	call   801324 <syscall>
  801540:	83 c4 18             	add    $0x18,%esp
}
  801543:	c9                   	leave  
  801544:	c3                   	ret    

00801545 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801545:	55                   	push   %ebp
  801546:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801548:	8b 55 10             	mov    0x10(%ebp),%edx
  80154b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154e:	6a 00                	push   $0x0
  801550:	6a 00                	push   $0x0
  801552:	52                   	push   %edx
  801553:	50                   	push   %eax
  801554:	ff 75 08             	pushl  0x8(%ebp)
  801557:	6a 16                	push   $0x16
  801559:	e8 c6 fd ff ff       	call   801324 <syscall>
  80155e:	83 c4 18             	add    $0x18,%esp
}
  801561:	c9                   	leave  
  801562:	c3                   	ret    

00801563 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801563:	55                   	push   %ebp
  801564:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801566:	8b 55 0c             	mov    0xc(%ebp),%edx
  801569:	8b 45 08             	mov    0x8(%ebp),%eax
  80156c:	6a 00                	push   $0x0
  80156e:	6a 00                	push   $0x0
  801570:	6a 00                	push   $0x0
  801572:	52                   	push   %edx
  801573:	50                   	push   %eax
  801574:	6a 17                	push   $0x17
  801576:	e8 a9 fd ff ff       	call   801324 <syscall>
  80157b:	83 c4 18             	add    $0x18,%esp
}
  80157e:	c9                   	leave  
  80157f:	c3                   	ret    

00801580 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801580:	55                   	push   %ebp
  801581:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801583:	8b 55 0c             	mov    0xc(%ebp),%edx
  801586:	8b 45 08             	mov    0x8(%ebp),%eax
  801589:	6a 00                	push   $0x0
  80158b:	6a 00                	push   $0x0
  80158d:	6a 00                	push   $0x0
  80158f:	52                   	push   %edx
  801590:	50                   	push   %eax
  801591:	6a 18                	push   $0x18
  801593:	e8 8c fd ff ff       	call   801324 <syscall>
  801598:	83 c4 18             	add    $0x18,%esp
}
  80159b:	c9                   	leave  
  80159c:	c3                   	ret    

0080159d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80159d:	55                   	push   %ebp
  80159e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8015a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a3:	6a 00                	push   $0x0
  8015a5:	ff 75 14             	pushl  0x14(%ebp)
  8015a8:	ff 75 10             	pushl  0x10(%ebp)
  8015ab:	ff 75 0c             	pushl  0xc(%ebp)
  8015ae:	50                   	push   %eax
  8015af:	6a 19                	push   $0x19
  8015b1:	e8 6e fd ff ff       	call   801324 <syscall>
  8015b6:	83 c4 18             	add    $0x18,%esp
}
  8015b9:	c9                   	leave  
  8015ba:	c3                   	ret    

008015bb <sys_run_env>:

void sys_run_env(int32 envId)
{
  8015bb:	55                   	push   %ebp
  8015bc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8015be:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c1:	6a 00                	push   $0x0
  8015c3:	6a 00                	push   $0x0
  8015c5:	6a 00                	push   $0x0
  8015c7:	6a 00                	push   $0x0
  8015c9:	50                   	push   %eax
  8015ca:	6a 1a                	push   $0x1a
  8015cc:	e8 53 fd ff ff       	call   801324 <syscall>
  8015d1:	83 c4 18             	add    $0x18,%esp
}
  8015d4:	90                   	nop
  8015d5:	c9                   	leave  
  8015d6:	c3                   	ret    

008015d7 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8015d7:	55                   	push   %ebp
  8015d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8015da:	8b 45 08             	mov    0x8(%ebp),%eax
  8015dd:	6a 00                	push   $0x0
  8015df:	6a 00                	push   $0x0
  8015e1:	6a 00                	push   $0x0
  8015e3:	6a 00                	push   $0x0
  8015e5:	50                   	push   %eax
  8015e6:	6a 1b                	push   $0x1b
  8015e8:	e8 37 fd ff ff       	call   801324 <syscall>
  8015ed:	83 c4 18             	add    $0x18,%esp
}
  8015f0:	c9                   	leave  
  8015f1:	c3                   	ret    

008015f2 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015f2:	55                   	push   %ebp
  8015f3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 00                	push   $0x0
  8015fb:	6a 00                	push   $0x0
  8015fd:	6a 00                	push   $0x0
  8015ff:	6a 05                	push   $0x5
  801601:	e8 1e fd ff ff       	call   801324 <syscall>
  801606:	83 c4 18             	add    $0x18,%esp
}
  801609:	c9                   	leave  
  80160a:	c3                   	ret    

0080160b <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80160b:	55                   	push   %ebp
  80160c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80160e:	6a 00                	push   $0x0
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	6a 00                	push   $0x0
  801618:	6a 06                	push   $0x6
  80161a:	e8 05 fd ff ff       	call   801324 <syscall>
  80161f:	83 c4 18             	add    $0x18,%esp
}
  801622:	c9                   	leave  
  801623:	c3                   	ret    

00801624 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801624:	55                   	push   %ebp
  801625:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801627:	6a 00                	push   $0x0
  801629:	6a 00                	push   $0x0
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	6a 00                	push   $0x0
  801631:	6a 07                	push   $0x7
  801633:	e8 ec fc ff ff       	call   801324 <syscall>
  801638:	83 c4 18             	add    $0x18,%esp
}
  80163b:	c9                   	leave  
  80163c:	c3                   	ret    

0080163d <sys_exit_env>:


void sys_exit_env(void)
{
  80163d:	55                   	push   %ebp
  80163e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801640:	6a 00                	push   $0x0
  801642:	6a 00                	push   $0x0
  801644:	6a 00                	push   $0x0
  801646:	6a 00                	push   $0x0
  801648:	6a 00                	push   $0x0
  80164a:	6a 1c                	push   $0x1c
  80164c:	e8 d3 fc ff ff       	call   801324 <syscall>
  801651:	83 c4 18             	add    $0x18,%esp
}
  801654:	90                   	nop
  801655:	c9                   	leave  
  801656:	c3                   	ret    

00801657 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801657:	55                   	push   %ebp
  801658:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80165a:	6a 00                	push   $0x0
  80165c:	6a 00                	push   $0x0
  80165e:	ff 75 10             	pushl  0x10(%ebp)
  801661:	ff 75 0c             	pushl  0xc(%ebp)
  801664:	ff 75 08             	pushl  0x8(%ebp)
  801667:	6a 13                	push   $0x13
  801669:	e8 b6 fc ff ff       	call   801324 <syscall>
  80166e:	83 c4 18             	add    $0x18,%esp
	return ;
  801671:	90                   	nop
}
  801672:	c9                   	leave  
  801673:	c3                   	ret    

00801674 <sys_rcr2>:
uint32 sys_rcr2()
{
  801674:	55                   	push   %ebp
  801675:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801677:	6a 00                	push   $0x0
  801679:	6a 00                	push   $0x0
  80167b:	6a 00                	push   $0x0
  80167d:	6a 00                	push   $0x0
  80167f:	6a 00                	push   $0x0
  801681:	6a 1e                	push   $0x1e
  801683:	e8 9c fc ff ff       	call   801324 <syscall>
  801688:	83 c4 18             	add    $0x18,%esp
}
  80168b:	c9                   	leave  
  80168c:	c3                   	ret    

0080168d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80168d:	55                   	push   %ebp
  80168e:	89 e5                	mov    %esp,%ebp
  801690:	83 ec 04             	sub    $0x4,%esp
  801693:	8b 45 08             	mov    0x8(%ebp),%eax
  801696:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801699:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80169d:	6a 00                	push   $0x0
  80169f:	6a 00                	push   $0x0
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	50                   	push   %eax
  8016a6:	6a 1f                	push   $0x1f
  8016a8:	e8 77 fc ff ff       	call   801324 <syscall>
  8016ad:	83 c4 18             	add    $0x18,%esp
	return ;
  8016b0:	90                   	nop
}
  8016b1:	c9                   	leave  
  8016b2:	c3                   	ret    

008016b3 <rsttst>:
void rsttst()
{
  8016b3:	55                   	push   %ebp
  8016b4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8016b6:	6a 00                	push   $0x0
  8016b8:	6a 00                	push   $0x0
  8016ba:	6a 00                	push   $0x0
  8016bc:	6a 00                	push   $0x0
  8016be:	6a 00                	push   $0x0
  8016c0:	6a 21                	push   $0x21
  8016c2:	e8 5d fc ff ff       	call   801324 <syscall>
  8016c7:	83 c4 18             	add    $0x18,%esp
	return ;
  8016ca:	90                   	nop
}
  8016cb:	c9                   	leave  
  8016cc:	c3                   	ret    

008016cd <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8016cd:	55                   	push   %ebp
  8016ce:	89 e5                	mov    %esp,%ebp
  8016d0:	83 ec 04             	sub    $0x4,%esp
  8016d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8016d6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8016d9:	8b 55 18             	mov    0x18(%ebp),%edx
  8016dc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016e0:	52                   	push   %edx
  8016e1:	50                   	push   %eax
  8016e2:	ff 75 10             	pushl  0x10(%ebp)
  8016e5:	ff 75 0c             	pushl  0xc(%ebp)
  8016e8:	ff 75 08             	pushl  0x8(%ebp)
  8016eb:	6a 20                	push   $0x20
  8016ed:	e8 32 fc ff ff       	call   801324 <syscall>
  8016f2:	83 c4 18             	add    $0x18,%esp
	return ;
  8016f5:	90                   	nop
}
  8016f6:	c9                   	leave  
  8016f7:	c3                   	ret    

008016f8 <chktst>:
void chktst(uint32 n)
{
  8016f8:	55                   	push   %ebp
  8016f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016fb:	6a 00                	push   $0x0
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	6a 00                	push   $0x0
  801703:	ff 75 08             	pushl  0x8(%ebp)
  801706:	6a 22                	push   $0x22
  801708:	e8 17 fc ff ff       	call   801324 <syscall>
  80170d:	83 c4 18             	add    $0x18,%esp
	return ;
  801710:	90                   	nop
}
  801711:	c9                   	leave  
  801712:	c3                   	ret    

00801713 <inctst>:

void inctst()
{
  801713:	55                   	push   %ebp
  801714:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801716:	6a 00                	push   $0x0
  801718:	6a 00                	push   $0x0
  80171a:	6a 00                	push   $0x0
  80171c:	6a 00                	push   $0x0
  80171e:	6a 00                	push   $0x0
  801720:	6a 23                	push   $0x23
  801722:	e8 fd fb ff ff       	call   801324 <syscall>
  801727:	83 c4 18             	add    $0x18,%esp
	return ;
  80172a:	90                   	nop
}
  80172b:	c9                   	leave  
  80172c:	c3                   	ret    

0080172d <gettst>:
uint32 gettst()
{
  80172d:	55                   	push   %ebp
  80172e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801730:	6a 00                	push   $0x0
  801732:	6a 00                	push   $0x0
  801734:	6a 00                	push   $0x0
  801736:	6a 00                	push   $0x0
  801738:	6a 00                	push   $0x0
  80173a:	6a 24                	push   $0x24
  80173c:	e8 e3 fb ff ff       	call   801324 <syscall>
  801741:	83 c4 18             	add    $0x18,%esp
}
  801744:	c9                   	leave  
  801745:	c3                   	ret    

00801746 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801746:	55                   	push   %ebp
  801747:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801749:	6a 00                	push   $0x0
  80174b:	6a 00                	push   $0x0
  80174d:	6a 00                	push   $0x0
  80174f:	6a 00                	push   $0x0
  801751:	6a 00                	push   $0x0
  801753:	6a 25                	push   $0x25
  801755:	e8 ca fb ff ff       	call   801324 <syscall>
  80175a:	83 c4 18             	add    $0x18,%esp
  80175d:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801762:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801767:	c9                   	leave  
  801768:	c3                   	ret    

00801769 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801769:	55                   	push   %ebp
  80176a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80176c:	8b 45 08             	mov    0x8(%ebp),%eax
  80176f:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801774:	6a 00                	push   $0x0
  801776:	6a 00                	push   $0x0
  801778:	6a 00                	push   $0x0
  80177a:	6a 00                	push   $0x0
  80177c:	ff 75 08             	pushl  0x8(%ebp)
  80177f:	6a 26                	push   $0x26
  801781:	e8 9e fb ff ff       	call   801324 <syscall>
  801786:	83 c4 18             	add    $0x18,%esp
	return ;
  801789:	90                   	nop
}
  80178a:	c9                   	leave  
  80178b:	c3                   	ret    

0080178c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80178c:	55                   	push   %ebp
  80178d:	89 e5                	mov    %esp,%ebp
  80178f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801790:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801793:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801796:	8b 55 0c             	mov    0xc(%ebp),%edx
  801799:	8b 45 08             	mov    0x8(%ebp),%eax
  80179c:	6a 00                	push   $0x0
  80179e:	53                   	push   %ebx
  80179f:	51                   	push   %ecx
  8017a0:	52                   	push   %edx
  8017a1:	50                   	push   %eax
  8017a2:	6a 27                	push   $0x27
  8017a4:	e8 7b fb ff ff       	call   801324 <syscall>
  8017a9:	83 c4 18             	add    $0x18,%esp
}
  8017ac:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8017af:	c9                   	leave  
  8017b0:	c3                   	ret    

008017b1 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8017b1:	55                   	push   %ebp
  8017b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8017b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ba:	6a 00                	push   $0x0
  8017bc:	6a 00                	push   $0x0
  8017be:	6a 00                	push   $0x0
  8017c0:	52                   	push   %edx
  8017c1:	50                   	push   %eax
  8017c2:	6a 28                	push   $0x28
  8017c4:	e8 5b fb ff ff       	call   801324 <syscall>
  8017c9:	83 c4 18             	add    $0x18,%esp
}
  8017cc:	c9                   	leave  
  8017cd:	c3                   	ret    

008017ce <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8017ce:	55                   	push   %ebp
  8017cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8017d1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017da:	6a 00                	push   $0x0
  8017dc:	51                   	push   %ecx
  8017dd:	ff 75 10             	pushl  0x10(%ebp)
  8017e0:	52                   	push   %edx
  8017e1:	50                   	push   %eax
  8017e2:	6a 29                	push   $0x29
  8017e4:	e8 3b fb ff ff       	call   801324 <syscall>
  8017e9:	83 c4 18             	add    $0x18,%esp
}
  8017ec:	c9                   	leave  
  8017ed:	c3                   	ret    

008017ee <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017ee:	55                   	push   %ebp
  8017ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017f1:	6a 00                	push   $0x0
  8017f3:	6a 00                	push   $0x0
  8017f5:	ff 75 10             	pushl  0x10(%ebp)
  8017f8:	ff 75 0c             	pushl  0xc(%ebp)
  8017fb:	ff 75 08             	pushl  0x8(%ebp)
  8017fe:	6a 12                	push   $0x12
  801800:	e8 1f fb ff ff       	call   801324 <syscall>
  801805:	83 c4 18             	add    $0x18,%esp
	return ;
  801808:	90                   	nop
}
  801809:	c9                   	leave  
  80180a:	c3                   	ret    

0080180b <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80180b:	55                   	push   %ebp
  80180c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80180e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801811:	8b 45 08             	mov    0x8(%ebp),%eax
  801814:	6a 00                	push   $0x0
  801816:	6a 00                	push   $0x0
  801818:	6a 00                	push   $0x0
  80181a:	52                   	push   %edx
  80181b:	50                   	push   %eax
  80181c:	6a 2a                	push   $0x2a
  80181e:	e8 01 fb ff ff       	call   801324 <syscall>
  801823:	83 c4 18             	add    $0x18,%esp
	return;
  801826:	90                   	nop
}
  801827:	c9                   	leave  
  801828:	c3                   	ret    

00801829 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801829:	55                   	push   %ebp
  80182a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	6a 00                	push   $0x0
  801832:	6a 00                	push   $0x0
  801834:	6a 00                	push   $0x0
  801836:	6a 2b                	push   $0x2b
  801838:	e8 e7 fa ff ff       	call   801324 <syscall>
  80183d:	83 c4 18             	add    $0x18,%esp
}
  801840:	c9                   	leave  
  801841:	c3                   	ret    

00801842 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801842:	55                   	push   %ebp
  801843:	89 e5                	mov    %esp,%ebp
  801845:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801848:	83 ec 04             	sub    $0x4,%esp
  80184b:	68 28 23 80 00       	push   $0x802328
  801850:	68 0a 01 00 00       	push   $0x10a
  801855:	68 38 23 80 00       	push   $0x802338
  80185a:	e8 38 00 00 00       	call   801897 <_panic>

0080185f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80185f:	55                   	push   %ebp
  801860:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801862:	6a 00                	push   $0x0
  801864:	6a 00                	push   $0x0
  801866:	6a 00                	push   $0x0
  801868:	ff 75 0c             	pushl  0xc(%ebp)
  80186b:	ff 75 08             	pushl  0x8(%ebp)
  80186e:	6a 33                	push   $0x33
  801870:	e8 af fa ff ff       	call   801324 <syscall>
  801875:	83 c4 18             	add    $0x18,%esp
	return;
  801878:	90                   	nop
}
  801879:	c9                   	leave  
  80187a:	c3                   	ret    

0080187b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80187b:	55                   	push   %ebp
  80187c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80187e:	6a 00                	push   $0x0
  801880:	6a 00                	push   $0x0
  801882:	6a 00                	push   $0x0
  801884:	ff 75 0c             	pushl  0xc(%ebp)
  801887:	ff 75 08             	pushl  0x8(%ebp)
  80188a:	6a 34                	push   $0x34
  80188c:	e8 93 fa ff ff       	call   801324 <syscall>
  801891:	83 c4 18             	add    $0x18,%esp
	return ;
  801894:	90                   	nop
}
  801895:	c9                   	leave  
  801896:	c3                   	ret    

00801897 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801897:	55                   	push   %ebp
  801898:	89 e5                	mov    %esp,%ebp
  80189a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80189d:	8d 45 10             	lea    0x10(%ebp),%eax
  8018a0:	83 c0 04             	add    $0x4,%eax
  8018a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8018a6:	a1 2c 31 80 00       	mov    0x80312c,%eax
  8018ab:	85 c0                	test   %eax,%eax
  8018ad:	74 16                	je     8018c5 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8018af:	a1 2c 31 80 00       	mov    0x80312c,%eax
  8018b4:	83 ec 08             	sub    $0x8,%esp
  8018b7:	50                   	push   %eax
  8018b8:	68 48 23 80 00       	push   $0x802348
  8018bd:	e8 7d eb ff ff       	call   80043f <cprintf>
  8018c2:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8018c5:	a1 04 30 80 00       	mov    0x803004,%eax
  8018ca:	83 ec 0c             	sub    $0xc,%esp
  8018cd:	ff 75 0c             	pushl  0xc(%ebp)
  8018d0:	ff 75 08             	pushl  0x8(%ebp)
  8018d3:	50                   	push   %eax
  8018d4:	68 50 23 80 00       	push   $0x802350
  8018d9:	6a 74                	push   $0x74
  8018db:	e8 8c eb ff ff       	call   80046c <cprintf_colored>
  8018e0:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8018e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8018e6:	83 ec 08             	sub    $0x8,%esp
  8018e9:	ff 75 f4             	pushl  -0xc(%ebp)
  8018ec:	50                   	push   %eax
  8018ed:	e8 de ea ff ff       	call   8003d0 <vcprintf>
  8018f2:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018f5:	83 ec 08             	sub    $0x8,%esp
  8018f8:	6a 00                	push   $0x0
  8018fa:	68 78 23 80 00       	push   $0x802378
  8018ff:	e8 cc ea ff ff       	call   8003d0 <vcprintf>
  801904:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801907:	e8 45 ea ff ff       	call   800351 <exit>

	// should not return here
	while (1) ;
  80190c:	eb fe                	jmp    80190c <_panic+0x75>

0080190e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80190e:	55                   	push   %ebp
  80190f:	89 e5                	mov    %esp,%ebp
  801911:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801914:	a1 20 30 80 00       	mov    0x803020,%eax
  801919:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80191f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801922:	39 c2                	cmp    %eax,%edx
  801924:	74 14                	je     80193a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801926:	83 ec 04             	sub    $0x4,%esp
  801929:	68 7c 23 80 00       	push   $0x80237c
  80192e:	6a 26                	push   $0x26
  801930:	68 c8 23 80 00       	push   $0x8023c8
  801935:	e8 5d ff ff ff       	call   801897 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80193a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801941:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801948:	e9 c5 00 00 00       	jmp    801a12 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80194d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801950:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801957:	8b 45 08             	mov    0x8(%ebp),%eax
  80195a:	01 d0                	add    %edx,%eax
  80195c:	8b 00                	mov    (%eax),%eax
  80195e:	85 c0                	test   %eax,%eax
  801960:	75 08                	jne    80196a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801962:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801965:	e9 a5 00 00 00       	jmp    801a0f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80196a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801971:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801978:	eb 69                	jmp    8019e3 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80197a:	a1 20 30 80 00       	mov    0x803020,%eax
  80197f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801985:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801988:	89 d0                	mov    %edx,%eax
  80198a:	01 c0                	add    %eax,%eax
  80198c:	01 d0                	add    %edx,%eax
  80198e:	c1 e0 03             	shl    $0x3,%eax
  801991:	01 c8                	add    %ecx,%eax
  801993:	8a 40 04             	mov    0x4(%eax),%al
  801996:	84 c0                	test   %al,%al
  801998:	75 46                	jne    8019e0 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80199a:	a1 20 30 80 00       	mov    0x803020,%eax
  80199f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8019a5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8019a8:	89 d0                	mov    %edx,%eax
  8019aa:	01 c0                	add    %eax,%eax
  8019ac:	01 d0                	add    %edx,%eax
  8019ae:	c1 e0 03             	shl    $0x3,%eax
  8019b1:	01 c8                	add    %ecx,%eax
  8019b3:	8b 00                	mov    (%eax),%eax
  8019b5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8019b8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019bb:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8019c0:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8019c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019c5:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8019cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8019cf:	01 c8                	add    %ecx,%eax
  8019d1:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019d3:	39 c2                	cmp    %eax,%edx
  8019d5:	75 09                	jne    8019e0 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8019d7:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8019de:	eb 15                	jmp    8019f5 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019e0:	ff 45 e8             	incl   -0x18(%ebp)
  8019e3:	a1 20 30 80 00       	mov    0x803020,%eax
  8019e8:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8019ee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019f1:	39 c2                	cmp    %eax,%edx
  8019f3:	77 85                	ja     80197a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019f5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019f9:	75 14                	jne    801a0f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019fb:	83 ec 04             	sub    $0x4,%esp
  8019fe:	68 d4 23 80 00       	push   $0x8023d4
  801a03:	6a 3a                	push   $0x3a
  801a05:	68 c8 23 80 00       	push   $0x8023c8
  801a0a:	e8 88 fe ff ff       	call   801897 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801a0f:	ff 45 f0             	incl   -0x10(%ebp)
  801a12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a15:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801a18:	0f 8c 2f ff ff ff    	jl     80194d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801a1e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a25:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801a2c:	eb 26                	jmp    801a54 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801a2e:	a1 20 30 80 00       	mov    0x803020,%eax
  801a33:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801a39:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a3c:	89 d0                	mov    %edx,%eax
  801a3e:	01 c0                	add    %eax,%eax
  801a40:	01 d0                	add    %edx,%eax
  801a42:	c1 e0 03             	shl    $0x3,%eax
  801a45:	01 c8                	add    %ecx,%eax
  801a47:	8a 40 04             	mov    0x4(%eax),%al
  801a4a:	3c 01                	cmp    $0x1,%al
  801a4c:	75 03                	jne    801a51 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a4e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a51:	ff 45 e0             	incl   -0x20(%ebp)
  801a54:	a1 20 30 80 00       	mov    0x803020,%eax
  801a59:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801a5f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a62:	39 c2                	cmp    %eax,%edx
  801a64:	77 c8                	ja     801a2e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a66:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a69:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a6c:	74 14                	je     801a82 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a6e:	83 ec 04             	sub    $0x4,%esp
  801a71:	68 28 24 80 00       	push   $0x802428
  801a76:	6a 44                	push   $0x44
  801a78:	68 c8 23 80 00       	push   $0x8023c8
  801a7d:	e8 15 fe ff ff       	call   801897 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a82:	90                   	nop
  801a83:	c9                   	leave  
  801a84:	c3                   	ret    
  801a85:	66 90                	xchg   %ax,%ax
  801a87:	90                   	nop

00801a88 <__udivdi3>:
  801a88:	55                   	push   %ebp
  801a89:	57                   	push   %edi
  801a8a:	56                   	push   %esi
  801a8b:	53                   	push   %ebx
  801a8c:	83 ec 1c             	sub    $0x1c,%esp
  801a8f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a93:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a97:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a9b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a9f:	89 ca                	mov    %ecx,%edx
  801aa1:	89 f8                	mov    %edi,%eax
  801aa3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801aa7:	85 f6                	test   %esi,%esi
  801aa9:	75 2d                	jne    801ad8 <__udivdi3+0x50>
  801aab:	39 cf                	cmp    %ecx,%edi
  801aad:	77 65                	ja     801b14 <__udivdi3+0x8c>
  801aaf:	89 fd                	mov    %edi,%ebp
  801ab1:	85 ff                	test   %edi,%edi
  801ab3:	75 0b                	jne    801ac0 <__udivdi3+0x38>
  801ab5:	b8 01 00 00 00       	mov    $0x1,%eax
  801aba:	31 d2                	xor    %edx,%edx
  801abc:	f7 f7                	div    %edi
  801abe:	89 c5                	mov    %eax,%ebp
  801ac0:	31 d2                	xor    %edx,%edx
  801ac2:	89 c8                	mov    %ecx,%eax
  801ac4:	f7 f5                	div    %ebp
  801ac6:	89 c1                	mov    %eax,%ecx
  801ac8:	89 d8                	mov    %ebx,%eax
  801aca:	f7 f5                	div    %ebp
  801acc:	89 cf                	mov    %ecx,%edi
  801ace:	89 fa                	mov    %edi,%edx
  801ad0:	83 c4 1c             	add    $0x1c,%esp
  801ad3:	5b                   	pop    %ebx
  801ad4:	5e                   	pop    %esi
  801ad5:	5f                   	pop    %edi
  801ad6:	5d                   	pop    %ebp
  801ad7:	c3                   	ret    
  801ad8:	39 ce                	cmp    %ecx,%esi
  801ada:	77 28                	ja     801b04 <__udivdi3+0x7c>
  801adc:	0f bd fe             	bsr    %esi,%edi
  801adf:	83 f7 1f             	xor    $0x1f,%edi
  801ae2:	75 40                	jne    801b24 <__udivdi3+0x9c>
  801ae4:	39 ce                	cmp    %ecx,%esi
  801ae6:	72 0a                	jb     801af2 <__udivdi3+0x6a>
  801ae8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801aec:	0f 87 9e 00 00 00    	ja     801b90 <__udivdi3+0x108>
  801af2:	b8 01 00 00 00       	mov    $0x1,%eax
  801af7:	89 fa                	mov    %edi,%edx
  801af9:	83 c4 1c             	add    $0x1c,%esp
  801afc:	5b                   	pop    %ebx
  801afd:	5e                   	pop    %esi
  801afe:	5f                   	pop    %edi
  801aff:	5d                   	pop    %ebp
  801b00:	c3                   	ret    
  801b01:	8d 76 00             	lea    0x0(%esi),%esi
  801b04:	31 ff                	xor    %edi,%edi
  801b06:	31 c0                	xor    %eax,%eax
  801b08:	89 fa                	mov    %edi,%edx
  801b0a:	83 c4 1c             	add    $0x1c,%esp
  801b0d:	5b                   	pop    %ebx
  801b0e:	5e                   	pop    %esi
  801b0f:	5f                   	pop    %edi
  801b10:	5d                   	pop    %ebp
  801b11:	c3                   	ret    
  801b12:	66 90                	xchg   %ax,%ax
  801b14:	89 d8                	mov    %ebx,%eax
  801b16:	f7 f7                	div    %edi
  801b18:	31 ff                	xor    %edi,%edi
  801b1a:	89 fa                	mov    %edi,%edx
  801b1c:	83 c4 1c             	add    $0x1c,%esp
  801b1f:	5b                   	pop    %ebx
  801b20:	5e                   	pop    %esi
  801b21:	5f                   	pop    %edi
  801b22:	5d                   	pop    %ebp
  801b23:	c3                   	ret    
  801b24:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b29:	89 eb                	mov    %ebp,%ebx
  801b2b:	29 fb                	sub    %edi,%ebx
  801b2d:	89 f9                	mov    %edi,%ecx
  801b2f:	d3 e6                	shl    %cl,%esi
  801b31:	89 c5                	mov    %eax,%ebp
  801b33:	88 d9                	mov    %bl,%cl
  801b35:	d3 ed                	shr    %cl,%ebp
  801b37:	89 e9                	mov    %ebp,%ecx
  801b39:	09 f1                	or     %esi,%ecx
  801b3b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b3f:	89 f9                	mov    %edi,%ecx
  801b41:	d3 e0                	shl    %cl,%eax
  801b43:	89 c5                	mov    %eax,%ebp
  801b45:	89 d6                	mov    %edx,%esi
  801b47:	88 d9                	mov    %bl,%cl
  801b49:	d3 ee                	shr    %cl,%esi
  801b4b:	89 f9                	mov    %edi,%ecx
  801b4d:	d3 e2                	shl    %cl,%edx
  801b4f:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b53:	88 d9                	mov    %bl,%cl
  801b55:	d3 e8                	shr    %cl,%eax
  801b57:	09 c2                	or     %eax,%edx
  801b59:	89 d0                	mov    %edx,%eax
  801b5b:	89 f2                	mov    %esi,%edx
  801b5d:	f7 74 24 0c          	divl   0xc(%esp)
  801b61:	89 d6                	mov    %edx,%esi
  801b63:	89 c3                	mov    %eax,%ebx
  801b65:	f7 e5                	mul    %ebp
  801b67:	39 d6                	cmp    %edx,%esi
  801b69:	72 19                	jb     801b84 <__udivdi3+0xfc>
  801b6b:	74 0b                	je     801b78 <__udivdi3+0xf0>
  801b6d:	89 d8                	mov    %ebx,%eax
  801b6f:	31 ff                	xor    %edi,%edi
  801b71:	e9 58 ff ff ff       	jmp    801ace <__udivdi3+0x46>
  801b76:	66 90                	xchg   %ax,%ax
  801b78:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b7c:	89 f9                	mov    %edi,%ecx
  801b7e:	d3 e2                	shl    %cl,%edx
  801b80:	39 c2                	cmp    %eax,%edx
  801b82:	73 e9                	jae    801b6d <__udivdi3+0xe5>
  801b84:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b87:	31 ff                	xor    %edi,%edi
  801b89:	e9 40 ff ff ff       	jmp    801ace <__udivdi3+0x46>
  801b8e:	66 90                	xchg   %ax,%ax
  801b90:	31 c0                	xor    %eax,%eax
  801b92:	e9 37 ff ff ff       	jmp    801ace <__udivdi3+0x46>
  801b97:	90                   	nop

00801b98 <__umoddi3>:
  801b98:	55                   	push   %ebp
  801b99:	57                   	push   %edi
  801b9a:	56                   	push   %esi
  801b9b:	53                   	push   %ebx
  801b9c:	83 ec 1c             	sub    $0x1c,%esp
  801b9f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801ba3:	8b 74 24 34          	mov    0x34(%esp),%esi
  801ba7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801bab:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801baf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801bb3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801bb7:	89 f3                	mov    %esi,%ebx
  801bb9:	89 fa                	mov    %edi,%edx
  801bbb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801bbf:	89 34 24             	mov    %esi,(%esp)
  801bc2:	85 c0                	test   %eax,%eax
  801bc4:	75 1a                	jne    801be0 <__umoddi3+0x48>
  801bc6:	39 f7                	cmp    %esi,%edi
  801bc8:	0f 86 a2 00 00 00    	jbe    801c70 <__umoddi3+0xd8>
  801bce:	89 c8                	mov    %ecx,%eax
  801bd0:	89 f2                	mov    %esi,%edx
  801bd2:	f7 f7                	div    %edi
  801bd4:	89 d0                	mov    %edx,%eax
  801bd6:	31 d2                	xor    %edx,%edx
  801bd8:	83 c4 1c             	add    $0x1c,%esp
  801bdb:	5b                   	pop    %ebx
  801bdc:	5e                   	pop    %esi
  801bdd:	5f                   	pop    %edi
  801bde:	5d                   	pop    %ebp
  801bdf:	c3                   	ret    
  801be0:	39 f0                	cmp    %esi,%eax
  801be2:	0f 87 ac 00 00 00    	ja     801c94 <__umoddi3+0xfc>
  801be8:	0f bd e8             	bsr    %eax,%ebp
  801beb:	83 f5 1f             	xor    $0x1f,%ebp
  801bee:	0f 84 ac 00 00 00    	je     801ca0 <__umoddi3+0x108>
  801bf4:	bf 20 00 00 00       	mov    $0x20,%edi
  801bf9:	29 ef                	sub    %ebp,%edi
  801bfb:	89 fe                	mov    %edi,%esi
  801bfd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c01:	89 e9                	mov    %ebp,%ecx
  801c03:	d3 e0                	shl    %cl,%eax
  801c05:	89 d7                	mov    %edx,%edi
  801c07:	89 f1                	mov    %esi,%ecx
  801c09:	d3 ef                	shr    %cl,%edi
  801c0b:	09 c7                	or     %eax,%edi
  801c0d:	89 e9                	mov    %ebp,%ecx
  801c0f:	d3 e2                	shl    %cl,%edx
  801c11:	89 14 24             	mov    %edx,(%esp)
  801c14:	89 d8                	mov    %ebx,%eax
  801c16:	d3 e0                	shl    %cl,%eax
  801c18:	89 c2                	mov    %eax,%edx
  801c1a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c1e:	d3 e0                	shl    %cl,%eax
  801c20:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c24:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c28:	89 f1                	mov    %esi,%ecx
  801c2a:	d3 e8                	shr    %cl,%eax
  801c2c:	09 d0                	or     %edx,%eax
  801c2e:	d3 eb                	shr    %cl,%ebx
  801c30:	89 da                	mov    %ebx,%edx
  801c32:	f7 f7                	div    %edi
  801c34:	89 d3                	mov    %edx,%ebx
  801c36:	f7 24 24             	mull   (%esp)
  801c39:	89 c6                	mov    %eax,%esi
  801c3b:	89 d1                	mov    %edx,%ecx
  801c3d:	39 d3                	cmp    %edx,%ebx
  801c3f:	0f 82 87 00 00 00    	jb     801ccc <__umoddi3+0x134>
  801c45:	0f 84 91 00 00 00    	je     801cdc <__umoddi3+0x144>
  801c4b:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c4f:	29 f2                	sub    %esi,%edx
  801c51:	19 cb                	sbb    %ecx,%ebx
  801c53:	89 d8                	mov    %ebx,%eax
  801c55:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c59:	d3 e0                	shl    %cl,%eax
  801c5b:	89 e9                	mov    %ebp,%ecx
  801c5d:	d3 ea                	shr    %cl,%edx
  801c5f:	09 d0                	or     %edx,%eax
  801c61:	89 e9                	mov    %ebp,%ecx
  801c63:	d3 eb                	shr    %cl,%ebx
  801c65:	89 da                	mov    %ebx,%edx
  801c67:	83 c4 1c             	add    $0x1c,%esp
  801c6a:	5b                   	pop    %ebx
  801c6b:	5e                   	pop    %esi
  801c6c:	5f                   	pop    %edi
  801c6d:	5d                   	pop    %ebp
  801c6e:	c3                   	ret    
  801c6f:	90                   	nop
  801c70:	89 fd                	mov    %edi,%ebp
  801c72:	85 ff                	test   %edi,%edi
  801c74:	75 0b                	jne    801c81 <__umoddi3+0xe9>
  801c76:	b8 01 00 00 00       	mov    $0x1,%eax
  801c7b:	31 d2                	xor    %edx,%edx
  801c7d:	f7 f7                	div    %edi
  801c7f:	89 c5                	mov    %eax,%ebp
  801c81:	89 f0                	mov    %esi,%eax
  801c83:	31 d2                	xor    %edx,%edx
  801c85:	f7 f5                	div    %ebp
  801c87:	89 c8                	mov    %ecx,%eax
  801c89:	f7 f5                	div    %ebp
  801c8b:	89 d0                	mov    %edx,%eax
  801c8d:	e9 44 ff ff ff       	jmp    801bd6 <__umoddi3+0x3e>
  801c92:	66 90                	xchg   %ax,%ax
  801c94:	89 c8                	mov    %ecx,%eax
  801c96:	89 f2                	mov    %esi,%edx
  801c98:	83 c4 1c             	add    $0x1c,%esp
  801c9b:	5b                   	pop    %ebx
  801c9c:	5e                   	pop    %esi
  801c9d:	5f                   	pop    %edi
  801c9e:	5d                   	pop    %ebp
  801c9f:	c3                   	ret    
  801ca0:	3b 04 24             	cmp    (%esp),%eax
  801ca3:	72 06                	jb     801cab <__umoddi3+0x113>
  801ca5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801ca9:	77 0f                	ja     801cba <__umoddi3+0x122>
  801cab:	89 f2                	mov    %esi,%edx
  801cad:	29 f9                	sub    %edi,%ecx
  801caf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801cb3:	89 14 24             	mov    %edx,(%esp)
  801cb6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801cba:	8b 44 24 04          	mov    0x4(%esp),%eax
  801cbe:	8b 14 24             	mov    (%esp),%edx
  801cc1:	83 c4 1c             	add    $0x1c,%esp
  801cc4:	5b                   	pop    %ebx
  801cc5:	5e                   	pop    %esi
  801cc6:	5f                   	pop    %edi
  801cc7:	5d                   	pop    %ebp
  801cc8:	c3                   	ret    
  801cc9:	8d 76 00             	lea    0x0(%esi),%esi
  801ccc:	2b 04 24             	sub    (%esp),%eax
  801ccf:	19 fa                	sbb    %edi,%edx
  801cd1:	89 d1                	mov    %edx,%ecx
  801cd3:	89 c6                	mov    %eax,%esi
  801cd5:	e9 71 ff ff ff       	jmp    801c4b <__umoddi3+0xb3>
  801cda:	66 90                	xchg   %ax,%ax
  801cdc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801ce0:	72 ea                	jb     801ccc <__umoddi3+0x134>
  801ce2:	89 d9                	mov    %ebx,%ecx
  801ce4:	e9 62 ff ff ff       	jmp    801c4b <__umoddi3+0xb3>
